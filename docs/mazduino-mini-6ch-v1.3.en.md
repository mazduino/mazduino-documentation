# Mazduino Mini 6CH (v1.3)

## Overview

Mazduino Mini 6CH v1.3 is a compact 6-channel Engine Control Unit designed for use with rusEFI and Speeduino firmware. Built around a 32-bit ARM Cortex-M4 processor, it comes in a compact form factor suited to 6-cylinder engines, or 4-cylinder engines with additional high-current outputs.

![Mazduino Mini 6ch](img/mazduino-mini-6ch-v1.3.jpeg)

## Key Features
- Primary trigger input for VR, hall or optical CKP sensors
- Secondary trigger input for VR, hall or optical CMP sensors
- 7 analog inputs (0-5V) for MAP, TPS, IAT, CLT, O2, and 2 spares that can be used for a fuel pressure sensor or other sensors
- 5V sensor power supply with internal fuse protection
- 4 pullup digital inputs for AC Switch, VSS, Clutch, Launch Control
- 8x 3A high-current low-side drivers for high-impedance injectors, idle PWM (ISC), Boost, VVT and more
- 5x low-current low-side drivers for main relay, fuel pump, AC compressor, fan, and tachometer control
- 6x 12V or 5V outputs for ignition coil signals
- **Knock Input (new in v1.3)**: Knock sensor input for engine knock detection
- **ETB Support (new in v1.3)**: Electronic Throttle Body control with TPS1 and TPS2
- Support for an add-on VR Conditioner Module
- Support for an add-on Idle Stepper Module
- 168 MHz ARM Cortex-M4 processor
- Data communication via CANbus
- Data communication via USB Type-C
- Serial RX/TX communication
- 48-pin automotive connector
- SD card for data logging

## Jumper Configuration

Several functions of the Mazduino Mini 6CH v1.3 are selected with solder jumpers, without changing the firmware.

![Mazduino Mini 6ch](img/mini6ch/IMG_6232.jpeg)

### Top Configuration Zone (Right)

#### JP11 - Tach Pullup
- **Function**: Sets the pull-up voltage of the tachometer output signal. The PCB is marked **JP11** and **Tach Pullup**
- **Options**: 12V or 5V
- **Factory default**: 12V. Move it to 5V only if your vehicle's dashboard needs a 5V signal

#### Ignition Vdrive
- **Function**: Sets the ignition signal voltage for all ignition channels. The PCB is marked **Ignition Vdrive** with the options **5V** and **12V**
- **Factory default**: 5V, for smart coils (coils with a built-in driver)
- **Dumb coil through a Mazduino IGBT module** ([IGBT 4CH](igbt-4ch.md) or [IGBT 8CH](igbt-8ch.md)), one output to one input: stay at **5V**, which is usually enough. If it does not trigger, check the wiring, ground and signal
- **Dumb coil through another maker's igniter**: follow the data of that igniter

#### Knock/PC13 Input Selection
- **Knock Mode**: Knock sensor input for engine knock detection (default)
- **PC13 Mode**: Direct access to the MCU pin for custom functions

![Mazduino Mini 6ch](img/mini6ch/IMG_6229.jpeg)

### Middle Configuration Zone

#### JP5 & JP4 - Sensor Pullup Configuration
- **JP5**: 5V pullup for the CKP (Crankshaft Position) signal
- **JP4**: 5V pullup for the CMP (Camshaft Position) signal

#### JP2 & JP3 - Sensor Type Selection
- **JP2**: CKP signal mode (VR or Hall sensor)
- **JP3**: CMP signal mode (VR or Hall sensor)

![Mazduino Mini 6ch](img/mini6ch/IMG_6230.jpeg)

### Left Configuration Zone

#### JP10 - CAN Bus Controller
- **Function**: Enables the TJA1051T/3 CAN bus IC
- **Protocol**: Supports the automotive CAN 2.0 standard

#### JP6 - Stepper Motor Enable
- **Function**: Controls activation of the stepper motor driver for Idle Air Control (IAC)

#### JP7 - Knock Sensor Filter Bypass
- **Function**: Filter bypass for the knock input on the ECU connector (pin 8), to adjust knock detection sensitivity
- **JP8**: Not used; this board has a single knock input

![Mazduino Mini 6ch](img/mini6ch/IMG_6231.jpeg)

### Jumper Configuration Tips

- **VR Sensors**: Select VR mode (signal goes through the VR Conditioner module) and **remove** the pullup — the pullup loads the VR sensor coil
- **Hall / Optical Sensors**: Select Hall mode and **fit** the pullup (JP5 for CKP, JP4 for CMP). Hall sensors are usually open-collector and cannot produce a HIGH level on their own; without a pullup the trigger pin floats and picks up noise, which causes trigger errors while the engine runs. Only remove the pullup for sensors with a push-pull 5V output

## Wiring and Installation

### Connector Pin Mapping

Mazduino Mini 6CH v1.3 uses a 48-pin Yamaha ECU connector with the following pin assignment:

![Mazduino Mini 48-pin Connector](img/mazduino-48p-connector.jpeg)

#### Connector Layout
```
 1   2   3   4   5   6   7   8   9  10  11  12  13  14  15  16
17  18  19  20  21  22  23  24  25  26  27  28  29  30  31  32
33  34  35  36  37  38  39  40  41  42  43  44  45  46  47  48
```

#### Pin Assignment

| Pin | Function | Description |
|-----|----------|-------------|
| 1 | 12V ECU | ECU main power supply |
| 2 | IDLE1 | Idle control output 1 |
| 3 | IDLE2 | Idle control output 2 |
| 4 | CANH | CAN bus high |
| 5 | 5V | 5V reference output |
| 6 | AC Compressor | AC compressor control |
| 7 | Fuel Pump | Fuel pump relay control |
| 8 | **Knock/PC13** | Knock sensor input (default) or direct MCU pin access |
| 9 | VR-1 | VR conditioner input 1 |
| 10 | VR-2 | VR conditioner input 2 |
| 11 | Stepper B2 | Stepper motor phase B2 |
| 12 | Stepper B1 | Stepper motor phase B1 |
| 13 | Stepper A1 | Stepper motor phase A1 |
| 14 | Stepper A2 | Stepper motor phase A2 |
| 15 | Injector 5 | Injector 5 or spare high-current output |
| 16 | Injector 6 | Injector 6 or spare high-current output |
| 17 | Main Relay | Main relay control (low current low side) |
| 18 | **Spare Analog 1/PPS1** | Spare analog input 1 or Pedal Position Sensor 1 |
| 19 | VSS | Vehicle speed sensor |
| 20 | AC Switch | AC switch input |
| 21 | CANL | CAN bus low |
| 22 | GND | ECU ground |
| 23 | Fan | Fan relay control |
| 24 | Ignition 6 | Ignition channel 6 |
| 25 | Ignition 5 | Ignition channel 5 |
| 26 | Ignition 1 | Ignition channel 1 |
| 27 | Ignition 2 | Ignition channel 2 |
| 28 | Ignition 3 | Ignition channel 3 |
| 29 | Ignition 4 | Ignition channel 4 |
| 30 | TPS | Throttle position sensor |
| 31 | MAP | Manifold absolute pressure |
| 32 | Injector 4 | Injector channel 4 |
| 33 | **ETB-** | Electronic Throttle Body negative |
| 34 | **ETB+** | Electronic Throttle Body positive |
| 35 | **Spare Analog 2/PPS2** | Spare analog input 2 or Pedal Position Sensor 2 |
| 36 | Clutch | Clutch position input |
| 37 | GND Sensor | Sensor ground |
| 38 | GND Sensor | Sensor ground |
| 39 | Tacho | Tachometer output |
| 40 | Launch Control | Launch control input |
| 41 | VR1+ | VR sensor 1 positive |
| 42 | VR2+ | VR sensor 2 positive |
| 43 | **O2/TPS2** | Oxygen sensor (1-5V from wideband controller) or TPS2 for ETB |
| 44 | IAT | Intake air temperature |
| 45 | CLT | Coolant temperature |
| 46 | Injector 2 | Injector channel 2 |
| 47 | Injector 1 | Injector channel 1 |
| 48 | Injector 3 | Injector channel 3 |

### Relay Output Current Limits

The main relay, fuel pump, fan, and AC outputs are low-side outputs (they switch to ground) meant to drive a **relay coil**, not to drive a large load directly.

| Output | Pin | Maximum current |
|--------|-----|-----------------|
| Main Relay | 17 | 1 A |
| Fuel Pump | 7 | 1 A |
| Fan | 23 | 1 A |
| AC Compressor | 6 | 1 A |
| Tacho | 39 | 0.1 A (signal only) |

- A standard automotive relay coil draws only about 0.1-0.25 A, so it is safe on every relay output above.
- Small resistive loads such as an LED, an indicator lamp, or a shift light (up to about 5 W) can be connected directly, as long as the current stays at or below 1 A.
- Small inductive loads such as a small solenoid are limited to 1 A.
- **Never** connect a fuel pump, fan motor, or AC compressor clutch directly to the ECU. Always use a relay.
- The tacho output is only a signal for a tachometer or dashboard. Do not use it for a relay or an inductive load.

> **Important**: Feed the + side of every relay coil the ECU controls from the same switched 12V (on with the ignition key) as pin 1, not directly from the battery. If the coil + is on the battery, current can flow back from the coil into the ECU through the output's internal protection when the key is OFF. The ECU then stays powered, and the main relay may not turn off.

### MCU Pin Mapping

For advanced users and firmware development, this is the STM32F407VGT6 pin assignment for v1.3:

| Function | MCU Pin |
|----------|---------|
| Ignition Output 1 | PE15 |
| Ignition Output 2 | PE14 |
| Ignition Output 3 | PD13 |
| Ignition Output 4 | PE5 |
| Ignition Output 5 | PE2 |
| Ignition Output 6 | PE3 |
| Injection Output 1 | PD8 |
| Injection Output 2 | PB15 |
| Injection Output 3 | PB14 |
| Injection Output 4 | PB13 |
| Injection Output 5 | PD9 |
| Injection Output 6 | PE8 |
| MAP Sensor | PA0 |
| TPS | PA3 |
| IAT Sensor | PA5 |
| CLT Sensor | PA4 |
| O2 Sensor | PA1 |
| Battery/Voltage Ref | PA2 |
| Analog Spare Input 1 | PB0 |
| Analog Spare Input 2 | PB1 |
| AC Input | PB5 |
| Launch Control Input | PE13 |
| Clutch Input | PE12 |
| VSS | PD7 |
| CKP | PD3 |
| CMP | PD4 |
| **Knock** | **PC0** |
| **ETB-DIR** | **PB8** |
| **ETB-DIS** | **PB9** |
| **ETB-PWM** | **PA8** |
| Tacho | PC9 |
| Fuel Pump Relay | PC8 |
| FAN Relay | PA15 |
| AC Compressor Relay | PC7 |
| Main Relay | PC5 |
| Idle 1 | PD10 |
| Idle 2 | PE9 |
| Stepper DIR | PD12 |
| Stepper ENBL | PD14 |
| Stepper STEP | PD15 |
| TXD1 | PA9 |
| RXD1 | PA10 |
| TXD3 | PB10 |
| RXD3 | PB11 |
| TXCAN | PD1 |
| RXCAN | PD0 |
| SD CS | PD2 |
| SPI3 CLK | PC10 |
| SPI3 MISO | PC11 |
| SPI3 MOSI | PC12 |

!!! warning "Change the analog pins after flashing Mazduino FW"
    The Mini 6CH firmware defaults are for v1.3C and later. Pins **PA7** (Vbatt sense) and **PA6** (TPS) are only connected from v1.3C; on v1.3 those two pins are not connected. An input that is not connected shows a random number that can move along with other sensors, for example a battery voltage that rises and falls during ETB calibration.

    | TunerStudio setting | Menu | Value for v1.3 |
    |---|---|---|
    | **vBatt ADC input** | Setup → Battery and alternator | **Spare Analog 3 / Vbatt v1.0-v1.3 (PA2)** |
    | **Battery Input Divider Coefficient** | Setup → Battery and alternator | **7.43** |
    | TPS **Primary sensor input** | Sensors → TPS | **TPS v1.0-v1.3B / Knock (PA3)** |
    | TPS **Secondary sensor input** (TPS2 for ETB, pin 43) | Sensors → TPS | **AFR / TPS2 v1.3 (PA1)** |

    In Mazduino Tuner the menus are **Inputs → ECU supply → Battery and alternator** and **Inputs → Sensors → TPS sensor**. Burn, restart the ECU, then compare the battery voltage with a multimeter and adjust the coefficient slightly if needed. Run the ETB calibration after all pins are right. Older firmware shows shorter names without the revision, for example **Spare Analog 3 (PA2)**; what matters is the pin code in brackets. The other pins to change are in the [older revisions table](downloads.md#pin-yang-perlu-diubah-pada-revisi-lama).


### Wiring Notes
- **ETB**: Connect the ETB to pins 33 (ETB-) and 34 (ETB+), with dual TPS on pins 30 (TPS) and 43 (TPS2) and dual Pedal Position Sensors on pins 18 (PPS1) and 35 (PPS2)
- Wiring is compatible with the Speeduino wiring standard
- More sensor wiring information is on the [Speeduino Wiki][speeduino-wiring]

[speeduino-wiring]: https://wiki.speeduino.com/en/wiring/system

## Module Support

### VR-Conditioner Module
The VR conditioner module (DIP 8) converts the VR sensor signal into a digital signal. Connect the VR sensors to VR1+/VR2+ (pins 41, 42) and VR-1/VR-2 (pins 9, 10).

### Stepper Motor Module
DRV8825 stepper driver module for idle air control. Phase outputs A1/A2 and B1/B2 are on pins 11-14.

## Flexible Injector Configuration
On 4-cylinder engines, Injectors 5 and 6 can be used as spare high-current outputs for boost control, VVT control, water/methanol injection, etc.

## Ignition System Requirements
- **Smart coils**: can be connected directly; Ignition Vdrive at 5V (factory default)
- **Dumb coils**: need an external IGBT/igniter, such as the [IGBT 4CH](igbt-4ch.md); keep Ignition Vdrive at 5V for a Mazduino IGBT module with one output per input, which is usually enough (if it does not trigger, check the wiring, ground and signal); for another maker's igniter follow its data

## Firmware & Configuration Files
**[Download firmware and configuration files](downloads.md)**
