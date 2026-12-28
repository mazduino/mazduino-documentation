# IGBT 4CH

## Overview

![IGBT 4CH module with the DTM12 connector and two mounting ears](img/igbt-4ch/igbt-4ch.jpg)

The IGBT 4CH is a four-channel **coil driver** (igniter) module for
**dumb coils**: coils without a built-in igniter, which have only two wires
(+12 V and negative). The module takes the ignition signal from the ECU and
switches the coil negative to ground following that signal (coil dump).

This module covers engines up to 4 cylinders. For 5 to 8 cylinder engines with
a coil per cylinder (COP), see the [IGBT 8CH](igbt-8ch.md).

Mazduino ECU ignition outputs are meant for **smart coils** (coils with a
built-in igniter). For dumb coils, the ECU output must go through this module
and must not be wired straight to the coil. See the
[Ignition FAQ](faq-pengapian.md) for how to tell them apart.

| | |
| :--- | :--- |
| Channels | 4 |
| Coils | Dumb coils (2 wires), one channel per coil or per wasted spark pair |
| Connector | Deutsch **DTM 12 pin** |
| Input | Ignition signal from the ECU, one per channel |
| Output | To the coil negative, one per channel |

---

## DTM12 Connector

All wires go through one **Deutsch DTM 12 pin** connector. The signals for
coils 1 to 4 are on pins 1–4, and the outputs to coils 1 to 4 are on pins 12,
11, 10 and 9.

| Pin | Function | Pin | Function |
| :---: | :--- | :---: | :--- |
| 1 | Coil 1 signal (from the ECU) | 12 | Coil 1 output (to coil 1 negative) |
| 2 | Coil 2 signal (from the ECU) | 11 | Coil 2 output (to coil 2 negative) |
| 3 | Coil 3 signal (from the ECU) | 10 | Coil 3 output (to coil 3 negative) |
| 4 | Coil 4 signal (from the ECU) | 9 | Coil 4 output (to coil 4 negative) |
| 5 | Not used | 8 | Not used |
| 6 | Ground | 7 | Ground |

| | Deutsch part number |
| :--- | :--- |
| Connector on the module | DTM04-12PA |
| Mating wire connector | DTM06-12SA, with WM-12S wedgelock and DTM socket terminals |

Looking from outside into the connector face, with the case upright (base
plate at the bottom), **pin 1 is top left**. The top row holds pins 1–6 from
left to right and the bottom row holds pins 12–7 from left to right, so pin 12
sits right under pin 1. Each channel's input and output are in one column. The
wire connector latches on both short sides of the connector (left and right).

<table class="pin-grid">
<tr><th>Top</th><td align="center"><b>1</b><br>IN1</td><td align="center"><b>2</b><br>IN2</td><td align="center"><b>3</b><br>IN3</td><td align="center"><b>4</b><br>IN4</td><td align="center"><b>5</b><br>—</td><td align="center"><b>6</b><br>GND</td></tr>
<tr><th>Bottom</th><td align="center"><b>12</b><br>OUT1</td><td align="center"><b>11</b><br>OUT2</td><td align="center"><b>10</b><br>OUT3</td><td align="center"><b>9</b><br>OUT4</td><td align="center"><b>8</b><br>—</td><td align="center"><b>7</b><br>GND</td></tr>
</table>

The pin numbers are also printed on the connector face, next to the terminal
holes.

---

## Wiring

```
ECU ignition 1 ──► IN1      OUT1 ──► coil 1 negative
ECU ignition 2 ──► IN2      OUT2 ──► coil 2 negative
ECU ignition 3 ──► IN3      OUT3 ──► coil 3 negative
ECU ignition 4 ──► IN4      OUT4 ──► coil 4 negative
Engine ground  ──► both GND pins

+12 V from the ignition relay ──► positive of every coil (not through the module)
```

- **Signals (IN1–IN4).** Connect to the ECU ignition outputs in the ECU's
  ignition order, not the cylinder order on the engine block. The firing order
  is set in the ECU.
- **Signal voltage.** One ECU output to one module input: set the ignition
  voltage jumper on the ECU to **5V**. If a coil does not fire, check the wiring,
  ground and signal.
- **Outputs (OUT1–OUT4).** Connect to the coil negative wires. The coil current
  flows through these wires, so use wire larger than the signal wires. See
  [Recommended Wire Sizes](rekomendasi-ukuran-kabel.md).
- **Ground (GND).** Connect **both** pins to the same engine ground
  point as the ECU ground, with wire as large as the output wires. All coil
  current returns to ground through these two pins.
- **Coil +12 V** comes straight from the ignition relay to the coil positive.
  This module does not carry +12 V to the coils.
- For a **wasted spark** engine with two coils, use only two channels. Leave
  the unused channels unconnected.
- **4 dumb coils with a Mazduino LITE**: follow the
  [steps below](#4-dumb-coil-dengan-lite).

<a id="4-dumb-coil-dengan-lite"></a>

### 4 dumb coils with a LITE

Use the **COP only** variant of the LITE.

1. Switch the ECU off.
2. Fit the **JP10** and **JP3** jumpers (v0.1: join them).
3. Set the **Coil Voltage** jumper to **12V**. You may try **5V** first; if a
   coil does not fire, switch the ECU off, then change it to 12V.
4. Wire **Ignition 1** to **IN1** and **IN4** (cylinders 1 & 4), and
   **Ignition 2** to **IN2** and **IN3** (cylinders 2 & 3), for firing order
   1-3-4-2.
5. In TunerStudio set **Ignition Mode** to `Wasted Spark`, then set the dwell
   from the coil's data.

!!! warning "12V damages a 5V smart coil"
    Use 12V only when no 5V smart coil is connected to an ECU ignition output.

!!! warning "LITE IGBT variant"
    Do not fit JP10 and JP3 on a LITE that has its internal IGBTs, and do not wire
    its coil outputs to this module. If your LITE is the IGBT variant, ask us
    first.

---

## Mazduino ECU Settings

In TunerStudio (or Mazduino Tuner):

1. **Ignition > Ignition hardware**, **Ignition Outputs** section:
   - **Ignition Output Mode**: `default`. Do not use an `inverted` mode: with
     this module an inverted mode keeps current flowing through the coil and
     can damage both the coil and the module.
   - **Ignition Cylinder 1–4**: the ECU ignition output pins wired to module
     inputs IN1–IN4.
2. **Ignition > Dwell**: set the dwell to the coil's data. Too long a dwell makes
   the coil and the module hot.

!!! warning "Test with the engine off first"
    Before starting the engine, use the ECU's coil test to check that each
    channel fires the right coil. Take the spark plug out of the engine and
    ground it to the block when checking for spark.

---

## Dimensions

![IGBT 4CH case dimension drawing: top, side and connector end views, in mm](img/igbt-4ch/igbt-4ch-dimensions.png)

Leave room in front of the connector for the wire connector and the bend of
its wires.
