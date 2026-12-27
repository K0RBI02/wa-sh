"""Pairing app ↔ Home Assistant with a short-lived code.

How it works: during setup (or later via “Configure”) HA shows a code like
``K7Q-2M9`` and waits. The app sends it together with the HA address to
``/api/wash/pair``; HA tells the waiting dialog “paired” and returns the
webhook data to the app.
Codes are valid for 10 minutes, single-use, and failed attempts are limited.
"""

from __future__ import annotations

import asyncio
from dataclasses import dataclass, field
from datetime import datetime
from http import HTTPStatus
import secrets

from aiohttp import web

from homeassistant.components.http import KEY_HASS, HomeAssistantView
from homeassistant.config_entries import ConfigEntryState
from homeassistant.core import HomeAssistant, callback
from homeassistant.util import dt as dt_util

from .const import (
    CONF_WEBHOOK_ID,
    DOMAIN,
    PAIR_CODE_ALPHABET,
    PAIR_CODE_TTL,
    PAIR_MAX_FAILS,
)

_DATA_KEY = f"{DOMAIN}_pairing"
# How long the app's request waits until the entry in HA is ready.
_READY_TIMEOUT = 10


@dataclass
class PendingPair:
    """A displayed code that a dialog is waiting for."""

    webhook_id: str
    title: str
    cloudhook_url: str | None
    expires: datetime
    paired: asyncio.Event = field(default_factory=asyncio.Event)


@dataclass
class _Pairing:
    codes: dict[str, PendingPair] = field(default_factory=dict)
    fails: dict[str, list[datetime]] = field(default_factory=dict)
    view: bool = False


def _state(hass: HomeAssistant) -> _Pairing:
    return hass.data.setdefault(_DATA_KEY, _Pairing())


def normalize(code: str) -> str:
    """“k7q 2m9” → “K7Q2M9”."""
    return "".join(ch for ch in code.upper() if ch.isalnum())


def pretty(code: str) -> str:
    return f"{code[:3]}-{code[3:]}"


@callback
def async_register_view(hass: HomeAssistant) -> None:
    """Register the endpoint once – already during the very first setup,
    when the integration itself isn't loaded yet."""
    state = _state(hass)
    if not state.view:
        hass.http.register_view(WashPairView())
        state.view = True


@callback
def async_new_code(
    hass: HomeAssistant, webhook_id: str, title: str, cloudhook_url: str | None
) -> tuple[str, PendingPair]:
    """Create a new code; older codes of the same pairing expire."""
    async_register_view(hass)
    state = _state(hass)
    state.codes = {c: p for c, p in state.codes.items() if p.webhook_id != webhook_id}
    code = "".join(secrets.choice(PAIR_CODE_ALPHABET) for _ in range(6))
    pending = PendingPair(webhook_id, title, cloudhook_url, dt_util.utcnow() + PAIR_CODE_TTL)
    state.codes[code] = pending
    return pretty(code), pending


@callback
def async_discard(hass: HomeAssistant, pending: PendingPair) -> None:
    """Withdraw a code (dialog cancelled or expired)."""
    state = _state(hass)
    state.codes = {c: p for c, p in state.codes.items() if p is not pending}


@callback
def async_redeem(hass: HomeAssistant, code: str) -> PendingPair | None:
    """Redeem a code, or None if invalid/expired."""
    state = _state(hass)
    now = dt_util.utcnow()
    state.codes = {c: p for c, p in state.codes.items() if p.expires > now}
    return state.codes.pop(normalize(code), None)


@callback
def _too_many_fails(hass: HomeAssistant, remote: str) -> bool:
    state = _state(hass)
    cutoff = dt_util.utcnow() - PAIR_CODE_TTL
    recent = [t for t in state.fails.get(remote, []) if t > cutoff]
    state.fails[remote] = recent
    return len(recent) >= PAIR_MAX_FAILS


@callback
def _note_fail(hass: HomeAssistant, remote: str) -> None:
    _state(hass).fails.setdefault(remote, []).append(dt_util.utcnow())


def _entry_ready(hass: HomeAssistant, webhook_id: str) -> bool:
    return any(
        e.data.get(CONF_WEBHOOK_ID) == webhook_id and e.state is ConfigEntryState.LOADED
        for e in hass.config_entries.async_entries(DOMAIN)
    )


class WashPairView(HomeAssistantView):
    """``POST /api/wash/pair`` – no login, protected by the code."""

    url = "/api/wash/pair"
    name = "api:wash:pair"
    requires_auth = False

    async def post(self, request: web.Request) -> web.Response:
        hass = request.app[KEY_HASS]
        remote = request.remote or "?"

        if _too_many_fails(hass, remote):
            return self.json_message("Too many attempts – please try again later.", HTTPStatus.TOO_MANY_REQUESTS)

        try:
            body = await request.json()
            code = str(body["code"])
        except (ValueError, KeyError, TypeError):
            return self.json_message("Invalid request.", HTTPStatus.BAD_REQUEST)

        pending = async_redeem(hass, code)
        if pending is None:
            _note_fail(hass, remote)
            return self.json_message("Code invalid or expired.", HTTPStatus.NOT_FOUND)

        # Move the waiting dialog on …
        pending.paired.set()
        # … and wait briefly until the entry is up – then the app's first
        # report arrives properly right away.
        for _ in range(_READY_TIMEOUT * 10):
            if _entry_ready(hass, pending.webhook_id):
                break
            await asyncio.sleep(0.1)

        return self.json(
            {
                "name": pending.title,
                "webhook_id": pending.webhook_id,
                "cloudhook_url": pending.cloudhook_url,
            }
        )
