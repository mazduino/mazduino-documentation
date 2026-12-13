# WBO CAN Controller

## Overview

![Mazduino WBO CAN Controller](img/wbo/wbo-can-controller.png)

The WBO CAN Controller is a single-channel wideband controller. It reads a
Bosch wideband sensor, calculates the lambda/AFR value, then sends it onto the
CAN bus, so the ECU reads it without needing a dedicated analog input.

The module uses the **rusEFI wideband protocol**, so it can only be paired with
**rusEFI-based ECUs**, including the entire Mazduino line.

It has two uses:

- **Saving ECU pins.** A wideband sensor needs six wires and its own heater
  control circuit. With this module, the ECU only needs to be connected to the
  CAN bus, which may already be installed.
- **Adding a second sensor.** For engines with two banks, two modules can be
  installed on the same bus.

Supported sensors: Bosch **LSU 4.9**, **LSU ADV** and **LSU 4.2**.

The module uses one **Molex 2x6 (12 pin)** connector that carries power, CAN, and
all six sensor wires.

---

## Connector Pinout

Molex 2x6 connector, viewed from the wire side:

| Row | Pin 1 | Pin 2 | Pin 3 | Pin 4 | Pin 5 | Pin 6 |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| **Row 1 (top)** | Heater+ | CANH | LSU_Un | LSU_Rtrim | LSU_Vm | *empty* |
| **Row 2 (bottom)** | +12V | CANL | *empty* | Heater- | LSU_Ip | GND |

In short, by function:

| Function | Pin |
| :---- | :---- |
| Power | +12V (Row 2, Pin 1) and GND (Row 2, Pin 6) |
| CAN | CANH (Row 1, Pin 2) and CANL (Row 2, Pin 2) |
| Sensor heater | Heater+ (Row 1, Pin 1) and Heater- (Row 2, Pin 4) |
| Sensor signal | LSU_Un, LSU_Rtrim, LSU_Vm, LSU_Ip |

> **Watch Heater+ and +12V.** Both are Pin 1, only on different rows. Swapping
> them connects the sensor heater straight to 12V without the module's control,
> and the sensor will be destroyed by overheating. Make sure the connector rows
> are right before turning on power.

---

## LSU 4.9 Sensor Wiring

![LSU 4.9 connector](img/wbo/lsu49-connector.png)

The wire colors below are the standard Bosch LSU 4.9 colors, so they apply to
the original sensor as well as replacement connectors.

This table connects two different connectors, so pay attention to the columns:
**Sensor Pin** is the pin number on the sensor's LSU 4.9 connector, while
**Position on Module Connector** is where it goes on the WBO CAN Controller's
Molex 2x6 connector.

| Sensor Pin (LSU) | Wire Color | Signal | Position on Module Connector |
| :---- | :---- | :---- | :---- |
| 1 | Red | LSU_Ip | Row 2, Pin 5 |
| 2 | Yellow | LSU_Vm | Row 1, Pin 5 |
| 3 | White | Heater- | Row 2, Pin 4 |
| 4 | Gray | Heater+ | Row 1, Pin 1 |
| 5 | Green | LSU_Rtrim | Row 1, Pin 4 |
| 6 | Black | LSU_Un | Row 1, Pin 3 |

The pin numbers on the two sides do not line up with each other: sensor Pin 1
does not go to module Pin 1. Follow the **wire colors**, do not match pin
numbers.

---

## Power and CAN Wiring

**Power.** Take +12V from a circuit that **switches off when the ignition key
is off**, not directly from the battery. The sensor heater draws a fair amount
of current and will drain the battery if the module stays on while the engine
is off.

**Ground.** Connect GND to the same ground point as the ECU. A ground
difference between the module and the ECU shifts the reading and can disturb
CAN communication.

**CAN.** CANH and CANL must be a **twisted pair**, and the bus needs a
**120 Ω** termination resistor **at both ends**, not at every device. If this
module is at an end of the bus, one of the terminations is here; if it is in
the middle, it needs no termination at all.

The most common mistake: fitting termination at every device. Three 120 Ω
resistors in parallel make the bus impedance too low and communication stops
completely.

---

## Connecting to the ECU and Dash

The data flows in stages, in one direction:

```
LSU 4.9 sensor  →  WBO CAN Controller  →  CAN bus  →  Mazduino ECU  →  Dash
```

**The dash does not read this module directly.** What the dash shows is the AFR
value already processed by the ECU, sent through the ECU protocol like other
engine data. So nothing needs to be configured on the dash side: once the ECU
reads lambda correctly, the number shows up as well.

### ECU settings

**This module's CAN bus bitrate is 500 kbps**, and the bus on the ECU side must
be set the same. A different bitrate does not give "partial data"; nothing at
all is read.

Then in the lambda sensor configuration section:

- **Wideband mode**: choose the rusEFI internal wideband mode, not *Analog* and
  not *AEM X-Series*
- **Sensor index**: `0` for the first module, `1` for the second module

Two modules on one bus must use different indexes. If the index is the same,
they overwrite each other and the reading is garbage.

### Wideband Tools in TunerStudio

The **Sensors → rusEFI Wideband Tools** menu checks the module, reads its
firmware version, and sets the index and sensor type.

- **Target device HW ID**: choose **Idx 4**. This module answers on HW ID 4.
  With the default *Idx 0*, the *Ping/Get FW version*, *Set Index* and
  *Set sensor type* buttons do not reach the module.
- **Ping/Get FW version**: when communication works, the module's firmware
  version and date appear below it.
- With two modules, connect them **one at a time** while setting the index,
  because both answer on the same HW ID.
- **All (broadcast)** sends the command to every module on the bus. Use it only
  to update a module with old firmware or one whose update was interrupted, with
  **only one module** connected. See
  [Update through the ECU](#update-through-the-ecu-can-bus).
- **Update WBO firmware (built-in image)** updates the module over the CAN bus,
  from Mazduino firmware Nightly 2026-12-10 on. In older Mazduino firmware this
  button is hidden or flashes the stock WBO firmware, which does not fit this
  module: do not use it there.

### Setting the Sensor Type from a Non-Mazduino rusEFI ECU

The module leaves the factory set to the **LSU 4.9** sensor type. On rusEFI
ECUs other than Mazduino, Wideband Tools in TunerStudio does not show the
*Set sensor type* button, so the type cannot be changed there. If the fitted
sensor is an **LSU ADV** or **LSU 4.2**, change the type with the Lua script
below. Run it once: the sensor type is stored in the module.

Sign of a wrong sensor type: AFR jumps from very rich to very lean while the
engine runs steadily, and its valid status keeps dropping out.

1. Download the script **[wbo_set_sensor_type.lua](myfiles/wbo/wbo_set_sensor_type.lua)**.
2. Open the script in a text editor and check three lines at the top:
    - `B`: the CAN bus the module is on (`1` = CAN1, `2` = CAN2).
    - `T`: `2` for LSU ADV (the script default), `1` for LSU 4.2.
    - `D`: the module's data frame ID, `0x190` for a module at index 0 (the
      script default), `0x192` for index 1.
3. Engine off, ignition on. Close TunerStudio, then connect the ECU to the
   **rusEFI console**.
4. Open the **Lua Scripting** tab. Clear the editor, paste the whole script into
   it, then press **Write to ECU**. Do not press *Burn to ECU*.
5. Wait about 5 seconds. Lines starting with `WBO:` appear in the console's
   message panel:

    | Message | Meaning |
    | :---- | :---- |
    | `WBO: done, turn the ignition off and on again` | **Success** |
    | `WBO: no answer, check wiring and B` | The module does not answer: check the CAN wiring and `B` |
    | `WBO: engine running, stop it` | Engine running: stop the engine, keep the ignition on |
    | `WBO: more than one wideband, nothing changed` | More than one module on the bus: disconnect the others first |
    | `WBO: wideband firmware too old, update it first` | Module firmware too old: update the module firmware first |
    | `WBO: no data frame, check D` | The module's data is not received: set `D` to match the module's index |
    | `WBO: type is not LSU 4.9 already, nothing changed` | The module's sensor type is no longer LSU 4.9: nothing changed |
    | `WBO: no confirmation, nothing changed` | The module did not confirm: nothing changed |

6. After `WBO: done`, **turn the ignition off and on again**. The module uses
   the new sensor settings, and the script is gone because it was never burned.
   Any Lua script the ECU had before comes back as it was.

The same progress is also shown as a number in **Lua: Gauge 1** (6 = done), for
anyone who prefers to watch it in TunerStudio.

### AFR Swings Around Lambda 1 (Non-Bosch LSU 4.9 Sensor)

**Symptom:** the engine runs steadily near stoichiometric, but AFR keeps jumping
around 13–15, and the pump duty in Wideband Tools keeps swinging up and down.

**Cause:** OEM LSU 4.9 sensors not made by Bosch need about half the default
pump control gain. Genuine Bosch LSU 4.9 and LSU 4.2 sensors are fine at the
default gain and do not need any of this.

Pick **one** way only:

| ECU | How |
| :---- | :---- |
| Mazduino ECU | **Sensors → rusEFI Wideband Tools → Pump gain reduction (all WBO)** = `50`, then Burn. Needs Mazduino firmware Nightly 2026-12-13 or newer |
| Other rusEFI ECU (for example MRE) | The Lua script [below](#pump-gain-lua-script) with `G=50` |
| Any ECU | Flash the gain50 module firmware, `wideband_f0_module_v2_gain50_with_bl.bin`, with an [ST-Link](#update-with-an-st-link) |

- **Do not combine them.** The gain50 firmware plus a reduction of 50 or the
  Lua script gives 25% gain, and the pump can no longer read free air. The
  lowest gain is 40%.
- The ECU setting and the Lua script need module firmware from 2025-07 or newer.
  Every module firmware release on this page qualifies.
- The gain from the ECU is not stored in the module: the ECU keeps sending it
  while the setting is on. Setting it back to `0` returns to normal gain right
  away.
- **Update WBO firmware (built-in image)** on a Mazduino ECU installs the normal
  module firmware. A module that ran the gain50 firmware goes back to normal
  gain, so on a Mazduino ECU the ECU setting is the better choice.

#### Pump Gain Lua Script

For rusEFI ECUs other than Mazduino.

1. Download the script **[wbo_pump_gain.lua](myfiles/wbo/wbo_pump_gain.lua)**.
2. `G` on the top line is the pump gain in percent: `50` (the script default)
   for non-Bosch sensors, `100` is the same as no script, do not go under `40`.
   The CAN bus follows the ECU's *Wideband CAN bus* setting.
3. The ECU runs **one** Lua script only. If the ECU already has a script, merge
   this one into it: there can be only one `setTickRate` and one
   `function onTick`, and the frame goes out about once a second.
4. Paste the script into the Lua editor in TunerStudio or the **Lua Scripting**
   tab of the rusEFI console, then **Burn**. Unlike the sensor type script, this
   one must stay stored, because the gain is sent all the time.
5. The console shows `WBO: pump gain 50% on CAN1` (or CAN2) when the script
   starts.

---

## Updating the Module Firmware

Latest firmware: **[f0-module-v2-2026-12-13](https://github.com/mazduino/wideband/releases/tag/f0-module-v2-2026-12-13)**

| File | Use |
| :---- | :---- |
| `wideband_f0_module_v2_with_bl.bin` | **The file to use.** Bootloader and firmware together |
| `wideband_f0_module_v2_app.bin` | Firmware only, without bootloader. Not used for a normal update |
| `wideband_f0_module_v2_gain50_with_bl.bin` | 50% pump gain variant for non-Bosch LSU 4.9 sensors, see [AFR swings](#afr-swings-around-lambda-1-non-bosch-lsu-49-sensor) |
| `wideband_f0_module_v2_gain50_app.bin` | gain50 variant without bootloader. Not used for a normal update |
| `SHA256SUMS.txt` | Checksums to check the downloaded files |

Changes compared with the previous module firmware:

- The ECU no longer shows *Preheat* for a healthy module
- The *Ping/Get FW version* button in TunerStudio shows the module's firmware
  version and date
- No more timeouts or module lockups
- After an error the module restarts by itself and recovers, instead of hanging
- Supports Bosch LSU 4.9, LSU 4.9 FAE, LSU 4.2 and LSU ADV sensors
- A gain50 variant for non-Bosch LSU 4.9 sensors

There are two ways to update:

- **Through the ECU, over the CAN bus.** No extra tools. The ECU installs the
  module firmware built into the ECU firmware.
- **With an ST-Link.** Installs the file from the release page above, and also
  repairs a module the ECU cannot reach.

### Update through the ECU (CAN bus)

This needs Mazduino ECU firmware Nightly 2026-12-10 or newer. Nightly 2026-12-10
to 2026-12-12 carry module firmware f0-module-v2-2026-12-08, Nightly 2026-12-13
and newer carry the normal (not gain50) f0-module-v2-2026-12-13.

On rusEFI ECUs other than Mazduino, do **not** use that ECU's own wideband
firmware update on this module. It installs the stock module firmware, which
does not match this module's hardware. Use an [ST-Link](#update-with-an-st-link).

1. Connect the module to the CAN bus and 12V as usual. Engine off, ignition on.
2. Open **Sensors → rusEFI Wideband Tools**.
3. Choose the **Target device HW ID**:
    - **Idx 4** for a module that already runs f0-module-v2-2026-12-08 or newer
      (*Ping/Get FW version* shows a version and date).
    - **All (broadcast)** for a module with older firmware (*Ping* with Idx 4
      gets no answer), or a module whose last update was interrupted. With
      *All*, **only one module** may be on the bus: disconnect the second module
      first.
4. Press **Update WBO firmware (built-in image)**. The update takes about
   4 seconds and the status shows **Done**. Do not switch the ignition off
   while it runs.
5. Continue with [After the update](#after-the-update).

If the status shows **Failed** with Idx 4, nothing on the module has been
erased: repeat the update with **All (broadcast)**. If an update is cut off, the
module waits in its bootloader and answers only to
**All (broadcast)**, so update it again with that choice.

### Update with an ST-Link

#### What you need

- An **ST-Link** (ST-Link V2 or newer) and four jumper wires
- **STM32CubeProgrammer** from ST's website, or its command-line version
  (`STM32_Programmer_CLI`)

#### Update steps

1. Download `wideband_f0_module_v2_with_bl.bin` from the release page above.
   To make sure the file is not damaged, compare its checksum with
   `SHA256SUMS.txt`:
    - macOS/Linux: `shasum -a 256 wideband_f0_module_v2_with_bl.bin`
    - Windows: `certutil -hashfile wideband_f0_module_v2_with_bl.bin SHA256`
2. Connect the ST-Link to the SWD header on the module, following the labels
   printed on the board: **GND**, **3.3V**, **SWDIO** and **SWCLK**.
    - The dongle-type ST-Link V2 powers the module through its 3.3V pin, so the
      module does not need 12V.
    - An ST-Link whose 3.3V pin only senses voltage (for example the original
      ST-Link on Nucleo/Discovery boards) does not power it, so power the module
      from 12V as usual.
3. Open STM32CubeProgrammer, choose **ST-LINK**, port **SWD**, mode
   **Under reset**, then **Connect**.
4. Open the **Erasing & Programming** tab, choose
   `wideband_f0_module_v2_with_bl.bin`, set **Start address** to `0x08000000`,
   tick **Verify programming** and **Run after programming**, then
   **Start Programming**.

From the command line, steps 3 and 4 are one command:

```
STM32_Programmer_CLI -c port=SWD mode=UR -w wideband_f0_module_v2_with_bl.bin 0x08000000 -v -rst
```

### After the update

1. If you used the ST-Link, disconnect it and connect the module to the CAN
   bus and 12V as usual.
2. In **Sensors → rusEFI Wideband Tools**, choose **Idx 4** and press
   *Ping/Get FW version*. The module's firmware version and date must appear.
3. Choose the **Sensor type** that matches the fitted sensor (*Bosch LSU4.9*
   for the supplied sensor), then press *Set sensor type*.
4. **Power the module off and on again.** The sensor type applies at once, but
   its heater settings change only after the module restarts.

If the green LED on the module **blinks very slowly**, the ECU has not allowed
the heater yet, for example because the engine is not running. This is normal:
the heater starts once the engine runs.

---

## Wideband Sensor Important Notes

The LSU 4.9 sensor is a consumable part, and most failures come from the
installation, not from age.

**Mounting position.** Mount the sensor **at least 10° above horizontal**,
with the sensor tip pointing slightly upward. If it is mounted flat or facing
down, condensation water from the exhaust collects at the sensor tip. When the
heater turns on, that water boils instantly and cracks the ceramic inside.

**Do not power the module without the sensor installed in the exhaust.** A
heater running in open air makes the sensor overheat because there is no gas
flow to cool it.

**Leaded fuel destroys the sensor.** Lead coats the sensor element
permanently. For race engines running avgas or leaded gasoline, this sensor is
not suitable for permanent use.

**Avoid silicone.** Vapor from RTV sealant, some cleaning fluids, and certain
sprays can poison the sensor. If you use sealant in the exhaust or intake
system, make sure it is a *sensor-safe* type.

**Readings are only valid once the sensor is hot.** For the first few seconds
after the module turns on, the number cannot be trusted yet. This is normal and
not a sign of damage.

---

## Troubleshooting

**No data on the CAN bus**

- Check that CANH and CANL are not swapped
- Make sure 120 Ω termination is at **both ends** of the bus, not at every device
- Make sure the CAN bus on the ECU is set to **500 kbps**
- Make sure the ECU uses the rusEFI wideband mode, and its sensor index matches
- Measure the voltage at the +12V and GND pins directly at the module connector

**AFR is read but the numbers make no sense**

- Check that all six sensor wires are in the right positions
- Check that the module and ECU grounds are at the same point
- Check for exhaust leaks before the sensor position; outside air getting in
  makes the reading look much leaner than it really is

**AFR jumps between very rich and very lean**

- The module's sensor type does not match the fitted sensor, for example an
  LSU ADV sensor with the module still on LSU 4.9. Set the sensor type in
  Wideband Tools, or with the
  [Lua script](#setting-the-sensor-type-from-a-non-mazduino-rusefi-ecu) on a
  non-Mazduino rusEFI ECU.

**AFR swings around 13–15 while the engine runs steadily near stoichiometric**

- Non-Bosch LSU 4.9 sensors need a lower pump gain. See
  [AFR swings around lambda 1](#afr-swings-around-lambda-1-non-bosch-lsu-49-sensor).

**AFR always shows very lean**

- An exhaust leak between the engine and the sensor is the most common cause
- On an engine that has just been started, wait until the sensor reaches
  operating temperature

**Sensor keeps failing quickly**

- Check the mounting angle; condensation is the most frequent cause
- Check the type of fuel used
