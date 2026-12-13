# Wideband X1

## Overview

![Mazduino Wideband X1](img/wbo/wideband-x1.jpg)

The Wideband X1 is a single-channel wideband controller. It reads a Bosch
wideband sensor, calculates the lambda/AFR value, then sends it onto the CAN
bus, so the ECU reads it without needing a dedicated analog input.

The module uses the **rusEFI wideband protocol**, so it can only be paired with
**rusEFI-based ECUs**, including the entire Mazduino line.

It has two uses:

- **Saving ECU pins.** A wideband sensor needs six wires and its own heater
  control circuit. With this module, the ECU only needs to be connected to the
  CAN bus, which may already be installed.
- **Adding a second sensor.** For engines with two banks, two modules can be
  installed on the same bus.

Supported sensors: Bosch **LSU 4.9**, **LSU ADV** and **LSU 4.2**.

---

## Specifications

- Single channel (one sensor)
- Bosch LSU 4.9, LSU ADV and LSU 4.2 sensors
- CAN bus communication
- 2x DTM4 connectors (CAN bus + power)
- 1x DTM6 connector (sensor)
- 1.5 meter sensor cable, DTM6 to LSU 4.9 connector (optional when ordering)

---

## DTM4 Connector Pinout (CAN Bus + Power)

![Wideband X1 DTM4 connector and cable connector, side view](img/wbo/wideband-x1-dtm4-side.png)

![Wideband X1 DTM4 connector pinout](img/wbo/wideband-x1-dtm4-pinout.png)

Look at the DTM4 connector on the Wideband X1 body from the front, locking tab
up: the pins sit as in this picture.

When you build the cable yourself, look at the **male** connector on the cable
end from the back (where the wires go in), locking tab up: the pins sit the same
way.

| Pin | Function |
| :---- | :---- |
| 1 | +12V |
| 2 | Ground |
| 3 | CAN High |
| 4 | CAN Low |

Both DTM4 connectors are wired to the same lines. One goes to the ECU, and the
other can extend the CAN bus to the next device.

---

## DTM6 Connector Pinout (Sensor)

![Wideband X1 DTM6 connector and cable connector, side view](img/wbo/wideband-x1-dtm6-side.png)

![Wideband X1 DTM6 connector pinout](img/wbo/wideband-x1-dtm6-pinout.png)

Look at the DTM6 connector at the end of the short Wideband X1 lead from the
front, locking tab up: the pins sit as in this picture.

When you build the sensor cable yourself, look at the **male** connector on the
sensor cable from the back (where the wires go in), locking tab up: the pins sit
the same way.

Pin numbers as printed on the DTM6 connector. The wire colors are the standard
Bosch LSU 4.9 colors, so the wires from the sensor connector can be followed by
color.

| DTM6 Pin | Signal | Sensor Wire Color |
| :---- | :---- | :---- |
| 1 | Heater+ | Grey |
| 2 | LSU_Vm (Input) | Yellow |
| 3 | LSU_Ip (Pump) | Red |
| 4 | LSU_Un (Nernst) | Black |
| 5 | Heater- | White |
| 6 | LSU_Rtrim (Cal) | Green |

Use this table when you build the sensor cable yourself.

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

The **Wideband X1** has a 120 Ω termination built into the module, switched
on from the factory. Place the X1 at one end of the bus, and do not add another
termination resistor on the X1 side.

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
  scripts. Do not use that ECU's own wideband update.
- **Other ECUs** (for example MaxxECU, Haltech): pick the *AEM X-Series* type in
  the ECU, CAN bus at 500 kbps, needs module firmware f0-module-v2-2026-12-13 or
  newer.
- **AFR swinging around 13–15** with a non-Bosch LSU 4.9 sensor: lower the pump
  gain.

**X1 firmware can only be updated from a Mazduino ECU**, over the CAN bus; the X1
has no ST-Link access. With other rusEFI ECUs or other ECUs, the X1 firmware
cannot be changed by the user, including to the gain50 variant. For a non-Bosch
LSU 4.9 sensor on such an ECU, order the X1 with the gain50 firmware from the
factory, or update it with a Mazduino ECU.

Details and scripts are on **[Mazduino WBO with Different ECUs](firmware/wbo-ecu.md)**.

---

## Updating the Module Firmware

The module firmware is updated through the ECU, over the CAN bus, with no
extra tools.

### Update through the ECU (CAN bus)

This needs Mazduino ECU firmware Nightly 2026-12-10 or newer. Nightly 2026-12-10
to 2026-12-12 carry module firmware f0-module-v2-2026-12-08, Nightly 2026-12-13
and newer carry the normal (not gain50) f0-module-v2-2026-12-13.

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

### After the update

1. In **Sensors → rusEFI Wideband Tools**, choose **Idx 4** and press
   *Ping/Get FW version*. The module's firmware version and date must appear.
2. Choose the **Sensor type** that matches the fitted sensor (*Bosch LSU4.9*
   for the supplied sensor), then press *Set sensor type*.
3. **Power the module off and on again.** The sensor type applies at once, but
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
