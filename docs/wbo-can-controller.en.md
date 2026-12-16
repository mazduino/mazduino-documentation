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

- **Wideband mode**: choose the rusEFI internal wideband mode, not *Analog*.
  ECUs that are not rusEFI use the *AEM X-Series* type, see
  [Mazduino WBO with Different ECUs](firmware/wbo-ecu.md)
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

### Use with Other ECUs and Pump Gain

- **Mazduino ECU**: everything is set from TunerStudio: the *RusEFI* type,
  Wideband Tools, and *Pump gain reduction (all WBO)*.
- **Other rusEFI ECUs** (for example MRE): sensor type and pump gain through Lua
  scripts. Update the module firmware with an ST-Link, not with that ECU's own
  wideband update.
- **Other ECUs** (for example MaxxECU, Haltech): pick the *AEM X-Series* type in
  the ECU, CAN bus at 500 kbps, needs module firmware f0-module-v2-2026-12-13 or
  newer.
- **AFR swinging around 13–15** with a non-Bosch LSU 4.9 sensor: lower the pump
  gain.

Details and scripts are on **[Mazduino WBO with Different ECUs](firmware/wbo-ecu.md)**.

---

## Updating the Module Firmware

Latest firmware: **[f0-module-v2-2026-12-13](https://github.com/mazduino/wideband/releases/tag/f0-module-v2-2026-12-13)**

| File | Use |
| :---- | :---- |
| `wideband_f0_module_v2_with_bl.bin` | **The file to use.** Bootloader and firmware together |
| `wideband_f0_module_v2_app.bin` | Firmware only, without bootloader. Not used for a normal update |
| `wideband_f0_module_v2_gain50_with_bl.bin` | 50% pump gain variant for non-Bosch LSU 4.9 sensors, see [AFR swings](firmware/wbo-ecu.md#afr-swings-around-lambda-1-non-bosch-lsu-49-sensor) |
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

There are three ways to update:

- **Through the Racedash, from the DashTune app.** Just your phone, if the car
  already has a Racedash M1, M2 or Racedash Pro on the same CAN bus.
- **Through the ECU, over the CAN bus.** No extra tools. The ECU installs the
  module firmware built into the ECU firmware.
- **With an ST-Link.** Installs the file from the release page above, and also
  repairs a module the ECU cannot reach.

### Update through the Racedash (DashTune)

If the car already has a Racedash M1, M2 or Racedash Pro (M4, M5, M7, M7 Pro), you
can set up and update this module straight from your phone. No laptop, no
ST-Link. You need the latest DashTune, the latest dash firmware (M1 and M2:
**1.8.4** or later), and the dash on the same CAN bus as the module.

The **Wideband** card shows up on the DashTune Home tab as soon as the dash
hears this module on the CAN bus.

> **If the ECU uses CAN VSS**: on a rusEFI ECU, Mazduino included, with
> **Enable CAN VSS** turned on (vehicle speed read from CAN), a command from
> the dash to the wideband can make the ECU stop engine control with code
> **P0606**. So:
>
> - Only Scan, set the Sensor type or Update with the engine off. The dash
>   refuses while the engine is running anyway.
> - When you are done, turn the ignition off and on again before starting the
>   engine.
> - Not using vehicle speed from CAN? Turn **Enable CAN VSS** off in
>   TunerStudio and burn, and this will not happen.
>
> DashTune shows this warning every time before it sends a command.

1. Turn the ignition ON but do not start the engine. Open the **Wideband**
   card and tap **Scan**. Each module found shows up with its ID and firmware
   date.
2. Under **Sensor type**, pick the oxygen sensor fitted. After saving, turn the
   ignition off and on again so the new setting takes effect.
3. Tap **Update firmware** to install the newest version. Need a specific
   version, an older one included? Use **Choose version**. Pick **Original
   firmware**. **Custom firmware** is the gain50 variant from the table above;
   use it only if the support team asks for it.

Once downloaded, the module firmware stays on your phone, so you can still
update in a workshop with no signal.

> **Important**: This is for the Mazduino WBO CAN Controller only. Another
> brand of wideband can stop working if you update it from here, which is why
> DashTune asks you first. While the update runs, keep the ignition ON and the
> engine off. If an update gets cut off halfway, power the module again, tap
> **Scan**, then **Finish the update**.

When it is done, continue with [After the update](#after-the-update).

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

**TunerStudio shows "ECU stopped engine control" or P0606 "Unexpected
processCanRxSecondVss"**

- This happens on ECUs with **Enable CAN VSS** turned on, after a device on the
  bus sent a command to the wideband. See the
  [CAN VSS warning](#update-through-the-racedash-dashtune).
- Turn the ignition off and on again, then start the engine as usual.
- Racedash M1 and M2 on firmware before 1.8.4 send that command by themselves
  at every ignition on. Update the dash to the latest firmware through
  DashTune.
- Not using vehicle speed from CAN? Turn **Enable CAN VSS** off in TunerStudio
  and burn.

**Wideband update from Racedash Pro fails with "Tidak berhasil (link)"**

- On some phones, a wideband firmware update over Bluetooth from Racedash Pro
  could fail with this message. Update DashTune to **1.2.35** or newer, then
  run the update again. If the update was cut off midway, tap **Scan**, then
  **Finish the update**.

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
  [Lua script](firmware/wbo-ecu.md#setting-the-sensor-type-from-a-non-mazduino-rusefi-ecu) on a
  non-Mazduino rusEFI ECU.

**AFR swings around 13–15 while the engine runs steadily near stoichiometric**

- Non-Bosch LSU 4.9 sensors need a lower pump gain. See
  [AFR swings around lambda 1](firmware/wbo-ecu.md#afr-swings-around-lambda-1-non-bosch-lsu-49-sensor).

**AFR always shows very lean**

- An exhaust leak between the engine and the sensor is the most common cause
- On an engine that has just been started, wait until the sensor reaches
  operating temperature

**Sensor keeps failing quickly**

- Check the mounting angle; condensation is the most frequent cause
- Check the type of fuel used
