# TunerStudio Manual for Mazduino ECUs

This manual describes the TunerStudio menus for every Mazduino ECU running **Mazduino FW**, the Mazduino build of rusEFI from [github.com/mazduino/mazduino-fw](https://github.com/mazduino/mazduino-fw). The pages follow the menu buttons along the top of TunerStudio, one page per menu.

The screenshots were taken in TunerStudio with a Mazduino LITE project on the 23 November 2026 firmware. The values in them come from that sample project and are **not recommendations**. The menus differ a little between boards:

- Knock menus only appear on boards with a knock input.
- The Electronic Throttle menu is only useful on boards with an H-bridge.
- The [BIGFUEL](firmware/bigfuel.md) variants use 32x32 VE and ignition tables.

!!! tip "Mazduino Tuner"
    Mazduino ECUs can also be tuned with [Mazduino Tuner](mazduino-tuner-manual.md). It reads its menus directly from the firmware on the ECU.

---

## INI File and Project

TunerStudio reads the menus and settings from an `.ini` file. That file must **exactly** match the firmware on the ECU: the same board and the same build date.

1. Download the `.ini` from the same firmware bundle that was flashed to the ECU. See [INI files per firmware version](downloads.md#file-ini-per-versi-firmware).
2. Create a new project and select that `.ini` file. The steps are in [Project Configuration](tunerstudio-konfigurasi.md).
3. Each time you update the firmware, also replace the `.ini` in the project (**File → Project Properties**).

If TunerStudio reports a **signature** mismatch, the `.ini` does not match the firmware. See [Troubleshooting](tunerstudio-troubleshooting.md).

---

## Main Window

![TunerStudio main window](img/tunerstudio/main-window.jpg)

- **Menu bar** (File, Options, Data Logging, Communications, Tools, Help): settings for TunerStudio itself, such as the connection, logs and the project.
- **ECU menu buttons** (Setup, Fuel, Ignition, Cranking, Idle, Advanced, Sensors, CAN-bus, Controller, View): all ECU settings. Each button has its own page (see [Menu List](#menu-list)).
- **Tabs**: Gauge Cluster for the dashboard, Tuning & Dyno Views for live tables, Graphing & Logging for viewing logs, and Diagnostics & High Speed Loggers for the tooth logger and composite logger.
- **Indicators**: the row of boxes under the gauges. An indicator lights up while its state is active, for example `Trigger OK`, `Fan off` or `No SD card`.
- **Status bar**: the ECU connection status, at the bottom left.

---

## How Dialogs Work

- **Editing a value**: while the ECU is connected, a change goes straight to the ECU's RAM and affects the engine right away.
- **Burn**: saves the changes to flash. Without Burn, the changes are lost when the ECU powers off. Changes are also kept in the project (`.msq`) when you save the project.
- **`?` button**: shows the firmware's explanation of the field. The same text appears at the bottom of the dialog when the field is selected.
- **Greyed-out fields**: the field depends on another setting. For example, the DFCO fields only become active once **Enable Coasting Fuel Cutoff** is turned on.
- **Tuning View**: found in **Setup → Vehicle Information**. **Full** shows every menu. **Tuning** hides the hardware and advanced menus, so the menu lists are shorter while tuning.
- **Undo / Redo**: the arrow buttons at the bottom of the dialog.
- The **Escape** key closes the open dialog.

!!! warning "Settings that need a restart"
    Some hardware settings (pins, trigger, CAN, idle hardware) only take effect after the ECU restarts. Those dialogs show a red "ECU reboot needed" line. Burn first, then power the ECU off and on.

---

## Menu List

| Menu | Contents | Page |
|---|---|---|
| **Setup** | Engine info, trigger, limiters and protection, relay outputs, fans, AC, check engine light | [Setup Menu](tunerstudio-setup.md) |
| **Fuel** | VE, injectors, target AFR, warmup, DFCO, closed loop, acceleration enrichment | [Fuel Menu](tunerstudio-fuel-system.md) |
| **Ignition** | Ignition table, CLT/IAT corrections, dwell, coil hardware, multispark, knock | [Ignition Menu](tunerstudio-ignition.md) |
| **Cranking** | Fuel and timing while cranking, priming, after-start enrichment | [Cranking Menu](tunerstudio-cranking.md) |
| **Idle** | Idle control, target RPM, idle valve, rotational idle | [Idle Menu](tunerstudio-idle.md) |
| **Advanced** | Launch control, boost, VVT, GPPWM, analog multi-switch, Lua, transmission | [Advanced Menu](tunerstudio-advanced.md) |
| **Sensors** | Calibration of CLT, IAT, TPS, MAP, O2 and other sensors | [Sensors Menu](tunerstudio-sensors.md) |
| **CAN-bus** | CAN settings, dash broadcast, CAN inputs and outputs | [CAN-bus Menu](tunerstudio-canbus.md) |
| **Controller** | Bench test, SD card logger, connection, pinout, tune lock | [Controller Menu](tunerstudio-controller.md) |

The Mazduino FW additions (CAN inputs and outputs, rotational idle, analog multi-switch, fuel consumption and more) are covered in more detail under [Custom Firmware](firmware/index.md).

---

## First-Time Setup Order

On an engine that has just been fitted with the ECU, work through this order before trying to start it:

1. **Setup → Vehicle Information**: number of cylinders, displacement, firing order and **Fuel strategy**.
2. **Setup → Trigger**: trigger wheel type, cam sensor if fitted, then check the RPM gauge while cranking.
3. **Sensors**: calibrate the TPS (fully closed and fully open), check that CLT and IAT read sensibly, then pick the MAP sensor type.
4. **Fuel → Injector Setup**: injector size, injection mode and dead time.
5. **Ignition → Ignition hardware**: spark mode (wasted spark or individual coils) and coil outputs.
6. **Controller → Bench test**: test every injector, coil, the fuel pump and the fan one at a time.
7. **Cranking → Cranking settings**: cranking RPM, timing and fuel while cranking.
8. Once the engine runs: check the timing with a timing light (**Setup → Trigger**, Trigger Angle Advance), set up **Idle**, then start tuning the **VE**.

Before wiring up and powering the ECU for the first time, follow [Sensor and Wiring Preparation](persiapan-sensor-wiring.md).

---

## Other Pages

- [Installing TunerStudio](tunerstudio-instalasi.md): download and installation.
- [Project Configuration](tunerstudio-konfigurasi.md): creating a project, choosing the `.ini` file and connecting.
- [Troubleshooting](tunerstudio-troubleshooting.md): common problems and how to fix them.
- [Map Switching and Second Table](tunerstudio-examples.md): switching maps with a switch, second tables and blend tables.
