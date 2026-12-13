# Mazduino WBO with Different ECUs

This page applies to the **[WBO CAN Controller](../wbo-can-controller.md)** and
the **[Wideband X1](../wideband-x1.md)**. Both use the same hardware and
firmware; the X1 is the second generation with DTM connectors. Wiring and pinout
are on each product page.

## Use per ECU Type

### Mazduino ECU

- **Sensors → CAN O2 sensors**: *Enable CAN Wideband* = `yes`, *UEGO type* =
  **RusEFI**. The *AEM X-Series* type also reads lambda, but the module status
  (sensor temperature, heater, pump) only shows in full with the RusEFI type.
- **Sensor type** and **index** are set from **Sensors → rusEFI Wideband Tools**.
- **Module firmware update** from the ECU over the CAN bus, with the
  *Update WBO firmware (built-in image)* button. The steps are on the product
  page.
- **Pump gain** for non-Bosch LSU 4.9 sensors is set with
  *Pump gain reduction (all WBO)*, see [AFR swings](#afr-swings-around-lambda-1-non-bosch-lsu-49-sensor).

### Other rusEFI ECUs (for example MRE)

- Use the ECU's rusEFI CAN wideband input, CAN bus at **500 kbps**.
- Do **not** use that ECU's own wideband firmware update on this module. It
  installs the stock rusEFI module firmware, which does not match this module's
  hardware.
- **Sensor type** is changed with the [Lua script](#setting-the-sensor-type-from-a-non-mazduino-rusefi-ecu).
- **Pump gain** is lowered with the [Lua script](#pump-gain-lua-script) or the
  gain50 module firmware.
- **Module firmware update**: the WBO CAN Controller with an [ST-Link](../wbo-can-controller.md#update-with-an-st-link). The Wideband X1 only from a Mazduino ECU, see the [X1 note](#wideband-x1-note).

### Other ECUs (for example MaxxECU, Haltech)

- In the ECU, pick a CAN wideband/UEGO input of type **AEM X-Series**. CAN bus at
  **500 kbps**. A module at index 0 sends on 29-bit ID `0x180`, a module at
  index 1 on `0x181`.
- The CAN bus must be able to run at **500 kbps**. Some ECUs use 1 Mbps on their
  main bus; put the module on another bus that can run at 500 kbps.
- Needs module firmware **f0-module-v2-2026-12-13** or newer.
- Without a rusEFI ECU, the module **turns its heater on by itself as soon as it
  has power**. Take the module's +12V from a source that is only on while the
  engine runs, for example the fuel pump relay output, so a hot sensor is not
  hit by condensation while the engine is still cold.
- The ECU cannot change the pump gain. For non-Bosch LSU 4.9 sensors use the
  gain50 module firmware.
- The **module index** (for two modules on one bus) and **module firmware
  updates** are done from a Mazduino ECU, or for the WBO CAN Controller with an
  [ST-Link](../wbo-can-controller.md#update-with-an-st-link). Wideband X1: see the
  [X1 note](#wideband-x1-note).

### Wideband X1 Note

X1 firmware can only be updated from a Mazduino ECU, over the CAN bus; the X1 has
no ST-Link access. With other rusEFI ECUs or other ECUs, the X1 firmware cannot
be changed by the user, including to the gain50 variant. For a non-Bosch LSU 4.9
sensor on such an ECU, order the X1 with the gain50 firmware from the factory, or
update it with a Mazduino ECU.

## Setting the Sensor Type from a Non-Mazduino rusEFI ECU

The module leaves the factory set to the **LSU 4.9** sensor type. On rusEFI
ECUs other than Mazduino, Wideband Tools in TunerStudio does not show the
*Set sensor type* button, so the type cannot be changed there. If the fitted
sensor is an **LSU ADV** or **LSU 4.2**, change the type with the Lua script
below. Run it once: the sensor type is stored in the module.

Sign of a wrong sensor type: AFR jumps from very rich to very lean while the
engine runs steadily, and its valid status keeps dropping out.

1. Download the script **[wbo_set_sensor_type.lua](../myfiles/wbo/wbo_set_sensor_type.lua)**.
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

## AFR Swings Around Lambda 1 (Non-Bosch LSU 4.9 Sensor)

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
| Any ECU | The gain50 module firmware: flash the WBO CAN Controller with an [ST-Link](../wbo-can-controller.md#update-with-an-st-link) (`wideband_f0_module_v2_gain50_with_bl.bin`), order the Wideband X1 with the gain50 firmware from the factory ([X1 note](#wideband-x1-note)) |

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

## Pump Gain Lua Script

For rusEFI ECUs other than Mazduino.

1. Download the script **[wbo_pump_gain.lua](../myfiles/wbo/wbo_pump_gain.lua)**.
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
