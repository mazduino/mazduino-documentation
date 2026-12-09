# Mazduino Compact ECU (v1)

## Overview

The Mazduino Compact v1 ECU is a 4-channel standalone Engine Control Unit designed for versatile engine management applications. Built specifically for rusEFI and Speeduino firmware, it provides comprehensive engine control in a compact package suited to full sequential 4-cylinder or paired 8-cylinder operation.

![Mazduino Compact 4ch](img/mazduino-compact-4ch.jpg)

## Key Features
- Primary trigger input for hall or optical CKP sensors only
- Secondary trigger input for hall or optical CMP sensors only
- 6 analog inputs (0-5V) for MAP, TPS, IAT, CLT, O2, and 1 spare that can be used for a fuel pressure sensor or other sensors
- 5V sensor power supply with internal fuse protection
- 3 pullup digital inputs for AC Switch, VSS, Clutch (AC or VSS can be used for a Launch Control button if not needed)
- 5x 3A high-current low-side drivers for high-impedance injectors and idle PWM (ISC)
- 5x low-current low-side drivers for main relay, fuel pump, AC compressor, fan, and tachometer control
- 4x 12V or 5V outputs for ignition coil signals
- 168 MHz ARM Cortex-M4 processor
- Data communication over CANbus
- Data communication over USB Type-C
- Serial RX/TX communication
- 30-pin connector in a Microfit 2x12 and 2x3 configuration
- SD card for data logging

## Wiring and Installation

### Connector Pin Mapping

The Mazduino Compact ECU uses a 30-pin connector with the following pin assignment:

![Mazduino Compact 30-pin Connector](img/compact-30p-connector.jpg)

#### Connector Layout
```
 1   2   3       7   8   9  10  11  12  13  14  15  16  17  18
 4   5   6      19  20  21  22  23  24  25  26  27  28  29  30
```

#### Pin Assignment

| Pin | Function | Description |
|-----|----------|-------------|
| 1 | Clutch | Clutch position input |
| 2 | AC Switch | AC switch/digital input |
| 3 | CANH/Spare Analog 1 | CAN High or spare analog input (solder jumper) |
| 4 | VSS | Vehicle speed sensor |
| 5 | GND | Ground |
| 6 | CANL/Main Relay | CAN Low or main relay (solder jumper) |
| 7 | 12V | Main power supply |
| 8 | 5V | 5V reference output |
| 9 | Fan | Fan relay control |
| 10 | Tacho | Tachometer output |
| 11 | Idle PWM | Idle air control PWM |
| 12 | Injector 4 | Injector channel 4 |
| 13 | Injector 3 | Injector channel 3 |
| 14 | Injector 2 | Injector channel 2 |
| 15 | Injector 1 | Injector channel 1 |
| 16 | CMP | Camshaft position sensor |
| 17 | TPS | Throttle position sensor |
| 18 | MAP | Manifold absolute pressure |
| 19 | GND | Ground |
| 20 | GND | Ground |
| 21 | AC Compressor | AC compressor relay |
| 22 | Fuel Pump | Fuel pump relay |
| 23 | Ignition 1 | Ignition channel 1 |
| 24 | Ignition 2 | Ignition channel 2 |
| 25 | Ignition 3 | Ignition channel 3 |
| 26 | Ignition 4 | Ignition channel 4 |
| 27 | CKP | Crankshaft position sensor |
| 28 | IAT | Intake air temperature |
| 29 | CLT | Coolant temperature |
| 30 | O2 | Oxygen sensor |

### Relay Output Current Limits

The main relay, fuel pump, fan, and AC outputs are low-side outputs (they switch to ground) meant to drive a **relay coil**, not to drive a large load directly.

| Output | Pin | Maximum current |
|--------|-----|-----------------|
| Main Relay (pin 6 set to relay with the solder jumper) | 6 | 1 A |
| Fuel Pump | 22 | 1 A |
| Fan | 9 | 1 A |
| AC Compressor | 21 | 1 A |
| Tacho | 10 | 0.1 A (signal only) |

- A standard automotive relay coil draws only about 0.1-0.25 A, so it is safe on every relay output above.
- Small resistive loads such as an LED, an indicator lamp, or a shift light (up to about 5 W) can be connected directly, as long as the current stays at or below 1 A.
- Small inductive loads such as a small solenoid are limited to 0.3 A on v1.0 to v1.2, and 1 A on v1.3.
- **Never** connect a fuel pump, fan motor, or AC compressor clutch directly to the ECU. Always use a relay.
- The tacho output is only a signal for a tachometer or dashboard. Do not use it for a relay or an inductive load.

> **Important**: Feed the + side of every relay coil the ECU controls from the same switched 12V (on with the ignition key) as pin 7, not directly from the battery. If the coil + is on the battery, current can flow back from the coil into the ECU through the output's internal protection when the key is OFF. The ECU then stays powered, and the main relay may not turn off.

### MCU Pin Mapping

For advanced users and firmware development, this is the STM32F407VGT6 pin assignment:

| Function | MCU Pin |
|----------|---------|
| Ignition Output 1 | PE15 |
| Ignition Output 2 | PE14 |
| Ignition Output 3 | PD13 |
| Ignition Output 4 | PE5 |
| Injection Output 1 | PD8 |
| Injection Output 2 | PB15 |
| Injection Output 3 | PB14 |
| Injection Output 4 | PB13 |
| MAP Sensor | PA0 |
| TPS | PA3 |
| IAT Sensor | PA5 |
| CLT Sensor | PA4 |
| O2 Sensor | PA1 |
| Battery/Voltage Ref | PA2 |
| Spare Analog Input 1 | PB1 |
| AC Input | PB0 |
| Clutch Input | PE13 |
| VSS | PD7 |
| CKP | PD3 |
| CMP | PD4 |
| Tacho | PC9 |
| Fuel Pump Relay | PC8 |
| FAN Relay | PA15 |
| AC Compressor Relay | PC7 |
| Main Relay | PE8 |
| Idle 1 | PD9 |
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

!!! warning "Change pins after flashing Mazduino FW"
    The Compact firmware defaults are for v2.3 and later. On this board TPS is on **PA3**, and the battery voltage uses a different ratio. Pin **PA6** (TPS on v2.3 and later) is not connected on this board, so without these changes TPS and battery voltage read wrong.

    | TunerStudio setting | Menu | Value |
    |---|---|---|
    | TPS **Primary sensor input** | Sensors → TPS | **TPS v1-v2.2 / Knock (PA3)** |
    | **vBatt ADC input** | Setup → Battery and alternator | **Vbatt sense (PA2)** (already right) |
    | **Battery Input Divider Coefficient** | Setup → Battery and alternator | **7.43** |

    In Mazduino Tuner the menus are **Inputs → Sensors → TPS sensor** and **Inputs → ECU supply → Battery and alternator**. Burn, restart the ECU, then compare the battery voltage with a multimeter and adjust the coefficient slightly if needed. The PA3 choice is in firmware Nightly 2026-12-06 or newer.

### Solder Jumper

The PCB has solder jumpers on the back for configuration:

- **Pin 3**: CANH or Spare Analog Input 1

- **Pin 6**: CANL or Main Relay Control

- **Ignition voltage selection**: Select the voltage that suits your ignition coils

### Installation Steps
1. **Mounting**: Secure the ECU in a suitable location
2. **Power Connection**: Connect main power (pin 7) and ground (pins 5, 19, 20)
3. **Sensor Wiring**: Connect the engine sensors according to the pin mapping above
4. **Actuator Wiring**: Connect the injectors and ignition coils to their pins
5. **Verification**: Check all connections before power-up

### Wiring Notes
- **Sensor Ground**: Use pins 19 and 20 for sensor ground connections

- **5V Reference**: Pin 8 provides the 5V reference for sensors

- **CAN Configuration**: Use the solder jumpers to select the CAN or relay function (pins 3 & 6)

- **Wiring Compatibility**: The wiring is compatible with the Speeduino standard

- **References**: Additional wiring information is available on the [Speeduino Wiki][speeduino-wiring]

[speeduino-wiring]: https://wiki.speeduino.com/en/wiring/system

## Support and Resources

### Documentation
- Installation guide - Complete setup instructions
- Wiring diagram - Detailed connector pin assignment (see above)
- Tuning guide - Engine configuration and optimization
- Troubleshooting - Common problems and solutions

### Firmware & Configuration Files
- [Download Page](downloads.md) - Get the latest firmware and TunerStudio configuration files
- rusEFI and Speeduino firmware available
