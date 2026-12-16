# MLink Extra Input

## Overview

![MLink Extra Input, GPS variant, with its GPS antenna](img/mlink/m-link-gps-kit.jpg)

MLink Extra Input is an add-on module for **Racedash Pro** (M4, M5, M7 and
M7 Pro). It reads sensors, switches and the RPM signal from the vehicle and sends
them to the dash over CAN bus. The GPS and IMU variants also send speed,
position and G forces to the dash.

There are two ways to use it:

- **Extra inputs with any ECU.** The ECU stays the dash's main data source.
  MLink adds indicator lamps (turn signals, high beam, handbrake, headlight,
  park light), extra sensors, and GPS and IMU. The dash's coolant and fuel
  level gauges can also come from the module's CLT and FUEL senders.
- **Data source for vehicles without a CAN bus.** For example a carbureted
  engine or an older ECU without CAN. With the **M-Link** ECU protocol on the
  dash, the module provides RPM, battery voltage, Coolant Temperature (CLT) and
  Fuel Level.

Every module setting is made from **DashTune** through the dash, including the
module's firmware update. No USB cable is needed.

On the dash screen and in DashTune, the module and its protocol are called
**M-Link**.

!!! note "Racedash Pro only"
    MLink Extra Input works with Racedash Pro. Racedash Basic (M1, M2, M3,
    C1) does not support it.

---

## Variants

| Variant | Contents |
| :--- | :--- |
| **Standard** | Inputs only |
| **GPS** | Inputs, plus GPS inside the module and an external GPS antenna (SMA connector on the case) |
| **IMU** | Inputs, plus a motion sensor (IMU) inside the module for G forces |

GPS and IMU are fitted at the factory. Owners do not wire anything inside the
case.

---

## Specifications

- 12 V supply from the ignition switch (IGN), with reverse polarity protection
  and a resettable fuse
- 8 universal inputs (UIN1–UIN8): switch to ground, 12 V switch, or a 0–5 V
  sensor / a voltage up to about 18 V
- 2 inputs for resistive senders to ground: Coolant Temperature (CLT) and Fuel
  Level
- 2 RPM inputs: ECU tach output, and ignition coil negative
- CAN bus to the dash, bitrate follows the bus automatically
- 12 V output for the dash, with a 1.1 A resettable fuse
- Molex Micro-Fit 3.0 connectors: 24-pin (vehicle) and 6-pin (dash)
- GPS variant: 10 Hz updates

!!! warning "No 5 V output for sensors"
    The module has no 5 V sensor supply. Power 0–5 V sensors from elsewhere,
    for example the ECU's 5 V reference.

## Dimensions

![MLink Extra Input case](img/mlink/m-link-case.png)

![MLink Extra Input case drawing: top view and front view, in mm](img/mlink/m-link-case-drawing.png)

Dimensions in mm. The mounting slots take M6 bolts. The red dots mark pin 1 of
each connector.

---

## 24-pin Connector Pinout (Vehicle)

Seen from outside the case, with the 24-pin connector at the bottom edge: pins
1–12 are on the inner row (away from the case edge), left to right. Pins 13–24
are on the outer row (the latch side, at the case edge), with pin 13 right below
pin 1.

Pin 1 is marked with a red dot on the [case drawing](#dimensions).

| Pin | Function |
| :---: | :--- |
| 1 | 12 V supply from the ignition switch (IGN) |
| 2 | UIN1 |
| 3 | UIN2 |
| 4 | UIN3 |
| 5 | UIN4 |
| 6 | UIN5 |
| 7 | CAN H |
| 8 | Not used, leave empty |
| 9 | RPM: tach output from the ECU (square wave) |
| 10 | Not used, leave empty |
| 11 | Leave empty (spacing from the coil input) |
| 12 | RPM: ignition coil negative |
| 13 | Ground |
| 14 | UIN6 |
| 15 | UIN7 |
| 16 | UIN8 |
| 17 | Coolant Temperature sender to ground |
| 18 | Fuel Level sender to ground |
| 19 | CAN L |
| 20 | Not used, leave empty |
| 21 | Ground |
| 22 | CAN terminator: bridge to pin 7 when needed |
| 23 | Not used, leave empty |
| 24 | Leave empty |

## 6-pin Connector Pinout (Dash)

Seen from outside the case: pins 1–3 are on the inner row, starting from the end
nearer the 24-pin connector. Pins 4–6 are on the outer row (the latch side), with
pin 4 next to pin 1.

| Pin | Function |
| :---: | :--- |
| 1 | 12 V to the dash (from the module supply, through a 1.1 A resettable fuse) |
| 2 | CAN H |
| 3 | Do not connect |
| 4 | Ground |
| 5 | CAN L |
| 6 | Ground |

This connector gives the dash power and CAN in one cable. CAN on the 6-pin and
the 24-pin connectors is the same bus.

!!! note "Pin numbers are mirrored on the wire side"
    The pin numbers above are seen from the face of the module's connector. On
    the mating plug, seen from the wire side, the order looks mirrored. Go by
    the latch position.

## Mating Connectors

Use **Molex Micro-Fit 3.0** dual-row cable housings, 24-pin and 6-pin, with
Micro-Fit crimp terminals for 20–24 AWG wire.

---

## Installation

1. **Power.** Connect pin 1 to a 12 V feed that is live with the ignition ON,
   and pins 13 and 21 to chassis ground.
2. **CAN.** Connect CAN H and CAN L to the dash's CAN bus, the same bus as the
   ECU when the ECU uses CAN. When the dash is powered from the module, the
   6-pin connector is all it needs.
3. **Terminator.** A CAN bus needs exactly two 120 Ω terminators, one at each
   end. When the module sits at an end of the bus, bridge pin 7 to pin 22 in the
   harness to switch on the module's terminator. When it sits in the middle of
   the bus, leave pin 22 empty.
4. **Inputs.** Wire switches, sensors and the RPM signal as described below.
5. **Set up in DashTune.** Open DashTune, connect to the dash, then open the
   **M-Link** card. See [Settings in DashTune](#settings-in-dashtune).

!!! warning "Never put 12 V on the terminator pin"
    Pin 22 may only be bridged to pin 7. 12 V on this pin damages the module's
    terminator.

!!! tip "The module stays silent until there is traffic on the bus"
    The module finds the CAN speed from other nodes' frames. With the M-Link ECU
    protocol, the dash always sends the module a "keep alive". With any other
    protocol, the module follows the ECU's frames, so it is silent while the ECU
    is off.

### GPS antenna

Place the GPS antenna where it sees open sky, for example on top of the
dashboard near the windscreen. A metal roof, metallic window film and the
bonnet block the signal. The first fix takes about a minute in the open.

### IMU variant

Mount the module firmly to the body, not on foam or rubber, so the G forces it
reads are the car's movement and not the module shaking.

---

## Inputs

### Universal inputs (UIN1–UIN8)

Choose each UIN's function in DashTune (it calls them Input 1–8):

| Function | For | Wiring |
| :--- | :--- | :--- |
| **Switch, on at ground** | Switches that connect to ground: handbrake, oil pressure switch, buttons | One wire from the switch to the UIN. No extra resistor needed |
| **Switch, on at 12 V** | OEM lamps and indicators: turn signals, high beam, headlight | Wire from the lamp or indicator to the UIN |
| **Sensor** | A 0–5 V sensor, or a voltage up to about 18 V | Sensor signal to the UIN. Set the curve and unit in DashTune |

Sensor inputs show on the dash through a **Custom Channel**. The dash has 12
Custom Channels.

!!! tip "Reading a sensor that is also wired to the ECU"
    A UIN set as a sensor can share an ECU sensor's signal wire. Readings below
    about 2.7 V can come out slightly high, so calibrate the curve in DashTune
    against the value the ECU shows.

### Indicator lamps from UIN1–UIN6

Switches on UIN1–UIN6 light the dash's indicator lamps on **every ECU
protocol**, with no setup on the dash:

| Input | Dash lamp |
| :--- | :--- |
| UIN1 | Left turn |
| UIN2 | Right turn |
| UIN3 | High beam |
| UIN4 | Handbrake |
| UIN5 | Headlight |
| UIN6 | Park light |

A UIN used as a sensor or as a dash button does not light its lamp.

### UIN as dash buttons

A switch on a UIN can also work as a dash button. Each UIN has a **press
action** and a **hold action**: next or previous dashboard, menu, back to the
dashboard, or brightness. Set it up in DashTune.

### Coolant Temperature and Fuel Level (CLT, FUEL)

These inputs are for **resistive senders to ground** wired only to the module.
Set the resistance (Ω) to temperature or percent curve in DashTune.

- **M-Link ECU protocol:** the values feed the dash's built-in Coolant
  Temperature and Fuel Level gauges directly.
- **Any other ECU protocol:** from DashTune 1.2.33, each sender can replace the
  ECU's value on the dash gauge. See [Dash gauges from CLT and FUEL](#dash-gauges-from-clt-and-fuel).

!!! danger "Never share a sender with the ECU or the original gauge"
    Do not connect CLT or FUEL to a sender that is also wired to the ECU or the
    car's original gauge: both readings go wrong. To read a sensor that is
    already in use, use a UIN set as a sensor.

### RPM

- **Pin 9:** tach output from the ECU, square wave.
- **Pin 12:** ignition coil negative, for engines without a tach output.
  Keep pin 11 next to it empty.

With both wired, the dash uses the ECU tach while it has pulses, then the coil.
Set the **pulses per revolution** for each input in DashTune:

| Engine | Pulses per revolution |
| :--- | :---: |
| 4-cylinder, wasted spark (double coil) | 2 |
| 4-cylinder COP, one coil tapped | 0.5 |

The range is 0.1 to 24, with one decimal.

### Battery voltage

The module measures its own supply voltage. On the M-Link ECU protocol, it shows
as the dash's battery voltage.

---

## ECU Protocol on the Dash

| Vehicle | Protocol on the dash | What MLink adds |
| :--- | :--- | :--- |
| ECU with CAN (rusEFI, Haltech, MaxxECU, ECUMASTER and others) | Keep the ECU's protocol | Indicator lamps from UIN1–UIN6, UIN sensors as Custom Channels, GPS, IMU, and when chosen, the Coolant Temperature and Fuel Level gauges from the CLT and FUEL senders |
| No CAN bus | **M-Link** | All of the above, plus RPM, battery voltage, CLT and Fuel Level |

To choose the M-Link protocol: on the dash open **Setting → CAN → ECU protocol →
M-Link**, or in DashTune **General Setting → ECU → M-Link**.

!!! note "OBD-II"
    M-Link setup from DashTune is not available while the ECU protocol is
    OBD-II.

---

## Settings in DashTune

Open the **M-Link** card on the DashTune home screen. The card appears when the
dash supports MLink.

![The M-Link card on the DashTune home screen](img/mlink/dashtune-en-home-card.png){ width="260" }
![Module status in DashTune](img/mlink/dashtune-en-module.png){ width="260" }

- **Module:** node, firmware version, input status, and GPS and IMU status.
- **Settings:**
    - **Coil tach pulses per revolution** and **ECU tach pulses per
      revolution**.
    - **Send GPS and IMU:** turn it on for only one MLink in the car.
    - **Change node:** each MLink and CAN IO Extender on the bus needs a node
      of its own. Custom Channels made for the old node stop updating.
    - Press **Save** after changing a value.

![MLink settings in DashTune](img/mlink/dashtune-en-settings.png){ width="260" }

- **Inputs:** the function of Input 1–8, which are UIN1–UIN8. Choose
  **Switch** (on at 12 V or on at ground) or **Sensor** (with a name, unit and
  decimals).

![MLink input list in DashTune](img/mlink/dashtune-en-inputs.png){ width="260" }
![Choosing an input's function](img/mlink/dashtune-en-input-used-for.png){ width="260" }

- **Input curves:** turn an input voltage or a sender resistance into your own
  value, 2 to 8 points.
- **Firmware update** and **Restart M-Link**.

![CLT curve in ohms in DashTune](img/mlink/dashtune-en-curve-clt.png){ width="260" }

#### Filling a curve from the live reading

With a Racedash Pro on firmware **2026-12-16** or newer, the curve editor shows
the live reading from the module on the **Reading now** line: ohms for the CLT
and FUEL senders, mV for the UIN inputs. The reading only shows when the M-Link
module is detected on the CAN bus.

- **Sender open: nothing on the pin** means no sender is connected to that pin,
  or the wire is broken.
- **No reading from the module yet** means the dash hasn't received data from
  the module. Check the module's power supply and CAN wiring.

Each curve row has a **Use the reading now** arrow button. It copies the current
reading into that row's x value, then you type the y value (temperature, %,
and so on). The easiest way to fill a curve:

1. Put the sender at a known point, for example an empty tank, a full tank,
   or a set temperature checked with a thermometer.
2. Tap the **Use the reading now** arrow on one row.
3. Type the y value for that level, for example 50 %.
4. Repeat for the next level, then save.

No live reading yet? Update the dash to the latest firmware first.

The M-Link screen also opens from **Custom Channels → Module presets → M-Link**
(DashTune 1.2.34).

### Dash gauges from CLT and FUEL

With any ECU protocol other than M-Link, the M-Link screen in DashTune 1.2.33 or
newer has a **Dash gauges** card with two switches:

- **Coolant temp from CLT**
- **Fuel level from FUEL**

A switch that is on makes the dash use that sender instead of the ECU's value.
DashTune sets up one Custom Channel for it by itself, so there is no CAN ID to
type.

1. First set the sender's curve under **Input curves**, with at least 2 points.
   The CLT curve must give °C, the FUEL curve 0–100 %. Until it has one, the row
   says "Set the CLT curve first" (or FUEL); tap it to open the curve.
2. Turn the switch on.

- Clearing a sender's curve turns its switch off, and that gauge goes back to
  the ECU.
- **Fuel level from FUEL** can also be picked in **General Setting → Fuel level
  source → M-Link FUEL sender**. This also needs the FUEL curve.
- When every Custom Channel is in use, DashTune says so. Remove one in Custom
  Channels first.
- On the M-Link protocol this card is hidden, because the senders already feed
  both gauges.

The wiring rule stays the same: CLT and FUEL are only for senders wired to the
module alone (see [Coolant Temperature and Fuel Level](#coolant-temperature-and-fuel-level-clt-fuel)).

### GPS and IMU on the dash

With the GPS variant, **Setting → GPS** on the dash shows the source **M-Link
GPS**, fix status, satellite count, speed and position. The dash uses GPS speed
while it has a fix. With the IMU variant, the dash's G meter uses the module's
G forces.

### GPS speed to a rusEFI ECU

From module firmware **0.6**, the GPS variant can send its GPS speed to a rusEFI
ECU as CAN VSS, for example for a car without a speed sensor.

1. Update the module firmware to 0.6 or newer (see
   [Module Firmware Update](#module-firmware-update)).
2. On the dash open **Setting → GPS**, then turn on **M-Link speed to ECU**.
3. In TunerStudio, **CAN-bus** menu: turn on CAN read and **Enable CAN VSS**,
   set **CAN VSS type** to **BMW E8x/E9x**, with scaling 1.0.

- Speed goes out only while the GPS has a fix. Without a fix, the ECU reads no
  speed.
- While the car stands still, the speed stays at 0.
- Off by default, and off by itself on the OBD-II ECU protocol. The module also
  stops sending when the bus carries an OBD-II device or another speed source.

!!! note "Mazduino ECUs"
    A Mazduino ECU on current firmware can choose **CAN VSS type = M-Link GPS**
    directly (see [M-Link GPS as the Speed Source](tunerstudio-canbus.md#m-link-gps-as-the-speed-source)),
    without turning this on.

---

## Module Firmware Update

1. Engine off, ignition on, and the phone near the dash.
2. In DashTune open **M-Link → Firmware update**. DashTune downloads the newest
   firmware and sends it through the dash.
3. Keep the screen open until it is done. The dash keeps running; the MLink
   inputs stop for about half a minute.

![MLink firmware update in DashTune](img/mlink/dashtune-en-update.png){ width="260" }

If the new firmware does not start, the module goes back to its old firmware by
itself. A module on firmware older than 0.4 needs a one-time USB update: contact
Mazduino support.

!!! note
    A module on firmware older than 0.5 reports its version only while **Send
    GPS and IMU** is on. From 0.5 on, the version always shows.

---

## Troubleshooting

| Symptom | Check |
| :--- | :--- |
| DashTune: "No M-Link found" | 12 V on pin 1 and ground; CAN H/L not swapped; traffic on the bus (ECU on, or the dash on the M-Link protocol) |
| Data unstable or dropping out | The bus must have exactly two terminators |
| An indicator lamp flickers on an input used for a sensor | Make sure that UIN's function in DashTune is **Sensor**, not a switch |
| RPM doubled or halved | Pulses per revolution in DashTune |
| GPS has no fix | Antenna placement; see [GPS antenna](#gps-antenna) |
| Two MLinks on one bus | Give them different nodes, and turn on **Send GPS and IMU** on one module only |
