# Mazduino Mega100

## Overview

The Mazduino Mega100 is an **STM32F407** MCU board with the same size and headers as the Arduino Mega 2560. It plugs into the Arduino Mega socket on a Speeduino board in place of the Arduino Mega, so an existing Speeduino board can run the **rusEFI Mazduino** firmware.

With the Mega100, a Speeduino board gets a 168 MHz ARM Cortex-M4 MCU, USB, a microSD slot, CAN bus, and rusEFI firmware features such as Lua, boost, VVT, launch control and data logging. Injector, coil, trigger, sensor and output pins are set from TunerStudio with a single preset button for the Speeduino board in use.

This documentation follows the **Mega100 v1.3** hardware (Mega converter v1.3).

![Mazduino Mega100 front view](img/mega100/mega100-front.jpeg)

*Render of rev1.2. The component layout on v1.3 may differ slightly.*

## Firmware Variants

There are two firmware builds, chosen by the STM32 chip fitted:

| Firmware | Chip | Flash | Notes |
|----------|------|-------|------------|
| `mazduino-mega100` | STM32F407VGT6 | 1 MB | Full features: Lua, ETB, traction control, software knock, SD card logging, automatic transmission (TCU) |
| `mazduino-mega100-512` | STM32F407VET6 | 512 KB | Reduced features to fit: no Lua, ETB, traction control, software knock, SD card logging, boost, launch, anti-lag, VVT, speed sensor, alternator, main relay or TCU |

A full feature comparison per board is in [FEATURES.md](https://github.com/mazduino/mazduino-fw/blob/master/boards/FEATURES.md). Mega100 and Mega100-512 have no [BIGFUEL](firmware/bigfuel.md) variant.

Mazduino recommends the rusEFI Mazduino firmware from the [Downloads](downloads.md) page. Speeduino firmware is also available for the 1 MB Mega100, but it is still **pre-release and not yet tested on hardware**. Mega100-512 is not supported by the Speeduino firmware. See [Speeduino Firmware](downloads.md#firmware-speeduino).

## Buffered and Unbuffered Versions

The Mega100 comes in two versions. The difference is the voltage of the digital outputs (D pins) that drive the injectors, coils and other outputs on the Speeduino board:

| Version | Digital output | Notes |
|-------|----------------|------------|
| Buffered | 5V | Outputs raised to 5V like the Arduino Mega |
| Unbuffered | 3.3V | Outputs directly from the MCU |

The Arduino Mega outputs 5V, and some Speeduino boards use MOSFETs that need a 5V gate to turn fully on. For the **unbuffered** version, replace those MOSFETs with logic-level types that turn fully on at a 3.3V gate.

!!! warning "MOSFET not fully on"
    A 5V-gate MOSFET driven with only 3.3V does not turn fully on, so the MOSFET can get hot and the output may not work correctly. Check the datasheet of the MOSFETs on your Speeduino board before using the unbuffered version.

The word "buffer" here refers to the digital outputs. The A0–A15 analog inputs have their own buffer (see Hardware Features).

The v1.3 schematic used for this page is the unbuffered version.

## Hardware Features

- **STM32F407** MCU (ARM Cortex-M4, 168 MHz), 8 MHz crystal and 32.768 kHz RTC crystal
- Same size and headers as the Arduino Mega 2560, fits straight into the Speeduino board socket
- **16 analog inputs** (A0–A15) with buffers and voltage dividers, so 0–5V sensor signals are safe for the 3.3V MCU
- **USB Type-B** for TunerStudio and firmware updates (DFU), with ESD protection and a polyfuse
- **microSD slot** for data logging (SPI3)
- **CAN bus** with an on-board transceiver
- **RESET** and **BOOT** buttons to enter DFU mode
- **SWD** header for ST-Link
- Power LED and status LED
- On-board 3.3V regulator, fed from the Speeduino board's 5V supply

## Connectors and Headers

### Arduino Mega Header

![Mazduino Mega100 back view with pin labels](img/mega100/mega100-back.jpeg)

The labels on the back of the board show each header pin name and its STM32 pin.

!!! warning "The D18 and D19 labels on the board are swapped"
    Use **D18 = PD4** and **D19 = PD3**.

All Arduino Mega headers (D0–D53, A0–A15, power) are in the same positions as on the Arduino Mega 2560. Some pins differ:

- **D21** and **D46** are not connected to the MCU.
- **D43** (PB7) is used by the board status LED. Connect nothing to it, see
  [Status LED](#led-status).
- **A0–A15** are inputs only. Because they go through a buffer, the analog pins cannot be used as outputs.
- On the 10-pin header next to D8–D13, the **SDA** and **SCL** positions carry **CANH** and **CANL**, and the **AREF** position is not connected. Make sure the Speeduino board does not connect anything to the SDA/SCL pins on that header.

### CAN Bus

CANH and CANL are available on the 2-pin header **J11** (pin 1 CANL, pin 2 CANH), and also on the SDA/SCL positions of the 10-pin header described above. The transceiver is already on the board, so CAN wires from a dash, wideband or other device connect directly to CANH/CANL. CAN settings are in [CAN Bus Configuration](tunerstudio-canbus.md).

### SWD (J10)

| Pin | Function |
|-----|--------|
| 1 | 3.3V |
| 2 | SWDIO |
| 3 | SWCLK |
| 4 | GND |

### Buttons and LEDs

| Component | Function |
|----------|--------|
| RESET | Restarts the MCU |
| BOOT | Hold during reset or while plugging in USB to enter DFU mode |
| Power LED (upper) | On when 5V supply is present |
| Status LED (lower, **Signal**) | Shows the state of the firmware, see below |

<a id="led-status"></a>

### Status LED

| **Signal** LED | Meaning |
|---|---|
| On all the time | Running normally |
| Off | A critical error, or the firmware is not running |

This LED does not blink.

!!! warning "Connect nothing to D43"
    D43 switches on at a critical error, and for a moment every time the ECU
    starts. A coil or idle valve on this pin would switch on too.

Check your Speeduino board:

| Speeduino board | Uses D43 for | What to do |
|---|---|---|
| 01-05 MX5 PNP | Coil 2 | There is no preset for this board. Do not connect the coil to D43. |
| DIY-EFI CORE4 v1.0 | Second wire of a two-wire idle valve | Leave that wire off the valve. The preset leaves the pin empty, but the wire is still connected on the board. |
| v0.2, v0.4, BMW PnP | Reset control | Nothing. This function is not used. |

## Installing on a Speeduino Board

1. Turn off the Speeduino board, then remove the Arduino Mega from its socket.
2. Fit the Mega100 in the same socket, facing the same way as the Arduino Mega. Make sure every pin goes in and none are offset.
3. Flash the `mazduino-mega100` firmware (or `mazduino-mega100-512` for the 512 KB chip) over USB DFU or ST-Link. See the Flashing section on the [Downloads](downloads.md) page.
4. Open TunerStudio with the `.ini` file from the same firmware bundle.
5. Apply the pin preset for your Speeduino board (see the next section).

## Speeduino Board Pin Presets

Injector, coil, trigger, sensor and output pins differ between Speeduino boards. The firmware provides presets that fill them all in at once.

In TunerStudio, open **Controller → Base Tunes**, then press the **Speeduino pins** button that matches your board. Presets are available for Speeduino v0.2, v0.3, v0.4, 96-97 MX5 PNP, NA6 MX5 PNP, UA4C, and several other Speeduino boards. The full list is shown in that menu.

TunerStudio shows pins by their MCU pin name, not the Arduino Mega pin number. For example, D12 shows as `PA8`. See the [Arduino Mega Pin to MCU Pin Table](#tabel-pin).

When the button is pressed, the ECU saves the new pins immediately. Reconnect TunerStudio so it reads the new values, then turn the ECU off and on again.

A preset fills in:

- Injectors 1–4 and coils 1–4
- Trigger (crank) and cam inputs, or the second trigger for boards that use one
- TPS, MAP, IAT, CLT, O2, battery voltage and baro
- Fuel pump, tach, fan, idle, boost and VVT
- Idle stepper driver, VSS, flex fuel and launch, if the board has them

A preset clears the old pins on the Mega header before filling in the new ones, so no pins are left over from another board. Pins that the Speeduino board does not have are left empty. After a preset is applied, pins can still be changed manually in TunerStudio.

New firmware uses the **Speeduino v0.4** preset as the default.

!!! note "01-05 MX5 PNP board"
    There is no preset for the 01-05 MX5 PNP, because coil 2 on that board is on D43 (status LED) and injector 2 is on D46 (not connected).

## Pin Mapping Examples

Two examples of preset results. The header pin is the pin number on the Arduino Mega header, and the STM32 pin is the name shown in TunerStudio. All pins are in the [Arduino Mega Pin to MCU Pin Table](#tabel-pin), for example D12 = `PA8`.

### Speeduino v0.4

| Function | Header pin | STM32 pin |
|--------|------------|-----------|
| Injector 1 | D8 | PD8 |
| Injector 2 | D9 | PD9 |
| Injector 3 | D10 | PD10 |
| Injector 4 | D11 | PD11 |
| Coil 1 | D40 | PE2 |
| Coil 2 | D38 | PE3 |
| Coil 3 | D52 | PC13 |
| Coil 4 | D50 | PE7 |
| Trigger (crank) | D19 | PD3 |
| Cam | D18 | PD4 |
| TPS | A2 | PA2 |
| MAP | A3 | PA3 |
| IAT | A0 | PA0 |
| CLT | A1 | PA1 |
| O2 1 | A8 | PB0 |
| Battery voltage | A4 | PA4 |
| Baro | A5 | PA5 |
| Fuel pump | D45 | PE11 |
| Tach | D49 | PE8 |
| Fan | D47 | PE9 |
| Idle 1 | D5 | PB13 |
| Idle 2 | D6 | PB14 |
| Boost | D7 | PB15 |
| VVT 1 | D4 | PB12 |
| Stepper direction | D16 | PB10 |
| Stepper step | D17 | PB11 |
| Stepper enable | D24 | PA15 |
| Flex fuel | D2 | PD7 |
| Launch | D51 | PB8 |

O2 2 and VSS are not filled in by this preset. D16/D17 are used by the stepper driver, so the Bluetooth port is off. Pin A3 is used for MAP, so software knock cannot be used.

### UA4C

| Function | Header pin | STM32 pin |
|--------|------------|-----------|
| Injector 1 | D8 | PD8 |
| Injector 2 | D7 | PB15 |
| Injector 3 | D6 | PB14 |
| Injector 4 | D5 | PB13 |
| Coil 1 | D35 | PE15 |
| Coil 2 | D36 | PE4 |
| Coil 3 | D33 | PD13 |
| Coil 4 | D34 | PE5 |
| Trigger (crank) | D19 | PD3 |
| Cam | D18 | PD4 |
| TPS | A3 | PA3 |
| MAP | A0 | PA0 |
| IAT | A5 | PA5 |
| CLT | A4 | PA4 |
| O2 1 | A1 | PA1 |
| O2 2 | A9 | PB1 |
| Battery voltage | A2 | PA2 |
| Baro | A7 | PA7 |
| Fuel pump | D23 | PC8 |
| Tach | D22 | PC9 |
| Fan | D24 | PA15 |
| Idle 1 | D9 | PD9 |
| Idle 2 | D10 | PD10 |
| Boost | D12 | PA8 |
| VVT 1 | D11 | PD11 |
| Stepper direction | D32 | PD12 |
| Stepper step | D31 | PD15 |
| Stepper enable | D30 | PD14 |
| VSS | D2 | PD7 |
| Launch | D37 | PE14 |

Flex fuel is not filled in by this preset. D16/D17 are not used, so the Bluetooth port stays available. Pin A3 is used for TPS, so software knock cannot be used.

## Feature Notes

### Bluetooth

The TunerStudio Bluetooth port is on D16 (TX, PB10) and D17 (RX, PB11). Many Speeduino boards use D16/D17 for the idle stepper driver, including Speeduino v0.4. With such a preset, the Bluetooth port is turned off automatically. Wiring details are in [Bluetooth](firmware/bluetooth.md).

### Software Knock

Software knock reads pin **PA3**, which is **A3** on the Mega header. On presets that use A3 for a sensor, for example MAP on Speeduino v0.4 or TPS on UA4C, leave knock turned off.

### SD Card

The `mazduino-mega100` firmware uses the on-board microSD slot for data logging. The `mazduino-mega100-512` firmware has no SD card logging.

<a id="tabel-pin"></a>

## Arduino Mega Pin to MCU Pin Table

TunerStudio shows pins by their MCU pin name, for example D12 = `PA8` and A1 = `PA1`. Use this table when changing pins manually.

### Sensor Pins Shown as INVALID

<a id="mazduino-tuner-alpha3"></a>

!!! warning "Mazduino Tuner 0.1.0-alpha.3: careful with Restore"
    **Install [Mazduino Tuner 0.1.0-alpha.4](https://github.com/mazduino/mazduino-tuner/releases/tag/v0.1.0-alpha.4) first, then update the firmware.** It no longer changes sensor pins to `INVALID`. The button choices by firmware date below still apply. With old firmware from before 2026-08-20, check the sensor pins in alpha.4 too: they hold the Speeduino v0.4 defaults.

    - **Old firmware 2026-08-20 or newer:** choose **Keep what the ECU has now**.
    - **Old firmware before 2026-08-20:** choose **Restore the tune from before the update**, do not start the engine, then choose the sensor pins again.

    If the dialog **The tunes in Mazduino Tuner and in the ECU are not the same**
    appears (also when you open an old project), copy the project file first,
    because **Use the ECU tune** overwrites it with what the ECU holds. Then:

    - Old firmware 2026-08-20 or newer, or the tune is already back through Restore: choose **Use the ECU tune**.
    - Old firmware before 2026-08-20 and the tune is not back yet: choose **Send the Mazduino Tuner tune to the ECU**, do not start the engine, then choose the sensor pins again.

    The highlighted button, **Send the Mazduino Tuner tune to the ECU**, does the
    same as Restore.

    In alpha.3, Restore and Send set the sensor pins to `INVALID` and save them at once.
    After using either one:

    1. Do not start the engine.
    2. Choose the pins again for your Speeduino board:

        | Input | Speeduino v0.4 | UA4C |
        |---|---|---|
        | CLT | `PA1` | `PA4` |
        | IAT | `PA0` | `PA5` |
        | MAP | `PA3` | `PA0` |
        | TPS | `PA2` | `PA3` |
        | Battery voltage | `PA4` | `PA2` |
        | AFR | `PB0` | `PA1` |
        | AFR 2 | - | `PB1` |
        | Barometer | `PA5` | `PA7` |
        | Launch (if used) | `PB8` | `PE14` |

        Also choose again any other sensor or switch you added yourself.

        Other boards: the [Speeduino pins](#speeduino-board-pin-presets) button in
        TunerStudio sets **all** pins, outputs and trigger too, and saves at once.
        If you have changed pins yourself, choose them from the
        [pin table](#tabel-pin).
    3. Burn.
    4. Turn the ECU off and on, then check CLT, IAT, MAP, TPS and battery voltage
       before you start the engine.

In firmware before [Nightly 2026-12-29-2](mazduino-flasher.md#nightly-2026-12-29-2), the sensor pins (CLT, IAT, MAP, TPS and others) were shown as `INVALID`. From that release on they show the MCU pin name. Do this:

1. Save your tune as a new file.
2. Update the firmware, then use the `.ini` file of the same firmware.
3. If the application asks which tune to use, pick the values in the ECU. If
   your old firmware is from before 2026-08-20,
   [load your tune again](mazduino-flasher.md#tune-firmware-lama).
4. Check the sensor and switch input pins against your Speeduino board. Pick again any pin that still shows `INVALID`, using the MCU pin name from the table, for example A1 = `PA1`.

!!! warning "`.msq` files from before Nightly 2026-12-29-2"
    Such a file does not hold the pins of MAP, CLT, IAT, TPS, battery voltage,
    AFR, barometer and the launch switch. After loading it, check those pins and
    choose them again from the [pin table](#tabel-pin) if they are wrong, before
    you start the engine. Outputs and trigger load by themselves. A normal
    firmware update from firmware 2026-08-20 or newer keeps all settings.

### Digital Pins

| Header | STM32 | Header | STM32 | Header | STM32 |
|--------|-------|--------|-------|--------|-------|
| D0 | PA10 | D18 | PD4 | D36 | PE4 |
| D1 | PA9 | D19 | PD3 | D37 | PE14 |
| D2 | PD7 | D20 | PB4 | D38 | PE3 |
| D3 | PB6 | D21 | not connected | D39 | PE13 |
| D4 | PB12 | D22 | PC9 | D40 | PE2 |
| D5 | PB13 | D23 | PC8 | D41 | PE12 |
| D6 | PB14 | D24 | PA15 | D42 | PE10 |
| D7 | PB15 | D25 | PB5 | D43 | PB7 (status LED) |
| D8 | PD8 | D26 | PC7 | D44 | PE0 |
| D9 | PD9 | D27 | PB2 | D45 | PE11 |
| D10 | PD10 | D28 | PC6 | D46 | not connected |
| D11 | PD11 | D29 | PE1 | D47 | PE9 |
| D12 | PA8 | D30 | PD14 | D48 | PE6 |
| D13 | PB3 | D31 | PD15 | D49 | PE8 |
| D14 | PD5 | D32 | PD12 | D50 | PE7 |
| D15 | PD6 | D33 | PD13 | D51 | PB8 |
| D16 | PB10 | D34 | PE5 | D52 | PC13 |
| D17 | PB11 | D35 | PE15 | D53 | PB9 |

### Analog Pins

| Header | STM32 | Header | STM32 |
|--------|-------|--------|-------|
| A0 | PA0 | A8 | PB0 |
| A1 | PA1 | A9 | PB1 |
| A2 | PA2 | A10 | PC0 |
| A3 | PA3 | A11 | PC1 |
| A4 | PA4 | A12 | PC2 |
| A5 | PA5 | A13 | PC3 |
| A6 | PA6 | A14 | PC4 |
| A7 | PA7 | A15 | PC5 |

### Internal Pins

These pins are used inside the board and do not come out on the Mega header:

| Function | STM32 |
|--------|-------|
| CAN TX / RX | PD1 / PD0 |
| SD card SPI3 (SCK, MISO, MOSI) | PC10, PC11, PC12 |
| SD card CS | PD2 |
