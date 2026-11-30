# Manual TunerStudio untuk ECU Mazduino

Manual ini menjelaskan menu TunerStudio untuk semua ECU Mazduino yang memakai **Mazduino FW**, yaitu firmware rusEFI versi Mazduino dari [github.com/mazduino/mazduino-fw](https://github.com/mazduino/mazduino-fw). Halaman-halamannya disusun mengikuti tombol menu di bagian atas TunerStudio: satu halaman untuk setiap menu.

Screenshot diambil dari TunerStudio dengan project Mazduino LITE dan firmware 23 November 2026. Angka yang terlihat di screenshot adalah isi project contoh, **bukan rekomendasi**. Isi menu sedikit berbeda antar board:

- Menu knock hanya muncul di board yang punya input knock.
- Menu Electronic Throttle hanya berguna di board yang punya H-bridge.
- Varian [BIGFUEL](firmware/bigfuel.md) memakai tabel VE dan ignition 32x32.

!!! tip "Mazduino Tuner"
    Selain TunerStudio, ECU Mazduino juga bisa di-tuning dengan [Mazduino Tuner](mazduino-tuner-manual.md). Menu di aplikasi itu dibaca langsung dari firmware di ECU.

---

## File INI dan Project

TunerStudio membaca daftar menu dan setting dari file `.ini`. File ini harus **sama persis** dengan firmware di ECU: board yang sama dan tanggal build yang sama.

1. Download file `.ini` dari bundle firmware yang sama dengan yang di-flash ke ECU. Lihat [File INI per Versi Firmware](downloads.md#file-ini-per-versi-firmware).
2. Buat project baru dan pilih file `.ini` tersebut. Langkahnya ada di [Konfigurasi Project](tunerstudio-konfigurasi.md).
3. Setiap kali firmware di-update, ganti juga file `.ini` di project (**File → Project Properties**).

Kalau TunerStudio menampilkan pesan **signature** tidak cocok, berarti file `.ini` berbeda dari firmware. Lihat [Troubleshooting](tunerstudio-troubleshooting.md).

---

## Tampilan Utama

![Tampilan utama TunerStudio](img/tunerstudio/main-window.jpg)

- **Menu bar** (File, Options, Data Logging, Communications, Tools, Help): pengaturan TunerStudio sendiri, misalnya koneksi, log, dan project.
- **Tombol menu ECU** (Setup, Fuel, Ignition, Cranking, Idle, Advanced, Sensors, CAN-bus, Controller, View): semua setting ECU. Isi setiap tombol dijelaskan di halaman masing-masing (lihat [Daftar Menu](#daftar-menu)).
- **Tab**: Gauge Cluster untuk dashboard, Tuning & Dyno Views untuk tabel live, Graphing & Logging untuk melihat log, dan Diagnostics & High Speed Loggers untuk tooth logger dan composite logger.
- **Indikator**: baris kotak di bawah gauge. Indikator menyala saat statusnya aktif, misalnya `Trigger OK`, `Fan off`, atau `No SD card`.
- **Status bar**: status koneksi ECU di pojok kiri bawah.

---

## Cara Kerja Dialog

- **Edit nilai**: saat ECU terhubung, perubahan langsung dikirim ke RAM ECU dan langsung berpengaruh pada mesin.
- **Burn**: menyimpan perubahan ke flash. Tanpa Burn, perubahan hilang saat ECU mati. Perubahan juga tersimpan di project (`.msq`) saat project disimpan.
- **Tombol `?`**: menampilkan penjelasan field dari firmware. Teks yang sama muncul di bagian bawah dialog saat field dipilih.
- **Field abu-abu**: field ini bergantung pada setting lain. Contohnya, field DFCO baru aktif setelah **Enable Coasting Fuel Cutoff** dinyalakan.
- **Tuning View**: ada di **Setup → Vehicle Information**. **Full** menampilkan semua menu. **Tuning** menyembunyikan menu hardware dan setting lanjutan, sehingga daftar menu lebih pendek saat tuning.
- **Undo / Redo**: tombol panah di bagian bawah dialog.
- Dialog yang sedang dibuka bisa ditutup dengan tombol **Escape**.

!!! warning "Setting yang butuh restart"
    Beberapa setting hardware (pin, trigger, CAN, idle hardware) baru berlaku setelah ECU di-restart. Dialog seperti itu menampilkan tulisan merah "ECU reboot needed". Burn dulu, lalu matikan dan nyalakan lagi ECU.

---

## Daftar Menu

| Menu | Isi | Halaman |
|---|---|---|
| **Setup** | Info mesin, trigger, limiter dan proteksi, output relay, fan, AC, check engine light | [Menu Setup](tunerstudio-setup.md) |
| **Fuel** | VE, injector, target AFR, warmup, DFCO, closed loop, acceleration enrichment | [Menu Fuel](tunerstudio-fuel-system.md) |
| **Ignition** | Tabel ignition, koreksi CLT/IAT, dwell, hardware coil, multispark, knock | [Menu Ignition](tunerstudio-ignition.md) |
| **Cranking** | Bahan bakar dan timing saat starter, priming, after-start enrichment | [Menu Cranking](tunerstudio-cranking.md) |
| **Idle** | Kontrol idle, target RPM, katup idle, rotational idle | [Menu Idle](tunerstudio-idle.md) |
| **Advanced** | Launch control, boost, VVT, GPPWM, analog multi-switch, Lua, transmisi | [Menu Advanced](tunerstudio-advanced.md) |
| **Sensors** | Kalibrasi CLT, IAT, TPS, MAP, O2 dan sensor lain | [Menu Sensors](tunerstudio-sensors.md) |
| **CAN-bus** | Setting CAN, broadcast ke dash, CAN input dan output | [Menu CAN-bus](tunerstudio-canbus.md) |
| **Controller** | Bench test, SD card logger, koneksi, pinout, tune lock | [Menu Controller](tunerstudio-controller.md) |

Fitur tambahan Mazduino FW (CAN input/output, rotational idle, analog multi-switch, konsumsi bahan bakar, dan lainnya) dijelaskan lebih detail di [Custom Firmware](firmware/index.md).

---

## Urutan Setting Pertama Kali

Untuk mesin yang baru dipasang ECU, kerjakan urutan ini sebelum mencoba start:

1. **Setup → Vehicle Information**: jumlah silinder, displacement, firing order, dan **Fuel strategy**.
2. **Setup → Trigger**: tipe trigger wheel, sensor cam kalau ada, lalu cek di gauge RPM saat starter.
3. **Sensors**: kalibrasi TPS (tutup penuh dan buka penuh), cek CLT dan IAT terbaca wajar, lalu pilih tipe sensor MAP.
4. **Fuel → Injector Setup**: ukuran injector, mode injeksi, dan dead time.
5. **Ignition → Ignition hardware**: mode spark (wasted spark atau individual coil) dan output coil.
6. **Controller → Bench test**: tes setiap injector, coil, fuel pump, dan fan satu per satu.
7. **Cranking → Cranking settings**: RPM cranking, timing, dan bahan bakar saat starter.
8. Setelah mesin hidup: cek timing dengan timing light (**Setup → Trigger**, Trigger Angle Advance), atur **Idle**, lalu mulai menyetel **VE**.

Sebelum wiring dan menyalakan ECU pertama kali, ikuti [Persiapan Sensor dan Wiring](persiapan-sensor-wiring.md).

---

## Halaman Lain

- [Instalasi TunerStudio](tunerstudio-instalasi.md): download dan instalasi.
- [Konfigurasi Project](tunerstudio-konfigurasi.md): membuat project, memilih file `.ini`, dan koneksi.
- [Troubleshooting](tunerstudio-troubleshooting.md): masalah umum dan cara mengatasinya.
- [Map Switching dan Second Table](tunerstudio-examples.md): pindah map dengan switch, second table, dan blend table.
