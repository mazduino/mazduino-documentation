# Ignition Menu

The **Ignition** menu holds every spark setting: the timing table, temperature timing corrections, coil dwell, coil outputs and knock control. It is the **Ignition** button in the TunerStudio top menu bar.

Trigger settings (CKP/CMP, Trigger Angle Advance) are not here but in the Setup menu. See [Setup → Trigger](tunerstudio-setup.md#trigger). A correct timing table means nothing until the trigger offset has been checked with a timing light.

<a id="ignition-menu-overview"></a>

## Menu Contents

| Item | What it does |
|---|---|
| [**Ignition advance**](#ignition-advance) | Main timing table (RPM x load) |
| [**Second Ignition Table**](#second-ignition-table) | Second timing table, picked by a switch or a blend |
| [**CLT timing correction**](#clt-timing-correction) | Timing correction from coolant temperature |
| [**IAT timing correction**](#iat-timing-correction) | Timing correction from intake air temperature |
| [**Dwell**](#dwell) | Coil charge time |
| [**Ignition hardware**](#ignition-hardware) | Ignition mode, firing order, coil outputs, fixed timing |
| [**Ignition blend tables**](#ignition-blend-tables) | 4 timing adder tables (map switching) |
| [**Cylinder ign trims**](#cylinder-ign-trims) | Per-cylinder timing correction |
| [**Multispark**](#multispark) | Several sparks per cycle at low RPM |
| [**Knock Control**, **Max knock retard**, **Knock sensor gain**](#knock-control) | Knock detection and retard response (only on boards with a knock input) |

Ignition advance through Dwell, Multispark and the blend tables are greyed out while **Spark** in Ignition hardware is still **disabled**.

---

<a id="ignition-timing-table"></a>

## Ignition Advance

**Ignition → Ignition advance**

![Ignition advance](img/tunerstudio/ignition-advance.jpg)

The main timing table in degrees BTDC. X axis = RPM, Y axis = load (MAP in kPa by default). 16x16, or 32x32 on BIGFUEL boards.

!!! note
    The values in the screenshot come from a sample project and are not a recommendation. Timing depends heavily on engine design, compression and fuel.

- **Indicator above the table**: **Using normal ignition table**, or **Using idle ignition table** while the engine idles and **Separate idle ignition table** (Idle menu) is enabled. While that indicator is green, changes to this table do not affect idle. See [Idle Ignition Advance](tunerstudio-idle.md#idle-ignition-advance).
- **Override ignition table load axis**: replaces the Y axis: **None** (default load), **MAP**, **TPS**, **Acc Pedal** or **Cyl Filling %**. For an Alpha-N engine without MAP, pick **TPS**. If unsure, leave it at **None**. The same field is in Ignition hardware.

### Filling It In

- **Boost area** (MAP above 100 kPa): conservative timing to avoid knock. Raise it in small steps while watching for knock.
- **Light load / cruise**: the most advance, for example 30-40°, because a lean mixture burns slower.
- **Deceleration area**: low or negative timing only for a burble effect, and preferably only where DFCO cuts fuel, so no fuel is wasted.
- **High RPM**: timing usually rises from mid-range and then levels off.
- Start from a safe table and add timing gradually. Timing that adds no power only brings the engine closer to knock.

---

## Second Ignition Table

**Ignition → Second Ignition Table**

A second timing table that **replaces** the main one, for two really different maps (for example petrol and E85, or a street and a race map). It is picked with a digital switch (**Second Ignition table input pin**) or mixed in gradually with a **Blend parameter** and a bias curve.

The full description, including notes on older firmware, is in [Second VE Table and Second Ignition Table](tunerstudio-examples.md#second-ve-table-dan-second-ignition-table).

---

## CLT Timing Correction

**Ignition → CLT timing correction**

![CLT timing correction](img/tunerstudio/ignition-clt-correction.jpg)

The dialog is titled **Warmup timing correction**. A 5x5 table in degrees that is **added** to timing: X axis = CLT, Y axis = ignition load.

- Positive = more advance, negative = retard. 0 = no correction (as in the screenshot).
- A cold engine can usually take a little more advance for better idle and response during warm-up.
- An overheating engine (for example above 100 °C) can get a little retard as knock protection.

## IAT Timing Correction

**Ignition → IAT timing correction**

An 8x8 table with the same idea as the CLT one, but the X axis is intake air temperature (IAT). Mostly used on turbo engines or intakes that draw hot air: take timing out at high IAT, especially at high load.

---

<a id="dwell-configuration"></a>

## Dwell

**Ignition → Dwell**

![Dwell](img/tunerstudio/ignition-dwell.jpg)

Dwell is how long the coil charges before it fires. Too short gives a weak spark and misfires at high RPM or high load. Too long heats up the coil and its driver until they fail.

!!! note "Dwell can be changed in TunerStudio"
    The dwell that comes with the firmware is a base map, a starting value. Set it
    to the data of your coil:

    1. Make sure the battery voltage in TunerStudio matches a multimeter. If it
       differs, [calibrate it first](kalibrasi-tegangan-aki.md). On Mini 6CH
       v1.0–v1.3, pick the battery voltage pin first (**vBatt ADC input**).
    2. Running dwell: **Ignition → Dwell → Dwell time base**.
    3. Battery voltage correction: **Ignition → Dwell → Dwell voltage
       correction**.
    4. Cranking dwell: **Cranking → Cranking settings → Fixed Cranking Dwell**.
       The battery voltage correction does not apply to it.

!!! info "Defaults from Nightly 2026-12-29-2 on"
    A new or reset tune on [Nightly 2026-12-29-2](mazduino-flasher.md#nightly-2026-12-29-2)
    holds:

    - Running dwell: **3 ms** at 14 V.
    - Cranking dwell: **4 ms**.
    - Battery voltage correction:

    | Battery voltage | 8 V | 9 V | 10 V | 11 V | 12 V | 13 V | 14 V | 15 V |
    |---|---|---|---|---|---|---|---|---|
    | Multiplier | 1.60 | 1.46 | 1.34 | 1.24 | 1.14 | 1.06 | 1.00 | 0.92 |
    | Running dwell (ms) | 4.80 | 4.38 | 4.02 | 3.72 | 3.42 | 3.18 | 3.00 | 2.76 |

    A saved tune keeps its own values.

!!! warning "Set the dwell to your coil's data"
    The defaults are not necessarily safe for your coil. Set the dwell from the
    coil's data before the first test. If the battery voltage is not read or is
    wrong, the running dwell can reach 4.8 ms.

**Dwell time base** (top curve): dwell in ms against RPM, 8 points.

**Dwell voltage correction** (bottom curve): dwell multiplier against battery voltage. 1.00 = no correction. At low voltage (for example while cranking) the coil needs longer to charge, so the multiplier goes above 1.00. At high voltage it goes below 1.00 so the coil does not overheat.

The values in the screenshot come from a sample project. They are not the defaults and not your coil's specification.

Tips:

- Follow the coil's data. Without data, do not start with the defaults. See the
  [Ignition FAQ](faq-pengapian.md#what-is-the-right-dwell).
- If dwell has to drop at high RPM, lower it step by step and check the log for misfires.
- A coil that is very hot after a few minutes of idle = dwell too long.

---

<a id="ignition-settings"></a>

## Ignition Hardware

**Ignition → Ignition hardware**

![Ignition hardware](img/tunerstudio/ignition-hardware.jpg)

### Basic Settings

| Field | Description |
|---|---|
| **Spark** | **enabled** turns ignition on. The timing menus are greyed out while it is disabled. |
| **Mode** | **Single Coil** (distributor), **Individual Coils** (one coil per cylinder, needs sequential mode with a cam sensor), **Wasted Spark** (paired cylinders fire together, no cam sensor needed), **Two Distributors**. |
| **Spark hardware latency correction** | Delay compensation in µs. Raising it **advances** timing. Leave at 0 unless the timing light shows an error that grows with RPM. |
| **Individually wired Wasted Spark** | Shown in Wasted Spark mode. **yes** when each cylinder has its own coil (COP) wired to its own output, but still runs wasted spark. |
| **Override ignition table load axis** | Same as the field in Ignition advance. |
| **Timing Mode** | **dynamic** = timing from the table. **fixed** = timing locked to **Fixed Timing**. |
| **Fixed Timing** | Active when Timing Mode = fixed. |

### Checking Timing with a Timing Light

1. Set **Timing Mode** = **fixed** and **Fixed Timing** to, for example, 10°. Burn.
2. Start the engine and aim the timing light at the timing mark on the pulley.
3. If the mark is not at 10°, change **Trigger Angle Advance** in [Setup → Trigger](tunerstudio-setup.md#trigger) until it matches.
4. Set **Timing Mode** back to **dynamic** and burn.

While Timing Mode = fixed, no timing correction is applied, including Timing while active from Rotational Idle.

### Ignition Outputs

- **Firing order**: pick the engine's order. The firmware handles the firing sequence.
- **Ignition Output Mode**: leave at **default**. An inverted mode can keep a coil switched on until it burns. Only change it if the coil module really needs an inverted signal.
- **Ignition Cylinder 1..N**: coil output per cylinder. Wire each output to the cylinder with the same number, not in firing order. Pins come preset per board. See your board's page for the connector labels.

In **Wasted Spark** without Individually wired, only the first output of each pair is shown. Example 4 cylinders 1-3-4-2: **Ignition Cylinder 1** (cylinders 1 and 4) and **Ignition Cylinder 3** (cylinders 3 and 2). Cylinders 2 and 4 are greyed out, as in the screenshot.

---

## Ignition Blend Tables

**Ignition → Ignition blend tables → Ignition blend 1-4 bias / Ignition blend table 1-4**

Four tables that are **added** to the main timing, for map switching (for example +3° when running high-octane fuel).

- **Ignition blend N bias**: pick the **Blend parameter** (the source, for example an analog input or a switch position), then fill the 0-100% bias curve. Example from the dialog: +10 in the table with a 50% bias adds 5° of timing.
- **Y axis override**: replaces the blend table's Y axis. Set Zero to use the normal load.
- **Ignition blend table N**: greyed out until a Blend parameter is set.

How the bias works, with examples, is in [Map Switching and Second Table](tunerstudio-examples.md#blend-table). For a switch with several positions on one analog input, see [Analog Multi-Switch](firmware/analog-multi-switch.md).

---

<a id="cylinder-individual-trims"></a>

## Cylinder Ign Trims

**Ignition → Cylinder ign trims → Ignition trim cyl 1..N**

A 4x4 table (RPM x load) per cylinder in degrees, -25 to +25. Used to even out a cylinder that knocks earlier, for example the hottest one. Items only appear up to the engine's cylinder count.

Leave them at 0 unless per-cylinder data (per-cylinder knock or EGT) shows a difference.

---

<a id="advanced-ignition-features"></a>
<a id="multispark-configuration"></a>

## Multispark

**Ignition → Multispark**

Fires extra sparks per cycle at low RPM, for a steadier idle on engines that are hard to light.

!!! warning
    The dialog warns that multispark can overheat ignition parts. **It is not recommended for distributor or wasted spark ignition.**

| Field | Description |
|---|---|
| **Enable multiple sparks** | Turns the feature on. The other fields are greyed out while it is **no**. |
| **Maximum engine speed** | Multispark is off above this RPM (3000 max). |
| **Fire sparks for this angle duration** | Angle limit after the main spark. Example from the help: 30° BTDC timing and a value of 45 = no extra spark after 15° ATDC. |
| **Maximum extra spark count** | Number of extra sparks, 1-5, not counting the main spark. |
| **Spark duration** | Wait for the spark to finish before the coil charges again. |
| **Subsequent spark dwell** | Dwell for the extra sparks. The main spark's dwell still comes from the Dwell table. |

---

<a id="knock-control-system"></a>

## Knock Control

**Ignition → Knock Control**, **Max knock retard**, **Knock sensor gain**

The knock menus only appear on boards whose firmware has software knock:

| Board | Knock menu | Notes |
|---|---|---|
| Mazduino LITE | No | |
| Mazduino Compact | Yes | Knock input available |
| Mazduino Mini 6CH | Yes | Knock input available |
| Mazduino Core | Yes | **Off by default.** The 48-pin connector does not bring the knock input out, so leave it off. An older tune that already has it on keeps it on. |
| Mazduino Mega100 | Yes | The knock pin is used for MAP on the Speeduino v0.4 pinout, so leave it off |
| Mazduino Mega100-512 | No | |

### Knock Control (Software Knock)

**Sense**:

- **Knock sensing**: enabled turns it on. The other fields are greyed out while it is disabled.
- **Cylinder Bore**: cylinder diameter in mm, used to estimate the knock frequency.
- **Estimated Knock Frequency**: when above 0, this value is used and Cylinder Bore is ignored.
- **Detection mode**: **first harmonic** or **second harmonic**. The second harmonic usually has less background noise.
- **Detection Window Start** and **Sampling Duration**: the angle window in which the knock signal is read.
- **Select the nearest sensor for each cylinder**: the nearest sensor for each cylinder.

**Response**:

- **Retard Aggression**: percentage of timing removed on each knock event. Advice from the help: 5% (mild), 10% (turbo / high compression), 15%, up to 20%.
- **Retard Reapply Rate**: how fast timing comes back after knock (deg/s).
- **Fuel Trim Aggression**, **Fuel Trim Reapply Rate**, **Fuel Trim**: extra fuel on knock, how fast it is removed again, and its maximum.
- **Suppress Min Tps**: below this TPS, all knock response is off.

**Engine Knock Threshold RPM Based**: knock threshold curve against RPM. Log the knock level across the RPM range without knock, then set the threshold a little above the background noise.

The knock spectrogram is not in Mazduino firmware (removed to give Lua more memory). Knock detection, the knock level channels and knock retard still work.

### Max Knock Retard

A 6x6 table (RPM x load): the most retard in degrees knock control may apply, 0-30°.

### Knock Sensor Gain

Per-cylinder gain tables in dB (RPM x load). Shown once Knock sensing is enabled. Used to even out cylinders that sit far from the sensor.

---

<a id="troubleshooting-ignition-issues"></a>

## Ignition Problems? Check This

**No spark at all**

1. **Spark** in Ignition hardware = enabled, and the tune is burned.
2. RPM reads while cranking. If RPM stays 0, the problem is the trigger, see [Setup → Trigger](tunerstudio-setup.md#trigger).
3. **Ignition Cylinder** has a pin, not NONE.
4. **Mode** Individual Coils without a synced cam sensor will not fire. Try Wasted Spark first.

**Misfire, rough idle, weak acceleration**

- Compare actual timing from the timing light (fixed timing) with the commanded timing.
- Dwell too short for the coil in use.
- Firing order or output wiring swapped between cylinders.
- Unreasonable timing values in the area being used.

**Hot or failed coils**

- Dwell too long, especially at high RPM or high voltage. Check the voltage correction curve.
- **Ignition Output Mode** is not default.
- Multispark on wasted spark or a distributor.

**False knock, or no knock reading**

- Knock threshold too low or too high compared with the background noise in the log.
- Loose knock sensor, unshielded wiring, or a board that does not bring a knock input out (see the board table above).
- Too much timing in the boost area.

---

## Recommendations by Use

- **Daily driving**: conservative timing, a smooth idle and no knock first. Turn knock control on if the board has a knock input.
- **Performance / racing**: add timing step by step with constant logging, and use suitable ignition parts.
- **Turbo / supercharger**: conservative timing in boost, IAT correction on, and a larger safety margin.
