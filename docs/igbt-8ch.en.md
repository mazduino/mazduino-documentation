# IGBT 8CH

## Overview

![IGBT 8CH module with the IGN, COIL and GND connectors, labels printed on the case lid](img/igbt-8ch/igbt-8ch.jpg)

The IGBT 8CH is an eight-channel **coil driver** (igniter) module for
**dumb coils**: coils without a built-in igniter, which have only two wires
(+12 V and negative). The module takes the ignition signal from the ECU and
switches the coil negative to ground following that signal (coil dump).

This module suits 5 to 8 cylinder engines with a coil per cylinder (COP). For
4 cylinders or fewer, see the [IGBT 4CH](igbt-4ch.md).

Mazduino ECU ignition outputs are meant for **smart coils** (coils with a
built-in igniter). For dumb coils, the ECU output must go through this module
and must not be wired straight to the coil. See the
[Ignition FAQ](faq-pengapian.md) for how to tell them apart.

| | |
| :--- | :--- |
| Channels | 8 |
| Coils | Dumb coils (2 wires), one channel per coil or per wasted spark pair |
| Connectors | 2x Deutsch **DTM 8 pin** (signal and output), 1x Deutsch **DT 2 pin** (ground) |
| Input | Ignition signal from the ECU, one per channel |
| Output | To the coil negative, one per channel |

---

## Connectors

The module has three connectors. Their names are printed on the case lid,
next to each connector:

- **IGN** (DTM8): ignition signal inputs 1–8 from the ECU. It sits in the
  middle of the side with the two mounting ears.
- **COIL** (DTM8): outputs to the negative of coils 1–8. It sits on the
  adjacent side, at the end nearer the IGN side.
- **GND** (DT2): module ground, next to COIL. All coil current returns through
  this connector.

Pin numbers match channel numbers: pin 1 is channel 1, pin 2 is channel 2, and
so on up to pin 8.

![IGBT 8CH connector pinout seen from outside with the case lid up: IGN on the mounting ear side, COIL and GND on the adjacent side, pin 1 marked in red](img/igbt-8ch/igbt-8ch-pinout.png)

Looking into the connector faces from outside, with the case lid up:

- **IGN and COIL (DTM8)**: the top row holds pins 1–4 from left to right and
  the bottom row holds pins 8–5 from left to right, so pin 8 sits right below
  pin 1. The harness plug latches on both short sides of the connector.
- **GND (DT2)**: pin 1 is on the side nearer COIL, pin 2 on the outer side.
  The lock is on top (the lid side).

The pin numbers are also printed on the harness plug, on the side where the
wires go in. Match pin 1 there before inserting the terminals.

### IGN (DTM8)

| Pin | Function |
| :---: | :--- |
| 1 | Ignition signal 1 (from the ECU) |
| 2 | Ignition signal 2 (from the ECU) |
| 3 | Ignition signal 3 (from the ECU) |
| 4 | Ignition signal 4 (from the ECU) |
| 5 | Ignition signal 5 (from the ECU) |
| 6 | Ignition signal 6 (from the ECU) |
| 7 | Ignition signal 7 (from the ECU) |
| 8 | Ignition signal 8 (from the ECU) |

### COIL (DTM8)

| Pin | Function |
| :---: | :--- |
| 1 | Coil 1 output (to coil 1 negative) |
| 2 | Coil 2 output (to coil 2 negative) |
| 3 | Coil 3 output (to coil 3 negative) |
| 4 | Coil 4 output (to coil 4 negative) |
| 5 | Coil 5 output (to coil 5 negative) |
| 6 | Coil 6 output (to coil 6 negative) |
| 7 | Coil 7 output (to coil 7 negative) |
| 8 | Coil 8 output (to coil 8 negative) |

### GND (DT2)

| Pin | Function |
| :---: | :--- |
| 1 | Ground |
| 2 | Ground |

### Harness Connector Part Numbers

| Connector | On the module | Harness plug (mating part) | Harness terminals |
| :--- | :--- | :--- | :--- |
| IGN | DTM04-08PB | DTM06-08SB + WM-8S wedgelock | DTM size 20 sockets (0462-201-20141) |
| COIL | DTM04-08PA | DTM06-08SA + WM-8S wedgelock | DTM size 20 sockets (0462-201-20141) |
| GND | DT04-2P | DT06-2S + W2S wedgelock | DT size 16 sockets (0462-201-16141) |

IGN uses key **B** and COIL uses key **A**, so the IGN and COIL harness plugs
cannot be swapped. Make sure to buy plugs with the right key: DTM06-08**SB**
for IGN and DTM06-08**SA** for COIL.

---

## Wiring

```
IGN                             COIL
ECU ignition 1 ──► pin 1        pin 1 ──► coil 1 negative
ECU ignition 2 ──► pin 2        pin 2 ──► coil 2 negative
      ...                             ...
ECU ignition 8 ──► pin 8        pin 8 ──► coil 8 negative

GND: pin 1 and pin 2 ──► engine ground

+12 V from the ignition relay ──► positive of every coil (not through the module)
```

- **Signals (IGN).** Wire them to the ECU ignition outputs following
  the ignition order in the ECU, not the cylinder order on the block. The
  firing order is set in the ECU.
- **Signal voltage.** One ECU output to one module input: set the ignition
  voltage jumper on the ECU to **5V**. If it does not trigger, check the wiring,
  ground and signal.
- **Outputs (COIL).** Wire them to the coil negative wires. Coil current
  flows through these wires, so use thicker wire than for the signals. See
  [Recommended Wire Sizes](rekomendasi-ukuran-kabel.md).
- **Ground (GND).** Wire **both** pins to the same engine ground point as the
  ECU ground. The current of all eight coils returns through this connector,
  so use thicker wire than for the coil outputs.
- **Coil +12 V** comes straight from the ignition relay to the coil positive.
  This module does not pass +12 V to the coils.
- Leave unused channels unconnected.

---

## Mazduino ECU Settings

In TunerStudio (or Mazduino Tuner):

1. **Ignition > Ignition hardware**, **Ignition Outputs** section:
   - **Ignition Output Mode**: `default`. Do not use `inverted`: with this
     module, inverted mode keeps current flowing through the coils and can
     damage both the coils and the module.
   - **Ignition Cylinder 1–8**: the ECU ignition output pins wired to pins
     1–8 of the module's IGN connector.
2. **Ignition > Dwell**: set the dwell to the coil specification. Dumb coils
   usually need a longer dwell than smart coils. Too much dwell makes the
   coils and the module hot.

!!! warning "Test with the engine off first"
    Before starting the engine, use the ECU coil test to make sure each
    channel fires the right coil. Take the spark plugs out and ground them to
    the block when checking for spark.

---

## Dimensions

![IGBT 8CH case dimension drawing: top view, IGN side and COIL/GND side, in mm, with M6 mounting slots](img/igbt-8ch/igbt-8ch-dimensions.png)

The case mounts with M6 bolts. Leave room in front of all three connectors for
the harness plugs and the bend of the wires.
