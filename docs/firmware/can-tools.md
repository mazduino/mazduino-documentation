# CAN Monitor dan CAN Test Sender

Dua alat bantu di TunerStudio untuk memeriksa bus CAN tanpa alat tambahan:

- **CAN Monitor** menampilkan frame CAN terakhir yang diterima ECU: ID, panjang, dan isi 8 byte.
- **CAN Test Sender** mengirim satu frame CAN buatan sendiri, sekali atau berulang.

Berguna saat memasang dash, tombol CAN, atau modul lain: cek apakah frame dari perangkat itu sampai ke ECU, cari byte dan bit yang berubah saat tombol ditekan, lalu pakai hasilnya di [CAN Virtual Input](can-virtual-input.md), [CAN Analog Input](can-analog-input.md), atau [CAN Sensor Input](can-sensor-input.md).

Lokasi menu di TunerStudio: **CAN-bus → CAN Monitor** dan **CAN-bus → CAN Test Sender**.

!!! note "Versi firmware"
    CAN Monitor dan CAN Test Sender ada mulai firmware Mazduino FW Nightly 2026-12-06 atau yang lebih baru.

!!! info "Angka desimal"
    Semua isian dan tampilan di kedua dialog memakai angka **desimal**. Ubah ID dan byte heksadesimal ke desimal lebih dulu, misalnya dengan kalkulator mode Programmer.

    | Heksadesimal | Desimal |
    |---|---|
    | `0x100` | 256 |
    | `0x20C` | 524 |
    | `0x7E8` | 2024 |
    | `0xAA` | 170 |
    | `0xFF` | 255 |

Setting kedua dialog hanya disimpan di RAM. Tidak ikut burn, tidak tersimpan di tune, dan kembali 0 setelah ECU di-reset.

---

## CAN Monitor

### Filter

| Field | Isi |
|---|---|
| **CAN ID** | Hanya frame dengan ID ini yang ditangkap. **0** = semua frame. |
| **Bus** | **0** = semua bus, **1** = bus pertama, **2** = bus kedua. |

### Last frame

| Nilai | Isi |
|---|---|
| **CAN ID** | ID frame terakhir yang lolos filter |
| **29 bit ID** | 1 kalau frame memakai ID extended (29 bit) |
| **Bus** | Bus asal frame: 1 atau 2 |
| **Length** | Jumlah byte data (0–8) |
| **Byte 0 – Byte 7** | Isi data. Byte di luar Length terbaca 0. |
| **Frames captured** | Jumlah frame yang lolos filter sejak ECU menyala atau sejak **Clear** |

Tombol **Clear** mengosongkan tampilan dan mengulang hitungan Frames captured.

### Mencari Byte Tombol

1. Isi **CAN ID** dengan ID perangkat. Kalau belum tahu ID-nya, biarkan 0 dan lihat ID yang muncul. Di bus yang ramai tampilan berganti terus; isi ID supaya tampilan diam di satu frame.
2. Perhatikan Byte 0–7 sambil menekan dan melepas tombol. Byte yang berubah adalah byte tombol itu.
3. Ubah nilai byte ke biner untuk melihat bit mana yang berubah. Contoh: 0 menjadi 4 berarti bit 2.
4. Masukkan CAN ID, byte, dan bit itu ke [CAN Virtual Input](can-virtual-input.md).

Monitor hanya menyimpan **frame terakhir**, jadi frame yang sangat cepat bisa terlewat di layar. Untuk melihat semua lalu lintas bus, pakai CAN sniffer di komputer.

---

## CAN Test Sender

### Test frame

| Field | Isi |
|---|---|
| **Bus** | **0** = bus pertama, **1** = bus kedua |
| **CAN ID** | ID frame. ID di atas 2047 (`0x7FF`) dikirim sebagai ID extended 29 bit. |
| **Length** | Jumlah byte data, 0–8 |
| **Byte 0 – Byte 7** | Isi data. Byte di luar Length tidak dikirim. |
| **Repeat period** | Jarak antar frame setelah **Start sending**, dalam ms. Di bawah 10 ms dibaca 10 ms. |

### Send

| Tombol / nilai | Fungsi |
|---|---|
| **Send once** | Mengirim satu frame |
| **Start sending** | Mengirim satu frame, lalu mengulang setiap Repeat period |
| **Stop sending** | Menghentikan pengiriman berulang |
| **Sending** | 1 selama pengiriman berulang berjalan |
| **Frames sent** | Jumlah frame yang diterima controller CAN untuk dikirim, sejak ECU menyala |

Frame CAN butuh minimal satu perangkat lain di bus yang menjawab (ACK). Kalau tidak ada, Frames sent berhenti naik (paling banyak 3 frame) dan pengiriman melambat. Cek wiring, terminasi 120 Ω, dan bitrate.

Pengiriman berulang selalu mati setelah ECU di-reset. Kalau bus yang dipilih tidak aktif di board, frame tidak dikirim dan pengiriman berulang berhenti sendiri.

!!! warning "Hati-hati di mobil"
    Frame yang dikirim bisa dibaca modul lain di bus yang sama. Pakai ID yang tidak dipakai perangkat lain, atau uji di bangku. Jangan kirim berulang ke bus mobil kalau belum tahu fungsi ID itu.

### Contoh: Menguji Tampilan Pit Limiter di Dash

Racedash Pro membaca [frame pit limiter](../tunerstudio-canbus.md#frame-base-12-pit-limiter) di base + 12. Tampilannya bisa dicek tanpa menyalakan pit limiter. Dengan base address bawaan 512, kirim:

| Bus | CAN ID | Length | Byte 0 | Byte 1 | Byte 6 |
|---|---|---|---|---|---|
| 0 | 524 | 8 | 3 | 60 | 100 |

Byte 0 = 3 berarti pit limiter diminta dan sedang membatasi, Byte 1 = target 60 km/h, Byte 6 = throttle tidak dibatasi. Pakai **Start sending** dengan Repeat period 100 ms supaya dash terus menerima frame, lalu **Stop sending** setelah selesai. Selama uji, set **Send pit limiter frame** = no supaya frame asli tidak menimpa frame uji.

Catatan: frame yang dikirim ECU tidak dibaca kembali oleh ECU itu sendiri. Test sender untuk menguji perangkat lain, bukan input CAN di ECU yang sama.

---

## Live Data

Nilai monitor dan sender juga ada sebagai channel live data, bisa dipasang di gauge atau datalog:

| Channel | Isi |
|---|---|
| `canMonitorLastId` | ID frame terakhir |
| `canMonitorLastBus`, `canMonitorLastDlc` | Bus dan panjang frame terakhir |
| `canMonitorByte0` – `canMonitorByte7` | Isi frame terakhir |
| `canMonitorFrameCount` | Frame yang tertangkap |
| `canTestSending`, `canTestSentCount` | Status dan jumlah kiriman test |
