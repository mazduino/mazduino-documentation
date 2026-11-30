# Controller Menu

The **Controller** menu holds tools for testing and maintaining the ECU rather than tuning the engine: output bench tests, trigger simulation, the SD card logger, serial and Bluetooth connection, a list of every pin, and a few special features (traction control, tune lock, rotary and others).

The menu is the **Controller** button at the top of the TunerStudio window. The **View** menu is covered at the end of this page.

!!! note "Values in the screenshots"
    The screenshots on this page come from a sample Mazduino LITE project. The numbers are that project's values, not recommendations.

## Menu Contents

- [ECU Stimulator](#ecu-stimulator)
- [Bench Test](#bench-test)
- [Injector Test](#injector-test)
- [Base Tunes](#base-tunes)
- [SPI Buses and SPI Devices](#spi-buses-and-spi-devices)
- [rusEFI Console](#rusefi-console)
- [SD Card Logger](#sd-card-logger)
- [Connection](#connection)
- [Outputs Diagnostic](#outputs-diagnostic)
- [Full Pinout](#full-pinout)
- [Traction Control](#traction-control)
- [K-Line](#k-line)
- [Tune Lock](#tune-lock)
- [Other Special Features](#other-special-features)
- [View Menu](#view-menu)

---

## ECU Stimulator

**Controller → ECU stimulator**

Generates a fake trigger signal, for testing the ECU on the bench without an engine.

- **Trigger Simulator**: the simulated RPM.
- **Enable internal trigger simulation**: the ECU processes a trigger generated inside the firmware, as if the engine were turning at the RPM above.
- **Enable external trigger simulation**: the trigger signal is output on the **trigger stimulator output #1/#2** and **camSimulatorPin** pins, for example to test another ECU or to wire back into the trigger inputs.
- **Disable trigger simulation**: stops the simulation.

!!! warning "Outputs run too"
    During simulation the ECU believes the engine is running: injectors, coils and the fuel pump can switch on. Unplug the injectors and coils, or make sure the fuel pump is not connected, before using simulation in a car.

For more realistic crank and cam signals on the bench, use a separate trigger simulator.

## Bench Test

**Controller → Bench test**

![Bench Test & Commands](img/tunerstudio/controller-bench-test.jpg)

Tests outputs one at a time with the engine off: coils, injectors, transmission solenoids, Lua outputs, the A/C relay and the idle valve.

- **Count**: number of pulses.
- **On Time**: how long the output is on per pulse (ms).
- **Off Time**: gap between pulses (ms).

Buttons per group:

- **Spark #1–#n**: pulses to a coil. Listen or look for the spark with the plug outside the engine and grounded.
- **Injector #1–#n**: pulses to an injector. Listen for the injector click.
- **TCU Solenoid Test**: automatic transmission solenoids.
- **Lua Out Test**: outputs driven by a Lua script.
- **Misc**: **A/C Relay**, **Idle Air Valve**, **Idle Second Air Valve**, **Stop Engine**, **Write Config**, **Reboot ECU**, **Reset to DFU**, **Reset to OpenBLT**, **No flash Burn mode**.
- **Abort test**: stops the running test.

The number of Spark and Injector buttons follows the cylinder count in the tune.

Use the bench test to check wiring before the first start: press **Injector #1** and make sure the injector that clicks is really cylinder 1's, and do the same for the coils. If the order is mixed up, fix the wiring or the output settings in the Setup menu.

!!! warning "Reset firmware settings"
    The **Reset firmware settings** button returns the whole tune to the firmware defaults. Save the tune (File → Save) before pressing it.

**Reset to DFU** puts the ECU into DFU mode for a firmware update over USB, see [DFU via USB](downloads.md#dfu-via-usb-update-firmware).

## Injector Test

**Controller → Injector test**

A compact dialog with **Iterations**, **On Time** and **Off Time**, which are the same values as **Count**, **On Time** and **Off Time** in the Bench test, plus a battery voltage gauge and a pulse counter. The pulses are started from the **Injector #n** buttons in the Bench test.

To compare injector flow, use the same pulse count for each injector and measure the fuel that comes out. Battery voltage affects flow, so keep the voltage steady during the test.

## Base Tunes

**Controller → Base Tunes**

Buttons that fill the tune with a preset. After pressing a button, reconnect TunerStudio to the ECU so the new values are read.

On the Mazduino Mega100 and Mega100-512, this dialog holds the **Speeduino pins** buttons that set the pins for the Speeduino board in use, see [Speeduino board pin presets](mazduino-mega100.md#speeduino-board-pin-presets). Other boards have no preset buttons here.

## SPI Buses and SPI Devices

**Controller → SPI Buses** and **SPI Devices**

SPI bus pins and SPI devices (such as an accelerometer). The SPI pins come preset for the board, including the SD card SPI. Do not change them. Changes apply only after an ECU restart.

## rusEFI Console

**Controller → rusEFI console**

Holds only **Engine Sniffer Threshold**: the engine sniffer (the trigger and output signal view in the rusEFI console) turns off above this RPM. The [BIGFUEL](firmware/bigfuel.md) variants have no engine sniffer.

## SD Card Logger

**Controller → SD Card Logger**

![SD Card](img/tunerstudio/controller-sd-card.jpg)

The ECU can write a datalog to a microSD card without a laptop. Not every board has an SD slot, and the Mega100-512 has no SD card logging.

**SD Card Interface:**

- **SD Card Logging**: enable.
- **CS Pin** and **SPI**: preset for the board. Do not change them.

Indicators below: **SD card present**, **SD WR**/**SD RD** activity.

**SD Card Logging:**

- The ECU starts logging when it powers up **without** USB, and USB stays disconnected for 15 seconds.
- When the ECU is powered from USB, the SD card shows up on the computer as a drive, and the ECU does not log.
- **Always start in Logging mode**: log even when USB is connected.
- **SD logger mode**: **Full MLG** (sensor and engine function log, like a TunerStudio datalog) or **Trigger** (high speed trigger log, uses a lot of space).
- **MLG logger rate**: log lines per second (Hz).
- **Trigger logger foramt**: file format for Trigger mode.

### SD Conditional Logging

Without conditions, the ECU logs the whole time the engine runs, including hours of idling and cruising. **Conditional logging** makes the ECU log only while conditions are met, for example during a dyno pull or a launch.

| Field | Description |
|---|---|
| **Conditional logging** | **enabled** to use the conditions. **disabled** = log all the time as before. |
| **Start RPM** | Logging starts at or above this RPM. |
| **Stop RPM** | Lower limit, must be below Start RPM. |
| **Stop delay** | Logging stops once RPM has stayed below Stop RPM for this long (seconds). |
| **Also require TPS above** | Extra start condition. 0 = ignored. |
| **Also require MAP above** | Extra start condition. 0 = ignored. |
| **Also require speed above** | Extra start condition. 0 = ignored. |
| **Toggle button pin** | Press-on, press-off button. When set, the button decides, not RPM. |
| **Toggle button mode** | Pin mode of the button. |

The TPS, MAP and speed conditions are checked only to start, not to stop. Each logging session goes into its own file.

**Logging state** shows why logging is or is not running: 3 = unconditional logging, 4 = logging, 5 = stop delay, 6 = waiting for RPM, 7 = waiting for the extra conditions, 8 = button OFF.

The values in the screenshot (800, 700, 30) are the firmware's starting values when the feature has never been set.

**SD commands:**

- **Mount to PC** / **Mount to ECU** / **Unmount**: moves SD card access between the computer and the ECU.
- **Format**: erases everything on the SD card.
- **Remove all fail reports**: deletes the error reports the ECU stored on the SD card. Runs only while the SD card is mounted to the ECU.

The **SD error** and **FRESULT** indicators show card errors. On an error, try formatting the card or use another card.

## Connection

**Controller → Connection**

![Connection](img/tunerstudio/controller-connection.jpg)

- **uartConsoleSerialSpeed**: baud rate of the primary serial (TTL) port. On the Mazduino Core, this port is used for Bluetooth.
- **enableKline**: see [K-Line](#k-line).
- **Calibration Secondary Serial**: the second serial port for TunerStudio, used for the Bluetooth module on boards other than the Core.
  - **tunerStudioSerialSpeed**: baud rate, must match the Bluetooth module.
  - **TX pin** / **RX pin**: keep the board defaults. Only specific USART pins work.

The serial port is opened only once when the ECU starts. After changing the baud rate, burn and then **restart the ECU**.

Pins, wiring and pairing are in [TunerStudio over Bluetooth](firmware/bluetooth.md).

## Outputs Diagnostic

**Controller → Outputs diagnostic**

Diagnostic status indicators for each ignition and injector output (for example open load or short). They carry information only when the board's output drivers report diagnostics.

## Full Pinout

**Controller → Full pinout - Output**, **Full pinout - Input**, **Full pinout - Internal**

![All IO - Outputs](img/tunerstudio/controller-pinout-outputs.jpg)

Every pin in use, gathered in one place: outputs (coils, injectors, relays, solenoids, GP PWM), inputs, and internal pins. Use these dialogs to see which pins are taken and to find a pin used by two functions at once. The feature settings themselves stay in their own menus.

One pin cannot serve two functions. On a clash, the ECU reports a pin error at start-up.

## Traction Control

**Controller → Traction Control ETB Drop**, **Traction Control Timing Adjustment**, **Traction Control Skip Ignition**

Reduces power when the driven wheels slip. It needs the wheel slip ratio, worked out from two wheel speed sensors: set this up in [Aux Sensors](tunerstudio-sensors.md#aux-sensors) (**Use Aux Speed Sensors for slip ratio** or **Use VSS As Second Wheel Speed**).

All three tables share the same axes:

- **X axis**: vehicle speed (km/h).
- **Y axis**: wheel slip ratio. 1.0 = no slip, 1.1 = 10% slip.

| Table | Content |
|---|---|
| **ETB Drop** | Electronic throttle opening reduction in %, negative values. Only on boards with ETB (Mazduino Core, Mini 6CH, Mega100). |
| **Timing Adjustment** | Timing correction in degrees. Negative values remove timing. |
| **Skip Ignition** | Percentage of ignition events skipped, for example 50% = half the sparks are skipped. |

The Skip Ignition dialog has **useHardSkipInTraction**, which picks the skip limiter traction control uses: the hard skip limiter (**yes**) or the soft one (**no**).

Start with small values, test somewhere safe, then check the result in a datalog.

## K-Line

**Controller → K-Line**

K-Line communication for some Honda engines. Not used in a normal Mazduino installation. Leave **enableKline** in the Connection dialog at **disabled**.

## Tune Lock

**Controller → Tune Lock**

Locks the tune with a pincode so it cannot be read or changed.

- **I understand ECU Locking**: must be **yes** before the pincode can be entered.
- **Tune read/write pincode**: the pincode.

!!! warning "Lost pincode"
    Unlocking works only through the rusEFI console. If the pincode is forgotten, the only way out is returning the firmware to its defaults, and the tune is lost with it. Save the tune and write down the pincode before turning this on.

## Other Special Features

The following items are only for particular engines or uses. A normal installation does not need to change them.

- **Harley**: Automatic Compression Release for Harley-Davidson engines. ACR pins, when it switches off, and test buttons.
- **Idle flow estimate** and **Idle airmass/timing equivalence**: curves for the modeled idle airflow. Enabled only when that idle model is used.
- **Rotary**: **Enable Trailing Sparks** and the trailing coil pins, for rotary engines or engines with two plugs per cylinder.
- **Torque**: **Throttle effective area**, the **Torque** table, **Torque Table Generator** and **TMF**. Engine torque estimation.
- **Help → Mazduino Help**: opens [wiki.mazduino.com](https://wiki.mazduino.com/).

On the Mazduino Mega100, this menu also shows GDI and HPFP (high pressure fuel pump) items. They are for direct injection engines and are not used on port injection engines.

## View Menu

The **View** menu holds read-only live data dialogs: internal firmware values per module, shown while the ECU is connected. The dialog names follow the firmware module names, for example:

- **fuel_computer**, **injector_model**, **wall_fuel_state**: fuel calculation.
- **ignition_state**: timing calculation.
- **trigger_central**, **trigger_state_primary**: trigger state, useful when the crank or cam signal has problems.
- **idle_state**, **closed_loop_idle**: idle state.
- **short_term_fuel_trim_state**, **long_term_fuel_trim_state**: fuel trim state.
- **launch_control_state**, **boost_control**, **ac_control**, **fan_control0/1**, **fuel_pump_control**, **main_relay**: the state of each feature.
- **live_data_rotational_idle**: [Rotational Idle](firmware/rotational-idle.md) state.

These dialogs help find out why a feature is not active. Nothing can be changed here.
