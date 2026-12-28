# Mazduino LITE v0.3

## Pengantar

Mazduino LITE v0.3 adalah versi terbaru dari keluarga ECU Mazduino LITE. Dirancang untuk aplikasi engine 4-silinder dengan 4 channel injector dan 2 channel ignition. Dibanding v0.2, board ini praktis sama — yang ditambahkan adalah header I2C untuk perangkat tambahan.

![Mazduino LITE ECU](img/lite/mazduino-lite-with-case.jpeg)

> **Firmware**: LITE memakai **[Mazduino-FW](https://github.com/mazduino/mazduino-fw)**,
> firmware Mazduino berbasis rusEFI yang kompatibel dengan firmware resmi
> rusEFI. Lihat [halaman Downloads](downloads.md#firmware-ecu).


**Perubahan v0.3 dari v0.2:**

- **Header I2C (J10)**: Dua pin SDA dan SCL dibawa keluar ke header, sebaris dengan header serial RX/TX yang sudah ada. Bus-nya sama dengan yang dipakai sensor barometer internal

!!! info "Pinout tidak berubah"
    Konektor utama 33-pin dan pemetaan pin MCU **identik dengan v0.2** (diverifikasi pin per pin dari file desain). Wiring harness dan konfigurasi firmware v0.2 dapat dipakai langsung tanpa perubahan.

**Yang diwarisi dari v0.2:**

- IGBT footprint D2Pak to 263 (umum & mudah ditemukan)
- Sensor barometer internal (optional)
- Jalur PCB yang diperbaiki

## Fitur Utama

### Sistem Input
- **Trigger Input**: CKP dan CMP untuk Hall/Optical sensors

- **VR Support**: Variable Reluctance sensors dengan konditioner module (modul VR opsional, tidak terpasang kecuali dipilih saat pembelian; sensor hall/optical tidak memerlukannya)

- **Analog Inputs**: 5x: 3 input 0-5V untuk MAP, TPS, dan O2, serta 2 input sensor suhu untuk IAT dan CLT

- **Digital Inputs**: 3x pullup untuk AC Switch, VSS, dan Clutch

- **Sensor Power**: 5V regulated dengan internal fuse protection

- **Barometer Internal**: **Optional, tidak terpasang default kecuali diminta** (sejak v0.2)

### Sistem Output
- **Injection**: 4x high-current drivers untuk sequential atau batch mode

- **Ignition**: 2x outputs dengan Smart Coil (5V/12V) dan IGBT support
  - IGBT footprint **D2Pak to 263** yang umum dan mudah ditemukan (sejak v0.2)
  - IGBT internal opsional, tergantung varian yang dipilih saat pembelian: **COP only** (tanpa IGBT, untuk smart coil/Coil On Plug) atau **IGBT** (IGBT terpasang, untuk dumb coil)

- **Control**: 5x relay outputs untuk fuel pump, fan, AC, main relay, tachometer

- **Idle Control**: 2x PWM outputs untuk ISC valve

### Coil dan Channel Ignition

Lite punya **2 channel ignition**, dan varian **IGBT** hanya punya **2 IGBT
internal**. Satu IGBT hanya bisa menggerakkan satu dumb coil, jadi IGBT
internal dipakai untuk **wasted spark dengan 2 coil**: coil dua ujung yang
memercikkan dua silinder sekaligus.

Pada varian **IGBT**, set jumper **Coil Voltage** ke **5V**: di sini satu output
hanya menggerakkan satu IGBT, dan 5V biasanya cukup.

| Coil | Yang dibutuhkan |
| :--- | :--- |
| 2 dumb coil wasted spark | Varian **IGBT** (IGBT internal) |
| 4 dumb coil, satu per silinder | Varian **COP only** + IGBT eksternal 4 channel, misalnya [IGBT 4CH](igbt-4ch.md) |
| Smart coil | Varian **COP only**, coil disambung langsung |

**4 dumb coil dengan 2 channel ignition** tetap bisa. ECU menyalakan coil secara
wasted spark: setiap channel ignition menyalakan dua coil yang silindernya
berpasangan. Karena satu IGBT hanya untuk satu coil, keempat coil perlu IGBT
eksternal:

- Pakai varian **COP only**, supaya output ignition Lite berupa sinyal, bukan
  coil dump. Jumper **JP10** dan **JP3** dipasang.
- Jangan pasang jumper itu pada LITE yang IGBT internalnya terpasang, dan jangan
  sambungkan output coil dari IGBT internal ke modul IGBT. Kalau LITE Anda
  varian IGBT, tanyakan ke kami dulu.
- Sambungkan **Ignition 1** ke input dua channel IGBT eksternal untuk pasangan
  silinder pertama, dan **Ignition 2** ke input dua channel untuk pasangan
  kedua. Pada mesin 4 silinder dengan firing order 1-3-4-2, pasangannya
  silinder 1 & 4 dan silinder 2 & 3. Dengan [IGBT 4CH](igbt-4ch.md): Ignition 1 ke IN1 dan IN4,
  Ignition 2 ke IN2 dan IN3.
- Set jumper **Coil Voltage** ke **12V** supaya aman, karena satu output memicu
  dua input IGBT sekaligus. Boleh mencoba **5V** dulu; kalau ada coil yang tidak
  menyala, ubah ke 12V. Matikan ECU sebelum mengubah jumper.
- **Awas smart coil:** pakai 12V hanya kalau tidak ada smart coil yang
  tersambung ke output ignition Lite. Smart coil 5V rusak kalau diberi sinyal
  12V.
- Di TunerStudio, set **Ignition Mode** ke `Wasted Spark`, dan isi dwell sesuai
  data coil.

### Komunikasi
- **USB Type-C**: Modern connector untuk tuning dan programming

- **CAN Bus**: 4-pin connector dengan power selection (5V/12V)

- **Serial**: Header RX/TX untuk komunikasi tambahan

- **I2C (Baru di v0.3)**: Header SDA/SCL untuk perangkat I2C tambahan

### Penyimpanan dan Timing
- **SD Card**: Micro SD untuk onboard data logging (max 32GB)

- **RTC**: Battery-backed real-time clock

- **Processor**: ARM Cortex-M4

## Sistem Konektor

### Konektor Utama 33-Pin

![Connector Layout](img/lite/mazduino-lite-connector-layout.jpeg)

#### Layout Konektor
```
11  10   9   8   7   6   5   4   3   2   1
22  21  20  19  18  17  16  15  14  13  12
33  32  31  30  29  28  27  26  25  24  23
```

#### Pin Assignment v0.3

| Pin | Fungsi | Deskripsi |
|-----|----------|-------------|
| 1 | Idle 1 | Output kontrol idle 1 |
| 2 | Idle 2 | Output kontrol idle 2 |
| 3 | CKP/Digital1 | Crankshaft position |
| 4 | VR1- | VR sensor negatif |
| 5 | Ignition 1 | Channel pengapian 1 |
| 6 | Main Relay | Kontrol relay utama |
| 7 | **Ground Coil** | **Ground untuk coil** |
| 8 | Tacho/RPM | Output tachometer |
| 9 | **Ignition 2** | **Channel pengapian 2** |
| 10 | +5V | Output referensi 5V |
| 11 | +12V | Power utama 12V |
| 12 | Injector 3 | Channel injektor 3 |
| 13 | Injector 4 | Channel injektor 4 |
| 14 | CMP/Digital2 | Camshaft position |
| 15 | VR2- | VR sensor negatif 2 |
| 16 | VR2+ | VR sensor positif 2 |
| 17 | AC Relay | Kontrol relay AC |
| 18 | Fuel Pump Relay | Kontrol pompa bahan bakar |
| 19 | Fan Relay | Kontrol relay kipas |
| 20 | IAT | Intake air temperature |
| 21 | TPS | Throttle position sensor |
| 22 | Ground ECU | Ground ECU |
| 23 | Injector 2 | Channel injektor 2 |
| 24 | Injector 1 | Channel injektor 1 |
| 25 | Ground Sensor | Ground sensor |
| 26 | Ground Sensor | Ground sensor |
| 27 | VR1+ | VR sensor positif 1 |
| 28 | MAP | Manifold absolute pressure |
| 29 | Clutch/Digital3 | Input posisi kopling |
| 30 | CLT | Coolant temperature |
| 31 | AC Switch Input | Input switch AC (Aktif Ground) |
| 32 | VSS/Digital4 | Vehicle speed sensor |
| 33 | O2 Sensor | Sensor oksigen |

**Perbedaan Penting terhadap v0.1**: Pin 7 dan 9 **ditukar** sejak v0.2 — Pin 7 adalah **Ground Coil**, Pin 9 adalah **Ignition 2**. Pinout v0.3 sama persis dengan v0.2

!!! warning "Ground Coil (pin 7) wajib dipasang pada varian IGBT"
    Pada varian **IGBT**, pin 7 **Ground Coil** wajib disambung. Tanpa ground coil, sinyal coil (dump) tidak keluar dan pengapian tidak bekerja.

    Ground coil adalah **ground kotor** (arus besar dari coil). **Jangan** satukan dengan Ground ECU:

    - **Ground Coil (pin 7)**: langsung ke blok mesin (engine).
    - **Ground ECU (pin 22)**: langsung ke negatif aki.

### CAN Bus Konektor (4-Pin)

| Pin | Fungsi |
|-----|----------|
| 1 | Power (12V/5V selectable) |
| 2 | CAN Low |
| 3 | CAN High |
| 4 | Ground |

### Batas Arus Output Relay

Output main relay, fuel pump, fan, dan AC adalah output low-side (menyambung ke ground) untuk menggerakkan **coil relay**, bukan untuk menggerakkan beban besar secara langsung.

| Output | Pin | Arus maksimum |
|--------|-----|---------------|
| Main Relay | 6 | 1 A |
| Fuel Pump | 18 | 1 A |
| Fan | 19 | 1 A |
| AC Relay | 17 | 1 A |
| Tacho | 8 | 0.1 A (sinyal saja) |

- Coil relay otomotif standar hanya menarik sekitar 0.1-0.25 A, jadi aman di semua output relay di atas.
- Beban resistif kecil seperti LED, lampu indikator, atau shift light (sampai sekitar 5 W) boleh langsung dipasang, selama arusnya tidak lebih dari 1 A.
- Beban induktif kecil seperti solenoid kecil maksimal 1 A.
- **Jangan** menghubungkan pompa bensin, motor kipas, atau kopling kompresor AC langsung ke ECU. Selalu gunakan relay.
- Output tacho hanya untuk sinyal ke tachometer atau dashboard. Jangan dipakai untuk relay atau beban induktif.

> **Penting**: Ambil + coil semua relay yang dikendalikan ECU dari 12V switched (ikut kunci kontak) yang sama dengan pin 11, jangan langsung dari aki. Jika + coil disambung ke aki, saat kunci kontak OFF arus bisa mengalir balik dari coil ke ECU lewat proteksi internal output. ECU jadi tetap mendapat power, dan main relay bisa tidak mau mati.

## Pin Mapping MCU

Untuk pengguna lanjutan dan pengembangan firmware:

| Fungsi | Pin MCU |
|----------|---------|
| Ignition Output 1 | PE15 |
| Ignition Output 2 | PE14 |
| Injection Output 1 | PD8 |
| Injection Output 2 | PB15 |
| Injection Output 3 | PB14 |
| Injection Output 4 | PB13 |
| MAP Sensor | PA0 |
| TPS | PA3 |
| IAT Sensor | PA5 |
| CLT Sensor | PA4 |
| O2 Sensor | PA1 |
| Battery/Voltage Reff | PA2 |
| AC Input | PB0 |
| Clutch Input | PE13 |
| VSS | PD7 |
| CKP | PC6 |
| CMP | PE11 |
| VR1 | PD3 |
| VR2 | PD4 |
| Tacho | PC9 |
| Fuelpump Relay | PC8 |
| FAN Relay | PA15 |
| AC Compresor Relay | PC7 |
| Main Relay | PE8 |
| Idle 1 | PD9 |
| Idle 2 | PD10 |
| TXD1 | PA9 |
| RXD1 | PA10 |
| TXD3 | PB10 |
| RXD3 | PB11 |
| **BARO SCL** | **PB10** |
| **BARO SDA** | **PB11** |
| TXCAN | PD1 |
| RXCAN | PD0 |
| SD CS | PD2 |
| SPI3 CLK | PC10 |
| SPI3 MISO | PC11 |
| SPI3 MOSI | PC12 |

**Barometric Pressure Sensor** (sejak v0.2)

- **BARO SCL**: PB10 (shared dengan TXD3)

- **BARO SDA**: PB11 (shared dengan RXD3)

Barometer bersifat opsional dan hanya terpasang jika dipilih saat pembelian. Jika terpasang, PB10/PB11 dipakai bus I2C barometer, sehingga TXD3/RXD3 tidak bisa dipakai sebagai serial pada saat yang sama.

## Konfigurasi Hardware

### Pengaturan Jumper Kritis

**PENTING**: Konfigurasi jumper harus benar sebelum power-up!

#### Top Side Board
- **Coil Voltage**: 12V/5V selection. Cek jumpernya sebelum coil disambung. Di board tertulis **Ignition Vdrive**.

- **IGN1/IGN2 Mode**: header 2-pin Smart Coil / bypass IGBT (**JP10** untuk IGN1, **JP3** untuk IGN2)
  - **Jumper dipasang**: meneruskan sinyal ignition ke konektor pada board tanpa IGBT (varian **COP only**), untuk smart coil atau modul IGBT eksternal
  - **Jumper dilepas**: coil digerakkan IGBT internal (varian **IGBT**, footprint D2Pak / TO-263). Jangan pasang jumper ini pada varian IGBT

- **CAN Terminator**: Enable/disable resistor terminator

- **VR Conditioner**: 8-pin connector untuk VR module (opsional, terpasang hanya jika dipilih saat pembelian)

#### Bottom Side Board
- **Tacho Signal**: 5V/12V output selection (default 12V)

- **VR1/Hall, VR2/Hall**: Input type selection

- **Digital Pullup**: Enable internal pullup resistors

- **CAN Power**: 12V/5V pada CAN connector

### Solder Jumper di Bagian Bawah Board

#### Jumper VR/HALL dan PULLUP (input trigger 1 dan 2)

![Solder jumper VR/HALL dan PULLUP](img/lite/mazduino-lite-jumper-vr-hall-pullup.jpg)

Setiap input trigger (VR1 dan VR2) punya dua solder jumper:

- **VR/HALL** (3 pad): pad tengah disambung ke sisi **HALL** atau sisi **VR**. Sisi yang bertanda segitiga di silkscreen adalah sisi **VR**.
- **PULLUP** (2 pad): disambung untuk mengaktifkan pullup ke 5V.

| Jenis sensor | Jumper VR/HALL | Jumper PULLUP |
|---|---|---|
| Hall / optical | Tengah disambung ke **HALL** | **Disambung** |
| VR (perlu modul VR conditioner) | Tengah disambung ke **VR** | **Dibuka** (tidak disambung): modul VR sudah punya pullup sendiri |

Foto di atas menunjukkan kedua input diatur untuk sensor **Hall** dengan **PULLUP** tersambung. Pada varian VR, PULLUP sudah dalam keadaan terbuka. Jangan sambungkan PULLUP saat memakai sensor VR, dan jangan sambungkan pad tengah ke VR dan HALL sekaligus.

#### Jumper Tach Sinyal 12V/5V

![Solder jumper Tach Sinyal 12V/5V](img/lite/mazduino-lite-jumper-tach-signal.jpg)

Jumper **Tach Sinyal** menentukan tegangan tinggi sinyal output tachometer (pin 8, Tacho/RPM):

- **12V** (default, seperti di foto): untuk tachometer atau panel instrumen standar kendaraan.
- **5V**: untuk tachometer atau dashboard yang hanya menerima sinyal 5V.

Sisi yang bertanda segitiga di silkscreen adalah sisi **12V**. Pad tengah hanya boleh disambung ke salah satu sisi, 12V atau 5V.

### Perbaikan yang Dibawa dari v0.2

**Perbaikan Utama:**

- **Jalur PCB**: Perbaikan routing dan koreksi jalur untuk kemudahan jumper

- **IGBT Compatibility**: Footprint yang lebih umum dan mudah ditemukan

- **Barometer Support**: Mounting untuk sensor barometer internal (optional)

- **Pin Assignment**: Optimasi pin assignment untuk konektor 33-pin

### Header I2C (Baru di v0.3)

Dua pin bus I2C dibawa keluar ke header **J10**, sebaris dengan header serial RX/TX yang sudah ada di v0.2.

| Pin J10 | Sinyal | Pin MCU |
|---------|--------|---------|
| 1 | SDA | PB11 |
| 2 | SCL | PB10 |

**Yang perlu diperhatikan:**

- **Level 3.3V**: Bus ini bekerja di 3.3V — kedua jalur sudah di-pullup ke 3.3V di board. **Jangan sambungkan modul I2C yang jalurnya bekerja di 5V** tanpa level shifter, karena tegangan itu masuk langsung ke pin MCU

- **Pull-up sudah ada**: Modul tambahan tidak perlu membawa pull-up sendiri

- **Hanya dua jalur**: Header ini hanya membawa SDA dan SCL — tidak ada power maupun ground di situ, jadi modul tambahan perlu mengambil power dan ground dari tempat lain

- **Bus dipakai bersama**: Ini bus yang sama dengan sensor barometer internal. Modul tambahan harus memakai alamat I2C yang berbeda dari barometer

- **Dukungan firmware**: Header ini hanya menyediakan jalurnya — perangkat yang disambungkan tetap harus didukung firmware yang Anda pakai

### Sensor Barometer Internal (Optional)

Sensor barometer internal tersedia sebagai opsi sejak v0.2

**Spesifikasi:**

- **Sensor Type**: Barometric Pressure Sensor

- **Interface**: I2C

- **Pin MCU**: BARO SCL (PB10), BARO SDA (PB11)

- **Ketersediaan**: Optional - tidak terpasang default, dapat diminta saat pembelian

- **Fungsi**: Koreksi altitude dan referensi tekanan atmosfer

**Cara Pemesanan:**
Hubungi tim Mazduino dan sebutkan kebutuhan "barometer internal" saat pembelian LITE v0.3

### Rekomendasi Penggunaan v0.3

**Ideal untuk:**

- **Semua aplikasi** engine management
- Setup dengan **IGBT Internal**
- Aplikasi yang memerlukan **barometer internal**
- **Pengguna baru** dan instalasi yang mudah
- Project dengan komponen yang mudah ditemukan

**Keunggulan:**

- IGBT footprint umum (D2Pak to 263)
- Jalur PCB yang diperbaiki
- Optional barometer internal
- Reliability yang lebih baik

### Peringatan Keselamatan

**PERINGATAN**:

- **Jangan hubungkan sinyal 12V langsung ke ECU input**
- **Verifikasi coil voltage jumper sebelum koneksi**
- **Gunakan sensor ground terpisah dari power ground**
- **Check all jumper settings sebelum first power-up**

**CATATAN PINOUT v0.3**:

- **Pin 7**: Ground Coil (berbeda dengan v0.1)

- **Pin 9**: Ignition 2 (berbeda dengan v0.1)

- **Periksa kembali koneksi saat upgrade dari v0.1**

## Perbandingan Antar Versi

| Aspek | v0.1 | v0.2 | v0.3 |
|-------|------|------|------|
| **IGBT Footprint** | Tidak umum (issue) | D2Pak to 263 (umum) | D2Pak to 263 (umum) |
| **Pin 7** | Ignition 2 | Ground Coil | Ground Coil |
| **Pin 9** | Ground Coil | Ignition 2 | Ignition 2 |
| **Barometer Internal** | Tidak tersedia | Optional | Optional |
| **Jalur PCB** | Standard | Diperbaiki | Diperbaiki |
| **Header I2C** | Tidak ada | Tidak ada | Ada (J10) |
| **Rekomendasi** | COP/IGBT Eksternal ([IGBT 4CH](igbt-4ch.md)) | Semua aplikasi | Semua aplikasi |

Upgrade dari v0.2 ke v0.3 tidak menuntut perubahan apa pun pada harness maupun konfigurasi firmware.

---

## Wiring Harness

Rekomendasi ukuran kabel per pin untuk Mazduino LITE v0.3, lengkap dengan rekap jumlah kabel tiap ukuran, tersedia di [Rekomendasi Ukuran Kabel Harness](rekomendasi-ukuran-kabel.md).
