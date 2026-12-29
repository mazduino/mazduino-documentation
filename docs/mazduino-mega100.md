# Mazduino Mega100

## Gambaran Umum

Mazduino Mega100 adalah board MCU **STM32F407** dengan ukuran dan header yang sama dengan Arduino Mega 2560. Board ini dipasang di soket Arduino Mega pada board Speeduino, menggantikan Arduino Mega, sehingga board Speeduino yang sudah ada bisa menjalankan firmware **rusEFI Mazduino**.

Dengan Mega100, board Speeduino mendapat MCU ARM Cortex-M4 168 MHz, USB, slot microSD, CAN bus, dan fitur firmware rusEFI seperti Lua, boost, VVT, launch control dan data logging. Pin injektor, coil, trigger, sensor dan output diatur dari TunerStudio dengan satu tombol preset sesuai board Speeduino yang dipakai.

Dokumentasi ini mengikuti hardware **Mega100 v1.3** (Mega converter v1.3).

![Mazduino Mega100 tampak depan](img/mega100/mega100-front.jpeg)

*Render rev1.2. Tata letak komponen di v1.3 bisa sedikit berbeda.*

## Varian Firmware

Ada dua firmware, dipilih sesuai chip STM32 yang terpasang:

| Firmware | Chip | Flash | Keterangan |
|----------|------|-------|------------|
| `mazduino-mega100` | STM32F407VGT6 | 1 MB | Fitur lengkap: Lua, ETB, traction control, software knock, SD card logging, transmisi otomatis (TCU) |
| `mazduino-mega100-512` | STM32F407VET6 | 512 KB | Fitur dikurangi supaya muat: tanpa Lua, ETB, traction control, software knock, SD card logging, boost, launch, anti-lag, VVT, sensor kecepatan, alternator, main relay dan TCU |

Perbandingan lengkap fitur per board ada di [FEATURES.md](https://github.com/mazduino/mazduino-fw/blob/master/boards/FEATURES.md). Mega100 dan Mega100-512 tidak punya varian [BIGFUEL](firmware/bigfuel.md).

Mazduino menyarankan firmware rusEFI Mazduino dari halaman [Unduhan](downloads.md). Untuk Mega100 1 MB juga tersedia firmware Speeduino, tetapi masih **pre-release dan belum diuji di hardware**. Mega100-512 tidak didukung firmware Speeduino. Lihat [Firmware Speeduino](downloads.md#firmware-speeduino).

## Versi Dengan Buffer dan Tanpa Buffer

Mega100 tersedia dalam dua versi. Bedanya ada di tegangan output digital (pin D) yang menggerakkan injektor, coil dan output lain di board Speeduino:

| Versi | Output digital | Keterangan |
|-------|----------------|------------|
| Dengan buffer | 5V | Output dinaikkan ke 5V seperti Arduino Mega |
| Tanpa buffer | 3,3V | Output langsung dari MCU |

Arduino Mega mengeluarkan output 5V, dan sebagian board Speeduino memakai MOSFET yang butuh gate 5V untuk terbuka penuh. Untuk versi **tanpa buffer**, ganti MOSFET tersebut dengan tipe logic level yang terbuka penuh di gate 3,3V.

!!! warning "MOSFET tidak terbuka penuh"
    MOSFET gate 5V yang hanya diberi 3,3V tidak terbuka penuh, sehingga MOSFET bisa panas dan output tidak bekerja dengan benar. Cek datasheet MOSFET di board Speeduino Anda sebelum memakai versi tanpa buffer.

Kata "buffer" di sini mengacu ke output digital. Input analog A0–A15 punya buffer sendiri (lihat Fitur Hardware).

Skematik v1.3 yang dipakai halaman ini adalah versi tanpa buffer.

## Fitur Hardware

- MCU **STM32F407** (ARM Cortex-M4, 168 MHz), kristal 8 MHz dan kristal RTC 32,768 kHz
- Ukuran dan header sama dengan Arduino Mega 2560, langsung masuk soket board Speeduino
- **16 input analog** (A0–A15) dengan buffer dan pembagi tegangan, sehingga sinyal sensor 0–5V aman untuk MCU 3,3V
- **USB Type-B** untuk TunerStudio dan update firmware (DFU), dengan proteksi ESD dan polyfuse
- **Slot microSD** untuk data logging (SPI3)
- **CAN bus** dengan transceiver di board
- Tombol **RESET** dan **BOOT** untuk masuk mode DFU
- Header **SWD** untuk ST-Link
- LED power dan LED status
- Regulator 3,3V di board, diambil dari suplai 5V board Speeduino

## Konektor dan Header

### Header Arduino Mega

![Mazduino Mega100 tampak belakang dengan label pin](img/mega100/mega100-back.jpeg)

Label di sisi belakang board menunjukkan nama pin header dan pin STM32-nya.

!!! warning "Label D18 dan D19 di board tertukar"
    Pakai **D18 = PD4** dan **D19 = PD3**.

Semua header Arduino Mega (D0–D53, A0–A15, power) ada di posisi yang sama dengan Arduino Mega 2560. Beberapa pin berbeda:

- **D21** dan **D46** tidak tersambung ke MCU.
- **D43** (PB7) dipakai LED status board. Jangan sambungkan apa pun, lihat
  [LED Status](#led-status).
- **A0–A15** hanya input. Karena lewat buffer, pin analog tidak bisa dipakai sebagai output.
- Pada header 10-pin di sisi D8–D13, posisi **SDA** dan **SCL** membawa **CANH** dan **CANL**, dan posisi **AREF** tidak tersambung. Pastikan board Speeduino tidak menyambungkan apa pun ke pin SDA/SCL di header itu.

### CAN Bus

CANH dan CANL tersedia di header 2-pin **J11** (pin 1 CANL, pin 2 CANH), dan juga di posisi SDA/SCL header 10-pin seperti di atas. Transceiver sudah ada di board, jadi kabel CAN dari dash, wideband atau perangkat lain langsung disambungkan ke CANH/CANL. Pengaturan CAN ada di [Konfigurasi CAN Bus](tunerstudio-canbus.md).

### SWD (J10)

| Pin | Fungsi |
|-----|--------|
| 1 | 3,3V |
| 2 | SWDIO |
| 3 | SWCLK |
| 4 | GND |

### Tombol dan LED

| Komponen | Fungsi |
|----------|--------|
| RESET | Restart MCU |
| BOOT | Tahan saat reset atau saat USB dicolok untuk masuk mode DFU |
| LED power (atas) | Menyala saat ada suplai 5V |
| LED status (bawah, **Signal**) | Menunjukkan keadaan firmware, lihat di bawah |

### LED Status

| LED **Signal** | Arti |
|---|---|
| Menyala terus | Berjalan normal |
| Mati | Ada critical error, atau firmware tidak berjalan |

LED ini tidak berkedip.

!!! warning "Jangan sambungkan apa pun ke D43"
    D43 aktif saat critical error, dan sesaat setiap kali ECU dinyalakan. Coil
    atau valve idle di pin ini akan ikut aktif.

Cek board Speeduino Anda:

| Board Speeduino | Pakai D43 untuk | Yang dilakukan |
|---|---|---|
| 01-05 MX5 PNP | Coil 2 | Tidak ada preset untuk board ini. Jangan sambungkan coil ke D43. |
| DIY-EFI CORE4 v1.0 | Kabel kedua valve idle 2 kabel | Lepas kabel itu dari valve. Preset membiarkan pin ini kosong, tetapi kabelnya tetap tersambung di board. |
| v0.2, v0.4, BMW PnP | Reset control | Tidak ada. Fungsi ini tidak dipakai. |

## Memasang di Board Speeduino

1. Matikan board Speeduino, lalu lepas Arduino Mega dari soketnya.
2. Pasang Mega100 di soket yang sama dengan arah yang sama seperti Arduino Mega. Pastikan semua pin masuk dan tidak ada yang bergeser.
3. Flash firmware `mazduino-mega100` (atau `mazduino-mega100-512` untuk chip 512 KB) lewat USB DFU atau ST-Link. Lihat bagian Flashing di halaman [Unduhan](downloads.md).
4. Buka TunerStudio dengan file `.ini` dari bundle firmware yang sama.
5. Terapkan preset pin sesuai board Speeduino Anda (lihat bagian berikut).

## Preset Pin Board Speeduino

Pin injektor, coil, trigger, sensor dan output berbeda antar board Speeduino. Firmware menyediakan preset untuk mengisi semuanya sekaligus.

Di TunerStudio, buka **Controller → Base Tunes**, lalu tekan tombol **Speeduino pins** yang sesuai board Anda. Tersedia preset untuk Speeduino v0.2, v0.3, v0.4, 96-97 MX5 PNP, NA6 MX5 PNP, UA4C, dan beberapa board Speeduino lain. Daftar lengkapnya terlihat di menu tersebut.

TunerStudio menampilkan pin dengan nama pin MCU, bukan nomor pin Arduino Mega. Contoh: D12 tampil sebagai `PA8`. Lihat [Tabel Pin Arduino Mega ke Pin MCU](#tabel-pin).

Setelah tombol ditekan, ECU langsung menyimpan pin baru. Sambungkan ulang TunerStudio supaya nilai baru terbaca, lalu matikan dan nyalakan ECU.

Preset mengisi:

- Injektor 1–4 dan coil 1–4
- Input trigger (crank) dan cam, atau trigger kedua untuk board yang memakainya
- TPS, MAP, IAT, CLT, O2, tegangan baterai dan baro
- Fuel pump, tach, fan, idle, boost dan VVT
- Driver stepper idle, VSS, flex fuel dan launch, jika ada di board tersebut

Preset menghapus pin lama di header Mega sebelum mengisi pin baru, jadi tidak ada sisa pin dari board lain. Pin yang tidak ada di board Speeduino dibiarkan kosong. Setelah preset diterapkan, pin tetap bisa diubah manual di TunerStudio.

Firmware baru memakai preset **Speeduino v0.4** sebagai bawaan.

!!! note "Board 01-05 MX5 PNP"
    Preset untuk 01-05 MX5 PNP tidak tersedia, karena coil 2 board itu ada di D43 (LED status) dan injektor 2 di D46 (tidak tersambung).

## Contoh Pin Mapping

Dua contoh hasil preset. Pin header adalah nomor pin di header Arduino Mega, dan pin STM32 adalah nama yang tampil di TunerStudio. Daftar semua pin ada di [Tabel Pin Arduino Mega ke Pin MCU](#tabel-pin), misalnya D12 = `PA8`.

### Speeduino v0.4

| Fungsi | Pin header | Pin STM32 |
|--------|------------|-----------|
| Injektor 1 | D8 | PD8 |
| Injektor 2 | D9 | PD9 |
| Injektor 3 | D10 | PD10 |
| Injektor 4 | D11 | PD11 |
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
| Tegangan baterai | A4 | PA4 |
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

O2 2 dan VSS tidak diisi preset ini. D16/D17 dipakai driver stepper, jadi port Bluetooth mati. Pin A3 dipakai MAP, jadi software knock tidak bisa dipakai.

### UA4C

| Fungsi | Pin header | Pin STM32 |
|--------|------------|-----------|
| Injektor 1 | D8 | PD8 |
| Injektor 2 | D7 | PB15 |
| Injektor 3 | D6 | PB14 |
| Injektor 4 | D5 | PB13 |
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
| Tegangan baterai | A2 | PA2 |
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

Flex fuel tidak diisi preset ini. D16/D17 tidak dipakai, jadi port Bluetooth tetap tersedia. Pin A3 dipakai TPS, jadi software knock tidak bisa dipakai.

## Catatan Fitur

### Bluetooth

Port Bluetooth TunerStudio ada di D16 (TX, PB10) dan D17 (RX, PB11). Banyak board Speeduino memakai D16/D17 untuk driver stepper idle, termasuk Speeduino v0.4. Pada preset seperti itu, port Bluetooth otomatis dimatikan. Detail wiring ada di [Bluetooth](firmware/bluetooth.md).

### Software Knock

Software knock membaca pin **PA3**, yaitu **A3** di header Mega. Pada preset yang memakai A3 untuk sensor, misalnya MAP di Speeduino v0.4 atau TPS di UA4C, biarkan knock tetap mati.

### SD Card

Firmware `mazduino-mega100` memakai slot microSD di board untuk data logging. Firmware `mazduino-mega100-512` tidak punya SD card logging.

<a id="tabel-pin"></a>

## Tabel Pin Arduino Mega ke Pin MCU

TunerStudio menampilkan pin dengan nama pin MCU, misalnya D12 = `PA8` dan A1 = `PA1`. Pakai tabel ini saat mengubah pin secara manual.

### Pin Sensor Tertulis INVALID

<a id="mazduino-tuner-alpha3"></a>

!!! warning "Mazduino Tuner 0.1.0-alpha.3: hati-hati dengan Restore"
    **Pasang [Mazduino Tuner 0.1.0-alpha.4](https://github.com/mazduino/mazduino-tuner/releases/tag/v0.1.0-alpha.4) dulu, baru update firmware.** Versi itu tidak lagi mengubah pin sensor menjadi `INVALID`. Pilihan tombol menurut tanggal firmware di bawah tetap berlaku. Dengan firmware lama sebelum 2026-08-20, cek juga pin sensor di alpha.4: isinya pin bawaan Speeduino v0.4.

    - **Firmware lama 2026-08-20 atau lebih baru:** pilih **Keep what the ECU has now** (**Pakai isi ECU sekarang**).
    - **Firmware lama sebelum 2026-08-20:** pilih **Restore the tune from before the update** (**Pulihkan tune sebelum update**), jangan hidupkan mesin, lalu pilih ulang pin sensor.

    Kalau muncul dialog **The tunes in Mazduino Tuner and in the ECU are not the
    same** (juga saat membuka proyek lama), salin file proyek dulu, karena **Use
    the ECU tune** (**Pakai tune ECU**) menimpa file proyek dengan isi ECU. Lalu:

    - Firmware lama 2026-08-20 atau lebih baru, atau tune sudah dikembalikan dengan Restore: pilih **Use the ECU tune** (**Pakai tune ECU**).
    - Firmware lama sebelum 2026-08-20 dan tune belum dikembalikan: pilih **Send the Mazduino Tuner tune to the ECU** (**Kirim tune Mazduino Tuner ke ECU**), jangan hidupkan mesin, lalu pilih ulang pin sensor.

    Tombol yang tersorot, **Send the Mazduino Tuner tune to
    the ECU** (**Kirim tune Mazduino Tuner ke ECU**), sama dengan Restore.

    Di alpha.3, Restore dan Send membuat pin sensor menjadi `INVALID` dan langsung
    menyimpannya. Setelah memakai salah satunya:

    1. Jangan hidupkan mesin.
    2. Pilih ulang pin sesuai board Speeduino Anda:

        | Input | Speeduino v0.4 | UA4C |
        |---|---|---|
        | CLT | `PA1` | `PA4` |
        | IAT | `PA0` | `PA5` |
        | MAP | `PA3` | `PA0` |
        | TPS | `PA2` | `PA3` |
        | Tegangan aki | `PA4` | `PA2` |
        | AFR | `PB0` | `PA1` |
        | AFR 2 | - | `PB1` |
        | Barometer | `PA5` | `PA7` |
        | Launch (kalau dipakai) | `PB8` | `PE14` |

        Pilih ulang juga sensor dan switch lain yang Anda pasang sendiri.

        Board lain: tombol [Speeduino pins](#preset-pin-board-speeduino) di
        TunerStudio mengisi **semua** pin, termasuk output dan trigger, dan
        langsung menyimpannya. Kalau Anda pernah mengubah pin sendiri, pilih pin
        dari [tabel pin](#tabel-pin).
    3. Burn.
    4. Matikan dan nyalakan ECU, lalu cek CLT, IAT, MAP, TPS dan tegangan aki
       sebelum menghidupkan mesin.

Pada firmware sebelum [Nightly 2026-12-29-2](mazduino-flasher.md#nightly-2026-12-29-2), pin sensor (CLT, IAT, MAP, TPS dan lainnya) tertulis `INVALID`. Mulai rilis itu pin tersebut tampil dengan nama pin MCU. Lakukan:

1. Simpan tune Anda sebagai file baru.
2. Update firmware, lalu pakai file `.ini` dari firmware yang sama.
3. Kalau aplikasi menanyakan tune mana yang dipakai, pilih nilai yang ada di ECU.
   Kalau firmware lama Anda dari sebelum 2026-08-20,
   [muat kembali tune Anda](mazduino-flasher.md#tune-firmware-lama).
4. Cek pin sensor dan input switch sesuai board Speeduino Anda. Pilih ulang pin yang masih `INVALID` dengan nama pin MCU dari tabel, misalnya A1 = `PA1`.

!!! warning "File `.msq` dari sebelum Nightly 2026-12-29-2"
    File itu tidak menyimpan pin MAP, CLT, IAT, TPS, tegangan aki, AFR,
    barometer dan switch launch. Setelah memuatnya, cek pin tersebut dan pilih
    ulang dari [tabel pin](#tabel-pin) kalau salah, sebelum mesin dihidupkan.
    Output dan trigger termuat sendiri. Update firmware biasa dari firmware
    2026-08-20 atau lebih baru mempertahankan semua setelan.

### Pin Digital

| Header | STM32 | Header | STM32 | Header | STM32 |
|--------|-------|--------|-------|--------|-------|
| D0 | PA10 | D18 | PD4 | D36 | PE4 |
| D1 | PA9 | D19 | PD3 | D37 | PE14 |
| D2 | PD7 | D20 | PB4 | D38 | PE3 |
| D3 | PB6 | D21 | tidak tersambung | D39 | PE13 |
| D4 | PB12 | D22 | PC9 | D40 | PE2 |
| D5 | PB13 | D23 | PC8 | D41 | PE12 |
| D6 | PB14 | D24 | PA15 | D42 | PE10 |
| D7 | PB15 | D25 | PB5 | D43 | PB7 (LED status) |
| D8 | PD8 | D26 | PC7 | D44 | PE0 |
| D9 | PD9 | D27 | PB2 | D45 | PE11 |
| D10 | PD10 | D28 | PC6 | D46 | tidak tersambung |
| D11 | PD11 | D29 | PE1 | D47 | PE9 |
| D12 | PA8 | D30 | PD14 | D48 | PE6 |
| D13 | PB3 | D31 | PD15 | D49 | PE8 |
| D14 | PD5 | D32 | PD12 | D50 | PE7 |
| D15 | PD6 | D33 | PD13 | D51 | PB8 |
| D16 | PB10 | D34 | PE5 | D52 | PC13 |
| D17 | PB11 | D35 | PE15 | D53 | PB9 |

### Pin Analog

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

### Pin Internal

Pin ini dipakai di dalam board dan tidak keluar di header Mega:

| Fungsi | STM32 |
|--------|-------|
| CAN TX / RX | PD1 / PD0 |
| SD card SPI3 (SCK, MISO, MOSI) | PC10, PC11, PC12 |
| SD card CS | PD2 |
