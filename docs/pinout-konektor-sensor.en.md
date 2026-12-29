# Sensor Connector Pinouts

The photos show the **harness connector, seen from the front**. Pins are counted
from the left. Match the latch position first.

!!! warning "Measure before you connect"
    Pin order and wire colours can differ between cars. Measure 12V, 5V and GND
    with a multimeter before connecting to the ECU. Never put 12V on the TPS or MAP,
    they run on 5V.

## Honda K20 / K24 Coil

![Honda K20/K24 coil connector](img/pinout/coil-honda-k20-k24.jpg)

Latch on the **right**.

| Pin | Function | Connect to |
|---|---|---|
| 1 (left) | 12V | 12V from a fused ignition relay |
| 2 (middle) | GND | Engine ground |
| 3 (right) | SIG | ECU ignition output (not the LITE IGBT variant) |

Pins count from the left of the photo. The Ignition FAQ counts from the other end (pin 1 = signal, pin 3 = 12V), so follow the position in the photo.

This is a **smart coil**, so no IGBT module is needed. Before connecting, check
the [ignition voltage jumper](faq-pengapian.md#jumper-tegangan-ignition).

<a id="tps-great-corolla"></a>

## Great Corolla TPS

![Great Corolla TPS connector](img/pinout/tps-great-corolla.jpg)

Latch on **top**.

| Pin | Function | Connect to |
|---|---|---|
| 1 (left) | GND | Sensor ground on the ECU |
| 2 | TPS | TPS input on the ECU |
| 3 | Not used | - |
| 4 (right) | 5V | 5V reference from the ECU |

Other cars may use the same connector, but measure the pins first. Once
connected, calibrate the TPS in **Sensors → TPS**.

## Toyota MAP

![Toyota MAP connector](img/pinout/map-toyota.jpg)

Latch on **top**.

| Pin | Function | Connect to |
|---|---|---|
| 1 (left) | GND | Sensor ground on the ECU |
| 2 (middle) | MAP | MAP input on the ECU |
| 3 (right) | 5V | 5V reference from the ECU |

Other Toyotas are usually the same, but measure first.

## Great Corolla Idle

![Great Corolla idle connector](img/pinout/idle-great-corolla.jpg)

Latch on **top**.

| Pin | Function | Connect to |
|---|---|---|
| 1 (left) | IDLE2 | ECU IDLE2 output |
| 2 (middle) | 12V | 12V from a fused relay |
| 3 (right) | IDLE1 | ECU IDLE1 output |

!!! warning "Soluna"
    On the Soluna, the IDLE2 pin goes to **ground**, not to the IDLE2 output.

## Honda Jazz CMP

![Honda Jazz CMP connector](img/pinout/cmp-honda-jazz.jpg)

Latch on **top**.

| Pin | Function | Connect to |
|---|---|---|
| 1 (left) | 12V | 12V |
| 2 (middle) | GND | Sensor ground on the ECU |
| 3 (right) | SIG | CMP input on the ECU |

See the hardware page of your board for the ECU pins.
