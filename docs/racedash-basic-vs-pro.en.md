# Racedash Basic vs Racedash Pro

Mazduino Racedash comes in two lines:

- **Racedash Basic**: M1, M2, M3, C1. 3.5" and 4" screens, no touchscreen,
  every setting done from a phone with the DashTune app.
- **Racedash Pro**: M4, M5, M7, M7 Pro. 4.3" to 7" touchscreens, a full menu
  on the screen, and extra features such as an on-screen Switch Panel, alarms and data
  logging.

Both read the same ECUs (they share the same ECU decoders), connect to
DashTune over **Bluetooth**, and get firmware updates from DashTune.

## At a glance

| | Racedash Basic | Racedash Pro |
| :---- | :---- | :---- |
| Models | M1, M2, M3, C1 | M4, M5, M7, M7 Pro |
| Screen size | 3.5" and 4" | 4.3", 5" and 7" |
| Touchscreen | No | Yes |
| Setup | DashTune (Bluetooth) | On-screen menu and DashTune (Bluetooth) |
| Look | Built-in Classic theme, more themes installed from DashTune | Built-in templates and themes from the Theme Store in DashTune |
| ECU choice | M2, M3, C1: picked in DashTune. M1: as ordered | Picked in the on-screen menu or DashTune |
| RPM shift light (LEDs) | RPM bar, on models with an LED strip | Per-LED setup, Shift RPM per gear, flash at the rev limiter, turn signals on the bar |
| Switch Panel (CAN buttons) | Set up and switched from DashTune, after updating the dash firmware | On the dash screen, including a START button for Standalone ECU |
| On-screen alarms | — | Yes |
| Data log | — | Yes, saved in the dash memory |
| Navigation and music from the phone | — | Yes, through DashTune |
| Extra switch inputs | — | M7 Pro and the new M4 / M5 revision |
| Tilt sensor (roll and pitch) | — | Optional on the new M4 / M5 revision |
| GPS module | — | Optional, chosen when ordering |
| Firmware update | From DashTune, over Bluetooth | From DashTune; the dash enters OTA mode and the file goes over the dash WiFi |
| Factory reset | From DashTune | From the About menu on the screen |

## Supported ECUs

| ECU | Racedash Basic | Racedash Pro |
| :---- | :---- | :---- |
| rusEFI / Mazduino | Yes | Yes |
| Haltech Elite / Nexus | Yes | Yes |
| MaxxECU | Yes | Yes |
| ECUMASTER EMU Black | M2, M3, C1 | Yes |
| Link G4+ / G4X / G5 | M2, M3, C1 | Yes |
| aRacer Super X | Yes | Yes |
| Speeduino (Serial) | Yes | Yes |
| OBD-II (stock car ECU) | M2, M3, C1 | Yes |
| Megasquirt 3 / MS2-Extra | — | Yes (experimental) |
| M-Link ([CAN IO Extender](can-io-extender.md)) | — | Yes |
| Custom (your own CAN data map) | Yes | — |

On **Racedash Pro** and **Racedash Basic M2, M3, C1**, just pick the ECU from
the menu, with no firmware change. **Racedash M1** runs firmware for the ECU
you ordered; if the car gets a different ECU, the firmware can be changed from
DashTune without sending the dash back. Speeduino uses its own Speeduino
firmware because it connects over serial.

What must be enabled on each ECU is covered in
[ECU Configuration for Racedash](setting-ecu-racedash.md).

## Models and status

| Line | Model | Screen | Status |
| :---- | :---- | :---- | :---- |
| Basic | M1 | 3.5" and 4" | Discontinued |
| Basic | M2 | 4", with RPM LEDs | On sale |
| Basic | M3 | 4" | Discontinued |
| Basic | C1 | 3.5" | Discontinued |
| Pro | M4 | 4.3", with LED shift light | On sale |
| Pro | M5 | 5", with LED shift light | On sale |
| Pro | M7 | 7", with LED shift light | On sale |
| Pro | M7 Pro | 7", the sharpest screen, speaker, microSD slot | On sale |

Discontinued models still get firmware and theme updates from DashTune.

The **new M4 / M5 revision** adds a buzzer for alarms, an 8-pin plug for
switch inputs, and a tilt sensor as an option.

## Which one?

- **Racedash Basic** suits a compact dash that shows the ECU data clearly, with
  every setting done from the phone.
- **Racedash Pro** suits a bigger screen, setup on the screen itself, CAN
  buttons on the dash (for example a fan, launch control, or START for a
  Standalone ECU), shift lights per gear, alarms, or data logging.

The full guides are on the [Racedash Basic](mazduino-racedash.md) and
[Racedash Pro](mazduino-racedash-pro.md) pages.
