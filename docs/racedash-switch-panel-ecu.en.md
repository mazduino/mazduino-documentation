# Racedash Pro Switch Panel for ECU Features

This page explains how to turn Mazduino FW ECU features on and off from the
**Switch Panel** on the Racedash Pro touchscreen, over CAN. Each feature is set
up in two places: a switch on the dash, and a **CAN Switch input** in
TunerStudio that you then pick as that feature's switch pin.

How to open and edit the Switch Panel on the dash is in
[Switch Panel](mazduino-racedash-pro.md#switch-panel). This page covers only
the settings the ECU needs.

![Switch Panel on the Racedash Pro M7](img/dash/racedash-pro-m7-can-buttons.jpeg)

## Contents

- [Before you start](#before-you-start)
- [Setup summary](#setup-summary)
- [How it works](#how-it-works)
- [CAN ID plan](#can-id-plan)
- [Common steps in TunerStudio](#ecu-common-steps)
- [Start Engine](#start-engine)
- [Rotational Idle](#rotational-idle)
- [DFCO](#dfco)
- [STFT](#stft)
- [Launch Control](#launch-control)
- [Anti-Lag (ALS)](#anti-lag-als)
- [Troubleshooting](#troubleshooting)
- [Older firmware](#older-firmware)

## Before you start {#before-you-start}

- The dash and the ECU are on the same CAN bus and already read each other.
  See [ECU Configuration for Racedash](setting-ecu-racedash.md#rusefi) and
  [CAN Bus Settings](tunerstudio-canbus.md#can-bus-settings).
- The Switch Panel is for the Mazduino ECU's CAN bus (or a bus shared with the
  CAN IO Extender), not for a car's OBD port. With the dash protocol set to
  **OBD-II**, the latest dash firmware sends nothing from the Switch Panel.
- If the dash has the **Setting → CAN → Listen only** setting, it must be
  **OFF**. With Listen only ON, the dash sends nothing.
- Use the latest Mazduino FW and the latest Racedash Pro firmware. The
  **Timeout** and **Default value** columns in CAN Switch inputs work from
  Mazduino FW firmware newer than Nightly 2026-11-29. Older firmware ignores
  both columns; see [Older firmware](#older-firmware).

## Setup summary {#setup-summary}

Filling in **CAN Switch inputs** alone does not make the dash buttons control
anything. Those slots only make the ECU read bits from the dash. The default
tune does not connect any CAN Switch to a feature, so three places need
settings:

1. **On the dash**: change Rotation Idle, DFCO, STFT, Launch and Antilag from
   **PUSH** (the default) to **SWITCH**. Start Engine stays PUSH.
2. **In TunerStudio, CAN Switch inputs**: fill in the CAN ID, byte, bit,
   Timeout and Default value. See
   [Common steps in TunerStudio](#ecu-common-steps).
3. **In TunerStudio, each feature's dialog**: turn the feature on, pick its
   CAN Switch, and set the pin mode to **DEFAULT**.

| Feature | Menu | Set |
| :--- | :--- | :--- |
| [Start Engine](#start-engine) | Setup → Outputs | **Start/Stop Button input** = CAN Switch 1, **Starter Control** = starter relay output |
| [Rotational Idle](#rotational-idle) | Idle → Rotational Idle | **Enable** = enabled, **Switch pin** = CAN Switch 2 |
| [DFCO](#dfco) | Fuel → Deceleration fuel cutoff (DFCO) | **Enable Coasting Fuel Cutoff** = enabled, **Enable switch pin** = CAN Switch 3 |
| [STFT](#stft) | Fuel → Short term fuel trim/Closed loop | **Short term fuel trim** = enabled, **Enable switch pin** = CAN Switch 4 |
| [Launch Control](#launch-control) | Advanced → Launch Control | **Launch Control** = enabled, **Activation Mode** = **Launch Button**, **Launch Button** = CAN Switch 5 |
| [Anti-Lag (ALS)](#anti-lag-als) | Advanced → Anti-Lag ALS | **AntiLag** = enabled, **Activation Mode** = **Switch Input**, **Switch Input** = CAN Switch 6 |

After the Burn:

- Start Engine needs the ECU powered off and on once.
- A switch that is ON only *allows* the feature. The feature engages only when
  its own conditions are met: the CLT, TPS and RPM limits for Rotational Idle,
  RPM and TPS for Launch, RPM, TPS and CLT for ALS, and the RPM, TPS, MAP and
  CLT conditions for DFCO.

## How it works {#how-it-works}

**What the dash sends:**

- The CAN ID is always standard 11-bit. The data length (DLC) is the byte
  number + 1, and unused bytes are 0.
- **SWITCH**: the dash sends a frame each time the switch changes, then resends
  it every 400 ms. All SWITCH buttons on the same CAN ID go out in one combined
  frame. When a switch is OFF, its bit is 0 in that combined frame. There is no
  separate OFF frame. Resending starts once any SWITCH is ON (pressed, or ON
  from power-up through **Stay ON after power-off**), then keeps running while
  the dash is on.
- **PUSH**: one frame per press, holding only that switch's bit. There is no
  OFF frame and no resend. Presses closer than 250 ms apart are ignored.
- **Hold to activate**: the switch acts only after being held for that time
  (OFF, 0.5, 1, 2 or 3 seconds). Turning an ON SWITCH off never waits.
- **Stay ON after power-off** (SWITCH only): off by default, so every switch
  starts OFF each time the dash powers up.

**What the ECU reads:**

- Each **CAN Switch 1–8** slot reads one bit of one byte on one CAN ID. That
  bit becomes the switch state (1 = ON).
- Each frame with that CAN ID updates the state and restarts the **Timeout**
  count.
- If no frame arrives for **Timeout (sec)**, the switch reads its **Default
  value** (0 = OFF, 1 = ON). From ECU power-up until the first frame arrives,
  the switch also reads its Default value.
- **Timeout** 0 turns this off: the ECU keeps the last state until the next
  frame arrives, or until the ECU is turned off.

As a result, with the 1.0 second **Timeout** used on this page:

- A SWITCH keeps reading ON, because the dash resends every 400 ms, well under
  1 second.
- A PUSH becomes a pulse: its bit is 1 when the frame arrives, then goes back
  to the Default value at most 1 second later.
- If the dash shuts down or the CAN wire comes loose, every switch goes back
  to its Default value within 1 second. Launch and ALS turn off by themselves.

Do not set **Timeout** below 1.0 second. The dash resends every 400 ms, so a
timeout that is too short makes a switch blink OFF when one frame is late.

## CAN ID plan {#can-id-plan}

This page uses the Switch Panel's default set: every switch on CAN ID
**`0x100` hex = `256` decimal**, a standard 11-bit ID, one bit per switch.
`0x100` and `256` are the same number written two ways.

| Written in | Hex | Decimal |
| :--- | :---: | :---: |
| Dash screen and DashTune (**Hexadecimal** format, the default) | `0x100` | — |
| Dash screen and DashTune (**Decimal** format) | — | `256` |
| TunerStudio, **CAN ID** column | `0x100` | `256` |

- The dash's CAN ID format is set in DashTune: **Settings → CAN ID format**,
  then **Hexadecimal** or **Decimal**. DashTune sends the choice to the dash,
  and the dash's edit screen then uses that format. On the dash, a `0x`
  prefix always means hex.
- In TunerStudio, type `0x100` or `256`. Do not type plain `100`: that is 100
  decimal (`0x64`), not `0x100`. Hex always needs the `0x` prefix; details in
  [CAN Virtual Input](firmware/can-virtual-input.md).

### Safe CAN ID range

If you need extra CAN IDs, for example for more than 8 switches or another
device, use an ID in the range **`0x100`–`0x17F`** (decimal **256–383**). This
range is safe alongside the Mazduino FW ECU and the Racedash Pro with default
settings. Make sure the ID is not already used in another CAN setting in
TunerStudio.

### Switch layout

| Switch on the dash | Type | Hold to activate | CAN ID | Byte | Bit | ON value in DashTune | ECU slot |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| Start Engine | PUSH | 1 s | `0x100` | 0 | 0 | 1 | CAN Switch 1 |
| Rotation Idle | SWITCH | OFF | `0x100` | 0 | 1 | 2 | CAN Switch 2 |
| DFCO | SWITCH | OFF | `0x100` | 0 | 2 | 4 | CAN Switch 3 |
| STFT | SWITCH | OFF | `0x100` | 0 | 3 | 8 | CAN Switch 4 |
| Launch | SWITCH | 0.5 s | `0x100` | 0 | 4 | 16 | CAN Switch 5 |
| Antilag | SWITCH | 0.5 s | `0x100` | 0 | 5 | 32 | CAN Switch 6 |

!!! warning "All default switches are PUSH"
    The eight default switches already use the CAN ID, byte, bit and Hold to
    activate above, but their default type is **PUSH**. Change Rotation Idle,
    DFCO, STFT, Launch and Antilag to **SWITCH**. The default FAN (byte 1
    bit 0) and NOS (byte 1 bit 1) switches are not covered on this page.

The recommended **Stay ON after power-off** setting is in each feature's
section.

### Setting a switch on the dash screen

**Menu → Setting → CAN → Switch Panel**, then pick the switch:

| Row | Value |
| :--- | :--- |
| **Label** | Switch name |
| **CAN ID** | `0x100` (or `256` if the CAN ID format is decimal) |
| **Mode** | **SWITCH** or **PUSH** as in the table |
| **Byte** | As in the table |
| **Bit** | As in the table (0–7) |
| **Value** | 1 |
| **Hold to activate** | As in the table |
| **Stay ON after power-off** | See each feature's section (shown for SWITCH only) |

### Setting a switch in DashTune

DashTune has no bit setting. A switch created or edited in DashTune always
writes a whole byte, and the dash combines (ORs) all switches that use the same
byte. So you pick the bit through the ON value:

| Bit | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Value when ON** | 1 | 2 | 4 | 8 | 16 | 32 | 64 | 128 |

Open **Switch Panel**, tap the pencil icon, then fill in:

- **Type**: **Push** or **Switch (ON/OFF)**
- **Hold to activate** and **Stay ON after power-off**
- **CAN ID**: `0x100`
- **Byte (position in the message)**: Byte 0
- **Value when ON (decimal)**: from the table above
- **Value when OFF (decimal)**: 0

!!! warning
    Do not give every switch in the same byte an ON value of 1. They would all
    write bit 0, and the ECU would read them as one switch.

## Common steps in TunerStudio {#ecu-common-steps}

**CAN-bus → CAN Switch inputs**

1. Fill in one row per switch:

    | Slot | Feature | CAN ID | Byte | Bit | Timeout (sec) | Default value |
    | :--- | :--- | :---: | :---: | :---: | :---: | :---: |
    | CAN Switch 1 | Start Engine | `0x100` | 0 | 0 | 1.0 | 0 |
    | CAN Switch 2 | Rotational Idle | `0x100` | 0 | 1 | 1.0 | 0 |
    | CAN Switch 3 | DFCO | `0x100` | 0 | 2 | 1.0 | 1 |
    | CAN Switch 4 | STFT | `0x100` | 0 | 3 | 1.0 | 1 |
    | CAN Switch 5 | Launch | `0x100` | 0 | 4 | 1.0 | 0 |
    | CAN Switch 6 | Antilag | `0x100` | 0 | 5 | 1.0 | 0 |

    Write the CAN ID in hex with a `0x` prefix (`0x100`) or in decimal (`256`).
    The **Default value** is the feature's state when the dash is off or
    removed: DFCO and STFT stay allowed (1), the other features turn off (0).

    ![CAN Switch inputs with six Racedash Pro switches](img/tunerstudio/canbus-switch-inputs.jpg)

2. **Burn**.
3. In the feature's dialog, pick **CAN Switch N** in its switch pin field. CAN
   Switch 1–8 appear in the input pin list, like physical pins.
4. Set its pin mode to **DEFAULT**. INVERTED modes flip the switch (ON reads as
   OFF), and for the start button **PULLUP** flips it too. The CAN Switch slot
   has no active-low option; inversion is only through the feature's pin mode.
5. **Burn**.

About the CAN Switch inputs dialog:
[CAN Switch Inputs](tunerstudio-canbus.md#can-switch-inputs).

## Start Engine {#start-engine}

Starts the engine through an ECU-controlled starter (push start).

In short: the dash sends bit 0 on CAN ID `0x100` (`256`) when Start Engine is
held for 1 second, the ECU reads it as **CAN Switch 1**, and CAN Switch 1 is
used as the start button.

### Starter relay wiring {#starter-relay-wiring}

The ECU does not drive the starter motor directly. **Starter Control** is a
**low-side** ECU output that connects the relay coil to ground. The relay
then feeds the starter solenoid.

| Relay pin | Connect to |
| :--- | :--- |
| **85** (coil) | The low-side ECU output picked in **Starter Control** |
| **86** (coil) | +12 V from the ignition switch ON position |
| **30** (contact) | +12 V from the battery, through a fuse |
| **87** (contact) | The starter solenoid wire (the one that normally gets +12 V from the ignition switch START position) |

- Use an ECU output that is **not in use**. For example, if the **Main relay**
  output is not used, set **Output** in the **Main relay output** panel
  (**Setup → Outputs**) to **NONE**, then pick the same pin in **Starter Control**. One pin can serve
  only one function; a pin used twice makes the ECU show an error at start.
- Use a standard 12 V automotive relay. Never wire the starter solenoid
  straight to an ECU output: it draws far more current than the output can
  handle.
- The START wire from the ignition switch can stay connected, so the engine
  can still be started with the key.
- On manual or automatic gearboxes, keep the car's own neutral/clutch safety,
  or set **Require Foot On Pedal To Crank**.

Once wired, press **Test Starter Relay** in the Starter Control panel with the
car in neutral: the relay must click and the starter must turn briefly.

### On the Dash

The default **Start Engine** switch already uses these settings. Just check
them.

**On the dash screen**: **Menu → Setting → CAN → Switch Panel → Start Engine**.

| Row | Value |
| :--- | :--- |
| **Label** | Start Engine |
| **CAN ID** | `0x100` (decimal format: `256`) |
| **Mode** | **PUSH** |
| **Byte** | 0 |
| **Bit** | 0 |
| **Value** | 1 |
| **Hold to activate** | 1 s |

**In DashTune**: **Switch Panel**, pencil icon on Start Engine.

| Field | Value |
| :--- | :--- |
| **Type** | **Push** |
| **Hold to activate** | 1 second |
| **CAN ID** | `0x100` (decimal format: `256`) |
| **Byte (position in the message)** | Byte 0 |
| **Value when ON (decimal)** | 1 |
| **Value when OFF (decimal)** | 0 |

A 1 second **Hold to activate** stops the starter running from an accidental
touch.

Do not use the SWITCH type. The ECU reacts only to an OFF → ON change. If the
bit stays 1, the ECU treats the button as held down and reads a new press every
**Start cranking maximum time**.

### In TunerStudio

**1. CAN-bus → CAN Switch inputs**, row **CAN Switch 1**:

| Column | Value |
| :--- | :--- |
| **CAN ID** | `0x100` or `256` |
| **Byte** | 0 |
| **Bit** | 0 |
| **Timeout (sec)** | 1.0 |
| **Default value** | 0 |

Burn.

**2. Setup → Outputs**, **Starter Control** panel:

![Starter Control with Start/Stop Button input set to CAN Switch 1](img/tunerstudio/setup-starter-can-switch.jpg)

| Field | Value |
| :--- | :--- |
| **Start/Stop Button input** | CAN Switch 1 |
| **Start/Stop Button input mode** | DEFAULT |
| **Start Button** | Normal |
| **Starter Control** | The low-side output that drives the starter relay (see [Starter relay wiring](#starter-relay-wiring); pin names differ per board) |
| **Start cranking maximum time** | Cranking time limit (default 3 seconds) |
| **Require Foot On Pedal To Crank** | Optional: **Brake**, **Clutch Up** or **Clutch Down** as an extra safeguard |

Burn, then power the ECU off and on (the start button field needs a restart).
The other fields:
[Starter Control and Starter Disable](tunerstudio-setup.md#starter-control-and-starter-disable).

How the ECU handles the start button:

- Engine stopped: one press runs the starter until the engine runs or until
  **Start cranking maximum time** runs out.
- Engine running: one press **stops** the engine.

!!! warning "CAN Switch 1 needs a Timeout"
    A PUSH frame only carries a 1, with no OFF frame. A 1.0 second **Timeout**
    with **Default value** 0 brings the start bit back to 0, so one press is
    read once. The timeout must be shorter than **Start cranking maximum
    time**.

    With **Timeout** 0 (or older firmware), the start bit can stay at 1. The
    ECU then reads a new press every **Start cranking maximum time**: a running
    engine is stopped, then a stopped engine is cranked again.

### Check

1. Ignition ON, engine stopped. Hold Start Engine for 1 second: the starter
   must run.
2. Record a TunerStudio data log. The `startStopStateToggleCounter` channel goes
   up by 1 for each Start press, and `startStopPhysicalState` returns to 0
   within half a second.
3. Wait a few seconds without pressing anything. If
   `startStopStateToggleCounter` goes up by itself every few seconds, the start
   bit is stuck at 1. Check the CAN Switch 1 **Timeout** and the firmware
   version before relying on Start Engine.

A press can be missed if the dash's resend frame comes very soon after the
PUSH frame. Press again.

## Rotational Idle {#rotational-idle}

### On the Dash

- Type **SWITCH**, CAN ID `0x100`, byte 0, bit 1 (DashTune: ON value 2).
- **Hold to activate**: OFF.
- **Stay ON after power-off**: OFF (default), unless you want rotational idle
  always armed.

### In TunerStudio

**Idle → Rotational Idle**:

| Field | Value |
| :--- | :--- |
| **Enable** | enabled |
| **Switch pin** | CAN Switch 2 |
| **Switch pin mode** | DEFAULT |

Rotational idle engages when the switch is ON, or when one of the auto enables
is on, and while the CLT, TPS/PPS and RPM limits are met. Full settings:
[Rotational Idle](firmware/rotational-idle.md#triggers).

### Check

Engine idling, switch ON. In the live data panel on the right of the Rotational
Idle dialog, `rotationalIdleEngaged` must read **Yes**. If it stays **No**,
check the limit indicators in the same panel (`rotIdleEngineTooSlow`,
`rotIdleTpsTooHigh` and the others).

## DFCO {#dfco}

### On the Dash

- Type **SWITCH**, CAN ID `0x100`, byte 0, bit 2 (DashTune: ON value 4).
- **Hold to activate**: OFF.
- **Stay ON after power-off**: **ON** recommended. With the switch OFF, DFCO
  never engages, so the normal state (DFCO allowed) should come back each time
  the dash powers up. A switch that is ON from power-up also makes the dash
  start resending right away, so the dash and the ECU show the same state.

### In TunerStudio

**Fuel → Deceleration fuel cutoff (DFCO)**:

| Field | Value |
| :--- | :--- |
| **Enable Coasting Fuel Cutoff** | enabled |
| **Enable switch pin** | CAN Switch 3 |
| **Enable switch pin mode** | DEFAULT |

Switch ON: DFCO follows the RPM, TPS, MAP, CLT and speed conditions. Switch
OFF: DFCO never engages. See
[Enable Switch (Optional)](tunerstudio-fuel-system.md#enable-switch-optional).

### Check

Add the `dfcoActive` indicator (**Decel fuel cut**). Switch ON, engine brake:
the indicator lights. Switch OFF, repeat: the indicator stays off.

## STFT {#stft}

### On the Dash

- Type **SWITCH**, CAN ID `0x100`, byte 0, bit 3 (DashTune: ON value 8).
- **Hold to activate**: OFF.
- **Stay ON after power-off**: **ON** recommended. With the switch OFF, STFT
  stops and LTFT does not learn.

### In TunerStudio

**Fuel → Short term fuel trim/Closed loop**, **Short term fuel trim** panel:

| Field | Value |
| :--- | :--- |
| **Short term fuel trim** | enabled |
| **Enable switch pin** | CAN Switch 4 |
| **Enable switch pin mode** | DEFAULT |

See
[STFT Enable Switch (Optional)](tunerstudio-fuel-system.md#stft-enable-switch-optional).

### Check

Engine running and warm. Switch OFF: the closed loop status panel shows
**Not active: Settings**. Switch ON: that reason goes away (STFT can still be
inactive for other reasons, such as CLT or RPM).

## Launch Control {#launch-control}

### On the Dash

- Type **SWITCH**, CAN ID `0x100`, byte 0, bit 4 (DashTune: ON value 16).
- **Hold to activate**: 0.5 s.
- **Stay ON after power-off**: OFF.

Do not use PUSH. Launch needs a switch that stays ON while waiting for the
start, and PUSH never sends OFF.

### In TunerStudio

**Advanced → Launch Control**:

| Field | Value |
| :--- | :--- |
| **Launch Control** | enabled |
| **Activation Mode** | **Launch Button** |
| **Launch Button** | CAN Switch 5 |
| **Launch Button mode** | DEFAULT |

The **Launch Button** field can be set only when Activation Mode is Launch
Button. RPM, TPS and cut settings:
[Launch Control](tunerstudio-advanced.md#launch-control).

### Check

In the **launch_control_state** panel on the right of the Launch Control
dialog, `launchActivatePinState` must read **Yes** with the switch ON and **No**
with it OFF.

!!! tip
    If the dash shuts down while the Launch switch is ON, launch turns off by
    itself after the **Timeout** (1 second). Also set **Speed Threshold** if
    you have a speed sensor, so launch does not act once the car is moving.

## Anti-Lag (ALS) {#anti-lag-als}

### On the Dash

- Type **SWITCH**, CAN ID `0x100`, byte 0, bit 5 (DashTune: ON value 32).
- **Hold to activate**: 0.5 s.
- **Stay ON after power-off**: OFF.

Do not use PUSH, for the same reason as Launch.

### In TunerStudio

**Advanced → Anti-Lag ALS** (dialog title: AntiLag/Rotational Idle Settings):

| Field | Value |
| :--- | :--- |
| **AntiLag** | enabled |
| **Activation Mode** | **Switch Input** |
| **Switch Input** | CAN Switch 6 |
| **ALS Button mode** | DEFAULT |

The **Switch Input** field shows only when Activation Mode is Switch Input.
RPM, TPS and CLT conditions: [Anti-Lag ALS](tunerstudio-advanced.md#anti-lag-als).

### Check

Open **View → antilag_system_state**. `ALSActivatePinState` must read **Yes**
with the switch ON and **No** with it OFF.

!!! warning
    ALS stays active as long as the switch is ON and its conditions are met.
    Do not count on **ALS timeout** to end it; turn the switch off after use. If
    the dash shuts down with the switch ON, ALS turns off by itself after the
    CAN Switch **Timeout** (1 second).

## Troubleshooting {#troubleshooting}

**The switch is pressed but the ECU does not react**

1. Dash: **Listen only** OFF, protocol not OBD-II, and ECU data shows on the
   dash (the bus is connected).
2. Same CAN ID on the dash and the ECU. `0x100` = 256 decimal; `100` in
   TunerStudio means 100 decimal.
3. Same byte and bit. In DashTune, the ON value must be the bit value (1, 2, 4,
   8, ...).
4. Feature pin mode **DEFAULT**. INVERTED modes (and PULLUP for the start
   button) flip the state.
5. For Launch and ALS: Activation Mode is **Launch Button** /
   **Switch Input**.
6. Burned. The start button needs the ECU powered off and on again.

**A feature stays ON after the switch is OFF or after the dash shuts down**

- **Timeout** in CAN Switch inputs is still 0: set it to 1.0 and Burn.
- Older firmware that ignores the Timeout: update the firmware, or see
  [Older firmware](#older-firmware).

**Launch or ALS drops out for a moment, or a feature goes OFF briefly**

The **Timeout** is too short. Set at least 1.0 second.

**A feature works while its switch on the dash is OFF**

The dash has not sent anything yet (no SWITCH has been ON since the dash
powered up), so the ECU uses the **Default value**. For DFCO and STFT
(Default 1) this is intended. Turn on **Stay ON after power-off** for the DFCO
switch so the dash sends from power-up.

**DFCO or STFT is off every time the car starts**

The switch starts OFF each time the dash powers up. Turn on **Stay ON after
power-off**. If the dash is removed from the car, **Default value** 1 keeps
DFCO and STFT working.

**Several features turn on together**

Several switches in DashTune use the same ON value. Give each switch its own
bit value.

**The engine stops by itself, or the starter runs again, a few seconds after Start**

The start bit is stuck at 1. See the warning in [Start Engine](#start-engine).

**Other switches go OFF briefly when Start is pressed**

The Start PUSH frame carries only its own bit, so the other bits in byte 0 read
0 until the next SWITCH resend frame (at most 400 ms). The effect is short and
happens only when Start is pressed.

## Older firmware {#older-firmware}

Mazduino FW firmware up to Nightly 2026-11-29 ignores the **Timeout** and
**Default value** columns. The ECU keeps each switch's last state until the
next frame arrives or the ECU is turned off:

- If the dash shuts down while Launch or ALS is ON, that feature stays ON
  until the ECU is turned off.
- The Start Engine bit goes back to 0 only when another frame on the same CAN
  ID carries that bit as 0, that is the combined SWITCH frame resent every
  400 ms. To keep it safe, turn on **Stay ON after power-off** for the DFCO or
  STFT switch, then do the test under Check in [Start Engine](#start-engine).
- Without frames from the dash, every switch reads OFF, DFCO and STFT
  included.

Update the firmware to make Timeout and Default value work.
