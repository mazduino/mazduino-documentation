# Cranking Menu

The **Cranking** menu sets fuel, ignition and idle air while the starter turns the engine, plus the enrichment right after the engine starts. Fuel once the engine is running is in the [Fuel Menu](tunerstudio-fuel-system.md).

Location: the **Cranking** button in the top menu bar of TunerStudio.

!!! note "Values in the screenshots"
    The screenshots on this page come from a sample Mazduino LITE project. The numbers in them are that project's values, **not recommendations** for your engine.

The **Cranking Air Amount vs CLT**, **After-start enrichment**, **Priming pulse**, **Fuel Engine Temp (Flex Fuel E85)** and **Cranking ignition advance** items only show when **Tuning View** (Setup → Vehicle Information) is set to **Full**.

## Menu Contents

- [How the ECU Works Out Cranking Fuel](#how-the-ecu-works-out-cranking-fuel)
- [Cranking settings](#cranking-settings)
- [Cranking Air Amount vs CLT](#cranking-air-amount-vs-clt)
- [After-start enrichment](#after-start-enrichment)
- [Priming pulse](#priming-pulse)
- [Cranking Base Fuel](#cranking-base-fuel)
- [Cranking Fuel multiplier](#cranking-fuel-multiplier)
- [Fuel Engine Temp (Flex Fuel E85)](#fuel-engine-temp-flex-fuel-e85)
- [Cranking Fuel TPS multiplier](#cranking-fuel-tps-multiplier)
- [Cranking ignition advance](#cranking-ignition-advance)

---

## How the ECU Works Out Cranking Fuel

While RPM is below **Cranking RPM limit**, fuel per cylinder is:

**cranking fuel = base fuel × Cranking Fuel multiplier (CLT) × Cranking Fuel TPS multiplier**

- **Base fuel** comes from the [Cranking Base Fuel](#cranking-base-fuel) table (when **Fuel Source For Cranking** is **Fixed**) or from the normal VE calculation (when it is **Fuel Map**).
- Once RPM passes the cranking limit, the ECU switches to the normal calculation and [After-start enrichment](#after-start-enrichment) adds fuel for a while.

Suggested order: Cranking settings, Cranking Base Fuel, then Cranking Fuel multiplier for cold starts.

## Cranking settings

**Cranking → Cranking settings**

![Cranking settings](img/tunerstudio/cranking-settings.jpg)

- **Cranking RPM limit(RPM)**: below this RPM the ECU uses its cranking logic (fuel and ignition). Firmware default 550 RPM. The help text gives 350–450 RPM as typical. The limit must be above starter speed but below idle RPM.

**Fuel**

- **Injection mode**: how injectors fire while cranking. **Simultaneous** (default) is suggested: all injectors fire together, so the engine can start before the ECU knows the cam phase.
- **Fuel Source For Cranking**:
    - **Fixed**: base fuel from the [Cranking Base Fuel](#cranking-base-fuel) table. Easiest to set up.
    - **Fuel Map**: base fuel from the VE table and the normal calculation.

**Ignition**

- **Timing Advance mode**:
    - **Fixed (auto taper)**: timing stays at **Fixed cranking advance** while cranking, then moves gradually to the normal timing as RPM rises.
    - **Table**: uses the [Cranking ignition advance](#cranking-ignition-advance) table directly.
- **Fixed cranking advance(deg)**: timing while cranking. Help text: 5–10° works for most engines. Only active in Fixed mode.
- **Fixed Cranking Dwell(ms)**: coil dwell while cranking.

**Advanced**

- **Flood clear**: when enabled, injection stops while cranking with the pedal/TPS almost fully pressed (the firmware uses above 90%; the help text says 95%). Used to clear excess fuel from a flooded engine. The priming pulse is also skipped if the throttle is pressed at key-on.
- **Faster engine spin-up**: injection and ignition start before a full engine cycle has passed, as soon as the trigger syncs. Without it, it can take up to 4 crank revolutions before anything is injected. Leave it **enabled** (default).
- **Use Advance Corrections for cranking**: applies the timing corrections (IAT, CLT, idle) while cranking. Help text: you probably do not need this. Leave it at **no**.
- **Separate Flex Fuel cranking table**: only active when a flex fuel sensor is fitted. When on, the [Flex E85](#fuel-engine-temp-flex-fuel-e85) item shows in the menu.

!!! tip "Engine hard to start?"
    Watch the RPM gauge while cranking. If RPM stays at 0, the problem is the trigger (see [Troubleshooting](tunerstudio-troubleshooting.md)), not the cranking settings. If RPM reads but the engine does not fire, check whether the plugs are wet (too much fuel) or dry (too little), then adjust Cranking Base Fuel.

## Cranking Air Amount vs CLT

**Cranking → Cranking Air Amount vs CLT**

Idle valve position (%) while cranking, against coolant temperature. Firmware default 50% at every temperature. Once the engine runs, the position moves gradually to normal idle control (see [Idle Menu](tunerstudio-idle.md)).

- A cold engine usually needs more air.
- The dialog also holds **ETB idle maximum angle**: it only applies to an electronic throttle (ETB). There the curve values are a percentage of this angle, for example 10 and 70% = 7% ETB opening.

## After-start enrichment

**Cranking → After-start enrichment**

Fuel multiplier right after the engine starts, against revolutions since start (X axis, "Engine Cycles") and coolant temperature (Y axis). Firmware default 1.2 (20% more) in every cell.

- Values below 1.0 count as 1.0: this table can only add fuel.
- Past the last column the enrichment ends.
- Engine dies just after catching: raise the early columns. Too rich right after start (black smoke, fuel smell): lower them.

## Priming pulse

**Cranking → Priming pulse**

One shot from all injectors at once at key-on, to wet the intake before cranking. The amount is in mg against coolant temperature (a cold engine needs more).

- **Priming delay**: delay after key-on before priming, so fuel pressure can build first.
- Priming only happens with the engine stopped. Turning the key on and off repeatedly without starting does not prime every time, so the intake does not flood.
- Priming is skipped if the CLT sensor has an error, or if **Flood clear** is on and the throttle is pressed.

If the engine floods on a cold start, try reducing priming before reducing cranking fuel.

## Cranking Base Fuel

**Cranking → Cranking Base Fuel (Engine Cycle vs CLT)**

![Cranking Base Fuel](img/tunerstudio/cranking-base-fuel.jpg)

Base fuel mass per cylinder (mg) while cranking, against revolutions 1 to 8 since start (X axis, "Engine Cycles") and coolant temperature (Y axis). Only used when **Fuel Source For Cranking** is **Fixed**.

- Firmware default 27 mg in every cell (the screenshot shows this default).
- Starting point from the help text: about 60 mg per litre of cylinder volume. Example: a 2.0 L 4-cylinder engine = 500 cc per cylinder, so about 30 mg.
- The first columns can be larger to wet the intake, then lower on the following revolutions.
- This value is then multiplied by the Cranking Fuel multiplier (CLT) and the Cranking Fuel TPS multiplier.

## Cranking Fuel multiplier

**Cranking → Cranking Fuel multiplier**

Cranking fuel multiplier against coolant temperature. Firmware default: 2.8 at -20 °C, down to 1.0 from 65 °C up. If the CLT sensor has an error, the ECU uses the value for 20 °C.

Set this curve after base fuel is right on a warm engine: hard cold start = raise the value at that temperature.

## Fuel Engine Temp (Flex Fuel E85)

**Cranking → Fuel Engine Temp (Flex Fuel E85)**

A second cranking multiplier curve for E100. The ECU blends it with the Cranking Fuel multiplier by the ethanol content from the flex fuel sensor. Only shown when a flex fuel sensor is fitted and **Separate Flex Fuel cranking table** is on. If the flex sensor has an error, the ECU uses 50% ethanol.

## Cranking Fuel TPS multiplier

**Cranking → Cranking Fuel TPS multiplier**

Cranking fuel multiplier against TPS (or pedal) position. Default 1.0 at every position. Can be used to reduce fuel when the throttle is pressed while cranking. If TPS has an error, the multiplier counts as 1.0.

## Cranking ignition advance

**Cranking → Cranking ignition advance**

Timing curve while cranking against RPM (4 points). Only shown and used when **Timing Advance mode** is **Table**. Firmware default 0° at every point. With **Fixed (auto taper)** mode this curve is not used.

---

**Previous**: [Ignition Menu](tunerstudio-ignition.md) | **Next**: [Idle Menu](tunerstudio-idle.md)
