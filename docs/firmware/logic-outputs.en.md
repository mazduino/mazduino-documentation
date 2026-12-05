# Logic Outputs

A logic output turns on and off by itself from one to four conditions on ECU live values, without Lua. There are 8 logic outputs. Each one can:

- drive an **output pin** for a relay or a lamp, with an optional flashing light;
- act as a **switch input** named **Logic Output 1–8** in every switch pin list, for any feature that has a switch pin (launch, pit limiter, second table, manual fan, and more);
- be a **live value** that other logic outputs and [CAN Output](can-output.md) can read;
- turn on a [CAN Output](can-output.md) with Enable mode **Enabled via Logic output**.

Menu location: **Advanced → Logic outputs → Logic output 1–8** (below Analog multi-switch).

!!! note "Firmware version"
    Logic outputs are in Mazduino FW firmware newer than Nightly 2026-12-05.

---

## How It Works

1. Each condition compares one live value with a number (*RPM above 3000*), or with another live value (*AFR above Target AFR + 0.5*).
2. Conditions 1–4 are combined as set in **Conditions**.
3. The result can be flipped with **Inverted**.
4. **On delay** and **Off delay** wait before the output actually turns on or off.
5. Logic outputs are evaluated 20 times per second.

A value that is not valid, for example a sensor that is not fitted or has an error, makes its condition **false**.

The dialog shows a **Logic output N ON/OFF** lamp at the bottom, green while on.

---

## Settings

| Field | Description |
|---|---|
| **Enabled** | Turns this logic output on. When off, the output and its pin are always off. |
| **Output pin** | The pin it drives. Leave it at **NONE** if the logic output is only used as a switch input or for a CAN Output. |
| **Output pin mode** | Pin polarity, the same as other outputs. |
| **Light** | **Steady**, or **Flash 1 Hz / 2 Hz / 5 Hz** for a warning lamp. Flashing only changes the output pin; the switch input and live data stay on steadily. |
| **Conditions** | Which conditions are used and how they combine, see [Conditions](#conditions). Unused conditions are greyed out. |
| **Live value** | The value the condition reads: RPM, CLT, TPS, MAP, speed, gear, AFR, CAN switch 1–8, Analog multi-switch position, another logic output, and more. The list is the same as the value list in CAN Output. |
| **Is** | How to compare, see the table below. The choices ending in **live value** compare with another live value. |
| **Other live value** | The live value to compare with, only for the **live value** choices. |
| **Value** | The number to compare with, in the unit of that live value. For the **live value** choices, it is added to Other live value (an offset, can be negative; 0 compares directly). |
| **Hysteresis** | See the table below. |
| **Inverted** | On when the condition result is false, off when it is true. |
| **On delay** | The condition must be true for this long before the output turns on (0–60000 ms). |
| **Off delay** | The condition must be false for this long before the output turns off (0–60000 ms). |

### Conditions

| Choice | Conditions used | On when |
|---|---|---|
| **1** | 1 | condition 1 is true |
| **1 and 2**, **1 or 2** | 1–2 | both are true / either is true |
| **1 turns on, 2 turns off** | 1–2 | turns on when condition 1 is true, stays on until condition 2 is true |
| **1 and 2 and 3**, **1 or 2 or 3** | 1–3 | all are true / any is true |
| **(1 or 2) and 3**, **(1 and 2) or 3** | 1–3 | as the brackets say |
| **1 and 2 turn on, 3 turns off** | 1–3 | turns on when conditions 1 and 2 are true, stays on until condition 3 is true |
| **1 and 2 and 3 and 4**, **1 or 2 or 3 or 4** | 1–4 | all are true / any is true |
| **(1 or 2) and (3 or 4)**, **(1 and 2) or (3 and 4)** | 1–4 | as the brackets say |
| **(1 or 2) and 3 and 4**, **(1 or 2 or 3) and 4** | 1–4 | as the brackets say |

With the *turns on … turns off* choices, if the turn-on and turn-off conditions are true together, the output is off.

### Comparisons and Hysteresis

| Is | True when | Hysteresis |
|---|---|---|
| **above** | value > Value | Once true, stays true until the value drops to Value − Hysteresis |
| **below** | value < Value | Once true, stays true until the value rises to Value + Hysteresis |
| **at or above** | value ≥ Value | Like above |
| **at or below** | value ≤ Value | Like below |
| **equal to** | value equals Value | A difference up to Hysteresis counts as equal. Use 0 for whole numbers such as gear, switch position or a 0/1 state |
| **not equal to** | value differs from Value | The opposite of equal to |
| **… live value** | as above, with Other live value + Value as the limit | As above |

Hysteresis keeps the output from flickering when the value sits right on the limit. Example: CLT **above** 95 with Hysteresis 5 turns on above 95 °C and only turns off at 90 °C.

---

## Examples

### Extra fan relay

| Field | Setting |
|---|---|
| Output pin | the fan relay pin |
| Live value / Is / Value | CLT / at or above / 98 |
| Hysteresis | 4 |
| Off delay | 10000 ms |

The fan turns on at 98 °C, turns off below 94 °C, and keeps running for 10 seconds after that.

### Oil warning lamp

| Field | Setting |
|---|---|
| Output pin | the lamp pin |
| Light | Flash 2 Hz |
| Condition 1 | Oil pressure / below / 100 |
| Conditions | 1 and 2 |
| Condition 2 | RPM / above / 1500 |
| On delay | 1000 ms |

The lamp flashes when oil pressure stays below 100 kPa with the engine above 1500 RPM for 1 second, so it does not come on at idle or while cranking.

### Launch only while the car is stopped

Set logic output 1: condition 1 **CAN switch 1 / equal to / 1**, **Conditions** = **1 and 2**, condition 2 **Vehicle speed / below / 5**. Then in **Launch Control**, pick **Logic Output 1** as the launch switch pin with pin mode DEFAULT. The CAN button only arms launch while the car is below 5 km/h.

### Water spray with set and reset

Condition 1 **MAP / above / 180**, **1 turns on, 2 turns off**, condition 2 **MAP / below / 120**. The pump turns on when boost passes 180 kPa and stays on until MAP drops below 120 kPa.

### Lean mixture warning

Condition 1 **AFR / above live value / Target AFR / 0.8**, **Conditions** = **1 and 2 and 3**, condition 2 **MAP / above / 150**, condition 3 **RPM / above / 3000**, On delay 300 ms, Light Flash 5 Hz. The lamp flashes when AFR is 0.8 leaner than the target for 0.3 seconds while boost is above 150 kPa and RPM above 3000.

---

## Storage

Logic outputs are stored in a settings page of their own, separate from the main tune. An older tune still reads intact after a firmware update, and all logic outputs start off. Settings from an earlier build that had only two conditions per logic output do not carry over to the four-condition version: every logic output goes back to off and needs setting again. Changes take effect right away; press **Burn** to save them in the ECU. Like the main tune, the flash write waits for the engine to stop. Logic output settings are saved in the TunerStudio project's tune file (.msq) too.

---

## See Also

- [CAN Virtual Input](can-virtual-input.md): CAN buttons as switches, including Latch mode
- [Analog Multi-Switch](analog-multi-switch.md): rotary switch positions as switch pins
- [CAN Output](can-output.md): sends values on CAN, and can be turned on by a logic output
