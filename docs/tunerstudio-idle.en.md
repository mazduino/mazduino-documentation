# Idle Menu

The **Idle** menu controls engine speed with the throttle released: the idle valve hardware, target RPM, open loop valve position, closed loop control, idle timing and the idle-only tables. It is the **Idle** button in the TunerStudio top menu bar.

Suggested order: **Idle hardware** first, then **Idle settings** in **Open Loop** mode, fill **Idle Target RPM** and **Idle Position** until idle RPM gets close to the target without PID help, and only then turn closed loop on.

## Menu Contents

| Item | What it does |
|---|---|
| [**Idle settings**](#idle-settings) | Idle mode, idle detection limits, A/C and fan adders, PID, extra features |
| [**Idle hardware**](#idle-hardware) | Idle valve: solenoid, stepper or ETB |
| [**Idle Target RPM from CLT**](#idle-target-rpm) | Idle target RPM against coolant temperature |
| [**Idle Position from CLT vs Idle Target RPM**](#idle-position) | Open loop valve position |
| [**Idle After Start (Crank-to-Run) Taper vs CLT**](#idle-after-start-taper) | Valve transition from cranking to idle |
| [**Closed-loop Ignition idle timing**](#closed-loop-ignition-idle-timing) | Timing PID that holds idle RPM |
| [**IAC PID multiplier**](#iac-pid-multiplier) | PID multiplier (shown when enabled) |
| [**Coasting Idle position**](#coasting-idle-position) | Valve position while coasting (shown when enabled) |
| [**Idle VE**](#idle-ve) | Idle-only VE table (shown when enabled) |
| [**Idle Ignition advance**](#idle-ignition-advance) | Idle-only timing (shown when enabled) |
| [**Rotational Idle**](#rotational-idle) | "Lumpy" idle with rotating cuts |

---

## Idle Settings

**Idle → Idle settings**

![Idle settings](img/tunerstudio/idle-settings.jpg)

The values in the screenshot come from a sample project and are not a recommendation.

**Idle control mode**:

- **Open Loop**: the valve position comes only from the tables (CLT position plus adders). The Closed Loop Idle section is greyed out, as in the screenshot.
- **Open Loop + Closed Loop**: the open loop table as a base, plus a PID correction towards the target RPM.

Red box in the dialog: **Solenoid idle control is disabled at zero RPM**. The idle solenoid does not work with the engine stopped, so test it with bench test, not just with the ignition key on.

### Idle Detection Thresholds

Decide when the ECU treats the engine as idling. These limits apply to both open loop and closed loop.

| Field | Description |
|---|---|
| **TPS threshold** | Below this throttle opening the engine counts as idling. With an electronic throttle the pedal position is read instead; set 1-2%. |
| **RPM upper limit** | Margin above the idle target. Example from the help: target 800 and a value of 200, so anything below 1000 RPM counts as idle. Above it counts as coasting. |
| **RPM deadzone** | When RPM is this close to target, the closed loop correction stops to avoid oscillation. |
| **Max vehicle speed** | Closed loop idle is off above this speed. 0 = allowed at any speed. |

### Open Loop Idle

| Field | Description |
|---|---|
| **A/C adder** | Extra valve position (%) while the A/C is on. |
| **A/C RPM target** | Idle target while the A/C is on. It is an absolute target, not an adder. Set it above the normal hot idle target. |
| **Fan #1 adder** / **Fan #2 adder** | Extra valve position (%) while a radiator fan runs. Fill them in if RPM drops when the fan kicks in. |

For an Alpha-N engine whose RPM drops when the A/C comes on, see [Alpha-N engines on the AC page](tunerstudio-setup.md#mesin-alpha-n-tanpa-sensor-map).

### Closed Loop Idle

Only active in **Open Loop + Closed Loop** mode.

- **P-factor**, **I-factor**, **D-factor**: PID gains. Raise them a little at a time. RPM that keeps rising and falling (hunting) = gain too high.
- **Min** / **Max**: PID correction limits in %.
- **iTerm Min** / **iTerm Max**: limits for the integral part, so it does not wind up too far.
- **PID Extra for low RPM**: makes the PID react harder when RPM is below target, which helps prevent stalling.
- **Use IAC PID Multiplier Table**: **yes** to use the IAC PID multiplier table.

### Extra Idle Features

| Field | Description |
|---|---|
| **Separate idle ignition table** | Uses [Idle Ignition advance](#idle-ignition-advance) at idle. |
| **Use idle ignition table while coasting** | The idle timing table is used while coasting too. Shown once the option above is enabled. |
| **Separate idle VE table** | Uses [Idle VE](#idle-ve) at idle. |
| **Override Idle VE table load axis** | Load axis of the Idle VE table: None, MAP or TPS. |
| **Ramp target on return to idle** / **Ramp target duration** | The idle target ramps down when returning from coasting, so RPM does not dip below target. Closed loop mode only. |
| **Separate idle tables for cranking taper** | The idle timing and VE tables are also used during the after-start taper. |
| **Separate coasting idle table** | Uses [Coasting Idle position](#coasting-idle-position) while coasting. |
| **Dashpot coasting-to-idle Initial idle Adder** | Extra valve position when coasting into idle, so RPM does not drop. |
| **Dashpot coasting-to-idle Hold time** / **Decay time** | How long the adder is held, then how long it takes to remove it. |

---

## Idle Hardware

**Idle → Idle hardware**

![Idle hardware](img/tunerstudio/idle-hardware.jpg)

Red box: **ECU reboot needed to apply these settings**. After burning, power the ECU off and on.

- **Use Stepper**: only on Mazduino Core and Mini 6CH. **yes** for a stepper idle valve, **no** for a solenoid. LITE and Compact only support a solenoid, so the field is not shown (as in this LITE screenshot).
- **Electronic throttle idle range**: only applies when idle runs on the electronic throttle (ETB). The largest throttle opening (%) used for idle at 100% idle position.

### Solenoid

| Field | Description |
|---|---|
| **Idle Solenoid Primary output** | Solenoid output. Preset per board, for example **Idle Solenoid (PD9)** on LITE. |
| **Double Solenoid Mode** | For two-coil valves (Subaru/BMW style): the first solenoid opens the valve further, the second closes it beyond its rest position. A normal two-wire idle valve: **no**. |
| **Idle Solenoid Secondary output** | Second solenoid output, only used in Double Solenoid Mode. |
| **Idle Solenoid output(s) Mode** | Leave at **default**. |
| **Idle Solenoid Frequency** | Valve PWM frequency (Hz). Follow the valve's specification. A valve that buzzes loudly or does not move smoothly can be tried at another frequency. |

### Stepper (Core and Mini 6CH)

Shown once **Use Stepper** = yes.

- **Drive stepper with dual H bridges** / **Drive stepper with PushPull outputs**: pick how the board drives the stepper. See your board's page.
- **Stepper reaction time**, **Stepper total steps**: from the stepper's specification.
- **Stepper parking extra steps** and **Force parking every restart**: the stepper is driven to zero at power-up so its position is known.
- **Micro-Stepping**: H-bridge mode only.

---

## Idle Target RPM

**Idle → Idle Target RPM from CLT**

![Idle Target RPM](img/tunerstudio/idle-target-rpm.jpg)

Idle target RPM against coolant temperature, 16 points. Used by closed loop idle and as an axis of the Idle Position table.

- A cold engine needs a higher target so it does not stall and warms up quickly.
- Bring it down to normal idle once the engine reaches operating temperature.
- Many tunes raise the target a little when very hot to help coolant circulation, as in the screenshot (110-120 °C). The screenshot values are only an example.

## Idle Position

**Idle → Idle Position from CLT vs Idle Target RPM**

Open loop valve position table (%) against CLT, with two target RPM rows. It is the base valve position in both Open Loop and Open Loop + Closed Loop mode.

How to fill it: in **Open Loop** mode, change the value at the current temperature until idle RPM gets close to the target with A/C and fans off. Repeat at several temperatures while the engine warms up. The better this table, the less work the PID has to do.

## Idle After Start Taper

**Idle → Idle After Start (Crank-to-Run) Taper vs CLT**

How long (in engine cycles) the idle valve takes to move from its cranking position to its normal idle position, against CLT. A larger value holds idle higher for a few seconds after starting, which helps cold starts. The dialog help suggests about 100 once the tune is good.

---

## Closed-loop Ignition Idle Timing

**Idle → Closed-loop Ignition idle timing**

Timing reacts much faster than the idle valve, so a timing PID is good at holding RPM against a sudden load (A/C engaging, steering, a fan starting).

| Field | Description |
|---|---|
| **Enable closed loop idle ignition timing** | Turns it on. The other fields are greyed out while it is no. |
| **Proportional gain** | Degrees per RPM away from target. Starting point from the dialog: 0.1 = 10° per 100 RPM. |
| **Integral gain**, **Derivative gain** | Start at 0 or small. |
| **Min adjustment (retard)** / **Max adjustment (advance)** | Correction limits, for example -10 / +10. |
| **Soft entry time** | Eases into closed loop when idle begins, useful with aggressive gains. |

Also enable **Separate idle ignition table** and set [Idle Ignition advance](#idle-ignition-advance) a little retarded, for example 10-14°, so the PID has room to advance timing.

## IAC PID Multiplier

**Idle → IAC PID multiplier**

An 8x8 table (RPM x load) that multiplies the idle valve PID, to compensate for a valve whose response is not linear. Shown only in **Open Loop + Closed Loop** mode with **Use IAC PID Multiplier Table** = yes.

## Coasting Idle Position

**Idle → Coasting Idle position**

Valve position curve (%) against RPM while coasting (throttle released, RPM above the idle limit). Shown when **Separate coasting idle table** is enabled. Used to reduce engine braking, or to help an engine that struggles to return to idle without dipping.

---

## Idle VE

**Idle → Idle VE**

A 4x4 VE table for idle only (RPM x load). Shown when **Separate idle VE table** is enabled. Makes it easier to tune the idle mixture without touching the main VE table around idle.

## Idle Ignition Advance

**Idle → Idle Ignition advance**

Idle timing curve against RPM, 8 points. Shown when **Separate idle ignition table** is enabled. While it is in use, the indicator in [Ignition advance](tunerstudio-ignition.md#ignition-advance) shows **Using idle ignition table**.

A common pattern: more advance a little below the target RPM (more power, no stall) and less advance above the target (less power, RPM comes back down). That way timing helps stabilise idle.

This idle table is still used in the idle area while the Second Ignition Table is active.

---

## Rotational Idle

**Idle → Rotational Idle**

![Rotational Idle](img/tunerstudio/idle-rotational.jpg)

Cuts spark, fuel or both on rotating cylinders for a "lumpy" idle sound. Experimental. This menu moved from Advanced to Idle in Mazduino firmware.

Every setting (cut mode, triggers, CLT/TPS/RPM limits, accumulators, presets, live data) is explained on the [Rotational Idle](firmware/rotational-idle.md) page. The screenshot values are only an example.

!!! note
    The **Advanced → Anti-Lag ALS** dialog also says "Also known as Rotational Idle". That is a different feature, turbo anti-lag. Rotational idle for the idle sound is in this menu.

---

## Unstable Idle? Check This

1. **Open Loop first**: if RPM cannot get close to target with Idle Position alone, the problem is not the PID. Check for vacuum leaks, the idle valve and the mixture.
2. **The valve moves**: test the idle valve output with bench test. The solenoid does not work at zero RPM.
3. **Idle is detected**: TPS with the throttle released is below **TPS threshold**, and RPM is below target + **RPM upper limit**. Otherwise the ECU treats it as coasting.
4. **Hunting (RPM rising and falling)**: lower the PID gains, raise **RPM deadzone** a little, or use the timing PID with smaller gains.
5. **RPM drops with A/C or fans**: fill **A/C adder** and **Fan #1/#2 adder**, and turn on closed-loop ignition idle timing.
6. **RPM drops when returning from coasting**: set the **Dashpot** adder and hold time, or enable **Ramp target on return to idle**.
7. **After changing Idle hardware**: the ECU has been rebooted.

---

**Previous**: [Cranking Menu](tunerstudio-cranking.md) | **Next**: [Advanced Menu](tunerstudio-advanced.md)
