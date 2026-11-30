# Fuel Menu

The **Fuel** menu holds everything that decides how much fuel is injected: the VE table, injector data, target AFR, temperature corrections, DFCO, closed loop (STFT/LTFT) and acceleration enrichment. Fuel during engine start is in the [Cranking Menu](tunerstudio-cranking.md).

Location: the **Fuel** button in the top menu bar of TunerStudio.

!!! note "Values in the screenshots"
    All screenshots on this page come from a sample Mazduino LITE project. The numbers in them are that project's values, **not recommendations** for your engine.

Some items only show when **Tuning View** (Setup → Vehicle Information) is set to **Full**, for example Injection hardware, Injector small-pulse correction, Barometric pressure correction and MAP estimate table. Every Fuel menu item is greyed out until **Injection** is set to **enabled** (see [Injection configuration](#injection-configuration)).

## Menu Contents

- [VE](#ve)
- [VE 3D View](#ve-3d-view)
- [Second VE Table](#second-ve-table)
- [Injector Setup](#injector-setup)
- [Cylinder fuel trims](#cylinder-fuel-trims)
- [Staged injection](#staged-injection)
- [VE blend tables](#ve-blend-tables)
- [Target AFR](#target-afr)
- [Warmup enrichment](#warmup-enrichment)
- [IAT multiplier](#iat-multiplier)
- [Coasting Fuel Cutoff (DFCO)](#coasting-fuel-cutoff-dfco)
- [Fuel Consumption](#fuel-consumption)
- [Short term fuel trim/Closed loop](#short-term-fuel-trimclosed-loop)
- [Long term fuel trims](#long-term-fuel-trims)
- [Target AFR adder tables](#target-afr-adder-tables)
- [Fuel Corrections](#fuel-corrections)
- [TPS Acceleration Enrichment / Wall Wetting AE](#tps-acceleration-enrichment-wall-wetting-ae)
- [Wall wetting AE](#wall-wetting-ae)

---

## VE

**Fuel → VE**

![VE](img/tunerstudio/fuel-ve-table.jpg)

The main fuel table: volumetric efficiency (%) against RPM (X axis) and load (Y axis, usually MAP in kPa).

- **Fuel strategy**: how the ECU works out the air going in.
    - **Speed Density**: from MAP and IAT. The usual choice for engines with a MAP sensor, naturally aspirated or turbo.
    - **Alpha-N**: from throttle opening (TPS). For individual throttle bodies or engines without a steady MAP signal.
    - The other options (MAF, Lua) are rarely used on Mazduino.
- **Override VE table load axis**: replaces the Y axis of the VE table. Leave it at **None** unless you are sure you need it.

Tips:

- Sensible VE values: roughly 30–50% at idle, 80–100% at full load on a naturally aspirated engine, above 100% under boost.
- If VE is far outside that range, the injector data is usually wrong: **Injector flow**, deadtime or fuel pressure.
- The table is 16x16, or 32x32 on the [BIGFUEL variants](firmware/bigfuel.md).
- VE Analyze (AutoTune) in TunerStudio needs the current INI. An old INI made AutoTune always remove fuel even when the engine was lean. If a VE table was tuned with that old INI, restore it from a restore point.

## VE 3D View

**Fuel → VE 3D view**

The same VE table as a 3D view. Useful for spotting cells that "jump" compared to their neighbours. The contents are the same as in the VE dialog.

## Second VE Table

**Fuel → Second VE Table**

A second VE table that **replaces** the main table, either from a switch (ON/OFF) or by a gradual blend (for example from a flex fuel sensor). Suited to two really different maps, such as petrol and E85.

The full description (switch pin, blend, burning with the engine running, firmware notes) is in [Second VE Table and Second Ignition Table](tunerstudio-examples.md#second-ve-table-dan-second-ignition-table).

## Injector Setup

### Injection configuration

**Fuel → Injector Setup → Injection configuration**

![Injection configuration](img/tunerstudio/fuel-injection-configuration.jpg)

**Injection**

- **Injection**: must be **enabled**, or the injectors never fire.
- **Mode**:
    - **Sequential**: each injector fires in firing order. Needs one output per injector and a cam sensor (phase sync).
    - **Batch**: injectors fire in pairs, twice per cycle.
    - **Simultaneous**: all injectors fire together.
    - **Single Point**: one injector for all cylinders (throttle body injection).
- **Alpha-N uses IAT density correction**: only active when Fuel strategy is Alpha-N.
- **Override VE table load axis** / **Override AFR table load axis**: leave at **None** unless you know why.
- **Injection timing control mode**: the reference for the angles in the [Injection Timing](#injection-timing) table: **End of injection** (default), **Start of injection** or **Center of injection**.

**Injector Settings**

- **Injector flow**: injector flow at the fuel pressure used in the vehicle.
- **Injector flow units**: **cc/min** or **grams per second**.
- **Injector flow compensation mode**:
    - **None**: the fuel pressure regulator is referenced to MAP (fuel pressure follows vacuum).
    - **Fixed rail pressure**: the regulator is referenced to atmosphere (typically returnless). Fill in **Injector reference pressure**, the pressure at which the injector flow was measured.
    - **Sensed Rail Pressure**: a fuel pressure sensor is fitted. **Fuel rail pressure sensor** only becomes active once that sensor is set up in the Sensors menu.

**Fuel characteristics**

- **Stoichiometric ratio**: 14.7 for petrol (E10 about 14.1, E85 about 9.9).
- **E100 stoichiometric ratio**: only active when a flex fuel sensor is fitted.

**Experimental settings, do not touch**: leave **Use absolute fuel pressure for dead time calculation** at **no**.

### Injection hardware

**Fuel → Injector Setup → Injection hardware**

![Injection hardware](img/tunerstudio/fuel-injection-hardware.jpg)

- **Firing order**: the engine's firing order (for example 1-3-4-2).
- **Injection Output 1..n**: injector output pins. They come preset per board, for example **INJ 1 (PD8)** on the Mazduino LITE. Wire output 1 to the cylinder 1 injector, output 2 to cylinder 2 and so on; the firmware handles the firing order. See your board page, for example [Mazduino LITE v0.3](mazduino-lite-v0.3.md).
- **injection Output(s) Mode**: leave at **default**.
- **Injector Test**: the **Injector #1..#n** buttons fire one injector at a time to check the wiring (listen for the click). **Abort test** stops the test.

!!! warning
    The injector test sprays fuel if the pump is running. Unplug the injector connectors or keep the pump off if you only want to hear the click.

**Cylinder bank selection** (on some boards only) is for V engines with one O2 sensor per bank. On an inline engine leave every cylinder on bank 1.

### Injector deadtime

**Fuel → Injector Setup → Injector deadtime (BatV vs fuel pressure)**

![Injector deadtime](img/tunerstudio/fuel-injector-deadtime.jpg)

The time (ms) an injector needs to start opening, against battery voltage (X axis) and fuel pressure (Y axis). The lower the voltage, the longer the deadtime.

- Fill it in from your injector's data sheet. The values in the screenshot belong to the sample project, not to your injectors.
- A wrong deadtime shows most at idle and light load, where injector pulses are short.

### Injection Timing

**Fuel → Injector Setup → Injection Timing**

![Injection Timing](img/tunerstudio/fuel-injection-timing.jpg)

Injection angle (degrees) against RPM and load. The reference follows **Injection timing control mode** (default **End of injection**): a negative angle is before compression TDC of that cylinder.

- **-400** in every cell is the firmware default for port injection: injection ends 400° before compression TDC, shortly before the intake valve opens.
- The table only matters in **Sequential** mode. To start, leave it at the default.

### Injector small-pulse correction

**Fuel → Injector Setup → Injector small-pulse correction**

Correction for very short pulses, where injector flow is no longer linear. **Small pulse correction mode**: **None** (default), **Polynomial** or **Ford (dual slope)**. Leave it at **None** unless you have injector characterisation data.

## Cylinder fuel trims

**Fuel → Cylinder fuel trims → Fuel trim cyl 1..n**

Per-cylinder fuel correction tables in % (+5 = 5% more), against RPM and load. Items for cylinders above the engine's cylinder count are hidden. Use them when one cylinder is shown to run leaner or richer (from per-cylinder EGT or the spark plugs). Leave them at 0 to start.

## Staged injection

**Fuel → Staged injection**

For a second (secondary) set of injectors that join in at high load. Once **Enable** is on, fill in the secondary injector flow and deadtime; the **Staged injection outputs** and **Staged injection % table** items only show after that. Most engines do not use this.

## VE blend tables

**Fuel → VE blend tables → VE blend 1..4 settings / VE blend table 1..4**

Extra tables that add to or remove from VE as a % of the current value, with a bias from a chosen parameter (for example an analog sensor or a switch). The blend table only shows once **Blend parameter** is set. Examples are in [Map Switching](tunerstudio-examples.md).

## Target AFR

**Fuel → Target AFR** (or **Target lambda**)

![Target AFR](img/tunerstudio/fuel-target-afr.jpg)

The target air-fuel mixture against RPM and load. Used by closed loop (STFT/LTFT) and VE Analyze, and also by the fuel calculation.

- The menu item is called **Target lambda** when **Lambda display** (Setup → Vehicle Information) is set to **Lambda**, and **Target AFR** when it is set to **AFR**.
- The screenshot is a turbo engine example: 14.7 in vacuum, richer under boost (10.7–11.0 at 200–250 kPa). A naturally aspirated engine does not need the rows above 100 kPa.
- General guide: around stoichiometric at idle and cruise, richer at full load to protect the engine.

## Warmup enrichment

**Fuel → Warmup enrichment**

![Warmup enrichment](img/tunerstudio/fuel-warmup-enrichment.jpg)

Fuel multiplier against coolant temperature (CLT). **1.00** = no correction, **1.20** = 20% more, **0.80** = 20% less.

- A cold engine needs more fuel because petrol evaporates less. The value must come down to 1.00 at operating temperature.
- Set it with the engine still cold, after VE at operating temperature is right.

## IAT multiplier

**Fuel → IAT multiplier**

Fuel multiplier against intake air temperature (IAT), like warmup enrichment. The Speed Density calculation already works out air density from IAT (see [Charge temperature estimation](#charge-temperature-estimation)), so this curve is normally left at 1.00.

## Coasting Fuel Cutoff (DFCO)

**Fuel → Deceleration fuel cutoff (DFCO)**

![Fuel Cutoff Settings](img/tunerstudio/fuel-dfco.jpg)

DFCO cuts injection during engine braking, that is when you lift off the throttle at high RPM. It saves fuel and makes engine braking stronger.

Menu location:

- TunerStudio: **Fuel → Deceleration fuel cutoff (DFCO)**
- Mazduino Tuner: **Fuel → Overrun cut**

DFCO is only active when **all** of the conditions below are met: CLT, TPS, MAP, RPM, vehicle speed and the switch (if fitted). Every field is greyed out until **Enable Coasting Fuel Cutoff** is set to **enabled**.

### Enable/Disable Settings

**Enable Coasting Fuel Cutoff**: turns fuel cut during coasting on.

**No cut below CLT(C)**: DFCO is only active above this coolant temperature. Default 60 °C, so a cold engine is not cut.

### Activation Thresholds

**RPM cut fuel above**: fuel is cut when RPM is above this value. Default 1500 RPM.

**RPM restore fuel below**: fuel comes back when RPM drops below this value. Default 1300 RPM. It must be lower than the cut RPM; the gap stops DFCO from switching on and off constantly.

**Vehicle speed cut above/restore below**: vehicle speed limits for cut and restore. **Without a vehicle speed sensor (VSS), set both to 0.** If "cut above" is above 0 without a VSS, speed reads 0 and DFCO never activates.

**Cut fuel below TPS(%)**: DFCO is only active when TPS (or the pedal, with ETB) is below this value. Default 2%. Check the TPS gauge with the throttle fully released: an uncalibrated TPS often reads 3–5% and DFCO never activates.

**Cut fuel below MAP(kPa)**: DFCO is only active when MAP is below this value. Default 30 kPa. During engine braking MAP is usually 20–30 kPa. If your engine shows a higher MAP during engine braking, raise this value to slightly above it. Without a MAP sensor this condition is ignored.

### Advanced Settings

**Fuel cut delay**: delay before the cut engages once the conditions are met. 0 = cut immediately.

**Inhibit closed loop fuel after cut**: closed loop (STFT) pauses for this many seconds after fuel returns, so the lean O2 reading left over from the cut is not corrected.

**Ignition retard during cut**: timing is retarded by this much (30° at most) during the cut, so the jolt when fuel returns is smoother.

**After cut timing ramp-in time**: time to bring timing back to normal after fuel returns.

<a id="enable-switch-opsional"></a>

### Enable Switch (Optional)

A switch to turn DFCO on or off from the cabin, for example when racing or tuning.

- **Switch ON**: DFCO works by all the conditions above
- **Switch OFF**: DFCO never activates
- **Pin unassigned**: DFCO follows only the conditions above, without a switch

**Enable switch pin**: the input pin for the switch.

**Enable switch pin mode**: for a switch that connects the pin to ground, choose **INVERTED PULLUP**: the internal pull-up is on, and a grounded pin reads ON.

!!! note "Firmware before Nightly 20 November 2026"
    On older firmware the DFCO switch pin was only read and never set up as an input, so the pull-up or pull-down from the pin mode did not apply and the switch did not read correctly. Update to firmware Nightly 20 November 2026 or newer. If you cannot update yet, leave the switch pin empty so DFCO follows the conditions only.

<a id="dfco-tidak-aktif-cek-ini"></a>

### DFCO Not Working? Check This

Add the **`dfcoActive`** indicator to the dashboard, then check these one by one during engine braking:

1. **Enable Coasting Fuel Cutoff** is on and the tune is burned.
2. **Switch**: if a switch pin is set, the switch must be ON. If you do not use a switch, leave the pin empty.
3. **CLT** is above "No cut below CLT".
4. **TPS** with the throttle released is below "Cut fuel below TPS".
5. **MAP** during engine braking is below "Cut fuel below MAP".
6. **RPM** is above "RPM cut fuel above".
7. **Vehicle speed**: without a VSS, set both speed values to 0.
8. **Sensors**: if the TPS or CLT sensor has an error, DFCO is disabled. The same goes for MAP if a MAP sensor is fitted but has an error.
9. **VE tuning in progress**: with **Detect Tuning and Suspend** on (in the closed loop fuel settings), DFCO and STFT pause for 20 seconds after every VE table change, autotune included. The `isTuningNow` indicator is lit during that time.
10. A **Fuel cut delay** that is too long makes the cut happen long after you lift off.

## Fuel Consumption

**Fuel → Fuel Consumption**

![Fuel Consumption](img/tunerstudio/fuel-consumption.jpg)

Calculates the trip average consumption (L/100km) and the instant flow (L/hr).

- **Enable fuel consumption**: turns the feature on.
- **Fuel density (g/L)**: petrol about 750, E85 about 787, diesel about 840.
- L/hr needs injection on and **Injector flow** filled in. L/100km also needs a vehicle speed sensor (VSS), and only shows after at least 100 m driven.
- **Current vehicle speed (VSS check)** shows whether the VSS is read.

The full description and its gauges are in [Fuel Consumption](firmware/fuel-consumption.md).

## Short term fuel trim/Closed loop

**Fuel → Short term fuel trim/Closed loop**

![Short term fuel trim](img/tunerstudio/fuel-stft.jpg)

STFT corrects fuel directly from the O2 sensor (wideband) so AFR stays close to target. Every field is greyed out until **Short term fuel trim** is set to **enabled**.

**Settings used for both correction and learning**

- **Minimum CLT(C)**: STFT only works above this coolant temperature.
- **Startup delay(seconds)**: delay after the engine starts before STFT begins, waiting for the O2 sensor to warm up.
- **After DFCO delay(sec)**: delay after DFCO ends.
- **Detect Tuning and Suspend**: STFT and DFCO pause while the VE table is being changed.

**Settings used for learning only**

- **Minimum/Maximum AFR for learning(afr)**: outside this range correction stops (for example the O2 sensor is not ready or the reading makes no sense).
- **Adjustment deadband(%)**: errors this small are ignored so the correction does not hunt.
- **Ignore error magnitude**: leave at **no**.

**Region Configuration**

- **Idle region RPM**: below this RPM is the Idle region.
- **Overrun region load**: below this load is the Overrun region (engine braking).
- **Power region load**: above this load is the Power region.
- Everything else is the Main region.

Each region (Idle, Overrun, Power, Main) has a **Time const(sec)** (smaller reacts faster), **Max add(%)** and **Max remove(%)** (correction limits).

The left and right panels show the input error and the correction for bank 1 and bank 2, plus lamps for why STFT is not active (Tuning, RPM, Cranking Delay, CLT, AFR out of range, DFCO, TPS Accel, Fuel Cut, Rotational idle). The **Status** panel in the middle shows the region in use.

<a id="enable-switch-stft-opsional"></a>

### STFT Enable Switch (Optional)

A switch to turn short term fuel trim (STFT) on or off from the cabin, for example while tuning VE or when running a different fuel.

- **Switch ON**: STFT works by all the closed loop settings
- **Switch OFF**: STFT stops, and long term fuel trim (LTFT) stops learning too
- **Pin unassigned**: STFT works without a switch

**Enable switch pin**: the input pin for the switch.

**Enable switch pin mode**: for a switch that connects the pin to ground, choose **INVERTED PULLUP**.

!!! note "Firmware before Nightly 20 November 2026"
    On older firmware the STFT switch pin was only read and never set up as an input, so the pin mode did not apply and the switch did not read correctly. Update to firmware Nightly 20 November 2026 or newer, or leave the switch pin empty.

STFT also pauses by itself while tuning VE (when **Detect Tuning and Suspend** is on) and while [Rotational Idle](firmware/rotational-idle.md) is active with **Stop short term fuel trim while active**. The reason STFT is not active shows in the closed loop status panel.

## Long term fuel trims

**Fuel → Long term fuel trims**

![Long term fuel trims](img/tunerstudio/fuel-ltft.jpg)

LTFT collects STFT corrections into a trim table by RPM and load, so the correction is kept for the same conditions next time. STFT must be enabled and set up first; without it every field is greyed out.

- The dialog says **Requires SD card**.
- **Gathering Data**: starts collecting data.
- **Time const** per region: larger learns more slowly. The regions are the ones defined under STFT.
- **Max add(%)** / **Max remove(%)**: trim limits.
- **Learning deadband(%)**: small errors are ignored.
- **Apply Correction**: applies the trims on top of the VE table while running. The VE table itself does not change.
- **Reset LTFT trims**: clears the trims. **Apply LTFT to VE and reset**: moves the trims into the VE table, then resets them.
- The trim tables are under **Long Term Fuel Trim Bank 1/2**, shown once Gathering Data is on.

The status in the middle shows whether data is being collected, whether the correction is applied, and the hit/miss/deadband counts.

## Target AFR adder tables

**Fuel → Target AFR adder tables → Target AFR 1..2 settings / table**

Like VE blend, but adds to or removes from the target AFR. The table only shows once **Blend parameter** is set. Rarely used.

## Fuel Corrections

### Charge temperature estimation

**Fuel → Fuel Corrections → Charge temperature estimation**

![Charge temperature estimation](img/tunerstudio/fuel-charge-temperature.jpg)

Estimates the air temperature inside the cylinder from IAT and CLT, because the air picks up heat on its way through the intake. Speed Density uses this temperature to work out air density.

- **Mode**: **RPM+TPS (Default)**, **Air Mass Interpolation** or **Table**. The fields shown follow the mode.
- **Increase/Decrease rate limit(deg/sec)**: limits how fast the estimate can change.
- **RPM+TPS mode**: a coefficient per condition. 0 = the air is taken to be as hot as CLT, 1 = the air is at IAT. At high RPM and throttle the air passes quickly, so the coefficient is closer to 1.

Leave the defaults unless the mixture clearly shifts as engine or air temperature changes.

### Barometric pressure correction

**Fuel → Fuel Corrections → Barometric pressure correction**

Only shown with Speed Density. MAP already corrects for altitude on the intake side; this table is a small correction for the exhaust side. Leave the defaults.

## TPS Acceleration Enrichment / Wall Wetting AE

Extra fuel when the throttle opens quickly. Without it the engine can stumble (go lean for a moment) on a sudden throttle opening.

### Acceleration enrichment

**Fuel → TPS Acceleration Enrichment / Wall Wetting AE → Acceleration enrichment**

![Acceleration enrichment](img/tunerstudio/fuel-acceleration-enrichment.jpg)

**TPS**

- **Accel Enrichment Mode**:
    - **MS Adder**: the [TPS/TPS](#tpstps-acceleration-extra-fuel) table value = milliseconds added to every injection.
    - **Percent Adder**: the table value is used as a multiplier on the injection's fuel, not as ms.
    - **MAP Prediction**: does not use the TPS/TPS table; MAP is predicted from the [MAP estimate table](#map-estimate-and-predictive-map-blend). Speed Density only.
- **Detect Tuning and Suspend**: AE pauses while the VE table is being changed.
- **Length(sec)**: the time window in which TPS movement is looked at. **0 = AE completely off.**
- **Inhibit closed loop fuel after accel(sec)**: STFT pauses briefly after AE.
- **Accel Activation Threshold(roc)**: AE triggers when TPS rises by more than this **within one 50 ms sample** (the largest step inside the Length window). So 4 means 4% per 50 ms, or 80%/s. The help text in the dialog says "over the 'length'", but the firmware compares it with the step per 50 ms.
- **Decel Threshold(roc)**: limit for leaning out when the throttle closes. Leave the default.
- **Fraction Period(cycles)**: spreads the extra fuel over several cycles (imitating a carburettor's accelerator pump). 0 or 1 = all at once.

**Wall Wetting**: a model of fuel sticking to the intake walls. It is separate from TPS AE and keeps working even when Length = 0.

- **Wall fueling model type**: **Basic (constants)** uses tau and beta below; **Advanced (tables)** uses the curves under [Wall wetting AE](#wall-wetting-ae).
- **evaporation time constant / tau**: how long the fuel on the walls takes to evaporate.
- **added to wall coef / beta**: the share of fuel that sticks to the walls. 0 = wall wetting off.
- **Flex fuel transient compensation**: corrects AE and wall wetting by ethanol content and CLT. The **Flex fuel: ...** menu items only show once this is enabled.

!!! warning "The screenshot shows the old values"
    The sample project was made from the old defaults: **Length 0.00** (AE off), **Accel Activation Threshold 40**, and a TPS/TPS table of 10–37. Do not copy them. If Length is raised without changing the table, MS Adder mode adds 10–37 ms per injection and floods the engine.

**Firmware defaults since 26 November 2026** (new tune or configuration reset; an existing tune keeps its values):

| Field | New default |
|---|---|
| Length | 0.3 seconds |
| Accel Activation Threshold | 4 (% per 50 ms) |
| TPS/TPS table | 0 to 5 ms (see below) |

For an existing tune, enter these values yourself, then adjust for the engine: still stumbles on a quick throttle opening = raise the table values; AFR goes too rich right after opening = lower them.

### TPS/TPS acceleration extra fuel

**Fuel → TPS Acceleration Enrichment / Wall Wetting AE → TPS/TPS acceleration extra fuel**

![TPS/TPS table](img/tunerstudio/fuel-tps-tps-table.jpg)

How much extra fuel AE adds.

- **Rows (tpsTo)**: the TPS position moved to. **Columns (tpsFrom)**: the TPS position moved from.
- Fill in the part where the target is above the start (top left in the screenshot). The rest is not used because AE only triggers when TPS rises.
- **Mode** above the table is the same as Accel Enrichment Mode. In **MS Adder**, values are ms per injection. A typical injector opens 2–5 ms at idle, so 10–37 ms (the screenshot values) is several times the normal fuel.
- New default: 5 ms for a snap from closed to wide open, less when the target is lower or the start is already open (value = 5 × to/100 × (1 − from/100)). Examples: 0→100% = 5 ms, 0→60% = 3 ms, 40→100% = 3 ms.

### TPS/TPS extra fuel RPM correction

**Fuel → TPS Acceleration Enrichment / Wall Wetting AE → TPS/TPS extra fuel RPM correction**

AE multiplier against RPM (4 points). Default 1.0 everywhere. At high RPM each cycle is short, so AE can be reduced there. A value of 0 turns AE off at that RPM.

### MAP estimate and Predictive MAP blend

**Fuel → TPS Acceleration Enrichment / Wall Wetting AE → MAP estimate table** and **Predictive Map Blend Duration**

Only used in **MAP Prediction** mode (MAP estimate is also only shown with Speed Density). **MAP estimate table** holds the expected MAP at a given TPS and RPM; the same table is used if the MAP sensor fails. **Predictive Map Blend Duration** sets how many seconds the prediction takes to blend back into the real MAP. With MS Adder, ignore both.

## Wall wetting AE

**Fuel → Wall wetting AE → Evap time / Impact fraction**

Curves for tau (evaporation time) and beta (the share that sticks) against CLT and MAP. Only shown when **Wall fueling model type** is **Advanced (tables)**. To start, Basic mode is enough.

---

**Next**: [Ignition Menu](tunerstudio-ignition.md)
