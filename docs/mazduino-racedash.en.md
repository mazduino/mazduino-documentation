# Mazduino Racedash Basic

## Overview

Mazduino Racedash Basic is a compact digital dash display (3.5" and 4") that
shows real-time data from the ECU, such as RPM, gear indicator, speed and other
sensor data. Every setting is made from a phone with the **DashTune** app over
**Bluetooth**.

| Model | Screen Size | Status |
| :---- | :---- | :---- |
| M1 | 3.5" and 4" | Discontinued |
| M2 | 4", with RPM LEDs | On sale |
| M3 | 4" | Discontinued |
| C1 | 3.5" | Discontinued |

Discontinued models still get firmware and theme updates from DashTune. The
3.5" dashes use the [JST 4 Pin connector](#racedash-35-jst-4-pin-connector),
the 4" dashes the [DTM4 connector](#racedash-4-cabus-dtm4-connector).

For bigger touchscreens (4.3", 5" and 7"), see
**[Racedash Pro](mazduino-racedash-pro.md)**. The differences between the two
lines are summed up in [Racedash Basic vs Racedash Pro](racedash-basic-vs-pro.md).

Go straight to [Setting Up with DashTune](#setting-up-with-dashtune).

## Key Features

- Shows RPM, gear indicator, speed and other sensor data in real time
- Set up from the **DashTune** Android app over **Bluetooth**: themes, data in
  each panel, indicator lights, RPM LEDs, ECU protocol, splash, background and
  firmware updates. The phone does not have to join the dash WiFi
- **Themes**: the built-in Classic theme, plus more from the **theme gallery**
  in DashTune, with their backgrounds
- **ECUs**: rusEFI, Haltech, MaxxECU, aRacer and Speeduino (Serial), ECUMASTER
  and Link (M2 only), plus **Custom** for your own CAN data map. The ECU
  protocol follows the firmware you ordered, and can be changed from DashTune
  without sending the dash back. See [CAN Protocol](#5-can-protocol)
- **RPM LEDs** on dashes with an LED strip: start RPM, Shift RPM, brightness,
  four bar patterns, and an LED test
- **Factory reset** from DashTune

> **The ECU side must be set up too.** The dash only listens: the ECU has to
> broadcast its data, at the right CAN speed. See
> [ECU Configuration for Racedash](setting-ecu-racedash.md).

## Racedash 3.5" (JST 4 Pin Connector)

![Mazduino Racedash 3.5 inch JST 4 Pin](img/dash/racedash-jst4-product.png)

This variant uses a compact **JST 4 Pin** connector for quick installation. There is no USB port exposed outside the case: firmware updates are done from DashTune, see [Update Firmware](#update-firmware).

### JST 4 Pin Connector (Wiring to the Vehicle)

The external connector used to connect the Racedash to the vehicle/ECU.

![JST 4 Pin connector wiring](img/dash/racedash-jst4-wiring.png)

| Pin | Function |
| :---- | :---- |
| 1 | 12V |
| 2 | GND |
| 3 | RX / CANL |
| 4 | TX / CANH |

## Racedash 4" / Cabus (DTM4 Connector)

![Racedash 4 inch powered on](img/dash/racedash-4inch-dtm4.jpeg)

*Racedash 4" powered on: RPM bar, gear indicator and the row of warning
lights below the screen*

This variant uses a **DTM4 (Deutsch DTM 4 Pin)** connector that resists vibration and weather, suited to racing use. It communicates with the ECU over **CAN Bus**, except with **Speeduino** ECUs, which use **Serial** mode (the secondary serial port of the Arduino Mega).

### DTM4 / 4 Pin Connector

![Racedash connector side](img/dash/racedash-dtm4-connector-side.png)

*Dash connector side*

![Cable connector side](img/dash/racedash-dtm4-cable-connector.png)

*Cable connector side*

| Pin No. | Description |
| :---- | :---- |
| 1 | 12V Power Supply |
| 2 | Ground |
| 3 | CAN High / TX |
| 4 | CAN Low / RX |

**Note:**

- Pins 3 and 4 work as **CAN High/CAN Low** for **rusEFI**, **Haltech** and **MaxxECU** ECUs (CAN Bus mode).
- For **Speeduino** ECUs only, pins 3 and 4 work as **Serial TX/RX**: Speeduino has no native CAN Bus, so the data is read from the **secondary serial port (Serial3) of the Arduino Mega**.

## Setting Up with DashTune

**DashTune** is the official Android app for setting up the Racedash. Racedash
Basic connects to DashTune over **Bluetooth**, just like Racedash Pro. The phone
does not have to join the dash WiFi, and the dashboard keeps running while
settings are sent.

This guide is for firmware **1.8 or later** and DashTune **1.2.22 or later**.
Dashes on old firmware that still use WiFi are covered in
[Old firmware over WiFi](#old-firmware-over-wifi).

### 1. Install DashTune

DashTune is on the Play Store for Android phones (there is no iPhone version
yet). Search for **DashTune** in the Play Store, or open
[DashTune on Google Play](https://play.google.com/store/apps/details?id=com.mazduino.dashtune), then tap **Install**.

Want to try new features before they are released? Join as a tester at
[www.mazduino.com/dashtune/tester](https://www.mazduino.com/dashtune/tester). It is optional; DashTune works fully without it.

If the Play Store shows **"Can't download DashTune"**, see
[how to fix it](mazduino-racedash-pro.md#if-the-play-store-shows-cant-download-dashtune).

### 2. Connect to the dash

1. Turn the dash on and enable Bluetooth on the phone.
2. Open DashTune, go to the **Device** tab and tap **Add Dash**.
3. Under **Dash model**, pick your dash model (M1, M2, M3 or C1).
4. When asked how the dash is connected, choose **Bluetooth**.
5. If Android asks for Bluetooth or **Nearby devices** permission, allow it.
6. Wait a moment for the dash to show up as **MazduinoDash-M2** (or M1, M3,
   C1), then tap it. No PIN, and no pairing from the phone's Bluetooth menu.

You only do this once. From then on, as soon as the dash is on and DashTune is
open, they connect by themselves.

Dash not showing up? Check these:

- The dash is on and the phone is close to it.
- The dash is not connected to another phone. If it is, close DashTune on that
  phone first.
- Dashes on firmware below 1.7 have no Bluetooth yet. In step 4 choose
  **WiFi**, then follow [Old firmware over WiFi](#old-firmware-over-wifi).

Once connected, the dash appears on the **Home** tab as a set of menu cards:
**Themes**, **General Setting**, **Indicators**, **LED Lights**, **Data
Sources**, **CAN Protocol**, **Splash**, **Background**, **Update Firmware**
and **Info**. The **LED Lights** card only shows on dashes with an LED strip,
and the **CAN Protocol** card does not show on Speeduino dashes. Got an M1 or M2
and a Mazduino WBO on the same CAN bus? The **Wideband** card shows up too.
How to use it is on the
[WBO CAN Controller](wbo-can-controller.md#update-through-the-racedash-dashtune)
page.

From DashTune **1.2.35**, a **Switch Panel** card also shows up after updating
the dash firmware. See [Switch Panel](#switch-panel) below.

### 3. Themes

The theme sets the look of the dash's main screen. Open the **Themes** card:

- **On the dash**: the installed themes. **Classic** is built in. Tap **Show
  on dash** to use one, or **Delete** to remove a theme you no longer use
  (built-in themes cannot be deleted).
- **Theme gallery**: ready themes for Racedash Basic. Tap a theme to preview
  it, then tap **Install**. When there is a newer version, the button becomes
  **Update**. Many themes bring their own background; leave **Also install
  this theme's background** ticked to install it too.
- **Install from file**: installs an `.rdt` theme file from the phone.

Racedash Pro themes cannot be installed on Racedash Basic, and the other way
round.

### 4. Display and data

**General Setting**

- **Backlight brightness**
- **RPM bar scale**: the maximum RPM of the bar on screen
- **Speeduino serial command**: Speeduino dashes only

**Indicators**

- **Indicator row (Classic)**: **Always on** keeps the status lights in view.
  **Notifications + fuel bar** shows a light for a few seconds when it changes,
  and turns the other half of the row into a fuel level bar. For this option,
  fill in the **tank capacity (litres)**.
- **Indicators**: switch each light on or off: SYNC, FAN, ASE, WUE, REV, LCH,
  AC, DFCO, FPMP, CEL, FAN2, KNOCK, TC, ANTL, SCUT. Switching a light off only
  hides it on the screen, whether or not the ECU sends it.

**LED Lights** (only on dashes with an LED strip)

- **Start RPM** and **Shift RPM**
- **LED brightness**: 0 means off
- **RPM bar**: four patterns: left to right, meet in the middle, F1, from the
  middle
- **Test LEDs**: tries the LEDs without revving the engine

**Data Sources**

Pick the data shown in each panel, for example AFR, TPS, IAT, MAP, Coolant,
Voltage or ADV. Pick **Disabled** to leave a panel empty. The panel list follows the
active theme: panels the theme does not use are grouped under **Not shown in
this theme**.

### 5. CAN Protocol

This menu shows the ECU protocol the dash reads and its CAN bitrate. On
Racedash Basic the ECU protocol is set by the firmware you ordered, so this
menu shows only that ECU and **Custom**, with a note that the dash was made for
one ECU. The bitrate follows the protocol, for example 1000 kbps for Link and
500 kbps for rusEFI.

![CAN Protocol and Update Firmware in DashTune on a dash with Link firmware](img/dash/dashtune-basic-can-protocol.png)

You can also see the dash's protocol on:

- The **splash screen** right after power-on, bottom-right corner, for example
  **LINK** or **RUSEFI**
- The **ECU Protocol** card in [Update Firmware](#7-update-firmware): "This
  dash runs the … build"

If the car's ECU does not match the dash firmware, or the car gets a different
ECU, the dash does not need to be sent back: open
[Update Firmware](#7-update-firmware), pick **Flash a different protocol**,
then pick the ECU. DashTune asks for confirmation before flashing. Changing the
protocol without changing firmware is a Racedash Pro feature.

**Custom** is for ECUs that are not on the list, with a CAN data map you set up
yourself.

**Speeduino** dashes connect over serial and use their own Speeduino firmware,
so this card does not show. Moving from Speeduino to a CAN ECU (or back) means
flashing other firmware through [Update Firmware](#7-update-firmware).

Make sure the ECU is broadcasting its CAN data too; see
[ECU Configuration for Racedash](setting-ecu-racedash.md).

### 6. Splash and Background

![Splash editor in DashTune and the result on the dash](img/dash/dashtune-splash.png)

The splash is the image shown when the dash first turns on.

1. Open the **Splash** card on Home.
2. Tap **+ Image** to place a photo or logo from the phone's gallery, and
   **+ Text** to write text. You can stack layers, for example a background
   image with a logo on top.
3. Tap a layer to select it, drag to move it, and pinch to resize it. For text,
   set the content, size and font. The background colour is picked from the row
   of colours under the preview.
4. Tap **Send to Dash**. The dash shows the new splash for a few seconds right
   away, with no restart needed.

To go back to the default splash, tap **Delete splash (revert to default)**.

The **Background** card sets the image behind the dashboard: your own image,
the same as the splash, or none. A new background shows at once.

### 7. Update Firmware

Open the **Update Firmware** card. DashTune checks the latest version for your
dash and shows the version installed now. Firmware is sent to the dash over
**Bluetooth**.

- **From server** → **Download and update**: downloads the latest version over
  the phone's internet (mobile data or WiFi), then installs it.
- **Already downloaded** → **Flash**: installs firmware downloaded earlier, with
  no internet needed.
- **From file** → **Pick file**: installs a firmware file on the phone, for
  example one from the support team.
- **Flash a different protocol**: changes the firmware to another ECU (see
  [CAN Protocol](#5-can-protocol)).

A dash firmware update needs the latest DashTune. If DashTune asks for an app
update first, update DashTune on every phone used with this dash.

On its first start after an update from a version before 1.8, an M1, M2 or M3
shows **"Updating storage"** for about 15–20 seconds. Keep the dash on; the
splash, background, themes and settings are kept.

> **Warning**: Do not update while driving. Make sure the dash power is not cut
> and the app is not closed until the update finishes. An update cut off
> halfway can leave the dash unable to start.

### Switch Panel

Racedash Basic has no touch screen, so you set up the switches and switch them
from the DashTune app on your phone, over Bluetooth. The screen is the same as
the [Switch Panel on Racedash Pro](mazduino-racedash-pro.en.md#switch-panel):
tap **+** to add a switch, the pencil icon to edit it, and tap a switch to turn
it on or off.

- Up to 16 switches.
- The dash keeps each switch's ON/OFF state, also after it is switched off,
  and sends it to the ECU over CAN.
- The switches can't be pressed from the dash screen or its buttons.
- The **Switch Panel** card only shows up after updating the dash firmware. No
  card yet? Update first through [Update Firmware](#7-update-firmware).

Examples of switches for Mazduino ECU features are in
[Switch Panel for ECU Features](racedash-switch-panel-ecu.en.md).

### 8. Info and Factory reset

The **Info** card opens the same Info screen as Racedash Pro (DashTune 1.2.35
or newer). The top shows how the dash is doing: battery voltage, temperature,
memory, storage and uptime (how long the dash has been on). The numbers refresh
every 2 seconds. Below that are the dash details: firmware version and data
source (ECU protocol).

At the very bottom, under the dash details, is **Factory reset**: every setting goes back to default and the dash restarts.
Installed themes, the splash and the background are kept.

### Ask Dina

The **Ask Dina** button on Home opens the assistant inside DashTune. Ask
anything about installing and setting up the dash, for example "why is RPM not
showing?".

## Update Firmware

The recommended way is through DashTune, see
[Update Firmware in DashTune](#7-update-firmware). The other way is
**[Mazduino Flasher](mazduino-flasher.md#racedash-and-can-io-extender)**, a
desktop app that can update the dash over USB.

## Old firmware over WiFi

Dashes on firmware older than 1.7 do not use Bluetooth yet. Such a dash connects
to DashTune over the WiFi network the dash broadcasts: under **Add Dash**, choose
**WiFi** and join the phone to the dash WiFi first (**"MAZDUINO_Display"**,
password **"12345678"**; if Android warns that this WiFi has no internet, choose
to stay connected). Since the dash WiFi has no internet, firmware is downloaded
over mobile data, or downloaded first from the dash's **⋮** menu on the
**Device** tab (**Download firmware**) while the phone has internet. Once its
firmware is updated to the latest version from DashTune, the dash can be added
again over Bluetooth.

<details markdown="1">
<summary><strong>Display Control on mazduino.com</strong> (click to open)</summary>

1. Before switching WiFi, open a browser and go to **[https://www.mazduino.com/display-control](https://www.mazduino.com/display-control)** first, while the phone/laptop is still connected to the internet.
2. Once the page is open, connect the phone/laptop's WiFi to **"MAZDUINO_Display"**, broadcast by the Racedash, with the password **"12345678"**. The internet connection will drop, but the page that is already open can still be used.
3. Wait until the Racedash is detected automatically in the **Network Scanner**. If it is not detected automatically, enter the Racedash IP manually in the **Manual IP Address** field: **192.168.4.1**, then click **Test Connection**.

   ![Mazduino Display Control Network Scanner](img/dash/mazduino-display-control-1.png)

4. Once connected, the **Display Control** page shows the device information and the CAN Bus/ECU data in real time.

   ![Display Control page](img/dash/mazduino-display-control-2.png)

5. Set the data shown in each panel position, the screen template, brightness and the communication mode (CAN Bus/Serial) as needed in the **Display Configuration** section.

   ![Display Configuration in Mazduino Display Control](img/dash/mazduino-display-control-3.png)

</details>

<details markdown="1">
<summary><strong>Splash Screen Generator on mazduino.com</strong> (click to open)</summary>

1. Open **[mazduino.com/splash-generator](https://www.mazduino.com/splash-generator)** in a phone/laptop browser.
2. Create the splash screen you want by following the instructions on that page.
3. Upload the result to the Racedash over the **"MAZDUINO_Display"** WiFi connection.

</details>

<details markdown="1">
<summary><strong>Old firmware: configuration at 192.168.4.1</strong> (click to open)</summary>

This section only applies to old firmware versions, which still use the local
configuration page at `192.168.4.1`. If your Racedash already runs the
latest firmware, use DashTune and skip this section.

1. Connect the phone/laptop to the **"MAZDUINO_Display"** WiFi network with the password **"12345678"**.

   ![Connect to the Mazduino Display WiFi](img/dash/racedash-jst4-wifi-connect.png)

2. Once connected, open a browser and go to [http://192.168.4.1](http://192.168.4.1).

   ![Mazduino Display configuration page](img/dash/racedash-jst4-config-main.png)

3. Set the data shown in each panel position as needed.

   ![Display Configuration settings](img/dash/racedash-jst4-config-display.png)

   ![Panel data options](img/dash/racedash-jst4-config-dropdown.png)

</details>

## References

- Mazduino website - [https://www.mazduino.com/](https://www.mazduino.com/)
- Mazduino Wiki - [https://wiki.mazduino.com/](https://wiki.mazduino.com/)
- Mazduino Github - [https://github.com/mazduino/mazduino](https://github.com/mazduino/mazduino)

Schematics and other supporting files are available on the Mazduino website.
