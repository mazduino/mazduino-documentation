# Troubleshooting TunerStudio Mazduino

## Pengantar

Halaman ini berisi masalah yang sering muncul saat memakai ECU Mazduino, beserta gejala, kemungkinan penyebab, dan solusinya.

Mesin belum pernah hidup dengan ECU ini? Ikuti [Start Pertama](start-pertama.md) dan [Troubleshooting Start Pertama](start-troubleshooting.md). Angka sensor salah? Lihat [Kalibrasi Sensor](kalibrasi-sensor.md).

## Masalah Umum dan Solusi

### 1. Tidak Ada Sinyal RPM

**Gejala**: 

- Engine tidak start
- RPM gauge tetap di nol selama cranking
- Tidak ada indikasi aktivitas ignition

**Penyebab Potensial**:

- Sensor crankshaft atau camshaft tidak terpasang dengan benar
- Wiring yang rusak atau terputus ke sensor
- Tipe sensor atau konfigurasi salah di software
- Gap sensor tidak sesuai spesifikasi

**Solusi**:

1. **Verifikasi Instalasi Sensor**:
   - Pastikan instalasi sensor crank dan cam yang tepat
   - Periksa alignment dan gap yang benar (biasanya 0.5-1.5mm untuk sensor Hall)
   - Verifikasi mounting yang kuat tanpa getaran

2. **Periksa Wiring**:
   - Inspeksi wiring untuk kerusakan atau koneksi yang longgar
   - Pastikan semua koneksi aman dan bersih
   - Gunakan multimeter untuk test kontinuitas

3. **Konfirmasi Konfigurasi**:
   - Verifikasi tipe sensor yang benar (Hall atau VR) di software
   - Periksa pengaturan trigger configuration
   - Pastikan pin assignment sesuai dengan wiring

4. **Test Sensor**:
   - Gunakan oscilloscope untuk melihat sinyal sensor
   - Verifikasi bentuk gelombang sesuai dengan tipe sensor
   - Ganti sensor jika diperlukan

Masih RPM 0 atau tidak sinkron? [Kirim data log](kirim-data-log.md).

### 2. Pembacaan Wideband O2 Sensor Tidak Benar

**Gejala**:

- Pembacaan AFR tidak akurat atau tidak ditampilkan
- Nilai AFR tidak masuk akal (terlalu rich atau lean)
- Pembacaan AFR tidak stabil

**Penyebab Potensial**:

- Scaling sensor salah dikonfigurasi di software
- Wiring atau grounding yang rusak untuk sensor wideband
- Konfigurasi sinyal CAN atau analog salah
- Sensor wideband tidak ter-heat dengan benar

**Solusi**:

1. **Verifikasi Konfigurasi Sensor**:
   - Periksa tipe sensor dan input scaling di software Mazduino
   - Pastikan setting sesuai dengan spesifikasi (AEM, PLX, atau Custom)
   - Verifikasi kalibrasi voltage-to-AFR

2. **Inspeksi Koneksi**:
   - Periksa power dan ground connection ke wideband controller
   - Pastikan wiring tidak terpapar panas berlebihan
   - Verifikasi koneksi CAN High/Low jika menggunakan CAN

3. **Konfirmasi Konfigurasi Komunikasi**:
   - Pastikan CAN ID atau analog input channel yang benar
   - Periksa baud rate CAN jika menggunakan komunikasi digital
   - Test dengan multimeter untuk analog input

4. **Sensor Health Check**:
   - Verifikasi sensor heating berfungsi dengan baik
   - Periksa kondisi sensor element dan housing
   - Ganti sensor jika rusak atau terkontaminasi

### 3. Engine Misfire atau Berjalan Kasar

**Gejala**:

- Idle kasar
- Hesitasi selama akselerasi
- Misfire di bawah load
- RPM tidak stabil

**Penyebab Potensial**:

- Setting ignition atau fuel timing salah
- Busi rusak atau gap tidak sesuai
- Kegagalan injector atau coil driver
- Masalah kompresi mekanis

**Solusi**:

1. **Verifikasi Timing**:
   - Gunakan timing light untuk memverifikasi ignition timing selaras dengan base timing yang dikonfigurasi
   - Periksa fuel timing dan injector sequence
   - Verifikasi trigger timing dan offset

2. **Inspeksi Komponen**:
   - Periksa dan ganti busi jika aus atau gap salah
   - Test resistansi coil ignition
   - Periksa flow dan spray pattern injector

3. **Test Output**:
   - Lakukan bench test untuk memverifikasi output injector dan ignition
   - Periksa driver circuit untuk proper operation
   - Verifikasi ground connection yang baik

4. **Mechanical Check**:
   - Test kompresi untuk masalah mekanis
   - Periksa timing belt/chain alignment
   - Verifikasi valve clearance jika applicable

### 4. Sensor Voltage Keluar dari Range

**Gejala**:

- Warning error sensor dalam diagnostics
- Pembacaan sensor yang tidak menentu atau tidak ada
- Error code terkait sensor
- Pembacaan sensor yang tidak masuk akal

**Penyebab Potensial**:

- Wiring sensor rusak atau grounding buruk
- Ketidaksesuaian kalibrasi antara sensor dan ECU
- Sensor rusak atau tidak berfungsi
- Supply voltage tidak stabil

**Solusi**:

1. **Periksa Wiring Sensor**:
   - Test kontinuitas wiring untuk semua koneksi sensor
   - Verifikasi grounding yang proper dan bersih
   - Periksa resistensi wiring dalam spesifikasi

2. **Verifikasi Supply Voltage**:
   - Periksa 5V reference voltage stabil
   - Test supply voltage pada sensor
   - Verifikasi tidak ada voltage drop signifikan

3. **Gunakan Diagnostics**:
   - Pantau [tegangan raw sensor](#1-tegangan-raw-sensor) di TunerStudio
   - Bandingkan dengan spesifikasi sensor
   - Verifikasi range voltage sesuai dengan sensor

4. **Ganti Sensor**:
   - Ganti sensor jika terbukti defektif
   - Verifikasi spesifikasi sensor sesuai aplikasi
   - Kalibrasi ulang setelah penggantian

### 5. Fuel Pressure atau Oil Pressure Alert

**Gejala**:

- Warning tekanan rendah
- Engine shutdown di bawah load
- Pressure gauge menunjukkan nilai abnormal
- Alarm tekanan aktif

**Penyebab Potensial**:

- Kegagalan mekanis dalam sistem fuel atau oil delivery
- Threshold pressure sensor salah dikonfigurasi
- Sensor pressure yang rusak
- Kebocoran dalam sistem

**Solusi**:

1. **Inspeksi Sistem Mekanis**:
   - Periksa fuel pump, filter, dan oil pump untuk masalah mekanis
   - Verifikasi tidak ada kebocoran dalam sistem
   - Test mechanical pressure dengan gauge terpisah

2. **Sesuaikan Threshold**:
   - Adjust pressure threshold di software Mazduino sesuai spesifikasi sistem
   - Verifikasi setting sesuai dengan karakteristik sistem
   - Test threshold dengan kondisi operasi normal

3. **Test Sensor**:
   - Verifikasi kalibrasi sensor pressure
   - Periksa wiring dan koneksi sensor
   - Ganti sensor jika tidak berfungsi

4. **System Pressure Test**:
   - Lakukan pressure test komprehensif
   - Bandingkan mechanical gauge dengan ECU reading
   - Identifikasi dan perbaiki masalah sistem

### 6. Throttle Calibration Error

**Gejala**:

- ETB (Electronic Throttle Body) gagal kalibrasi
- Response throttle tidak normal
- Error TPS atau PPS
- Engine tidak mau start dengan ETB error

**Penyebab Potensial**:

- Kalibrasi TPS dan PPS salah atau tidak lengkap
- Sensor posisi throttle atau pedal rusak
- Masalah wiring atau power supply
- Mechanical binding pada throttle body

**Solusi**:

1. **Lakukan Kalibrasi Ulang**:
   - Ikuti prosedur kalibrasi TPS dan PPS seperti yang diuraikan dalam bagian setup
   - Pastikan throttle body bebas bergerak secara mekanis
   - Verifikasi tidak ada binding atau hambatan

2. **Verifikasi Sensor**:
   - Test sensor dengan multimeter untuk output yang konsisten
   - Periksa redundant sensor functionality
   - Ganti sensor jika kalibrasi gagal berulang kali

3. **Periksa Power dan Wiring**:
   - Pastikan wiring dan konektor utuh dan terpasang dengan benar
   - Verifikasi power supply stabil ke throttle body
   - Periksa ground connections

4. **Mechanical Inspection**:
   - Bersihkan throttle body dari carbon deposits
   - Periksa throttle shaft untuk wear atau binding
   - Lubricate moving parts jika diperlukan

### 7. Signature Firmware Tidak Cocok dengan INI

**Gejala**:

- TunerStudio menampilkan peringatan bahwa signature firmware berbeda dengan project
- TunerStudio menolak tersambung, atau tersambung tetapi nilai setting terlihat aneh
- Setting yang sudah di-burn berubah setelah reconnect

**Penyebab Potensial**:

- Firmware ECU sudah di-update, tetapi project masih memakai INI lama
- File INI diambil dari rilis yang berbeda dengan firmware yang ter-flash

**Solusi**:

1. **Catat Signature Firmware**:
   - Lihat signature di peringatan TunerStudio, misalnya `rusEFI master.2026.09.08.mazduino-lite.969326114`

2. **Ambil INI yang Cocok**:
   - Buka [mazduino.github.io/mazduino-fw](https://mazduino.github.io/mazduino-fw/) dan pilih board Anda
   - Download INI dengan tanggal dan hash yang sama dengan signature firmware
   - Cara membaca signature dijelaskan di [File INI per Versi Firmware](downloads.md#file-ini-per-versi-firmware)

3. **Ganti INI di Project**:
   - Buka **File → Project Properties** dan pilih file INI yang baru
   - Tutup lalu buka lagi project-nya, kemudian sambungkan ke ECU

## Tool Diagnostics dan Fitur

### 1. Tegangan Raw Sensor

Tegangan asli dari sensor membantu membedakan masalah wiring dari masalah kalibrasi.

1. Di TunerStudio, klik kanan salah satu gauge di dashboard.
2. Pilih kategori **Sensors - Raw**, lalu pilih sensornya, misalnya **Raw CLT** atau **Raw TPS 1 Primary**.
3. Bandingkan tegangannya dengan datasheet sensor.

### 2. LED di Board

Letak dan jumlah LED berbeda di tiap board.

| LED | Ada di | Arti |
| :-- | :-- | :-- |
| Daya | LITE, Compact, Core | Menyala terus selama ECU mendapat daya |
| Komunikasi | LITE, Compact, Mini 6CH, Core | Lihat tabel di bawah |
| Running | Core | Menyala terus saat starter, berkedip cepat saat mesin hidup |
| Critical error | Core | Menyala terus: firmware berhenti karena error serius dan semua output dimatikan |

**LED komunikasi**

| Nyala LED | Arti |
| :-- | :-- |
| Tampak menyala terus, agak redup | USB tidak tersambung |
| Berkedip cepat | USB tersambung |
| Berkedip pelan, sekali per detik | Perubahan tune sedang menunggu disimpan. Jangan matikan ECU dulu |

### 3. Remote Assistance

Jika usaha troubleshooting tidak berhasil, Mazduino mendukung remote assistance melalui tool seperti **AnyDesk**. Ini memungkinkan teknisi profesional untuk mendiagnosis dan mengatasi masalah kompleks secara remote.

**Prosedur Remote Assistance**:

1. Install AnyDesk pada komputer yang terhubung ke Mazduino
2. Hubungi support Mazduino untuk appointment
3. Share AnyDesk ID dengan teknisi
4. Izinkan akses remote untuk diagnosis dan perbaikan

## Kode Error

Arti kode error yang dilaporkan ECU dan cara menghapusnya ada di
[Error Codes](mazduino-tuner-diagnostik.md#error-codes).

## Preventive Maintenance

### Regular Checks

1. **Monthly**:
   - Periksa semua koneksi wiring
   - Monitor sensor readings untuk drift
   - Backup konfigurasi ECU

2. **Quarterly**:
   - Inspeksi detail semua sensor
   - Test bench semua outputs
   - Update firmware jika tersedia

3. **Annually**:
   - Comprehensive system inspection
   - Replace preventive maintenance items
   - Complete system recalibration

### Best Practices

1. **Documentation**: Selalu dokumentasikan perubahan dan masalah
2. **Backup**: Regular backup konfigurasi dan tune files
3. **Version Control**: Track perubahan firmware dan configuration
4. **Environment**: Lindungi ECU dari moisture dan extreme temperature

## Tips Umum

### General Guidelines

1. **Backup Konfigurasi**: Back up file konfigurasi secara berkala untuk menghindari kehilangan data
2. **Kontakt Support**: Untuk masalah persistent, hubungi support Mazduino atau gunakan remote assistance untuk bantuan tambahan
3. **Systematic Approach**: Gunakan pendekatan sistematis untuk troubleshooting dengan available diagnostic tool

### Safety Considerations

1. **Electrical Safety**: Selalu disconnect power sebelum melakukan perbaikan electrical
2. **Engine Safety**: Jangan operate engine dengan masalah yang belum terselesaikan
3. **Data Safety**: Selalu backup data sebelum melakukan perubahan major
4. **Professional Help**: Jangan ragu untuk mencari bantuan profesional untuk masalah kompleks

Panduan ini memastikan pendekatan metodis untuk troubleshooting sistem Mazduino, menggunakan tool diagnostics yang tersedia untuk performa yang reliable.
