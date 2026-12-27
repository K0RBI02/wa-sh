<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="custom_components/wash/brand/dark_icon@2x.png">
    <img src="custom_components/wash/brand/icon@2x.png" width="112" alt="wa:sh icon: a laundry basket">
  </picture>
</p>

<h1 align="center">wa:sh</h1>

<p align="center">
  <strong>Never forget your laundry again.</strong><br>
  A calm, free laundry timer for washer and dryer – for Android, iOS and Home Assistant.
</p>

<p align="center">
  <a href="https://github.com/K0RBI02/wa-sh/releases/latest"><strong>Download for Android</strong></a> ·
  <a href="https://k0rbi02.github.io/wa-sh/"><strong>Website</strong></a> ·
  <a href="#home-assistant"><strong>Home Assistant</strong></a>
</p>

<p align="center">
  <a href="https://github.com/K0RBI02/wa-sh/releases/latest"><img src="https://img.shields.io/github/v/release/K0RBI02/wa-sh?color=212529&label=release" alt="Latest release"></a>
  <a href="https://github.com/K0RBI02/wa-sh/actions/workflows/ci.yml"><img src="https://github.com/K0RBI02/wa-sh/actions/workflows/ci.yml/badge.svg" alt="App CI"></a>
  <a href="https://github.com/K0RBI02/wa-sh/actions/workflows/integration.yml"><img src="https://github.com/K0RBI02/wa-sh/actions/workflows/integration.yml/badge.svg" alt="Home Assistant CI"></a>
  <a href="https://hacs.xyz"><img src="https://img.shields.io/badge/HACS-custom-212529" alt="HACS: custom repository"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-Apache%202.0-212529" alt="License: Apache 2.0"></a>
</p>

<p align="center">
  <img src="docs/img/screens.png" width="860" alt="Four wa:sh screens: both machines running, picking a program, the countdown, and the reminder to collect the laundry">
</p>

The washer is in the basement or in the shared laundry room. You start a load, head
back upstairs – and only remember it hours later. By then the machine is blocked, the
laundry smells musty, and the neighbors are giving you looks.

**wa:sh** is the alarm clock for that. Pick the machine, tap a program, done. It lets
you know shortly before your laundry is done, when it's done, and nudges you again if
it's still sitting down there.

## Why wa:sh

- **Two taps and you're done.** Your two favorite programs per machine are right there. Or don't open the app at all: long-press the icon, tap the widget, or hold your phone to an [NFC sticker](https://k0rbi02.github.io/wa-sh/#nfc) on the machine.
- **Works with any machine.** No smart washer, no plug, no hub. If it has a start button, wa:sh can time it.
- **Washer and dryer at the same time.** Each has its own timer, and one hands over to the other.
- **Always in view.** A Live Update in the status bar on Android 16, a Live Activity on the lock screen and in the Dynamic Island on iPhone, and a home screen widget on Android.
- **Reminds without nagging.** Almost done, done, and one “not collected yet?”. On Android, each can be adjusted or switched off per machine.
- **Private.** No account, no ads, no trackers, no server. Everything stays on your phone. → [Privacy](PRIVACY.md)

## How it works

<table>
  <tr>
    <td align="center" width="33%"><img src="docs/img/step1.svg" width="240" alt="Washing machine with an arrow pointing at the start button"></td>
    <td align="center" width="33%"><img src="docs/img/step2.svg" width="240" alt="Running washing machine with a clock"></td>
    <td align="center" width="33%"><img src="docs/img/step3.svg" width="240" alt="Full laundry basket with a ringing bell"></td>
  </tr>
  <tr>
    <td valign="top"><strong>1 · Start</strong><br>Pick washer or dryer and tap a favorite program, or set a custom time.</td>
    <td valign="top"><strong>2 · Stay calm</strong><br>The countdown keeps running, on the lock screen too. The first reminder comes 10 minutes before the end.</td>
    <td valign="top"><strong>3 · Down to the basement</strong><br>Mark it collected, get reminded again in 5 minutes, or move straight on to the dryer.</td>
  </tr>
</table>

## Get it

**Android** – download the APK from the [latest release](https://github.com/K0RBI02/wa-sh/releases/latest) and open it.
To get updates automatically, add `https://github.com/K0RBI02/wa-sh` to [Obtainium](https://github.com/ImranR98/Obtainium).

**iPhone** – wa:sh runs on iOS, but it isn't in the App Store. You can
[build it yourself](docs/DEVELOPMENT.md#build) with a Mac and Xcode.

**Home Assistant** – see below.

## Home Assistant

Optional, and right in this repository: pair the app once, and **Washer** and **Dryer**
show up as devices in Home Assistant – with status, end time, time left, progress and
program. Start and collect from a dashboard, announce “laundry's done” on a speaker,
flash the hallway light. Home Assistant knows when the laundry is done even if the phone is off.

[![Open this repository in HACS](https://my.home-assistant.io/badges/hacs_repository.svg)](https://my.home-assistant.io/redirect/hacs_repository/?owner=K0RBI02&repository=wa-sh&category=integration)

1. **Install:** use the button above, or HACS → ⋮ → *Custom repositories* → `https://github.com/K0RBI02/wa-sh` (type *Integration*). Download **wa:sh** and restart Home Assistant.
2. **Pair:** *Settings → Devices & services → Add integration → wa:sh*. Home Assistant shows a code. Enter it in the app under *My programs → Home Assistant*.

No token, no relay server. Automations and all details: [docs/HOME-ASSISTANT.md](docs/HOME-ASSISTANT.md)

## Languages

English · Deutsch · Español · Français · Italiano · Nederlands · Polski · Português (Brasil)

From version 0.7.0, the app, its notifications, the widget and the Home Assistant
integration all speak these eight languages and follow your phone (before that: English
and German). Does something sound odd, or is your language missing?
[Help with a translation](CONTRIBUTING.md) – even a single word helps.

## Contributing

Found a bug or have an idea? Open an [issue](https://github.com/K0RBI02/wa-sh/issues/new/choose).
Building it yourself is described in [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md), what
changed is in the [changelog](CHANGELOG.md).

If wa:sh saved your laundry, a ⭐ helps other people with a basement find it.

## License

[Apache 2.0](LICENSE) · Font: [Instrument Sans](assets/fonts/OFL.txt) (SIL Open Font License)
