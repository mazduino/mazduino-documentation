# Kalibrasi Sensor

Sebelum mesin dihidupkan, setiap sensor harus membaca angka yang benar. ECU
menghitung bahan bakar dan timing dari angka-angka ini, jadi sensor yang salah
baca membuat mesin susah hidup atau tuning jadi meleset.

Lakukan kalibrasi dengan **kunci kontak ON dan mesin mati**, ECU tersambung ke
[Mazduino Tuner](mazduino-tuner-manual.md) atau [TunerStudio](tunerstudio-manual.md).
Nama dialog di halaman-halaman ini sama di kedua software. Di Mazduino Tuner, ketik nama
dialognya di pencarian menu.

Setelah mengubah setting, tekan **Burn** supaya tersimpan. Tanpa Burn,
perubahan hilang saat ECU mati.

**Yang perlu disiapkan:** multimeter, termometer, dan datasheet sensor yang
dipakai (untuk sensor yang tidak ada di daftar preset).

## Urutan

| No | Sensor | Dialog | Angka yang benar |
| :-- | :-- | :-- | :-- |
| 1 | [Setelan analog board](kalibrasi-analog-board.md) | Sensors → Analog input settings | Tegangan raw semua sensor 0–5 V |
| 2 | [Tegangan aki](kalibrasi-tegangan-aki.md) | Setup → Battery and alternator | Sama dengan multimeter di aki |
| 3 | [CLT dan IAT](kalibrasi-clt-iat.md) | Sensors → CLT sensor / IAT sensor | Mesin dingin: mendekati suhu udara luar |
| 4 | [TPS](kalibrasi-tps.md) | Sensors → TPS | 0% dilepas, 100% diinjak penuh |
| 5 | [Throttle elektronik (ETB)](kalibrasi-etb.md) | Sensors → Accelerator pedal, Advanced → Electronic Throttle Body | Throttle mengikuti pedal, tanpa error |
| 6 | [MAP](kalibrasi-map.md) | Sensors → MAP sensor | Mesin mati: sekitar 100 kPa |
| 7 | [Wideband](kalibrasi-wideband.md) | Sensors → CAN O2 sensors / Analog O2 sensor | Sama dengan layar controller wideband |
| 8 | [Sensor tambahan](kalibrasi-sensor-tambahan.md) | Sensors → Oil / Fuel sensors | Mesin mati: tekanan 0 |

Kerjakan berurutan. Setelan analog board dulu, karena semua sensor analog
dibaca lewat setelan ini.

## Angka Sensor Salah?

1. **Lihat tegangan mentahnya.** Kalau terbaca 0 V atau 5 V terus, kabelnya
   putus atau korsleting. Kalau di atas 5 V, **Analog divider ratio** belum
   sesuai board (lihat [Setelan Analog Board](kalibrasi-analog-board.md)).
2. **Cek Input channel.** Pin yang dipilih harus sama dengan pin tempat sensor
   tersambung. Revisi board lama bisa memakai pin berbeda, lihat
   [pin yang perlu diubah](downloads.md#pin-yang-perlu-diubah-pada-revisi-lama).
3. **Cek preset.** Preset harus sesuai sensor yang terpasang, bukan sensor
   mobil lain.
4. **Sudah di-Burn?** Tanpa Burn, perubahan hilang saat ECU mati.

Setelah semua sensor benar, lanjut ke
[Injector, Coil, dan Kipas](start-injector-coil-kipas.md).
