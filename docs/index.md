# Dokumentasi Mazduino

Selamat datang di dokumentasi resmi Mazduino. Mazduino membuat perangkat
manajemen mesin standalone open-source berbasis mikrokontroler ARM Cortex beserta
perangkat pendukungnya.

## Lini Produk

| Lini | Isi | Mulai dari |
| :--- | :--- | :--- |
| **[ECU](#ecu)** | Engine Control Unit standalone, firmware rusEFI dan Speeduino | [Mazduino LITE](mazduino-lite-v0.3.md) |
| **[Dash Display](#dash-display)** | Layar digital yang menampilkan data ECU secara real-time | [Racedash](mazduino-racedash.md) |
| **[Aksesori](#aksesori)** | Modul tambahan di bus CAN: wideband dan input/output tambahan | [WBO CAN Controller](wbo-can-controller.md), [Wideband X1](wideband-x1.md) |
| **[Software](#software)** | Software tuning ECU dan aplikasi pengaturan dash | [Mazduino Tuner](mazduino-tuner-manual.md) |

Baru pertama kali? Lihat **[Memulai](#memulai)** di bawah — langkahnya berbeda
untuk ECU dan untuk dash.

---

## ECU

Engine Control Unit standalone berbasis ARM Cortex, dikonfigurasi lewat
Mazduino Tuner atau TunerStudio. Mazduino mengembangkan firmware sendiri
berbasis **rusEFI**, dan itu yang disarankan agar seluruh fitur board terpakai
optimal. Sebagian board juga dapat menjalankan Speeduino, tetapi
pengembangannya sudah dihentikan — lihat
[tabel kompatibilitas](downloads.md#tabel-kompatibilitas).

### Download Firmware ECU

> **[⬇ Download Firmware Mazduino di GitHub Releases](https://github.com/mazduino/mazduino-fw/releases)**

Setiap release berisi satu file `.zip` per board target, misalnya
`rusefi_bundle_mazduino-mini6ch.zip`. Isi tiap bundle:

- `rusefi.bin` — firmware siap flash
- File `.ini` TunerStudio yang matching — **selalu gunakan dari rilis yang sama dengan firmware**
- Script flash (DFU dan ST-Link) dan rusEFI Console

Catatan rilis di halaman release menjelaskan perubahan dari versi sebelumnya.
Board target mana yang cocok untuk ECU Anda ada di
[tabel kompatibilitas](downloads.md#tabel-kompatibilitas). Panduan lengkap cara
flash ada di **[halaman Downloads](downloads.md)**, atau update langsung dari
[Mazduino Tuner](mazduino-tuner-update-firmware.md).

> Firmware untuk Racedash terpisah dan diperbarui lewat aplikasi DashTune atau
> Mazduino Flasher — lihat halaman dash masing-masing.

---

### Model

#### Mazduino LITE

Solusi ECU compact terbaru untuk engine 4-silinder dengan Wasted Spark builtin IGBT dan fitur modern.

![Mazduino LITE](img/lite/mazduino-lite-with-case.jpeg)

**Fitur Unggulan:**

- 4 channel injector + 2 channel ignition
- 168 MHz ARM Cortex-M4 processor
- Support Hall/Optical dan VR sensors
- 6 analog inputs + 5 digital inputs
- CAN Bus, USB Type-C, Serial communication
- SD card data logging
- Konektor Yamaha 33-pin

**Ideal untuk:**

- Engine 4-silinder (NA, Turbo, Supercharged)
- Street dan track applications
- Motorcycle high-performance

**[Dokumentasi Mazduino LITE v0.1](mazduino-lite-v0.1.md)**

**[Dokumentasi Mazduino LITE v0.2](mazduino-lite-v0.2.md)**

**[Dokumentasi Mazduino LITE v0.3](mazduino-lite-v0.3.md)** — versi terbaru

---

#### Mazduino Compact 4ch

Engine Control Unit 4-channel yang kompak, dirancang untuk mesin yang lebih kecil dan aplikasi dengan keterbatasan ruang.

| Mazduino Compact 4ch v1 | Mazduino Compact 4ch v2.3 |
|:------------------------:|:-------------------------:|
| ![Mazduino Compact 4ch v1](img/mazduino-compact-4ch.jpg) | ![Mazduino Compact 4ch v2.3](img/mazduino-compact-4ch-v2.3.jpeg) |

**Fitur Umum:**

- 4 channel injeksi
- Faktor bentuk kompak
- MCU ARM Cortex-M4 168 MHz
- Firmware rusEFI; Speeduino teruji di v1

Firmware rusEFI Mazduino (`mazduino-compact`) mengikuti pin v2.5 dan v2.3. Pada
v1, v2.1 dan v2.2, pin TPS perlu diubah — lihat
[pin yang perlu diubah](downloads.md#pin-yang-perlu-diubah-pada-revisi-lama).

**Versi yang Tersedia:**

- **[v1](mazduino-compact-4ch-v1.md)** - Konektor Microfit 30-pin (2x12 + 2x3)
- **[v2.1](mazduino-compact-4ch-v2.1.md)** - Konektor Yamaha 33-pin + Knock Sensor
- **[v2.2](mazduino-compact-4ch-v2.2.md)** - High Side Switching untuk alternator/VVT control
- **[v2.3-v2.4](mazduino-compact-4ch-v2.3.md)** - Pin mapping yang dioptimalkan, perbaikan knock sensor, dan RTC battery support
- **[v2.5](mazduino-compact-4ch-v2.5.md)** - Dual high side output, optimasi Hall Input, dan optimasi Analog Input — versi terbaru

#### Mazduino Mini 6ch

Engine Control Unit 6-channel berfitur lengkap untuk kontrol injeksi sequential penuh.

| Mazduino Mini 6ch | Mazduino Mini 6ch New Case |
|:-----------------:|:--------------------------:|
| ![Mazduino Mini 6ch](img/mazduino-mini-6ch.jpg) | ![Mazduino Mini 6ch New Case](img/mazduino-mini6ch-new-case.jpeg) |

**Fitur Umum:**

- 6 channel injeksi
- Operasi sequential penuh
- MCU ARM Cortex-M4: 168 MHz sampai v1.3, 180 MHz mulai v1.3B
- Kemampuan I/O yang diperluas
- Firmware rusEFI; Speeduino hanya sampai v1.3B

Firmware rusEFI Mazduino (`mazduino-mini6ch`) mengikuti pin v1.3C, v1.3D dan v1.3E. Pada
revisi sebelumnya, beberapa pin perlu diubah — lihat
[pin yang perlu diubah](downloads.md#pin-yang-perlu-diubah-pada-revisi-lama).

**Versi yang Tersedia:**

- **[v1.0-v1.2](mazduino-mini-6ch-v1.0-v1.2.md)** - Versi standar dengan fitur dasar
- **[v1.3](mazduino-mini-6ch-v1.3.md)** - Dengan Knock Input dan Electronic Throttle Body (ETB)
- **[v1.3B](mazduino-mini-6ch-v1.3b.md)** - MCU lebih cepat, input analog TPS2 tambahan, dan optimisasi hardware
- **[v1.3C](mazduino-mini-6ch-v1.3c.md)** - Optimisasi pin MCU, knock input tunggal, dan Vdrive ignition terpisah untuk channel 1-4 dan 5-6
- **[v1.3D](mazduino-mini-6ch-v1.3d.md)** - Pembacaan sensor analog lebih stabil dan terminasi CAN onboard; pinout sama dengan v1.3C
- **[v1.3E](mazduino-mini-6ch-v1.3e.md)** - Pinout sama dengan v1.3D; setelan Analog divider ratio 1.56 dan dukungan driver stepper A4988 atau DRV8825 - **versi produksi terbaru**
- **[v1.4](mazduino-mini-6ch-v1.4.md)** - Sempat diproduksi; idle stepper lewat dual H-bridge. Lini Mini 6CH kemudian kembali ke seri v1.3; versi produksi terbaru adalah v1.3E

#### Mazduino Core

ECU generasi baru berbasis konektor otomotif 48-pin dengan arsitektur I/O yang lebih lengkap dari lini Mini 6CH, dilengkapi dual ETB, dual CAN bus, dan kombinasi input Hall + VR.

![Mazduino Core](img/core/mazduino-core.jpeg)

**Fitur Umum:**

- MCU ARM Cortex-M4 180 MHz
- Dual ETB (ETB1 & ETB2) dan Dual CAN Bus
- Kombinasi input Hall/Digital dan VR
- Konektor otomotif 48-pin
- Firmware rusEFI based (`mazduino-core`)

**Versi yang Tersedia:**

- **[rev0](mazduino-core-rev0.md)** - Versi pertama
- **[rev1](mazduino-core-rev1.md)** - 12V sensor supply, 5V supply hingga 3A, dan opsi jumper tambahan — versi terbaru

#### Mazduino Mega100

Board MCU STM32F407 berukuran Arduino Mega yang dipasang di board Speeduino
sebagai pengganti Arduino Mega, sehingga board Speeduino bisa menjalankan
firmware rusEFI Mazduino.

![Mazduino Mega100](img/mega100/mega100-front.jpeg)

**Fitur Umum:**

- MCU ARM Cortex-M4 168 MHz, versi 1 MB dan 512 KB
- 16 input analog dengan buffer untuk sensor 0–5V
- USB, slot microSD, dan CAN bus
- Preset pin untuk board Speeduino populer, dipilih dari TunerStudio

**[Dokumentasi Mazduino Mega100](mazduino-mega100.md)**

#### Mazduino X600

ECU dengan layar 4.3 inci terintegrasi — unit dash dan ECU menjadi satu,
sehingga tidak memerlukan dash display terpisah.

**[Dokumentasi Mazduino X600](mazduino-x600.md)**

---

## Dash Display

Layar digital yang menampilkan data ECU secara real-time — RPM, gigi,
kecepatan, dan pembacaan sensor. Dash membaca data dari ECU lewat CAN Bus atau
Serial; ia tidak mengendalikan mesin.

### Mazduino Racedash

| Racedash 3.5" / 4" | Racedash Pro | Dash R4 |
|:-------------------:|:------------:|:-------:|
| ![Mazduino Racedash](img/dash/racedash-jst4-product.png) | ![Mazduino Racedash Pro M4](img/dash/racedash-pro-m4.jpeg) | ![Mazduino Dash R4](img/dash/dash-r4-themes.gif) |

**Varian yang Tersedia:**

- **[Racedash 3.5" & 4"](mazduino-racedash.md)** — Konektor JST 4 Pin (3.5") dan DTM4 (4"/Cabus)
- **[Racedash Pro — M4, M5, M7 (4.3", 5" & 7")](mazduino-racedash-pro.md)** — Layar lebih besar, pengaturan lewat aplikasi DashTune
- **[Dash R4](mazduino-dash-r4.md)** — Layar bulat 4" dengan layar sentuh dan tema dari Theme Store DashTune

**ECU yang didukung:** rusEFI, Haltech, MaxxECU, Speeduino, OBD-II, dan
lainnya — daftar lengkap dan cara mengatur ECU ada di
[Konfigurasi ECU](setting-ecu-racedash.md). Untuk OBD-II hanya varian CAN Bus
(ISO 15765-4) yang didukung dan tidak semua mobil dapat dibaca — lihat
[batasannya](mazduino-racedash-pro.md#batasan-obd-ii).

**Cara mengaturnya berbeda antar varian:**

- **Racedash 3.5" & 4"** — lewat aplikasi **DashTune** melalui WiFi yang
  dipancarkan dash ([panduannya](mazduino-racedash.md#pengaturan-lewat-dashtune)).
  Cara lama lewat browser masih ada untuk yang belum bisa memakai DashTune.
- **Racedash Pro M4 / M5 / M7** — lewat aplikasi **DashTune** melalui Bluetooth,
  atau dari layar sentuh dash itu sendiri. Varian ini **tidak** dapat diatur
  lewat browser.
- **Dash R4** — lewat aplikasi **DashTune** melalui Bluetooth.

---

## Aksesori

Modul tambahan yang terhubung ke bus CAN yang sama dengan ECU dan dash.

- **[WBO CAN Controller](wbo-can-controller.md)** — wideband oxygen controller
  untuk sensor LSU 4.9; nilai lambda/AFR dikirim lewat CAN, jadi ECU tidak perlu
  input analog untuk wideband.
- **[Wideband X1](wideband-x1.md)** — wideband controller satu channel dengan
  konektor DTM, untuk sensor LSU 4.9, LSU ADV, dan LSU 4.2; data dikirim lewat
  CAN.
- **[CAN IO Extender](can-io-extender.md)** — menambah input dan output ke
  Racedash lewat bus CAN, untuk sensor dan saklar yang tidak dibaca ECU.

---

## Software

- **[Mazduino Tuner](mazduino-tuner-manual.md)** (alpha) — software tuning resmi
  untuk ECU Mazduino berbasis rusEFI. Menu dibaca langsung dari firmware di ECU,
  dan firmware bisa diupdate dari aplikasi.
- **[TunerStudio](tunerstudio-manual.md)** — software tuning yang juga didukung
  penuh, memakai file `.ini` dari bundle firmware.
- **DashTune** — aplikasi Android untuk mengatur Racedash dan Dash R4; lihat
  halaman dash masing-masing.

---

## Memulai

### Kalau Anda memakai ECU

1. **Cek model dan revisi** — Lihat versi yang tercetak di PCB, lalu buka halaman dokumentasi revisi tersebut untuk pinout dan wiring
2. **Siapkan sensor dan wiring** — Ikuti [Persiapan Sensor dan Wiring](persiapan-sensor-wiring.md) dan [Rekomendasi Ukuran Kabel](rekomendasi-ukuran-kabel.md)
3. **Install firmware** — Download bundle board target yang sesuai dari [github.com/mazduino/mazduino-fw][mazduino-fw-releases] (lihat [tabel kompatibilitas](downloads.md#tabel-kompatibilitas)), lalu flash sesuai [halaman Downloads](downloads.md)
4. **Hubungkan software tuning** — [Mazduino Tuner](mazduino-tuner-manual.md), atau TunerStudio dengan file `.ini` dari bundle yang sama
5. **Cek pin** — Pada revisi lama, ubah pin sesuai [tabel pin yang perlu diubah](downloads.md#pin-yang-perlu-diubah-pada-revisi-lama). Pada Mega100, pilih preset board Speeduino
6. **Mulai tuning** — Atur [Menu Setup](tunerstudio-setup.md), lalu gunakan base map sebagai titik awal dan sesuaikan untuk aplikasi spesifik Anda

### Kalau Anda memakai Racedash

1. **Pasang dash** — Sambungkan ke ECU lewat CAN Bus atau Serial sesuai pinout di halaman varian Anda
2. **Atur ECU** — Aktifkan broadcast data di ECU sesuai [Konfigurasi ECU](setting-ecu-racedash.md)
3. **Pilih protokol ECU** — Racedash Pro (M4, M5, M7, M7 Pro): pilih di setting dash atau DashTune. Racedash Basic M2, M3, C1: pilih di kartu **Protokol CAN** DashTune. M1: protokol mengikuti firmware pesanan; kalau ganti ECU, pakai **Flash protokol lain** di menu Update Firmware DashTune
4. **Pasang DashTune** — Cari DashTune di [Google Play](https://play.google.com/store/apps/details?id=com.mazduino.dashtune), install, lalu sambungkan ke dash lewat Bluetooth
5. **Atur tampilan** — Pilih template, data tiap panel, lampu peringatan, dan splash screen dari DashTune

---

## Dokumentasi

### Panduan Umum
- **[Downloads](downloads.md)** - Firmware Mazduino, file .ini untuk TunerStudio, dan panduan flashing
- **[Manual Mazduino Tuner](mazduino-tuner-manual.md)** - Instalasi, tuning, logger, diagnostik, dan update firmware
- **[Manual TunerStudio](tunerstudio-manual.md)** - Panduan lengkap tuning dan konfigurasi ECU
- **[Persiapan Sensor dan Wiring](persiapan-sensor-wiring.md)** - Sensor dasar dan prinsip wiring sebelum tuning
- **[Custom Firmware](firmware/index.md)** - Fitur tambahan firmware Mazduino: CAN input/output, spark cut, rotational idle, dan lainnya
- **[Tentang](about.md)** - Informasi lengkap tentang proyek Mazduino

### Dokumentasi Hardware — ECU
- **[LITE v0.1](mazduino-lite-v0.1.md)**, **[v0.2](mazduino-lite-v0.2.md)**, **[v0.3](mazduino-lite-v0.3.md)** - ECU 4-silinder dengan IGBT builtin dan konektor Yamaha 33-pin
- **[Compact 4CH v1](mazduino-compact-4ch-v1.md)** - Spesifikasi dan wiring untuk v1
- **[Compact 4CH v2.1](mazduino-compact-4ch-v2.1.md)** - Dengan knock sensor dan konektor Yamaha
- **[Compact 4CH v2.2](mazduino-compact-4ch-v2.2.md)** - Dengan high side switching
- **[Compact 4CH v2.3](mazduino-compact-4ch-v2.3.md)** - Pin mapping dioptimalkan, knock sensor diperbaiki, RTC battery
- **[Compact 4CH v2.5](mazduino-compact-4ch-v2.5.md)** - Dual high side output, optimasi Hall Input, dan optimasi Analog Input
- **[Mini 6CH v1.0-v1.2](mazduino-mini-6ch-v1.0-v1.2.md)** - Versi standar dengan fitur dasar
- **[Mini 6CH v1.3](mazduino-mini-6ch-v1.3.md)** - Dengan knock input dan ETB support
- **[Mini 6CH v1.3B](mazduino-mini-6ch-v1.3b.md)** - MCU upgrade, optimisasi hardware dan input analog tambahan
- **[Mini 6CH v1.3C](mazduino-mini-6ch-v1.3c.md)** - Optimisasi pin MCU, knock input tunggal, dan Vdrive ignition terpisah
- **[Mini 6CH v1.3D](mazduino-mini-6ch-v1.3d.md)** - Pembacaan sensor analog lebih stabil dan terminasi CAN onboard
- **[Mini 6CH v1.3E](mazduino-mini-6ch-v1.3e.md)** - Pinout sama dengan v1.3D, setelan Analog divider ratio 1.56 - **versi produksi terbaru**
- **[Mini 6CH v1.4](mazduino-mini-6ch-v1.4.md)** - Sempat diproduksi; versi produksi terbaru adalah v1.3E
- **[Mazduino Core rev0](mazduino-core-rev0.md)** - Konektor 48-pin, dual ETB, dual CAN bus
- **[Mazduino Core rev1](mazduino-core-rev1.md)** - Revisi terbaru lini Core
- **[Mazduino Mega100](mazduino-mega100.md)** - Pengganti Arduino Mega berbasis STM32F407 untuk board Speeduino
- **[Mazduino X600](mazduino-x600.md)** - ECU dengan layar 4.3 inci terintegrasi

### Dokumentasi Hardware — Dash Display
- **[Mazduino Racedash 3.5" & 4"](mazduino-racedash.md)** - Dash display konektor JST 4 Pin dan DTM4
- **[Mazduino Racedash Pro](mazduino-racedash-pro.md)** - Varian layar 4.3", 5", dan 7" (M4, M5, M7)
- **[Mazduino Dash R4](mazduino-dash-r4.md)** - Dash bulat 4" dengan layar sentuh
- **[Konfigurasi ECU untuk Racedash](setting-ecu-racedash.md)** - Pengaturan ECU per merek agar data tampil di dash

### Dokumentasi Hardware — Aksesori
- **[WBO CAN Controller](wbo-can-controller.md)** - Wideband controller LSU 4.9 lewat CAN
- **[Wideband X1](wideband-x1.md)** - Wideband controller dengan konektor DTM, lewat CAN
- **[CAN IO Extender](can-io-extender.md)** - Input dan output tambahan untuk Racedash lewat CAN

---

## Dukungan

Ada dua cara mendapat bantuan:

- **Chat di [mazduino.com](https://www.mazduino.com)** — tombol chat ada di
  setiap halaman (perlu login). Pertanyaan dijawab dulu oleh asisten AI; kalau
  butuh orang, tekan tombol untuk dialihkan ke tim Mazduino.
- **GitHub [github.com/mazduino][mazduino-github]** — source code firmware dan
  software Mazduino, untuk yang ingin melihat kode atau berkontribusi.

## PCB Design dan Technical Resources

Untuk informasi detail mengenai PCB design, schematic, dan Bill of Materials (BOM) untuk perangkat keras Mazduino, silakan kunjungi:

**[Mazduino Wiki][mazduino-hw]**

[mazduino-fw-releases]: https://github.com/mazduino/mazduino-fw/releases
[mazduino-github]: https://github.com/mazduino
[mazduino-hw]: https://github.com/mazduino/mazduino/wiki

Wiki ini berisi:

- Schematic lengkap untuk semua versi
- PCB layout dan routing details
- Bill of Materials (BOM) dengan part numbers
- Assembly notes dan manufacturing guidelines
- Design considerations dan engineering decisions
- Revision history dan changelog detail
