# Pit Limiter

The pit limiter holds the car at the pit lane speed while its button is on. Below the target the timing is retarded, above it sparks are cut. Fuel is never cut. This is a Mazduino firmware feature, available from firmware Nightly 5 December 2026.

Menu: **Advanced → Pit Limiter** (below Launch Control).

---

## How It Works

- **Below the target**: timing starts to come out **Timing band below target** before the target and reaches **Max timing retard** at the target. The car eases up to the limit without stuttering.
- **Above the target**: spark cut rises from 0 at the target to a full cut at target + **Cut window above target**.
- **Electronic throttle** (optional): the throttle opening is capped while limiting.
- **On release**: the timing retard and throttle cap fade out over **Ramp-out time on release**, so the car does not lurch out of the pit.

---

## Settings

### Activation

| Field | Description |
|---|---|
| **Pit Limiter** | enabled to turn it on. |
| **Button mode** | **Hold**: on only while the button is held. **Toggle**: each press turns it on or off. |
| **Activation switch pin** / **Switch pin mode** | A physical button on the ECU connector, or **CAN Switch 1–8** for a button on a dash or switch panel over CAN. For a physical button to ground choose **INVERTED PULLUP**. |
| **Indicator light output** / **Indicator light mode** | Pit limiter light output (optional). |

### Speed Limit

| Field | Description |
|---|---|
| **Pit lane speed** | The speed it holds. |
| **Timing band below target** | Timing starts to come out this far below the target and is fully retarded at the target. 0 = full retard only at the target. |
| **Cut window above target** | Spark cut rises from 0 at the target to a full cut this far above it. 0 = every spark is cut at the target. |
| **Max timing retard** | The largest timing retard, in degrees (relative to the table, not absolute timing). |
| **Throttle cap (ETB only, 0 = off)** | Electronic throttle only: largest throttle opening while limiting. 0 = throttle not capped. |
| **Ramp-out time on release** | Time for the timing retard and throttle cap to fade out after the button is released. 0 = removed at once. |

Defaults on a new tune: Pit lane speed 60 km/h, Timing band 5 km/h, Cut window 3 km/h, Max timing retard 10°. On an older tune made before this feature existed these fields read 0, so fill them in before use.

---

## Button on a Dash or Switch Panel (CAN)

There are two ways to use a button that comes over CAN.

### Option 1: CAN Switch (no script)

1. In **CAN-bus → CAN Switch inputs**, fill one slot (for example **CAN Switch 1**) with the CAN ID, byte and bit of the dash button. See [CAN Virtual Input](can-virtual-input.md).
2. In **Advanced → Pit Limiter**, choose **CAN Switch 1** as the **Activation switch pin**.
3. Choose the **Button mode** to match the dash: **Hold** when the dash sends the bit ON while the button is held or while its pit mode is on, **Toggle** when the dash sends the bit ON briefly on each press.

Set **Timeout** and **Default value** on the CAN Switch so the pit limiter turns off by itself if the dash stops sending (Default value = 0).

### Option 2: Lua

A Lua script can turn the pit limiter on with `setPitLimiterTrigger(1)` and off with `setPitLimiterTrigger(0)`. Use it when the condition is more than one bit, for example an [Analog Multi-Switch](analog-multi-switch.md#using-it-from-lua) position.

The physical button, CAN Switch and Lua can be used together: the pit limiter is on when any of them is ON.

---

## If the Speed Signal Is Lost

The pit limiter needs a speed signal: a VSS sensor, CAN VSS, or GPS. If the signal is lost while the pit limiter is on (for example a GPS losing its fix in the pit lane), the car is not let loose. The ECU holds the RPM that matched the target speed, worked out from the RPM to speed ratio over about the last 2 seconds. The pit limiter light blinks meanwhile. When the signal returns, the ECU moves back to the speed smoothly over 1 second.

If the pit limiter is switched on with no speed signal at all, the ECU holds the RPM at the moment the button was pressed.

For an M-Link GPS, the module must send at least 5 Hz. See [M-Link GPS as the speed source](../tunerstudio-canbus.md#m-link-gps-as-the-speed-source).

---

## Indicator Light

- **On**: the pit limiter is holding the speed.
- **Blinking**: the pit limiter is on but there is no speed signal, so the ECU holds the RPM.
- **Off**: the pit limiter is off.

The same state can be sent to a dash in the [pit limiter CAN frame](../tunerstudio-canbus.md#frame-base-12-pit-limiter) (base + 12, `0x20C`).

---

## Live Data

| Channel | Content |
|---|---|
| **Pit Limiter: requested** | Button, CAN Switch or Lua ON |
| **Pit Limiter: limiting** | Holding the speed now |
| **Pit Limiter: no speed signal** | No speed signal |
| **Pit Limiter: RPM fallback** | Holding RPM because the speed is lost |
| **Pit Limiter: ramp-out active** | Button just released, timing and throttle returning gradually |
| **Pit Limiter: target speed** / **RPM target** | The target in use |
| **Pit Limiter: spark skip ratio** / **timing retard** / **throttle cap** | Current correction |

---

## Pit Limiter Not Working? Check This

1. **Pit Limiter: requested** must be ON while the button is pressed. If not, check the pin and pin mode, the CAN Switch slot, or the Lua script.
2. **Pit Limiter: no speed signal** staying ON means the ECU reads no speed. Check the VSS sensor or CAN VSS.
3. Timing retard only shows when **Max timing retard** is above 0, and spark cut only happens above the target.
