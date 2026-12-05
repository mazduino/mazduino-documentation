# Analog Multi-Switch

Analog multi-switch reads several switch positions from **one analog input**. For example a rotary switch to select a map, launch RPM, or traction control mode. Each switch position produces a different voltage, and the ECU converts that voltage into a position number.

There are **4 independent analog multi-switches**. Each one uses one analog input and can read up to 16 positions.

Menu location:

- TunerStudio: **Advanced → Analog multi-switch → Analog multi-switch 1–4**
- Mazduino Tuner: **Inputs → Multi position switch**

---

## How It Works

Each switch has a 16-point curve:

- **Voltage** (X axis): the voltage measured at each position.
- **Position** (Y axis): the position number reported for that voltage.

The ECU reads the voltage, looks up its value in the curve, then rounds to the nearest position. A voltage that falls between two points is rounded to the closer position, so the boundary between positions is halfway between the two measured voltages.

To keep it from flickering because of noise, the voltage is averaged with the previous reading, and a new position is only used after it has been read the same twice in a row.

You do not need to know the resistor values inside the switch. Just measure the voltage at each position and enter it in the curve.

---

## Initial Curve Values

Starting with firmware **Nightly 20 November 2026**, the curve is already filled with initial values when the ECU configuration is still default: positions 0–15 spread evenly over 0–5 V.

| Position | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Voltage | 0.00 | 0.34 | 0.66 | 1.00 | 1.34 | 1.66 | 2.00 | 2.34 | 2.66 | 3.00 | 3.34 | 3.66 | 4.00 | 4.34 | 4.66 | 5.00 |

These values are only a starting point. Replace them with the voltages measured from your switch.

!!! note "Tune from older firmware"
    Tunes made with firmware before Nightly 20 November 2026 store a curve that is all 0. A firmware update does not change the tune, so the curve stays 0 and the switch will not read any position. Fill in the curve manually, or copy the values from the table above as a start.

---

## Setup

1. Connect the switch to one of the unused analog inputs.
2. Open **Analog multi-switch 1**, select that input in **Analog input**, then burn.
3. Turn the switch to each position and write down the **Voltage** value in the dialog.
4. Fill in the curve: the **Voltage** column with the recorded voltages, the **Position** column with the position numbers.
5. Burn, then turn the switch again and make sure **Position** matches.

### Switches with Fewer than 16 Positions

The curve always has 16 points, and **Voltage must increase from left to right**. For a switch with fewer positions, fill in the first points according to the switch positions. Fill the remaining points with voltages that keep increasing up to 5.00 V, with Position equal to the last position.

Example 4-position switch:

| Position | 1 | 2 | 3 | 4 | 4 | 4 | ... | 4 |
|---|---|---|---|---|---|---|---|---|
| Voltage | 0.50 | 1.70 | 2.90 | 4.10 | 4.30 | 4.50 | ... | 5.00 |

With this curve, a voltage below 1.10 V reads as position 1, between 1.10 V and 2.30 V as position 2, and so on.

---

## Using the Switch Position

The analog multi-switch only **reads** the switch position. The position does not change anything in the ECU by itself. It is used in one of these ways.

| Way | For |
|---|---|
| Gauge and datalog | Seeing the switch position on the TunerStudio or Mazduino Tuner dashboard, and recording it in the log |
| [Position pins](#position-pins) | Turning a feature on straight from one position, without Lua: launch, pit limiter, second tables, and any other feature with a switch pin field |
| [CAN Output](can-output.md) | Sending the position to a dash or another module over CAN (channel **Analog multi-switch position 1–4**) |
| Lua | Changing what the ECU does by position: timing, fuel, and more |

### Position Pins

!!! note "Firmware version"
    Position pins and the **Position pins** field are in Mazduino FW firmware newer than Nightly 2026-12-05.

Every switch position shows up as a pin in the switch input pin list, the same way CAN Switch 1–8 do. The name is **Multi-Switch N Pos P**: N is the switch number (1–4), P the position number (0–15). That makes 64 pins, 16 for each switch.

Example: a rotary switch on Analog multi-switch 1, with position 3 used for launch. In the launch pin field, choose **Multi-Switch 1 Pos 3**.

How the pins behave is set per switch in the **Position pins** field (Analog multi-switch 1–4 dialog):

| Position pins | Pin is on | Suits |
|---|---|---|
| **Momentary** (default) | While the switch is in that position | A rotary mode selector: one function per position |
| **Latch** | Flips on/off each time the switch **moves into** that position | Push buttons that each give a different voltage, such as steering wheel buttons |

Notes on Latch:

- After the ECU powers up, every position pin is off. The first position read is only noted and does not change a pin, so the switch position at key-on does not turn a feature on by itself.
- A pin flips when the switch moves **into** its position from another one. Staying in the same position changes nothing.
- Latch states are not saved. After the ECU powers off, they all go back to off.
- Setting **Position pins** to Momentary, or **Analog input** to NONE, also puts every position pin of that switch back to off.

If a feature has its own Hold/Toggle choice (for example the Pit Limiter), use **Momentary** + **Hold** for a rotary switch, or **Momentary** + **Toggle** for a push button. Latch is useful for features that only know "pin is on".

### Live Data Channels

| Channel | Content |
|---|---|
| `analogMultiSwitchPosition1` – `4` | Switch position number |
| `analogMultiSwitchVoltage1` – `4` | Input voltage after averaging |

If **Analog input** is set to NONE, the position and voltage read 0.

### Using It from Lua

Scripts go in **Advanced → Lua**. Lua is not available on the Mega100-512.

**Timing mode selector.** A 4-position rotary switch adds or removes timing, for example for different fuels:

```lua
-- position 1..4 -> timing added (degrees)
local timingByPos = { [1] = -4, [2] = 0, [3] = 2, [4] = 4 }

function onTick()
  local pos = getOutput("analogMultiSwitchPosition1")
  setTimingAdd(timingByPos[pos] or 0)
end
```

**Mixture selector.** The switch position multiplies the fuel:

```lua
-- position 1..3 -> fuel multiplier
local fuelByPos = { [1] = 1.00, [2] = 1.05, [3] = 1.10 }

function onTick()
  local pos = getOutput("analogMultiSwitchPosition1")
  setFuelMult(fuelByPos[pos] or 1.0)
end
```

To simply turn the pit limiter or launch on from one position, use the [position pins](#position-pins); Lua is not needed.

Other Lua functions often used: `setIdleRpm`, `setEtbAdd`, `setBoostTargetAdd` (when the board has boost control). Test every position at idle before using it on the road.

---

## Not Reading? Check This

1. **Analog input** is selected and the tune has been burned.
2. **Voltage** in the dialog changes when the switch is turned. If it does not change, check the wiring and the selected input.
3. The curve is not all 0 (see [Tune from older firmware](#initial-curve-values)).
4. The Voltage column in the curve increases from left to right, with no value that goes down.
5. The voltages between positions are not too close together. Leave a gap of at least about 0.2 V so noise does not move the position.
