# ECU Configuration for Racedash

This page covers the **ECU** side: what must be enabled on the ECU so its data
reaches the dash. For the settings on the dash itself, see
[Racedash Basic](mazduino-racedash.md) or
[Racedash Pro](mazduino-racedash-pro.md).

## Three things that decide whether it works

**1. The dash only listens.** Racedash sends nothing on the CAN bus; it waits
for the ECU to broadcast its data. So if the broadcast (dash stream) on the ECU
has not been enabled, the dash shows nothing even when the wiring is right. The
only exception is OBD-II, which has to ask first.

**2. The CAN speed is set by the selected ECU type, not by you.**
Once the ECU type is selected, the dash automatically uses that protocol's
speed, and that speed cannot be changed by hand. If your ECU is set to a
different speed, **the dash does not receive a single frame**: the screen is
blank, not showing wrong values. The only exception is **Custom** mode on
Racedash Basic, where you do choose the speed.

**3. The ECU type on the dash must match what the ECU sends.** Haltech frames
read with the rusEFI profile will not give correct data.

## Summary per ECU

| ECU | Racedash Basic | Racedash Pro | Speed |
| :--- | :---: | :---: | :--- |
| rusEFI | Yes | Yes | 500 kbps |
| Haltech | Yes | Yes | **1 Mbps** |
| MaxxECU | Yes | Yes | 500 kbps |
| aRacer | Yes | Yes (firmware 2026-11-30 or newer) | **250 kbps** |
| Megasquirt | — | Yes (experimental, firmware 2026-11-30 or newer) | 500 kbps |
| ECUMASTER EMU Black | Yes (M2, M3, C1) | Yes | **1 Mbps** |
| Link G4+/G4X/G5 | Yes (M2, M3, C1) | Yes | **1 Mbps** |
| OBD-II (stock ECU) | Yes (M2, M3, C1) | Yes | 500 kbps |
| Speeduino | Yes | Yes | Serial 115200 |

On **Racedash Pro**, the ECU type is selected from DashTune or the on-screen
menu without changing firmware. On **Racedash Basic** (M1, M2, M3, C1), the
ECU type is tied to the firmware for your order; changing it means flashing
another protocol's firmware through DashTune (**Update Firmware** → **Flash a
different protocol**), without sending the dash back. Speeduino uses its own Speeduino
firmware, because it connects over serial.

---

## rusEFI

- **CAN speed:** 500 kbps
- **What must be enabled on the ECU:** the rusEFI broadcast. It is **off** in a
  new tune, so turn it on first. Without it the dash shows no data at all, and
  the Start Engine button does not change to START / CRANK / STOP.

### Turning on the broadcast in Mazduino FW

In TunerStudio, open **CAN-bus → CAN Bus Settings** and set:

| Field | Value |
| :--- | :--- |
| **CAN read enabled** | true (the Switch Panel needs it to receive buttons from the dash) |
| **CAN write enabled** | true |
| **Enable rusEFI CAN broadcast** | true |
| **rusEFI CAN data bus** | first (pick second only if the dash is wired to the ECU's second CAN) |
| **rusEFI CAN data base address** | 512 (the same as `0x200`). Do not change it: the dash only reads IDs `0x200`–`0x20B` |
| **rusEFI CAN data address type** | 11 bit |
| **rusEFI CAN data period** | leave the default |
| **CAN dash type** | None |

In the **Primary CAN** panel on the same page, set **Bitrate** to **500kbps**.
**Burn**, then turn the ECU off and on.

On the dash, open **Setting → CAN → ECU Protocol** and pick **rusEFI**. In
DashTune, pick rusEFI as the ECU protocol.

On other rusEFI versions the menu names can differ a little, but what must be
right stays the same: CAN on, 500 kbps, broadcast on, base address `0x200`.

Racedash Basic also reads rusEFI bench test frames, so the bench test feature
on the dash is only available with rusEFI ECUs.

## Haltech

- **CAN speed:** **1 Mbps**, the setting most often missed
- **What must be enabled on the ECU:** the standard Haltech broadcast (Haltech
  CAN), on the CAN port the dash is connected to. On ESP and NSP, that port
  must be selected

Haltech is the only protocol that sends **turn signal, handbrake, and tire
pressure** data, so only with Haltech can those three indicators light up. On
other ECUs these three will not be active; that is not a fault.

## MaxxECU

- **CAN speed:** 500 kbps
- **What must be enabled on the ECU:** in MTune, **Settings > CAN Bus > CAN Protocols**,
  set the output protocol to **MaxxECU Default 1.3**

If your ECU uses User Channels for extra sensors, those channels can be shown
through Custom Channel; see [the Custom section](#ecus-not-on-the-list).

## aRacer

**For Racedash Basic and Racedash Pro** (Racedash Pro from firmware
2026-11-30). On the Racedash Pro, pick the **aRacer** protocol.

- **CAN speed:** **250 kbps**

aRacer only sends wheel speed per axle, so the right front and right rear wheel
channels are not filled.

## Megasquirt

**For Racedash Pro, from firmware 2026-11-30. Still experimental**: not yet
tried with a real Megasquirt ECU.

- **CAN speed:** 500 kbps
- **What must be enabled on the ECU:** the Megasquirt CAN broadcast at its
  default base ID: **Simplified Dash Broadcast** at `0x5E8` (1512) or
  **Advanced Real-Time Data Broadcast** at `0x5F0` (1520).

On the dash, pick the **Megasquirt** protocol.

## ECUMASTER EMU Black

**For Racedash Pro and Racedash Basic M2, M3, C1.** On Racedash Pro, pick the
**ECUMASTER** protocol. Racedash Basic needs the **ECUMASTER** firmware; if the dash
splash shows another ECU, change it in DashTune: **Update Firmware** → **Flash
a different protocol** → **ECUMASTER**.

- **CAN speed:** **1 Mbps**, the EMU Black default
- **What must be enabled on the ECU:** "EMU stream" with **base ID `0x600`**
  (EMU software default)

EMU Black can be set to 500 kbps, but the dash reads this profile **only at
1 Mbps**. If your ECU has already been set to 500 kbps, set it back to 1 Mbps.

## Link G4+ / G4X / G5

**For Racedash Pro and Racedash Basic M2, M3, C1.** On Racedash Pro, pick the
**Link** protocol. Racedash Basic needs the **Link** firmware; if the dash
splash shows another ECU, change it in DashTune: **Update Firmware** → **Flash
a different protocol** → **Link**.

- **CAN speed:** **1 Mbps**
- **What must be enabled on the ECU:** the **Generic Dash** stream in PCLink
  with **CAN ID 1000**, and its transmission must be turned on by hand; it is
  not active by default

## OBD-II (car's stock ECU)

Nothing needs to be set on the car; the dash does the asking. What you do need
to confirm is that the car supports it: only **OBD-II over CAN
(ISO 15765-4, 11-bit identifier, 500 kbps)** can be read, and the data that
shows up depends on which PIDs your car answers.

Read the [OBD-II limitations](mazduino-racedash-pro.md#obd-ii-limitations) before
relying on this mode.

On Racedash Basic, OBD-II can be picked on the M2, M3 and C1, but not on
the M1.

## Speeduino

Speeduino has no CAN, so it connects over **serial**: the dash TX/RX pins to
the Speeduino secondary serial, with a shared ground.

- **Speed:** 115200 baud
- **What must be enabled on the ECU:** **Secondary Serial** turned on
- **Secondary serial protocol:** **`Generic (Fixed List)`**

That protocol choice is the one most often wrong, and the mistake is hard to
spot:

> If **`Generic (ini File)`** is selected, the connection still "works": the
> data length is right and there are no errors, but **all the values are
> wrong** because the byte order is different.

Speeduino firmware version notes:

| Speeduino release | Notes |
| :--- | :--- |
| 202402 and later | Has a protocol option; choose **Generic (Fixed List)** |
| 202310 | Always sends the ini File order, **cannot be used** with this dash |
| 202305 and earlier | Always sends the fixed list, works as is |

---

## ECUs not on the list

If your ECU broadcasts data over CAN but its protocol is not in the list above,
the data can still be shown by mapping the CAN ID, byte position, and scale
yourself:

- **Racedash Basic**: choose the **Custom** protocol, then build the map in
  DashTune. Only in this mode can you choose the CAN speed yourself
  (125 kbps, 250 kbps, 500 kbps, or 1 Mbps)
- **Racedash Pro**: use **Custom Channel** in DashTune. Custom channels here
  ride on the protocol that is active, so the speed still follows that
  protocol

This is also useful for extra channels on ECUs that are already supported, for
example MaxxECU User Channels or spare rusEFI CAN outputs.

If the data you want is not known to the ECU at all, such as light switches,
extra sensors, or wheel speed sensors, it can be put onto the bus with the
[CAN IO Extender](can-io-extender.md).

## If the dash shows no data

| Symptom | Most common cause |
| :--- | :--- |
| No data at all | CAN speed mismatch, CANH/CANL swapped, or the broadcast on the ECU has not been enabled |
| No data at all, speed already correct | Bus termination: a CAN bus needs exactly **two** 120 Ω resistors. Measure with a multimeter (see [Checking CAN termination with a multimeter](#checking-can-termination-with-a-multimeter)); the correct result is about 60 Ω |
| Some channels always blank | That ECU does not send them. Each ECU has a different set of channels |
| Data appears but the values are strange | The ECU type on the dash does not match the actual ECU. On Speeduino, almost always because its secondary serial protocol is `Generic (ini File)` |
| Data appears for a while then disappears | Wiring/ground, or the ECU stopped broadcasting |

Also make sure the **dash ground and the ECU ground are connected**. CAN needs
the same voltage reference at both ends.

### Checking CAN termination with a multimeter

The dash cannot measure termination itself; only a multimeter can. Do this
check when no data comes in even though the CAN speed and the broadcast on the
ECU are already correct.

1. Turn off all power: ignition key OFF. Safer still, disconnect the negative
   battery terminal. Measuring ohms while the bus is powered gives wrong
   readings.
2. Set the multimeter to ohms (Ω), then measure between **CAN H** and **CAN L**
   at one of the connectors, for example at the dash connector.
3. Compare the result:

| Reading | Meaning | What to do |
| :--- | :--- | :--- |
| About **60 Ω** (roughly 55–65 Ω) | Correct: two 120 Ω resistors, one at each end | Termination is not the problem; go on to check wiring, ground, and ECU settings |
| About **120 Ω** | Only one terminator | Enable or fit a terminator at the other end of the bus |
| About **40 Ω** | Three terminators | Turn off the terminator on the device that is not at an end of the bus |
| Very high or no reading | No terminator, or a broken CAN wire | Check the wiring and connections, then fit terminators at both ends |
| Close to **0 Ω** | CAN H and CAN L shorted | Look for a pinched wire or wires touching each other |

The "ends of the bus" are the two devices farthest apart along the CAN cable.
Devices in the middle must not have a terminator. A stock car CAN bus (OBD-II)
already has its own termination; do not add resistors there.
