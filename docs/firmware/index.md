# Custom Firmware Mazduino

Firmware Mazduino adalah fork dari **rusEFI** yang dikembangkan khusus untuk hardware Mazduino. Meskipun berbasis rusEFI, ada sejumlah perbedaan dan tambahan fitur yang tidak ada di firmware rusEFI resmi.

---

## Penambahan dari Official rusEFI

Berikut fitur yang ditambahkan pada custom firmware Mazduino:

- **Pin mapping pre-configured** — pin bawaan sudah sesuai revisi terbaru tiap board; revisi lama cukup mengubah beberapa pin (lihat [pin yang perlu diubah](../downloads.md#pin-yang-perlu-diubah-pada-revisi-lama)), dan Mega100 memakai preset board Speeduino
- **File .ini TunerStudio disertakan** — sudah tersedia dalam setiap release, tidak perlu generate sendiri
- **[CAN Virtual Input](#can-input)** — bit dalam frame CAN digunakan sebagai digital pin
- **[CAN Analog Input](#can-input)** — nilai dalam frame CAN digunakan sebagai ADC virtual
- **[CAN Sensor Input](#can-input)** — override sensor internal (MAP, TPS, CLT, RPM, dll.) langsung via CAN
- **[CAN Output](#can-output)** — kirim data engine ke bus CAN untuk dashboard atau datalogger eksternal
- **[Math Channels](#komputasi-tabel)** (belum tersedia) — kalkulasi channel kustom dari kombinasi channel yang ada
- **[User Tables](#komputasi-tabel)** (belum tersedia) — tabel lookup yang dapat dikonfigurasi bebas
- **[Logic Outputs](#output-logika)** — 8 output yang menyala dari satu sampai empat kondisi pada nilai live, bisa dipakai sebagai pin output, switch input, atau enable CAN Output
- **[Konsumsi Bahan Bakar](#konsumsi-bahan-bakar)** — perhitungan L/100km dan L/jam
- **[Varian BIGFUEL](bigfuel.md)** — tabel VE dan ignition 32x32 dengan hardware yang sama
- **[TunerStudio lewat Bluetooth](bluetooth.md)** — modul HC-05/HC-06 di semua board
- **[AC Idle fuel adder](../tunerstudio-setup.md#mesin-alpha-n-tanpa-sensor-map)** — tambahan bahan bakar saat AC menyala untuk mesin Alpha-N
- **[STFT enable switch](../tunerstudio-fuel-system.md#enable-switch-stft-opsional)** — short term fuel trim bisa dimatikan dari switch
- **[DFCO enable switch](../tunerstudio-fuel-system.md#enable-switch-opsional)** — DFCO bisa dinyalakan dan dimatikan dari switch di kabin
- **[Temporary Cylinder Shutoff](../mazduino-tuner-diagnostik.md#temporary-cylinder-shutoff)** — mematikan silinder sementara untuk mencari silinder yang lemah (dari Mazduino Tuner)
- **[Analog Multi-Switch](analog-multi-switch.md)** — membaca sampai 16 posisi rotary switch dari satu input analog, 4 switch terpisah; tiap posisi bisa dipilih sebagai pin switch (momentary atau latch)
- **[CAN Monitor dan CAN Test Sender](can-tools.md)** — melihat frame CAN terakhir yang diterima dan mengirim frame uji langsung dari TunerStudio
- **[Pit Limiter](pit-limiter.md)** — menahan batas kecepatan pit lane dengan timing retard dan spark cut, tombol dari pin, CAN Switch atau Lua, menahan RPM kalau sinyal kecepatan hilang, status dikirim ke dash lewat CAN
- **[WBO Mazduino di Berbagai ECU](wbo-ecu.md)** — memakai modul WBO dan Wideband X1 di ECU Mazduino, ECU rusEFI lain dan ECU lain, skrip Lua tipe sensor, dan pump gain untuk sensor LSU 4.9 non-Bosch
- **[Rotational Idle](rotational-idle.md)** — batas CLT dan TPS yang juga berlaku saat switch ON, stop STFT, tambahan udara idle, dan timing khusus selama aktif

Download firmware ada di **[halaman Downloads](../downloads.md)**.

---

## Fitur Tambahan

### CAN Input

ECU dapat menerima data dari bus CAN dan menggunakannya sebagai input sensor atau pin digital:

| Fitur | Kegunaan |
|---|---|
| [CAN Sensor Input](can-sensor-input.md) | Nilai dari perangkat CAN digunakan langsung sebagai sensor (MAP, TPS, CLT, RPM, dll.) |
| [CAN Analog Input](can-analog-input.md) | Nilai dari perangkat CAN digunakan sebagai input analog (seperti tegangan sensor) |
| [CAN Virtual Input](can-virtual-input.md) | Bit dalam frame CAN digunakan sebagai saklar digital (on/off) |

### CAN Output

| Fitur | Kegunaan |
|---|---|
| [CAN Output](can-output.md) | ECU mengirim data engine ke bus CAN — untuk dashboard, datalogger, atau perangkat lain |

### Alat CAN

| Fitur | Kegunaan |
|---|---|
| [CAN Monitor dan CAN Test Sender](can-tools.md) | Melihat frame CAN terakhir yang diterima dan mengirim frame uji, untuk memasang perangkat CAN |

### Komputasi & Tabel

| Fitur | Kegunaan |
|---|---|
| [Math Channels](math-channels.md) | **Belum tersedia.** Buat channel nilai kustom dari perhitungan kombinasi channel yang sudah ada |
| [User Tables](user-tables.md) | **Belum tersedia.** Tabel lookup kustom yang dapat diisi dan digunakan dalam konfigurasi |

### Output Logika

| Fitur | Kegunaan |
|---|---|
| [Logic Outputs](logic-outputs.md) | 8 output yang menyala dari satu sampai empat kondisi pada nilai live (misalnya CLT di atas 98 °C), dengan hysteresis, delay, dan lampu berkedip. Bisa menggerakkan pin, menjadi switch input, atau menyalakan CAN Output. Firmware Nightly 2026-12-06 atau yang lebih baru |

### Konsumsi Bahan Bakar

| Fitur | Kegunaan |
|---|---|
| [Konsumsi Bahan Bakar](fuel-consumption.md) | Perhitungan konsumsi real-time dalam L/100km dan L/jam berdasarkan data injeksi dan VSS |

### Kontrol Tenaga

| Fitur | Kegunaan |
|---|---|
| [Pit Limiter](pit-limiter.md) | Menahan batas kecepatan pit lane dengan tombol, termasuk tombol dari dash lewat CAN |

### Input

| Fitur | Kegunaan |
|---|---|
| [Analog Multi-Switch](analog-multi-switch.md) | Rotary switch banyak posisi lewat satu input analog, dibaca dari curve tegangan. Tiap posisi bisa dipilih sebagai pin switch, atau dipakai lewat Lua dan CAN Output |

### Board dan Koneksi

| Fitur | Kegunaan |
|---|---|
| [Varian BIGFUEL](bigfuel.md) | Tabel VE dan ignition 32x32 untuk resolusi tuning lebih rapat, hardware sama dengan board dasar |
| [TunerStudio lewat Bluetooth](bluetooth.md) | Tuning tanpa kabel USB lewat modul HC-05/HC-06 |

### Fuel

| Fitur | Kegunaan |
|---|---|
| [AC Idle fuel adder](../tunerstudio-setup.md#mesin-alpha-n-tanpa-sensor-map) | Tambahan bahan bakar saat AC menyala, untuk mesin Alpha-N dengan katup idle bypass |
| [STFT enable switch](../tunerstudio-fuel-system.md#enable-switch-stft-opsional) | Switch untuk menyalakan atau mematikan short term fuel trim |
| [DFCO enable switch](../tunerstudio-fuel-system.md#enable-switch-opsional) | Switch untuk menyalakan atau mematikan DFCO dari kabin |

### Diagnostik

| Fitur | Kegunaan |
|---|---|
| [Temporary Cylinder Shutoff](../mazduino-tuner-diagnostik.md#temporary-cylinder-shutoff) | Mematikan bahan bakar dan pengapian silinder sementara untuk mencari silinder yang lemah. Hanya ada di Mazduino Tuner |

### Idle

| Fitur | Kegunaan |
|---|---|
| [Rotational Idle](rotational-idle.md) | Cut spark atau fuel bergiliran antar silinder untuk suara idle "lumpy" |
