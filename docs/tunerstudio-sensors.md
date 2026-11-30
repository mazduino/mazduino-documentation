# Menu Sensors

Menu **Sensors** berisi input, kalibrasi, dan filter untuk semua sensor yang dibaca ECU: suhu, TPS, pedal, MAP, baro, MAF, O2, sampai sensor oli, bahan bakar, turbo, dan sensor tambahan. Kalau angka sensor di dashboard TunerStudio salah, perbaikannya hampir selalu ada di menu ini.

Menu ini ada di tombol **Sensors** di bagian atas jendela TunerStudio.

Pin input sudah diisi sesuai board, misalnya **CLT (PA4)** atau **MAP (PA0)** di Mazduino Lite. Nama di dropdown menunjukkan fungsi dan pin STM32-nya. Lokasi pin di konektor ada di halaman board masing-masing. Revisi board lama mungkin perlu beberapa pin diubah, lihat [pin yang perlu diubah](downloads.md#pin-yang-perlu-diubah-pada-revisi-lama).

!!! note "Nilai di screenshot"
    Screenshot di halaman ini diambil dari project contoh Mazduino LITE. Angkanya adalah nilai project tersebut, bukan rekomendasi. Isi sesuai sensor yang Anda pakai.

Banyak dialog di menu ini punya gauge **Raw ...** di sisi kanan. Gauge itu menunjukkan tegangan mentah dari sensor. Pakai untuk mengecek wiring sebelum mengubah kalibrasi: kalau tegangan raw sudah salah, masalahnya di kabel atau sensor, bukan di setting.

## Isi Menu

- [Chassis Sensors](#chassis-sensors)
- [Analog Input Settings](#analog-input-settings)
- [CLT Sensor](#clt-sensor)
- [IAT Sensor](#iat-sensor)
- [TPS](#tps)
- [Accelerator Pedal](#accelerator-pedal)
- [MAP Sensor](#map-sensor)
- [MAP Sampling](#map-sampling)
- [Baro Sensor](#baro-sensor)
- [MAF Sensor](#maf-sensor)
- [CAN O2 Sensors](#can-o2-sensors)
- [Analog O2 Sensor](#analog-o2-sensor)
- [rusEFI Wideband Tools](#rusefi-wideband-tools)
- [ETB-style Idle Valve Position Sensor](#etb-style-idle-valve-position-sensor)
- [SENT Inputs](#sent-inputs)
- [Oil Sensors](#oil-sensors)
- [Fuel Sensors](#fuel-sensors)
- [Turbo Sensors](#turbo-sensors)
- [Aux Sensors](#aux-sensors)
- [Angka Sensor Salah? Cek Ini](#angka-sensor-salah-cek-ini)

---

## Chassis Sensors

**Sensors → Chassis sensors** berisi empat dialog:

- **Misc sensors**: input switch dan sensor tekanan tambahan (lihat di bawah).
- **Vehicle speed sensor**: input VSS dan deteksi gigi.
- **Ambient temp sensor**: thermistor suhu udara luar. Pasang sebelum turbo/supercharger, dekat filter udara.
- **A/C Pressure**: sensor tekanan freon A/C linear, diisi dua titik tegangan dan nilai (**Low voltage/Low value**, **High voltage/High value**).

### Misc Sensors

| Field | Keterangan |
|---|---|
| **Clutch Down** / **Clutch Down mode** | Switch kopling saat pedal diinjak penuh. Bisa dipakai sebagai pemicu launch control dan flat shift. |
| **Clutch Up** / **Clutch Up mode** | Switch kopling saat pedal dilepas penuh. |
| **Brake Pedal** / **Brake Pedal Mode** | Switch rem. |
| **Turbo Speed Sensor** / **Turbo Speed Multiplier** | Input sensor putaran turbo. Multiplier aktif setelah pin diisi. |
| **Throttle inlet pressure sensor** | Sensor tekanan sebelum throttle, setelah turbo dan intercooler. Kalibrasinya sama dengan sensor MAP. |
| **Compressor discharge pressure sensor** | Sensor tekanan setelah turbo, sebelum intercooler. Kalibrasinya sama dengan sensor MAP. |

**Mode** pin menentukan pull-up/pull-down internal dan apakah sinyal dibalik. Untuk switch yang menghubungkan pin ke ground, pilih **INVERTED PULLUP**: pull-up internal aktif, dan pin yang terhubung ke ground terbaca ON.

Sensor flex fuel tidak ada di sini, tapi di **Fuel sensors → Flex**.

### Vehicle Speed Sensor

Dialog ini dipakai untuk kecepatan kendaraan dan deteksi gigi. VSS dibutuhkan antara lain oleh [konsumsi bahan bakar](firmware/fuel-consumption.md) dan batas kecepatan DFCO.

**Speed sensor:**

- **Input**: pin sinyal VSS. Banyak board punya pin bawaan, misalnya **VSS (PD7)** di Mazduino Lite.
- **Filter parameter**: atur supaya kecepatan responsif tapi tidak bergetar. Nilai lebih besar = lebih halus tapi lebih lambat.
- **Wheel revolutions per kilometer**: putaran roda per kilometer. Hitung dari ukuran ban.
- **Speed sensor gear ratio**: putaran sensor per putaran roda. Sensor di output transmisi: isi rasio gardan. Sensor di hub roda: isi 1.0.
- **Speed sensor tooth count**: jumlah pulsa per putaran poros tempat sensor terpasang.

Kalau **Enable CAN VSS** aktif (menu [CAN-bus](tunerstudio-canbus.md#can-vehicle-speed-sensor)), bagian input fisik disembunyikan.

**Gear Detection:** isi **Wheel revolutions per kilometer**, **Final drive ratio**, **Forward gear count**, lalu rasio setiap gigi. ECU menghitung gigi aktif dari RPM dan kecepatan.

Cek hasilnya di gauge kecepatan: jalan pada kecepatan tetap dan bandingkan dengan speedometer atau GPS. Kalau beda konsisten, perbaiki revs/km dulu.

## Analog Input Settings

**Sensors → Analog input settings**

| Field | Keterangan |
|---|---|
| **ADC vRef voltage** | Tegangan referensi ADC. |
| **Grab baro value from MAP** | Membaca sensor MAP saat ECU menyala dan memakainya sebagai tekanan baro. |
| **Analog divider ratio** | Rasio pembagi tegangan input analog di board. |

Nilai **ADC vRef** dan **Analog divider ratio** sudah diisi sesuai board. Jangan diubah kecuali diminta di halaman board. Perubahan di dialog ini baru berlaku setelah ECU di-restart.

## CLT Sensor

**Sensors → CLT sensor**

![CLT Sensor](img/tunerstudio/sensors-clt.jpg)

Sensor suhu air pendingin (thermistor NTC). CLT dipakai untuk enrichment saat dingin, cranking, idle, kipas, dan banyak proteksi, jadi kalibrasinya harus benar.

- **Input channel**: pin CLT bawaan board, misalnya **CLT (PA4)**.
- **Pullup resistor**: nilai pull-up di board. Biarkan sesuai default board.
- **Common CLT Sensors**: pilih preset (GM CLT, Miata NA, Miata NB, Bosch Various). Preset mengisi tiga pasang suhu dan resistansi di bawahnya.
- **Lowest/Middle/Highest temperature** dan **Resistance @ LT/MT/HT**: tiga titik kalibrasi. Kalau sensor Anda tidak ada di preset, ukur resistansi sensor di tiga suhu (misalnya air es, suhu ruang, air mendidih) dan isi di sini. Pakai titik yang berjauhan.
- **Linear characteristic**: untuk sensor dengan output linear, bukan thermistor. Thermistor biasa: **no**.

Cek hasilnya: mesin dingin yang sudah semalaman, CLT harus mendekati suhu udara sekitar. Setelah mesin panas, bandingkan dengan thermometer IR di housing thermostat.

## IAT Sensor

**Sensors → IAT sensor**

Sama seperti CLT: **Input channel**, **Pullup resistor**, preset **Common IAT Sensors** (GM IAT, Miata NA/NB, Miata MSM IAT2, Bosch Various), lalu tiga titik suhu dan resistansi. Preset dan field kalibrasi baru aktif setelah **Input channel** diisi.

!!! warning "IAT tanpa input"
    Kalau **Input channel** IAT dibiarkan **NONE**, firmware menganggap suhu udara masuk 0 °C saat menghitung suhu muatan (charge temperature). Hasilnya bahan bakar dihitung untuk udara yang lebih padat dari kenyataan, sehingga campuran lebih kaya dan berubah ketika suhu mesin berubah.

    Isi **Input channel** dengan pin IAT bawaan board (misalnya **IAT (PA5)** di Mazduino Lite) dan pasang sensornya. Kalau suhu udara masuk datang dari perangkat lain di bus CAN, pakai [CAN Sensor Input](firmware/can-sensor-input.md) dengan target IAT.

Pengaruh IAT ke bahan bakar diatur di menu Fuel (charge temperature), lihat [Menu Fuel](tunerstudio-fuel-system.md).

## TPS

**Sensors → TPS**

![TPS](img/tunerstudio/sensors-tps.jpg)

TPS dipakai untuk acceleration enrichment, deteksi idle, DFCO, dan beban pada mesin Alpha-N.

**Throttle Body #1 Sensor(s):**

- **Primary sensor input**: pin TPS bawaan board, misalnya **TPS (PA3)**.
- **Primary closed** / **Primary open**: tegangan TPS saat throttle tertutup dan terbuka penuh. Firmware memakai volt, bukan nilai ADC.
- **Secondary sensor input**: sensor kedua, hanya untuk throttle body elektronik (ETB) yang punya dua sensor. Throttle kabel: **NONE**.

**Kalibrasi throttle kabel:**

1. Kunci kontak ON, mesin mati.
2. Lepas pedal gas, tekan **Grab Closed Throttle voltage**.
3. Injak pedal penuh (atau putar throttle sampai mentok), tekan **Grab Fully Opened Throttle voltage**.
4. Burn. Cek gauge TPS: 0% saat lepas, 100% saat penuh.

Jangan pakai fitur kalibrasi TPS bawaan TunerStudio. Tombol Grab di dialog ini yang benar.

Pada ETB, tombol Grab diganti tombol **Auto Calibrate ETB 1** (dan **Auto Calibrate ETB 2** untuk throttle body kedua). Tombol itu aktif saat ada tegangan kunci kontak dan ETB sudah diaktifkan.

**TPS/PPS Limits:**

- **TPS/PPS minimum valid value** / **maximum valid value**: persen di luar rentang ini dianggap sensor rusak. Berlaku juga untuk pedal.
- **TPS/PPS Error Detection Threshold**: selisih maksimum antara sensor primer dan sekunder sebelum dianggap error (untuk sensor ganda).

Kalau TPS terbaca error, fitur yang butuh TPS (misalnya DFCO) ikut mati. Cek kabel dan kalibrasi sebelum mengubah batas ini.

**ETB Position Sensors special cases** hanya aktif kalau ETB dipakai. **Ford/Toyota redundant TPS mode** dipakai untuk sensor yang sensor keduanya punya skala khusus. Throttle body lain: **no**.

## Accelerator Pedal

**Sensors → Accelerator pedal**

Hanya untuk sistem drive-by-wire (ETB). Throttle kabel tidak memakai dialog ini.

- **Accelerator position primary sensor** dan **secondary sensor**: input dua sensor pedal.
- **Up (idle) voltage** / **Down (WOT) voltage**: kalibrasi tiap sensor. Lepas pedal lalu tekan **Grab Idle/Up**, injak penuh lalu tekan **Grab WOT/Down**. Tombol aktif saat kunci kontak ON.
- **Accelerator Exp Average**: filter sinyal pedal. 100% = tanpa filter.
- **TPS/PPS Limits** dan **Pedal Position Sensors special cases** sama seperti di dialog TPS.

Kalibrasi TPS dan pedal yang salah atau belum selesai membuat ECU mencatat error dan throttle elektronik tidak mau bergerak. Selesaikan dua-duanya sebelum menyalakan mesin.

## MAP Sensor

**Sensors → MAP sensor**

![MAP sensor](img/tunerstudio/sensors-map.jpg)

**MAP common settings:**

- **Low value threshold** / **High value threshold**: tekanan di bawah atau di atas angka ini dianggap tidak masuk akal, dan sensor MAP dianggap error. Indikator di bawahnya menampilkan **Good MAP Input** atau **BAD Map Input**.
- **Measure Map Only In One Cylinder**: untuk intake terpisah per silinder (individual throttle body).
- **Cylinder count to sample MAP**: berapa sampel MAP yang diambil, lalu dipakai nilai terkecil. Satu throttle body: **1**. Individual throttle body: jumlah silinder.
- **MAP sensor ExpAverage dampening**: filter. **1** = tanpa filter, 0.98 = sedikit filter.

**MAP sensor:**

- **MAP input**: pin MAP bawaan board, misalnya **MAP (PA0)**.
- **MAP type**: pilih sensor yang dipakai dari daftar. Pilih **Custom** kalau sensor tidak ada di daftar, lalu isi **MAP value low point**, **MAP voltage low point**, **MAP value high point**, dan **MAP voltage high value** dari datasheet sensor. Keempat field ini abu-abu kalau bukan Custom.

Screenshot di atas menampilkan **BAD Map Input** karena diambil offline tanpa ECU. Saat ECU terhubung dengan kunci kontak ON dan mesin mati, MAP harus menunjukkan tekanan udara luar (sekitar 100 kPa di dataran rendah).

## MAP Sampling

**Sensors → MAP sampling**

Mengatur kapan MAP dibaca dalam satu siklus mesin.

- **Window averaging**: kalau aktif, MAP dirata-rata dalam jendela sudut engkol, bukan dibaca sesaat.
- Kurva **MAP Sampling Start Angle** dan **MAP Sampling Duration**: sudut awal dan lebar jendela pembacaan, per RPM.
- **mapExpAverageAlpha**: filter yang sama dengan di dialog MAP sensor.

Biasanya tidak perlu diubah. Kalau MAP saat idle naik-turun terus, coba filter atau window averaging, dan cek juga selang vakum sensor.

## Baro Sensor

**Sensors → Baro sensor**

Tekanan udara luar untuk koreksi ketinggian.

- **Analog Sensor**: sensor baro analog. Isi **Baro input**, **Low Value**, **High Value**, dan **Type**.
- **Digital Sensor**: sensor LPS2x lewat I2C, diisi **LPS2x Baro SCL** dan **LPS2x Baro SDA**. Bagian ini aktif saat **Baro input** analog kosong.

Mazduino Lite punya sensor baro onboard di PB10 (SCL) dan PB11 (SDA). Pada tune yang dibuat sebelum firmware memasang pin ini (September 2026), kedua field mungkin masih kosong sehingga koreksi baro memakai nilai tetap. Isi PB10 dan PB11, burn, lalu restart ECU.

Tanpa sensor baro, aktifkan **Grab baro value from MAP** di [Analog input settings](#analog-input-settings) supaya ECU membaca baro dari MAP saat ECU menyala.

## MAF Sensor

**Sensors → MAF sensor** dan **Sensors → MAF transfer function**

Hanya untuk mesin yang memakai sensor MAF.

- **MAF ADC input** / **MAF 2 ADC input**: input sensor.
- **MAF filter parameter**: nilai lebih besar untuk volume intake manifold yang lebih besar.

**MAF transfer function** (kurva tegangan ke aliran udara) baru aktif setelah **MAF ADC input** diisi. Isi kurva dari data sensor yang Anda pakai.

## CAN O2 Sensors

**Sensors → CAN O2 sensors**

Untuk wideband yang mengirim data lewat CAN, misalnya [WBO CAN Controller](wbo-can-controller.md). Dialog yang sama juga ada di menu CAN-bus.

- **Enable CAN Wideband**: aktif hanya kalau **CAN read enabled** di [CAN Bus Settings](tunerstudio-canbus.md#can-bus-settings) menyala.
- **Wideband CAN bus**: CAN1 atau CAN2, sesuai bus tempat wideband tersambung.
- **Smoothing Factor**: filter pembacaan AFR. **1** = tanpa filter.
- **Force O2 sensor heating**: memanaskan sensor sebelum mesin hidup. Hanya untuk pengetesan di bengkel. Jangan biarkan menyala: embun di knalpot saat mesin dingin bisa membuat elemen sensor retak.
- Tombol **Restart all WBO** dan **Update 2023 Firmware from file**.

Setelah **Enable CAN Wideband** aktif, muncul panel **CAN UEGO 1** dan **CAN UEGO 2**:

- **UEGO type**: **RusEFI** (termasuk WBO CAN Controller Mazduino), **AEM X-series**, atau **Disabled/Analog**.
- **RusEFI WBO ID** / **AEM ID**: ID controller. Dua controller di satu bus harus memakai ID berbeda.
- Indikator **AFR: Valid** dan **Communication ok** harus hijau. **Timeout reading** berarti tidak ada data dari controller: cek bitrate, kabel CAN, dan terminasi.

## Analog O2 Sensor

**Sensors → Analog O2 sensor**

![Analog O2 sensor](img/tunerstudio/sensors-analog-o2.jpg)

Untuk sensor O2 yang masuk lewat input analog: controller wideband dengan output 0–5 V, atau sensor narrowband. Dialog ini hanya bisa diubah kalau CAN wideband mati (tulisan "Disable CAN O2 sensor(s) to enable this settings").

- **O2 Type**: preset yang mengisi tegangan dan AFR di bawahnya. Pilihannya BPSX, Innovate, 14Point7, PLX, Narrow Band, dan AEM.
- **Type**: jenis sensor yang disimpan di tune.
- **low voltage** / **low value** / **high voltage** / **high value**: skala tegangan ke AFR. Kalau controller wideband Anda tidak ada di preset, isi dari manual controller-nya. Skala yang salah membuat AFR yang terbaca salah dan tuning ikut salah.
- **Correction**: koreksi offset nilai O2.
- **O2 Sensor 1 I/O → Input channel**: pin AFR bawaan board, misalnya **AFR (PA1)**.
- **Narrowband Heater output**: output on/off untuk heater sensor narrowband. Menyala saat mesin hidup, mati saat mesin mati atau cranking. Wideband dengan controller sendiri: **NONE**.
- **O2 Sensor 2 I/O**: sensor kedua, misalnya untuk bank kedua.
- **Smoothing Factor**: filter pembacaan. **1** = tanpa filter.

Cara cek skala: bandingkan AFR di TunerStudio dengan layar controller wideband saat mesin idle. Angkanya harus sama.

## rusEFI Wideband Tools

**Sensors → rusEFI Wideband Tools**

Alat untuk controller wideband rusEFI di bus CAN. Menu ini aktif hanya kalau **CAN read enabled** dan **CAN write enabled** sama-sama menyala.

- **2025/2026 firmware**: pilih **Wideband CAN bus** dan **Target device HW ID**, lalu **Ping/Get FW version**, **Set Index** (mengubah CAN ID), **Set sensor type**, update firmware, atau **Restart all WBO**. Versi dan tanggal build firmware controller ditampilkan di bawahnya.
- **Legacy 2023 (stock) firmware**: update controller yang masih memakai firmware 2023. Sambungkan tepat satu controller saat menekan tombol ini, dan jangan dipakai kalau controller sudah memakai firmware 2025 ke atas.
- **rusEFI Wideband 1/2 auto remap**: ECU mengatur ulang ID controller saat menyala.

Untuk WBO CAN Controller Mazduino, ikuti juga [Setelan di ECU](wbo-can-controller.md#setelan-di-ecu).

## ETB-style Idle Valve Position Sensor

**Sensors → ETB-style Idle valve position sensor**

Aktif hanya kalau salah satu H-bridge ETB dipakai sebagai katup idle. Isi **Input**, lalu **Min (valve closed, low idle)** dan **Max (valve open, high idle)** dari tegangan sensor posisi katup.

## SENT Inputs

**Sensors → SENT inputs**

Input untuk sensor digital protokol SENT. Saat ini hanya ETB pertama yang mendukung TPS SENT. Sebagian besar instalasi Mazduino tidak memakai ini.

## Oil Sensors

**Sensors → Oil sensors → Oil pressure** dan **Oil temp sensor**

- **Oil pressure**: sensor tekanan oli linear. Isi **Oil Pressure input**, lalu **low voltage / low pressure** dan **high voltage / high pressure** dari datasheet sensor. Dipakai juga oleh proteksi tekanan oli (menu Setup).
- **Oil temp sensor**: thermistor, diisi seperti CLT (input, pull-up, tiga titik suhu dan resistansi).

## Fuel Sensors

**Sensors → Fuel sensors**

- **Flex**: input sensor kandungan etanol (tipe 50–150 Hz) dan pilihan sinyal normal atau dibalik.
- **Fuel pressure**: lihat di bawah.
- **Fuel temp sensor**: thermistor suhu bahan bakar, diisi seperti CLT.
- **Fuel level sensor**: input pelampung tangki. Isi **Input channel**, **Low threshold** dan **High threshold** (tegangan di luar rentang ini dianggap error), **Filter Alpha**, **Update period**, lalu kurva tegangan ke persen isi tangki.

### Fuel Pressure Sensor

Di Mazduino Tuner, dialog ini ada di kelompok input sensor, bukan di menu Fuel.

**Fuel Low Pressure Sensor** (sistem injeksi port biasa):

- **Analog input**: input sensor. Tanpa sensor: **NONE**.
- **sensor type**: **Absolute** (termasuk tekanan atmosfer), **Gauge** (tekanan di atas atmosfer), atau **Differential**. Pilih sesuai sensor, kalau salah tekanan yang terbaca akan bergeser.
- **low voltage / low pressure** dan **high voltage / high pressure**: skala sensor dari datasheet.

**Fuel High Pressure Sensor** hanya untuk mesin injeksi langsung (GDI). Mesin injeksi port: biarkan **NONE**.

Gauge di sisi kanan menampilkan tekanan dan tegangan raw sensor tekanan rendah.

## Turbo Sensors

**Sensors → Turbo sensors**

- **EGT**: sensor suhu gas buang. EGT lewat CAN (controller wideband rusEFI atau AEM X-series) diaktifkan di panel CAN, EGT lewat chip SPI (MAX31855) di panel SPI. Kalau keduanya dipakai, sisakan dua EGT pertama untuk CAN.
- **Electronic Wastegate position sensor**: aktif hanya kalau H-bridge ETB dipakai sebagai wastegate elektronik. Isi **Input**, **Min (fully closed, most boost)**, dan **Max (fully open, least boost)**.
- **Compressor discharge temp**: thermistor setelah turbo, sebelum intercooler.

## Aux Sensors

**Sensors → Aux sensors**

- **AuxTemp1 sensor** / **AuxTemp2 sensor**: dua thermistor tambahan untuk monitoring, diisi seperti CLT.
- **Aux Sensors**: dua sensor linear tambahan (**Input**, **Low voltage/Low value**, **High voltage/High value**), dua input kecepatan tambahan (**Aux Speed Input 1/2**), serta opsi **Use Aux Speed Sensors for slip ratio** dan **Use VSS As Second Wheel Speed** untuk traction control.

Nilai sensor tambahan bisa dikirim ke dash lewat [CAN Output](firmware/can-output.md).

## Angka Sensor Salah? Cek Ini

1. **Gauge raw**: lihat tegangan mentah di gauge Raw. Tegangan 0 V atau 5 V terus berarti kabel putus, korsleting ke ground, atau korsleting ke 5 V.
2. **Input channel**: pastikan pin yang dipilih sesuai pin tempat sensor tersambung. Revisi board lama bisa memakai pin berbeda.
3. **Kalibrasi**: preset atau skala harus sesuai sensor yang terpasang, bukan sensor mobil lain.
4. **Burn**: perubahan belum berlaku sebelum di-burn. Perubahan **Analog input settings** butuh restart ECU.
5. **Batas error**: untuk TPS dan MAP, cek indikator error di status bar TunerStudio. Sensor yang dianggap error mematikan fitur yang bergantung padanya.
6. **Sensor dari CAN**: kalau sensor diisi oleh [CAN Sensor Input](firmware/can-sensor-input.md), nilai yang tampil datang dari frame CAN, bukan dari input fisik. Cek slot CAN Sensor Input sebelum mencari masalah di kabel.
