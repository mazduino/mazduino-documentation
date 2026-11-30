# Map Switching: Second Table and Blend Table

With map switching, one ECU can run more than one map. For example a street
map and a race map, gasoline and E85, or less timing in first gear.

There are two ways, and both can be used together:

| | **Second table** | **Blend table** |
| :--- | :--- | :--- |
| What it does | **Replaces** the main table with a second table | **Adds or removes** a little from the main table |
| Good for | Two maps that are really different | Small corrections in certain conditions |
| Picked by | An ON/OFF switch (a wired switch or a CAN Switch), or a sensor value | A sensor value (for example gear, temperature, Ethanol %) |
| Available for | VE and Ignition | VE, Ignition, Target AFR, Boost |

## Contents

- [Second table: switch maps with a switch](#second-ve-table-dan-second-ignition-table)
- [Second table: blend gradually from a sensor](#second-table-blend)
- [Blend table: small corrections to the main table](#blend-table)
- [Examples](#contoh)
- [If it does not work](#troubleshooting)

## Second table: switch maps with a switch {#second-ve-table-dan-second-ignition-table}

The ECU has two second tables:

- **Second VE Table**: fuel, in **Fuel → Second VE Table**.
- **Second Ignition Table**: timing, in **Ignition → Second Ignition Table**.

In Mazduino Tuner: **Tuning → Extra fuel tables → Second fuel table** and
**Tuning → Extra ignition tables → Second ignition table**.

With the switch **ON**, the ECU uses the second table fully. With the switch
**OFF**, the ECU goes back to the main table.

### Setting it up

1. Open **Fuel → Second VE Table** and fill in:

    | Field | Value |
    | :--- | :--- |
    | **Second VE table input pin** | The switch pin, or **CAN Switch N** for a switch on the dash |
    | **Second VE table input mode** | See the table below |
    | **Blend parameter** | **Zero** |

2. Open **Ignition → Second Ignition Table** and fill in the same: **Second
   Ignition table input pin**, **Second Ignition table input mode**, and
   **Blend parameter** = Zero.
3. Fill in the second tables. They start as a copy of the main tables, so
   change only the parts that must differ.
4. **Burn**. No need to power the ECU off.

Choosing the **input mode**:

| Switch | Input mode |
| :--- | :--- |
| A wired switch that connects the pin to ground when ON | **INVERTED PULLUP** |
| A CAN Switch from the Racedash Pro or another CAN device | **DEFAULT** |

- Fuel and ignition **can share the same switch**, so one button moves both.
  You can also use only one of them (timing only, for example).
- The second tables have their own RPM and load axes. If you change the axes
  of the main table, the second table's axes do not follow.

### Using a button on the Racedash Pro

First set up one switch on the dash and one row in **CAN Switch inputs**, as
in [Racedash Pro Switch Panel](racedash-switch-panel-ecu.md). For this
button:

- Mode on the dash **SWITCH**, so one press turns it ON and the next press
  turns it OFF.
- In CAN Switch inputs: **Timeout** 1.0 and **Default value** 0. If the dash
  shuts down or the CAN wire comes loose, the ECU goes back to the main table.
- An address not used by the default buttons: CAN ID `0x100`, Byte 1, Bit 2.

### Checking which table is active

The Second VE Table and Second Ignition Table dialogs have an indicator that
shows the table in use: **Primary VE table** or **Second VE table**, and
**Primary Ignition table** or **Second Ignition table**.

### Things to keep in mind

- **The change is instant, with no transition.** If the switch is flipped at
  wide open throttle and the two tables differ a lot, the engine can jerk.
  Flip the switch at light load, or keep the two tables not too far apart.
- **At idle**: if **Separate idle VE table** or **Separate idle ignition
  table** in the Idle menu is on, the idle table is still used at idle. The
  difference between the two maps shows once the throttle opens.
- **Other corrections still apply**: temperature corrections, blend tables
  and the rest are still added to the active table.
- If a dialog does not show, check that injection (for VE) or ignition (for
  Ignition) is enabled.

!!! note "Older firmware"
    - Before Nightly 20 November 2026: the second table switch is not read
      correctly, and the table does not change even with the switch ON.
    - Before Nightly 21 November 2026: burning a second table with the engine
      running stops the engine. Burn only with the engine off.

    Update the firmware to a newer version.

## Second table: blend gradually from a sensor {#second-table-blend}

Without a switch, the second table can also be blended gradually with the main
table following a sensor value. The most common example is a flex fuel sensor,
so the map moves slowly from gasoline to E85 with the ethanol content.

1. Leave the **input pin** empty (NONE).
2. Pick the sensor in **Blend parameter**, for example **Ethanol (Flex) %**.
3. Fill in the **blend bias** curve: how many percent of the second table is
   used at each sensor value.

| Bias | Result |
| :---: | :--- |
| 0% | Main table only |
| 50% | Halfway between the main table and the second table |
| 100% | Second table only |

Example curve for flex fuel: Ethanol 10% → bias 0%, Ethanol 85% → bias 100%.

If the input pin is set and the switch is ON, the second table is used fully
and the bias curve is ignored.

## Blend table: small corrections to the main table {#blend-table}

A blend table does not replace the main table. It only holds an **addition or
reduction** applied to the main table in certain conditions.

| Blend table | Menu | Table value means |
| :--- | :--- | :--- |
| VE blend 1–4 | **Fuel → VE blend tables** | % VE: `+5` = VE up 5%, `-5` = down 5% |
| Ignition blend 1–4 | **Ignition → Ignition blend tables** | Timing degrees: `+2` = 2° more advance, `-2` = 2° less |
| Target AFR adder 1–2 | **Fuel → Target AFR adder tables** | Added to the target AFR |
| Boost blend | **Advanced → Boost blend tables** | Added duty or boost target |

### Setting it up

1. Open the blend settings dialog (for example **VE blend 1 settings** or
   **Ignition blend 1 bias**) and pick the **Blend parameter**: the source
   that decides when the correction is used, for example **Gear (detected)**,
   **CLT**, **Ethanol (Flex) %**, **Vehicle speed** or **Aux Linear 1**. The
   blend table can be filled in only after a Blend parameter is picked.
2. Fill in the **bias** curve: how many percent of the blend table is used at
   each parameter value. 0% = not used, 100% = fully used.
3. Leave **Y axis override** at **Zero**, so the blend table uses the same
   load axis as the main table.
4. Fill in **blend table N** with the correction you want, then **Burn**.

Example: a blend table value of `+10` with bias 50% adds `+5`.

!!! note "A blend table cannot be picked directly by a switch"
    Blend parameter only lists sensor values, not an ON/OFF switch or a CAN
    Switch. To switch maps with a button, use the
    [Second table](#second-ve-table-dan-second-ignition-table).

## Examples {#contoh}

### Street map and race map on one button

- Main tables: the street map.
- Second VE Table and Second Ignition Table: the race map.
- Input pin of both tables: the same switch (a wired switch or a CAN Switch
  from the dash).

### Gasoline and E85 automatically from a flex fuel sensor

- Main tables: the gasoline map. Second tables: the E85 map.
- Blend parameter of both tables: **Ethanol (Flex) %**, with a bias curve as
  in the example [above](#second-table-blend).

### Less timing in first gear

- **Ignition blend 1**, Blend parameter **Gear (detected)**. Gear detection
  must already be set up so the gear value is read.
- Bias curve: gear 1 = 100%, gear 2 and up = 0%.
- Fill the blend table with `-3` in the high-load area and `0` elsewhere.

## If it does not work {#troubleshooting}

1. **The table does not change with the switch ON**:
    - Check the **input pin** and **input mode** (switch to ground: INVERTED
      PULLUP; CAN Switch: DEFAULT).
    - For a CAN Switch, first check that the switch is read, with another
      feature or the indicator in the dialog. See
      [If it does not work on the Switch Panel page](racedash-switch-panel-ecu.md#troubleshooting).
    - Firmware older than Nightly 20 November 2026: update it.
2. **The indicator says Second, but the engine feels the same**: the second
   table is still a copy of the main table, or the engine is idling with a
   separate idle table on.
3. **The blend table is grayed out**: Blend parameter is still Zero.
4. **The blend has no effect**: the bias curve is still 0% at the current
   parameter value, or the blend table is still 0 in the RPM and load area in
   use.
5. **Changes are lost after the ECU powers off**: they were not **Burned**.
