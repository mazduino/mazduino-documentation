# Menu CAN-bus

Menu **CAN-bus** mengatur komunikasi ECU lewat CAN: bitrate dan pin bus, broadcast data untuk dash dan logger, sensor yang datang lewat CAN (wideband, EGT, kecepatan), serta fitur CAN tambahan firmware Mazduino untuk membaca dan mengirim frame sendiri.

Menu ini ada di tombol **CAN-bus** di bagian atas jendela TunerStudio.

!!! note "Nilai di screenshot"
    Screenshot di halaman ini diambil dari project contoh Mazduino LITE. Angkanya adalah nilai project tersebut, bukan rekomendasi.

Isi menu:

| Menu | Kegunaan |
|---|---|
| [**CAN Bus Settings**](#can-bus-settings) | Bitrate, pin, baca/tulis CAN, dan broadcast rusEFI |
| [**CAN Vehicle speed sensor**](#can-vehicle-speed-sensor) | Kecepatan kendaraan dari CAN mobil |
| [**CAN O2 sensors**](#can-o2-sensors) | Wideband lewat CAN |
| [**CAN EGT sensors**](#can-egt-sensors) | EGT lewat CAN |
| [**CAN MS IO-Box Settings**](#can-ms-io-box-settings) | Modul IO-Box di bus CAN |
| [**CAN Analog inputs**](#can-analog-inputs) | Nilai dari frame CAN sebagai input analog virtual |
| [**CAN Sensor inputs**](#can-sensor-inputs) | Nilai dari frame CAN langsung ke sensor ECU |
| [**CAN Switch inputs**](#can-switch-inputs) | Bit dari frame CAN sebagai switch |
| [**CAN Outputs → CAN Output 1–8**](#can-outputs) | Kirim frame berisi data ECU secara berkala |
| [**Triggered CAN Outputs → Triggered CAN Output 1–8**](#triggered-can-outputs) | Kirim frame saat input berubah |

Lima menu terakhir adalah tambahan firmware Mazduino. Dialognya menampilkan link ke halaman wiki fitur masing-masing.

## CAN Bus Settings

**CAN-bus → CAN Bus Settings**

![CAN Bus Communication](img/tunerstudio/canbus-settings.jpg)

### CAN Bus

| Field | Keterangan |
|---|---|
| **CAN dash type** | Meniru protokol cluster/dash mobil tertentu. Untuk Racedash dan sebagian besar instalasi: **None**. |
| **Inertia Measurement Unit** | Sensor gerak (IMU) eksternal. Tanpa IMU: **None**. |
| **CAN read enabled** | ECU membaca frame dari bus. Wajib aktif untuk wideband CAN, CAN VSS, CAN EGT, dan semua CAN input. |
| **CAN write enabled** | ECU mengirim frame ke bus. Wajib aktif untuk broadcast, CAN Output, dan wideband tools. |
| **Enable rusEFI CAN broadcast** | Mengirim data mesin dalam format broadcast rusEFI. Ini yang dibaca Racedash. |
| **Board state broadcast** | Mengirim statistik board. |
| **rusEFI CAN data bus** | Bus tempat broadcast dikirim: first atau second. |
| **rusEFI CAN data base address** | ID frame pertama broadcast. Bawaan **512** (`0x200`). |
| **rusEFI CAN data address type** | **11 bit** (standar) atau **29 bit** (extended). |
| **rusEFI CAN data period** | Jarak antar kiriman broadcast dalam ms. |
| **Send cams frame** / **Send EGT frame** / **Send knock frame** / **Send pit limiter frame** | Frame broadcast opsional, lihat di bawah. |

Field broadcast (data bus sampai Send pit limiter frame) baru aktif setelah **Enable rusEFI CAN broadcast** dinyalakan.

### Frame Opsional rusEFI CAN Broadcast

Frame broadcast berikut jarang dipakai, sehingga bawaannya **mati**. Opsinya muncul setelah **Enable rusEFI CAN Broadcast** dinyalakan. Nyalakan hanya jika perangkat penerima (dash, logger, PDM) memang membaca datanya:

- **Send cams frame** - Frame base + 8 (`0x208` pada base `0x200`): posisi VVT aktual dan target.
- **Send EGT frame** - Frame base + 9 (`0x209`): suhu gas buang (EGT).
- **Send knock frame** - Frame base + 10 (`0x20A`): level knock per silinder.
- **Send pit limiter frame** - Frame base + 12 (`0x20C`): status [pit limiter](#frame-base-12-pit-limiter). Mulai firmware Nightly 5 Desember 2026.

Frame lain tetap dikirim seperti biasa, dan ID-nya tidak bergeser walaupun frame opsional dimatikan. Mematikan frame yang tidak dipakai mengurangi beban bus CAN.

!!! note "Firmware Nightly 21 November 2026 atau lebih baru"
    Opsi ini ada mulai firmware Nightly 21 November 2026. Pada firmware ini ketiga frame mati, termasuk pada tune lama yang di-load ulang. Jika dash atau logger Anda menampilkan VVT, EGT atau knock per silinder dari broadcast rusEFI, nyalakan lagi opsinya lalu burn.

### Frame Base + 11: Launch dan Boost Target

Frame base + 11 (`0x20B` pada base `0x200`) sekarang panjangnya 8 byte dan membawa status launch control dan target boost:

- **Byte 0**: bit 0 pedal rem (sama seperti sebelumnya), bit 1 launch control sedang membatasi, bit 2 switch launch ON, bit 3 closed-loop boost control berjalan.
- **Byte 2–3**: target boost closed-loop, little-endian, 0,0333 kPa per bit (absolut, skala sama dengan MAP di base + 3). Bernilai 0 kalau bit 3 mati.
- Byte 1 dan byte 4–7 dicadangkan dan bernilai 0.

Dulu frame ini dikirim hanya 1 byte, sehingga dash yang hanya menerima frame 8 byte tidak pernah melihat status pedal rem. Field yang sudah ada tidak berpindah. Perubahan ini ada mulai firmware Nightly 12 November 2026.

### Frame Base + 12: Pit Limiter

Frame base + 12 (`0x20C` pada base `0x200`) membawa status [Pit Limiter](firmware/pit-limiter.md) untuk lampu atau tampilan di dash. Dikirim hanya kalau **Send pit limiter frame** = yes. Panjang 8 byte, ID 11 bit:

| Byte | Isi |
|---|---|
| 0 | bit 0 pit limiter diminta (tombol atau Lua ON), bit 1 sedang membatasi, bit 2 tidak ada sinyal kecepatan, bit 3 menahan RPM karena kecepatan hilang, bit 4 ramp-out setelah dilepas |
| 1 | Kecepatan target, km/h (0 kalau pit limiter tidak diminta) |
| 2 | Spark cut, % |
| 3 | Pengurangan timing, 0,5° per bit |
| 4–5 | RPM target, little-endian (0 kalau belum diketahui atau tidak membatasi) |
| 6 | Batas throttle, % (100 = tidak dibatasi) |
| 7 | Dicadangkan, bernilai 0 |

Frame base + 0 sampai base + 11 tidak berpindah. Racedash Pro membaca frame ini dan menampilkan bar PIT LIMITER kuning dengan target km/h, atau NO SPEED kalau sinyal kecepatan hilang. Racedash Basic belum membacanya.

Wideband rusEFI (`0x190`–`0x19F`) dan AEM (`0x180`–`0x18F`) tidak bentrok dengan frame ini. Yang perlu dihindari hanya CAN Output, CAN input, atau script Lua yang Anda atur sendiri ke ID `0x20C` di bus yang sama.

### Broadcast Melambat Saat Ada ISO-TP

Saat ECU menerima frame ISO-TP di bus CAN (misalnya TunerStudio lewat CAN atau alat diagnosa), broadcast rusEFI dikirim 5 kali lebih jarang dari **rusEFI CAN data period**. Mulai firmware Nightly 26 November 2026, broadcast kembali ke kecepatan normal 2 detik setelah frame ISO-TP terakhir. Pada firmware lebih lama, broadcast tetap lambat sampai ECU di-restart. Kalau data di dash terasa lambat setelah memakai alat diagnosa CAN, update firmware atau restart ECU.

### Primary CAN dan Secondary CAN

| Field | Keterangan |
|---|---|
| **Verbose Can** / **Verbose Can2** | **Print all** menampilkan semua frame masuk dan keluar di rusEFI console. Untuk diagnosa saja, biarkan **Do not print**. |
| **Bitrate** | Kecepatan bus. Semua perangkat di satu bus harus sama. Racedash dan WBO CAN Controller memakai **500kbps**. |
| **RX pin** / **TX pin** | Pin CAN bawaan board, sudah terisi sesuai board. Jangan diubah. Secondary CAN yang tidak ada di board: **NONE**. |
| **Allow OpenBLT** | Izin update firmware lewat bootloader OpenBLT di bus ini. Biarkan **no** kecuali memang memakai OpenBLT. |

### Setting untuk Racedash

Racedash membaca broadcast rusEFI. Yang harus benar:

1. **CAN read enabled** dan **CAN write enabled**: enable.
2. **Enable rusEFI CAN broadcast**: yes.
3. **rusEFI CAN data base address**: 512 (`0x200`), **address type** 11 bit.
4. **Bitrate** bus yang dipakai dash: 500kbps.
5. **Send cams frame**, **Send EGT frame**, **Send knock frame**, **Send pit limiter frame**: yes hanya kalau dash menampilkan data itu.

Detail per dash, termasuk cek terminasi CAN, ada di [Konfigurasi ECU untuk Racedash](setting-ecu-racedash.md).

## CAN Vehicle Speed Sensor

**CAN-bus → CAN Vehicle speed sensor**

Membaca kecepatan kendaraan dari bus CAN mobil (misalnya dari modul ABS) tanpa kabel sensor VSS.

- **Enable CAN VSS**: aktif hanya kalau **CAN read enabled** menyala.
- **CAN VSS type**: protokol mobil sumber data. Pilih yang sesuai mobil Anda.
- **CAN VSS scaling**: pengali. Contoh: 1.1 dan CAN mengirim 50 km/h, ECU membaca 55 km/h.

Saat CAN VSS aktif, input VSS fisik di [Sensors → Vehicle speed sensor](tunerstudio-sensors.md#vehicle-speed-sensor) disembunyikan. Deteksi gigi tetap diatur di sana.

### GPS M-Link sebagai Sumber Kecepatan

**CAN VSS type** = **M-Link GPS** membaca kecepatan dari modul GPS M-Link di bus CAN (frame `0x681`).

- Modul harus mengirim posisi minimal **5 Hz** (modul M-Link C6 mengirim 10 Hz). GPS 1 Hz dibaca sebagai tidak ada kecepatan, karena datanya bisa terlambat sampai 1 detik, terlalu lambat untuk pit limiter. Fitur ini ada mulai firmware Nightly 5 Desember 2026.
- Frame tanpa fix GPS langsung membuat kecepatan tidak valid, dan kecepatan hilang 300 ms setelah frame terakhir.
- Kalau kecepatan hilang saat [Pit Limiter](firmware/pit-limiter.md) aktif, ECU menahan RPM sampai sinyal kembali.

## CAN O2 Sensors

**CAN-bus → CAN O2 sensors**

Dialog yang sama dengan **Sensors → CAN O2 sensors**: aktifkan wideband CAN, pilih bus, jenis controller, dan ID. Penjelasan lengkap ada di [Menu Sensors](tunerstudio-sensors.md#can-o2-sensors), dan wiring modul ada di [WBO CAN Controller](wbo-can-controller.md).

## CAN EGT Sensors

**CAN-bus → CAN EGT sensors**

**CAN EGT (AEM X series of RusEFI)** membaca EGT1 sampai EGT6 dari kit EGT AEM X-series atau sensor EGT dari controller wideband rusEFI. Aktif hanya kalau **CAN read enabled** menyala.

Untuk mengirim EGT ke dash lewat broadcast, nyalakan **Send EGT frame** di [CAN Bus Settings](#can-bus-settings).

## CAN MS IO-Box Settings

**CAN-bus → CAN MS IO-Box Settings**

Untuk modul ekspansi I/O yang memakai protokol MS IO-Box (base ID `0x200`, `0x220`, atau `0x240`).

- **Base CAN identifier**: **Off** atau ID1–ID3.
- **VSS settings**: input kecepatan modul yang dipakai (VR, Hall, atau semuanya).

ID1 (`0x200`) sama dengan base address broadcast rusEFI bawaan. Kalau broadcast dan IO-Box ada di bus yang sama, pilih ID2 atau ID3.

Untuk membaca frame dari perangkat CAN lain, termasuk [CAN IO Extender](can-io-extender.md) Mazduino, pakai CAN Analog inputs, CAN Sensor inputs, atau CAN Switch inputs di bawah.

## CAN Analog Inputs

**CAN-bus → CAN Analog inputs**

Delapan slot yang mengubah nilai dari frame CAN menjadi input analog virtual **CAN Analog 1–8**. Input ini muncul di dropdown input sensor (misalnya input sensor tekanan oli), lalu dikalibrasi seperti sensor biasa.

Nilai mentah 0 dibaca 0 V dan 255 dibaca 5 V (untuk 16-bit, 65535 = 5 V). Pakai multiplier, divider, dan offset bila perlu.

Penjelasan dan contoh: [CAN Analog Input](firmware/can-analog-input.md).

## CAN Sensor Inputs

**CAN-bus → CAN Sensor inputs**

![CAN Sensor inputs](img/tunerstudio/canbus-sensor-inputs.jpg)

Delapan slot yang menulis nilai dari frame CAN langsung ke sensor ECU (MAP, TPS, CLT, IAT, RPM, dan lain-lain). Tiap slot diisi **Sensor** tujuan, **CAN ID** (desimal atau hex dengan `0x`), **Byte**, **Multiplier**, **Divider**, **Offset**, ukuran 8-bit atau 16-bit, urutan byte, dan **Timeout**.

**Timeout**: kalau tidak ada frame selama waktu ini, nilai kembali ke default.

Penjelasan dan contoh: [CAN Sensor Input](firmware/can-sensor-input.md).

## CAN Switch Inputs

**CAN-bus → CAN Switch inputs**

Delapan slot yang membaca satu bit dari frame CAN sebagai switch **CAN Switch 1–8**. Switch ini muncul di dropdown pin input, sehingga bisa dipakai oleh fitur yang memakai pin switch, misalnya tombol launch. CAN ID ditulis desimal (`256`) atau heksadesimal dengan awalan `0x` (`0x100`); tanpa `0x` angka dibaca desimal. Tiap slot diisi CAN ID, byte, bit, **Timeout**, dan **Default value**. Kalau tidak ada frame selama Timeout, switch terbaca sesuai Default value; Timeout 0 menahan status terakhir. Timeout dan Default value bekerja mulai firmware yang lebih baru dari Nightly 2026-11-29. Kolom **Mode** (firmware Nightly 2026-12-06 atau yang lebih baru) memilih **Momentary** (ON selama bit 1) atau **Latch** (setiap tekanan menyalakan atau mematikan switch, untuk keypad CAN).

![CAN Switch inputs](img/tunerstudio/canbus-switch-inputs.jpg)

Penjelasan dan contoh: [CAN Virtual Input](firmware/can-virtual-input.md).

## CAN Monitor dan CAN Test Sender

**CAN-bus → CAN Monitor** menampilkan frame CAN terakhir yang diterima ECU, dengan filter ID dan bus. **CAN-bus → CAN Test Sender** mengirim frame uji sekali atau berulang. Semua angka desimal, dan setting-nya tidak ikut burn. Ada mulai firmware Nightly 2026-12-06 atau yang lebih baru.

Penjelasan dan contoh: [CAN Monitor dan CAN Test Sender](firmware/can-tools.md).

## CAN Outputs

**CAN-bus → CAN Outputs → CAN Output 1–8**

![CAN Output 1](img/tunerstudio/canbus-output.jpg)

Delapan frame yang dikirim ECU terus-menerus, isinya diatur sendiri per byte. Cocok untuk dash, logger, atau modul yang tidak membaca broadcast rusEFI.

- **Enable mode**: **Enabled** untuk mengirim. **Enabled via Logic output** mengirim hanya selama logic output yang dipilih menyala ([Logic Outputs](firmware/logic-outputs.md), firmware Nightly 2026-12-06 atau yang lebih baru).
- **CAN ID**, **CAN Bus**, **Byte order**, **DLC** (1–8 byte), **Data rate** (1–200 Hz).
- Per byte: **Type** (Fixed atau Variable, 8-bit atau 16-bit), **Variable** (channel ECU), **Fixed value**, **Multiplier**, **Divider**, **Offset**.

Byte yang tidak dipakai abu-abu sesuai DLC.

!!! warning "Firmware sebelum Nightly 20 November 2026"
    Firmware lama bisa mengirim channel yang berbeda dari yang dipilih di **Variable**. Update ke Nightly 20 November 2026 atau lebih baru. Pilihan di tune tidak perlu diubah.

Penjelasan lengkap, contoh, dan checklist: [CAN Output](firmware/can-output.md).

## Triggered CAN Outputs

**CAN-bus → Triggered CAN Outputs → Triggered CAN Output 1–8**

Delapan frame yang dikirim sekali setiap input trigger berubah, misalnya tombol di kabin yang menyalakan output di modul CAN lain. Pengaturannya: CAN ID, CAN Bus, byte order, DLC, isi byte, lalu input trigger, mode pin, dan edge (rising, falling, atau keduanya). Tombol **Send frame** mengirim frame sekali untuk pengetesan.

Penjelasan lengkap: [Triggered CAN Output](firmware/can-output.md#triggered-can-output).

## CAN Tidak Jalan? Cek Ini

1. **Bitrate** sama di semua perangkat pada bus itu.
2. **CAN read enabled** dan **CAN write enabled** menyala sesuai kebutuhan, lalu burn.
3. **Bus yang benar**: wideband, broadcast, dan CAN Output masing-masing punya pilihan bus. Pastikan sesuai bus tempat perangkat tersambung.
4. **Terminasi**: bus butuh resistor 120 Ω di kedua ujung. Antara CAN-H dan CAN-L dengan semua perangkat mati harus terukur sekitar 60 Ω, lihat [Cek terminasi CAN dengan multimeter](setting-ecu-racedash.md#cek-terminasi-can-dengan-multimeter).
5. **Kabel**: CAN-H ke CAN-H, CAN-L ke CAN-L, kabel dipilin, dan ground bersama.
6. **ID bentrok**: dua perangkat tidak boleh mengirim ID yang sama. Broadcast rusEFI memakai beberapa ID berurutan mulai dari base address (`0x200` bawaan). Hindari ID itu saat mengisi CAN Output atau IO-Box di bus yang sama.
7. **Lihat lalu lintas**: set **Verbose Can** ke **Print all** dan buka rusEFI console untuk melihat frame masuk dan keluar. Kembalikan ke **Do not print** setelah selesai.
