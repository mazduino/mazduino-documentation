# Updating Firmware with Mazduino Flasher

**Mazduino Flasher** is a desktop app for updating the firmware on Mazduino ECUs, Racedash dashes and the CAN IO Extender. For an ECU, it puts the ECU into update mode by itself, so there is no BOOT0 jumper to set, no case to open and no other software to install.

The other way to update ECU firmware is through [Mazduino Tuner](mazduino-tuner-update-firmware.md). Use either one.

!!! warning "Still an alpha"
    Mazduino Flasher is still being tested and is currently available for **macOS on Apple Silicon Macs (M1 or later)** only. Intel Macs are not supported yet, and a Windows build will follow.

## Contents


- [Download and Installation](#download-and-installation)
- [Before Updating an ECU](#before-updating-an-ecu)
- [Updating an ECU](#updating-an-ecu)
- [Using Your Own File](#using-your-own-file)
- [An ECU Already in Update Mode](#an-ecu-already-in-update-mode)
- [After the Update](#after-the-update)
- [Racedash and CAN IO Extender](#racedash-and-can-io-extender)
- [If the Update Fails](#if-the-update-fails)

## Download and Installation

1. Download `MazduinoFlasher-<version>-macos.zip` from the [Mazduino Flasher Releases page](https://github.com/mazduino/mazduino-flasher/releases).
2. Unzip it and move **Mazduino Flasher** to the **Applications** folder.
3. Open the app. Alpha builds are not notarised by Apple yet, so macOS says it cannot check the app. Click **Done**, go to **System Settings › Privacy & Security**, then click **Open Anyway** next to Mazduino Flasher.
4. Sign in with your Mazduino account (**Sign in with Google**). Signing in is needed for dash firmware. For an ECU, the release list comes from the [mazduino-fw](https://github.com/mazduino/mazduino-fw/releases) releases page.

There is nothing else to install. Everything needed to write firmware is inside the app.

## Before Updating an ECU

- **Disconnect the 12V supply and make sure the engine is off.** During the update the ECU runs on USB power alone.
- Do not unplug the USB cable until the update finishes.
- Save the ECU's tune first (an `.msq` file from TunerStudio or a project from Mazduino Tuner). Mazduino Flasher only writes firmware and does not save the tune.
- Firmware for the wrong board leaves the ECU dead until it is reflashed by hand in update mode. Make sure **Board** matches your ECU.

<a id="tune-firmware-lama"></a>

### ECU Firmware Older than 2026-08-20

!!! warning "The tune in the ECU goes back to the defaults"
    If the firmware on the ECU is older than 2026-08-20, an update returns the
    tune to the defaults. Save the tune to a file before the update.

Check the firmware date in the signature, for example `master.2026.08.20` =
20 August 2026:

- **Mazduino Tuner**: shown at the top right while the ECU is connected.
- **Mazduino Flasher**: click **Read** and look at the **built** date.
- **TunerStudio**: the `signature` line in the
  [`projectCfg/mainController.ini`](downloads.md#file-ini-per-versi-firmware)
  file.

Updating from an older firmware:

1. Save the tune to a file: an `.msq` from TunerStudio, or a project from
   Mazduino Tuner.
2. Update the firmware.
3. Use the `.ini` file of the new firmware, then load your tune again. If you
   update from Mazduino Tuner, choose
   **Restore the tune from before the update**.
4. Check the injectors, coils, trigger, sensors, dwell and pins.
5. Burn.
6. Only then start the engine.

Firmware 2026-08-20 or newer: the tune stays through an update. Still save the
tune before every update.

## Updating an ECU

<a id="nightly-2026-12-29-2"></a>

!!! warning "Mega100 with Mazduino Tuner 0.1.0-alpha.3: careful with Restore"
    **Install [Mazduino Tuner 0.1.0-alpha.4](https://github.com/mazduino/mazduino-tuner/releases/tag/v0.1.0-alpha.4) first, then update the firmware.** It no longer changes sensor pins to `INVALID`. The button choices by firmware date below still apply. With old firmware from before 2026-08-20, check the sensor pins in alpha.4 too: they hold the Speeduino v0.4 defaults.

    - **Old firmware 2026-08-20 or newer:** choose **Keep what the ECU has now**.
    - **Old firmware before 2026-08-20:** choose **Restore the tune from before the update**, do not start the engine, then [choose the sensor pins again](mazduino-mega100.md#mazduino-tuner-alpha3).

    If the dialog **The tunes in Mazduino Tuner and in the ECU are not the same**
    appears (also when you open an old project), copy the project file first,
    because **Use the ECU tune** overwrites it with what the ECU holds. Then:

    - Old firmware 2026-08-20 or newer, or the tune is already back through Restore: choose **Use the ECU tune**.
    - Old firmware before 2026-08-20 and the tune is not back yet: choose **Send the Mazduino Tuner tune to the ECU**, do not start the engine, then choose the sensor pins again.

    The **Send the Mazduino Tuner tune to the ECU** button does the same as
    Restore. If you already pressed it, do not start the engine and follow
    [the repair steps](mazduino-mega100.md#mazduino-tuner-alpha3).

!!! info "There are two releases of 29 December 2026"
    Use the one ending in **-2**:
    [Nightly 2026-12-29-2](https://github.com/mazduino/mazduino-fw/releases/tag/2026-12-29-2),
    not `2026-12-29`.

1. Select the **ECU** tab at the top.
2. Connect the ECU to the Mac with a USB cable. Within a few seconds it shows up under **Serial port**. Only Mazduino ECUs are listed there.
3. Click **Read** if the board has not been read yet. Below the port you will see the board name and the build date of the firmware currently on it, for example `mazduino-core, built 2026-10-22`.

    ![Mazduino Flasher, ECU tab](img/flasher/flasher-ecu.png)

4. Under **Firmware**, choose **Published Release**, then pick a date under **Release**. **Board** is filled in from the Read.
5. Click **Flash ECU**. The app shows a **Write this firmware to the ECU?** summary. Check the board and release, then confirm.

The app then works on its own:

1. it asks the ECU to enter update mode (*Putting the ECU into update mode...*)
2. it erases and writes the flash, with progress in the **Status** panel on the right
3. it waits for the ECU to restart and reads its board again

![Writing the firmware](img/flasher/flasher-ecu-writing.png)

The update is finished when the status changes to **DONE** and **Activity** shows *Done - the ECU is restarting on the new firmware*.

![Update finished](img/flasher/flasher-ecu-done.png)

## Using Your Own File

Choose **Your Own File** under **Firmware**, click **Choose File**, then select a `.bin` or `.hex` file. The app cannot confirm the file was built for the connected board, so it shows a red warning and an **I understand the risk, continue** box. Tick the box once you are sure the file is right, then click **Flash ECU**.

The same warning and box also appear when the board has not been read (**Read**), when the ECU is in update mode, or when the selected board differs from the board the ECU reports.

## An ECU Already in Update Mode

An ECU that is already in update mode (for example after an earlier update failed, or after holding BOOT0) is picked up as it is. The ECU section shows **UPDATE MODE - Ready to flash**, and no serial port is needed.

![ECU in update mode](img/flasher/flasher-ecu-update-mode.png)

In this mode the ECU cannot report its board, so you choose **Board** yourself. Choose carefully, tick **I understand the risk, continue**, then click **Flash ECU**.

## After the Update

- Reconnect the 12V supply once the ECU is back up.
- Replace the `.ini` file in your TunerStudio project with the one from the same release. See [INI files per firmware version](downloads.md#file-ini-per-versi-firmware). Mazduino Tuner reads its menus from the ECU, so it needs no `.ini` file.
- Check the tune. New firmware can reset some settings to their defaults. Compare with the tune you saved before the update, and burn if needed.

## Racedash and CAN IO Extender

Mazduino Flasher is also used for:

- **Racedash** (the **DASH** tab): over USB or the dash's WiFi. The model and hardware revision are read from the dash itself. **Update firmware** keeps the dash's settings, while **Full flash** (USB only) rewrites everything and erases the settings. Dash firmware comes from your Mazduino account, so sign in first. See also [Updating Racedash firmware](mazduino-racedash.md#update-firmware).
- **CAN IO Extender** (the **IO EXTENDER** tab): writes the release that matches the board's crystal and CAN node number. See [CAN IO Extender → Firmware](can-io-extender.md#firmware).

## If the Update Fails

| Message / problem | Fix |
|---|---|
| **No ECU found** | Check the USB cable and make sure it carries data, not just charging. The ECU appears a few seconds after it is plugged in. |
| **The ECU did not enter update mode** | Enter update mode by hand: hold BOOT0, press reset or replug USB, release BOOT0, then click **Flash ECU** again. The ECU is then detected as **UPDATE MODE**. |
| **Writing did not finish** | Check the cable and try again. If the ECU does not start again, repeat from update mode. |
| **Could not load the firmware list** | Check the internet connection, then press the refresh button at the top right. |
| ECU dead after flashing the wrong board | Enter update mode by hand, choose the right board, and flash again. |

The log is saved at `~/Library/Logs/MazduinoFlasher/flasher.log`. The **Log file** button in the Activity panel opens it. To report a problem, use **Report a problem** in the app's menu (the three-dot icon) and attach the log, or open an [issue on GitHub](https://github.com/mazduino/mazduino-flasher/issues). Include the app version (menu › **About Mazduino Flasher**), the board and firmware you were writing, and what happened.
