"""Constants of the wa:sh integration."""

from __future__ import annotations

from datetime import timedelta
from typing import Final

DOMAIN: Final = "wash"

CONF_WEBHOOK_ID: Final = "webhook_id"
CONF_CLOUDHOOK_URL: Final = "cloudhook_url"

MACHINES: Final = ("wash", "dry")

# Suggested name for a new entry, in the language of Home Assistant.
DEFAULT_NAMES: Final = {
    "de": "Waschküche",
    "en": "Laundry room",
    "es": "Lavadero",
    "fr": "Buanderie",
    "it": "Lavanderia",
    "nl": "Washok",
    "pl": "Pralnia",
    "pt": "Lavanderia",
}

STATE_IDLE: Final = "idle"
STATE_RUNNING: Final = "running"
STATE_FINISHED: Final = "finished"
STATES: Final = [STATE_IDLE, STATE_RUNNING, STATE_FINISHED]

# Events on the Home Assistant bus – for automations.
EVENT_STARTED: Final = "wash_started"
EVENT_FINISHED: Final = "wash_finished"
EVENT_COLLECTED: Final = "wash_collected"

# Pairing
PAIR_CODE_TTL: Final = timedelta(minutes=10)
PAIR_CODE_ALPHABET: Final = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"  # without 0/O, 1/I
PAIR_MAX_FAILS: Final = 10  # per IP and 10 minutes

PROGRESS_INTERVAL: Final = timedelta(seconds=30)
STORAGE_VERSION: Final = 1
