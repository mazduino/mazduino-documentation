# Menu Advanced

Menu **Advanced** berisi fitur tambahan di luar fuel, ignition, dan idle dasar: launch control, pit limiter, anti-lag, flat shift, nitrous, boost control, output PWM umum, throttle elektronik, VVT, analog multi-switch, Lua, dan transmisi. Menu ini ada di tombol **Advanced** pada baris menu atas TunerStudio.

Hampir semua fitur di sini **mati secara default**. Field di dialog abu-abu sampai fitur dinyalakan dengan field pertamanya (misalnya **Launch Control** = enabled). Isi dan tes satu fitur sekaligus.

## Isi Menu

| Grup | Item |
|---|---|
| Kontrol tenaga | [Launch Control](#launch-control), [Pit Limiter](#pit-limiter), [Anti-Lag ALS](#anti-lag-als), [Torque Control](#torque-control), [Nitrous Control](#nitrous-control), [VVL Control](#vvl-control), [Cylinder offsets](#cylinder-offsets) |
| Boost | [Boost Control](#boost-control), [Boost blend tables](#boost-control) |
| Output | [Generic PWM](#generic-pwm) |
| Motor DC | [DC motor actuator(s) function](#dc-motor-dan-throttle-elektronik), [Electronic Throttle Body](#dc-motor-dan-throttle-elektronik), [ETB bias curve](#dc-motor-dan-throttle-elektronik), [ETB pedal target](#dc-motor-dan-throttle-elektronik), [Electronic Wastegate](#dc-motor-dan-throttle-elektronik) |
| Cam | [VVT outputs and PID](#vvt), [VVT intake target](#vvt), [VVT exhaust target](#vvt) |
| Input | [Analog multi-switch 1-4](#analog-multi-switch) |
| Script | [Lua](#lua), [Lua Calibrations](#lua) |
| Transmisi | [Transmission Settings](#transmission-alpha) dan halaman lain bertanda (alpha) |

Isi menu Advanced berbeda antar board. Contoh di bawah dari Mazduino Mini 6CH, yang punya H-bridge sehingga menampilkan item DC motor dan Electronic Throttle Body. Di LITE dan Compact item itu tidak ada.

![Menu Advanced pada Mini 6CH](img/tunerstudio/advanced-menu-mini6ch.jpg)

---

## Launch Control

**Advanced → Launch Control**

![Launch Control](img/tunerstudio/advanced-launch-control.jpg)

Membatasi RPM saat mobil diam menunggu start, supaya start konsisten. Dialog menyebutnya juga **Rolling antilag**. Di screenshot fitur masih disabled, jadi semua field abu-abu.

### Aktivasi

- **Launch Control**: enabled untuk menyalakan.
- **Activation Mode**: **Launch Button** (tombol terpisah), **Clutch Down Switch** (switch pedal kopling), **Speed Based**, **Brake Pedal**, atau **Lua**.
- **Launch Button** / **Clutch Down** dan mode pin-nya: pin input sesuai Activation Mode. Pin kopling sudah ter-preset pada beberapa board. Untuk switch ke ground pilih mode **INVERTED PULLUP**, seperti preset Clutch Down di screenshot.
- **Speed Threshold**: launch mati di atas kecepatan ini (kalau lebih dari 0).

### Batas RPM dan Koreksi

| Field | Keterangan |
|---|---|
| **Launch RPM** | RPM yang ditahan saat launch. |
| **Launch Control Window** | Jarak di bawah Launch RPM tempat koreksi mulai. Contoh help: Launch RPM 4000 dan window 500, koreksi mulai di 3500 RPM. |
| **TPS Threshold** | Bukaan gas minimal supaya launch aktif. |
| **Use Absolute Timing at Launch** / **Absolute Timing at Launch** | Timing dikunci ke nilai mutlak, bukan dikurangi. -10 berarti 10° ATDC. |
| **Smooth Retard Mode** | Timing turun bertahap dari tabel ke Absolute Timing sepanjang window. |
| **Launch Corrections End RPM** | Jarak di bawah Launch RPM tempat koreksi mencapai nilai akhir. Contoh help: 4000 dan 50, nilai akhir di 3950 RPM. |
| **Fuel Added %** | Tambahan bahan bakar saat launch. |

### Hard Cut Mode

- **Ignition Cut**: cut spark untuk menahan RPM. **Initial Ignition Cut %** di awal window, naik linier ke **Final Ignition Cut % Before launch** di Corrections End RPM.
- **Fuel Cut**: cut injeksi.

Penjelasan cara kerja cut ada di [Fuel & Spark Cut](firmware/fuel-spark-cut.md).

### Launch Tidak Aktif? Cek Ini

Panel **launch_control_state** di kanan dialog menunjukkan syarat mana yang belum terpenuhi:

1. **activateSwitchCondition**: input aktivasi terbaca ON. **isSwitchActivated** / **isClutchActivated** / **isBrakePedalActivated** hanya menunjukkan Activation Mode yang dipilih. Untuk Launch Button, status pin-nya ada di **launchActivatePinState**. Kalau tidak ON, cek pin dan pin mode.
2. **isValidInputPin**: pin untuk Activation Mode yang dipilih sudah diisi.
3. **speedCondition**: kecepatan di bawah Speed Threshold. Tanpa sensor kecepatan, isi 0.
4. **tpsCondition**: gas dibuka di atas TPS Threshold.
5. **rpmLaunchCondition**: RPM sudah masuk window.
6. **isLaunchCondition**: semua syarat terpenuhi, launch aktif.

---

## Pit Limiter

**Advanced → Pit Limiter**

Menahan mobil di batas kecepatan pit lane selama tombol pit limiter aktif. Di bawah target timing dikurangi, di atas target spark di-cut. Bahan bakar tidak pernah di-cut. Fitur ini ada mulai firmware Nightly 5 Desember 2026.

### Aktivasi

| Field | Keterangan |
|---|---|
| **Pit Limiter** | enabled untuk menyalakan. |
| **Button mode** | **Hold**: aktif hanya selama tombol ditekan. **Toggle**: setiap tekan menyalakan atau mematikan. |
| **Activation switch pin** / **Switch pin mode** | Pin tombol. Untuk tombol ke ground pilih **INVERTED PULLUP**. Biarkan **NONE** kalau tombol dari dash lewat CAN (Lua `setPitLimiterTrigger`). |
| **Indicator light output** / **Indicator light mode** | Output lampu pit limiter (opsional). |

Tombol fisik dan Lua bisa dipakai bersamaan: pit limiter aktif kalau salah satunya ON.

### Batas Kecepatan

| Field | Keterangan |
|---|---|
| **Pit lane speed** | Kecepatan yang ditahan. |
| **Timing band below target** | Timing mulai dikurangi sejauh ini di bawah target, dan mencapai pengurangan penuh di target. 0 = pengurangan penuh langsung di target. |
| **Cut window above target** | Spark cut naik dari 0 di target sampai cut penuh sejauh ini di atas target. 0 = semua spark di-cut di target. |
| **Max timing retard** | Pengurangan timing terbesar, dalam derajat (relatif terhadap tabel, bukan timing mutlak). |
| **Throttle cap (ETB only, 0 = off)** | Hanya untuk throttle elektronik: bukaan throttle maksimal selama membatasi. 0 = throttle tidak dibatasi. |
| **Ramp-out time on release** | Waktu pengurangan timing dan batas throttle hilang perlahan setelah tombol dilepas. 0 = langsung hilang. |

Nilai bawaan pada tune baru: Pit lane speed 60 km/h, Timing band 5 km/h, Cut window 3 km/h, Max timing retard 10°. Pada tune lama yang dibuat sebelum fitur ini ada, field ini bernilai 0, jadi isi dulu sebelum dipakai.

### Kalau Sinyal Kecepatan Hilang

Pit limiter butuh sinyal kecepatan: sensor VSS, CAN VSS, atau GPS. Kalau sinyal hilang saat pit limiter aktif (misalnya GPS kehilangan fix di pit lane), mobil tidak dibiarkan lepas. ECU menahan RPM yang tadi sesuai dengan kecepatan target, dihitung dari perbandingan RPM dan kecepatan sekitar 2 detik terakhir. Selama itu lampu pit limiter berkedip. Saat sinyal kembali, ECU pindah lagi ke kecepatan secara halus dalam 1 detik.

Kalau pit limiter dinyalakan tanpa pernah ada sinyal kecepatan, ECU menahan RPM saat tombol ditekan.

### Lampu Indikator

- **Menyala**: pit limiter sedang menahan kecepatan.
- **Berkedip**: pit limiter aktif tapi tidak ada sinyal kecepatan, ECU menahan RPM.
- **Mati**: pit limiter tidak aktif.

Status yang sama bisa dikirim ke dash lewat [frame CAN pit limiter](tunerstudio-canbus.md#frame-base-12-pit-limiter).

### Pit Limiter Tidak Bekerja? Cek Ini

1. **Pit Limiter: requested** di live data harus ON saat tombol ditekan. Kalau tidak, cek pin dan pin mode, atau script Lua.
2. **Pit Limiter: no speed signal** ON terus berarti ECU tidak membaca kecepatan. Cek sensor VSS atau CAN VSS.
3. Pengurangan timing hanya terasa kalau **Max timing retard** lebih dari 0, dan spark cut hanya terjadi di atas target.

---

## Anti-Lag ALS

**Advanced → Anti-Lag ALS**

Anti-lag untuk mesin turbo: menjaga turbo tetap berputar saat gas dilepas dengan menambah udara, bahan bakar, dan timing mundur. Dialog bertuliskan "Also known as Rotational Idle", tapi ini bukan [Rotational Idle](tunerstudio-idle.md#rotational-idle) di menu Idle.

!!! warning
    ALS memberi beban panas besar ke turbo, manifold, dan knalpot. Pakai hanya untuk balap, dengan batas waktu pendek.

- **AntiLag**: enabled untuk menyalakan.
- **Activation Mode**: **Switch Input**, **Always Active**, atau **Lua**. Switch Input memakai **Switch Input** dan **ALS Button mode**.
- **ALS timeout**: batas lama ALS aktif (detik, maksimal 10). Firmware saat ini belum memakai nilai ini, jadi ALS tetap aktif selama input aktivasi ON dan syaratnya terpenuhi.
- **Max TPS**, **Min RPM** / **Max RPM**, **Min CLT** / **Max CLT**: syarat ALS boleh aktif.
- **Idle Air Add** / **ETB Air Add**: tambahan udara lewat katup idle atau throttle elektronik.
- **Fuel adjustment** dan **Ignition adjustment**: tabel RPM x TPS untuk bahan bakar dan timing selama ALS.

---

## Torque Control

**Advanced → Torque Control**

### Shift Torque Reduction (Flat Shift)

Mengurangi tenaga sesaat saat pindah gigi tanpa melepas gas.

- **Enable Shift Torque Reduction**: nyalakan.
- **Activation Mode**: **Torque Reduction Button**, **Launch Button**, **Clutch Down Switch**, atau **Clutch Up Switch**, lalu isi pin-nya.
- **Minimal Engine Temperature**: di bawah suhu ini fitur mati.
- **Torque Reduction Arming RPM**: tombol sering dipakai bersama launch control. Di bawah RPM ini tombol berarti launch, di atasnya berarti flat shift.
- **Torque Reduction Arming APP**: bukaan pedal minimal supaya pengurangan tenaga dijalankan.

### Tabel Torque Reduction

**Shift Torque Reduction Time table**, **Torque Reduction Ignition Retard Table**, dan **Torque Reduction Ignition Cut Table**: lama pengurangan tenaga, retard timing, dan persentase cut. Sumbu Y = gigi saat ini. Pilih dulu **X axis** di dialog, tabel baru muncul setelah X axis diisi.

---

## Nitrous Control

**Advanced → Nitrous Control**

- **Nitrous Control**: nyalakan.
- **Arming Method**: **Digital Switch Input** (tombol arming) atau **Lua Gauge** (nilai dari script Lua).
- **Nitrous Relay** dan mode-nya: output relay solenoid nitrous.
- Syarat aktif: **Minimum Vehicle Speed**, **Minimum TPS**, **Minimum CLT**, **Maximum MAP**, **Maximum AFR**, **Activation RPM**, **Dectivation RPM** dan **Dectivation RPM Window** (ejaan sesuai dialog).
- **Fuel Adder** (%) dan **Ignition Retard**: tambahan bahan bakar dan retard timing selama nitrous aktif. Retard dikurangi dari timing akhir setelah semua koreksi.

## VVL Control

**Advanced → VVL Control**

Untuk cam yang berpindah profil lewat relay atau solenoid on/off (VVL / switched cam). Field-nya mirip Nitrous: **VVL Relay**, syarat TPS, CLT, MAP, AFR, **Activation RPM**, **Deactivation RPM** dan window, serta **Fuel Adder** dan **Ignition Retard** saat profil kedua aktif.

## Cylinder Offsets

**Advanced → Cylinder offsets**

Offset sudut per silinder untuk mesin **odd fire** (misalnya V-twin atau sebagian V6/V10). Angka positif = retard, negatif = advance. Berlaku untuk timing pengapian dan injeksi. Mesin 4 silinder biasa: biarkan semua 0.

---

## Boost Control

**Advanced → Boost Control → Boost control options**

![Boost Control](img/tunerstudio/advanced-boost-control.jpg)

Mengatur solenoid wastegate (atau aktuator lain) dengan PWM. Nilai di screenshot hanya contoh, dan fitur masih disabled.

| Field | Keterangan |
|---|---|
| **Boost Control** | enabled untuk menyalakan. Item lain di grup Boost Control muncul setelah ini. |
| **Control Mode** | **Open Loop** (duty dari tabel) atau **Open + Closed Loop** (tabel duty ditambah PID ke target boost). |
| **Output** / **Output Mode** | Pin solenoid boost dan mode output. |
| **Bench Test Boost Solenoid** | Tes solenoid tanpa mesin hidup. Aktif setelah Output diisi. |
| **Frequency** | Frekuensi PWM sesuai solenoid. |
| **Safe duty cycle** | Duty saat sensor error, atau saat syarat RPM/TPS/MAP di bawah belum terpenuhi. Isi duty yang menghasilkan boost paling rendah. |
| **No boost control below RPM / TPS / MAP** | Di bawah batas ini dipakai Safe duty cycle, misalnya supaya solenoid tidak berbunyi saat idle. |

Item lain di grup **Boost Control**:

- **Boost control Open loop base duty cycle**: tabel duty (RPM x sumbu Y yang bisa dipilih). Mulai dari sini, juga pada mode closed loop.
- **Boost control open loop gear adder**: tambahan duty per gigi.
- **Boost control target** (closed loop saja): target boost dalam kPa (RPM x TPS).
- **Boost control PID** (closed loop saja): **Enable closed loop above** (MAP minimal sebelum PID jalan), gain P/I/D, batas adjustment.
- **CLT / IAT boost duty multiplier** dan **CLT / IAT boost target adder**: koreksi dari suhu.

### Boost Blend Tables

**Advanced → Boost blend tables**

Dua tabel blend untuk open loop duty (**Open loop 1/2 bias** dan **adder**) dan dua untuk target closed loop (**Closed loop 1/2**). Cara kerjanya sama dengan blend table lain: pilih **Blend parameter**, isi kurva bias, lalu isi tabel adder. Contoh dari dialog: nilai +10 di tabel dengan bias 50% menambah 5% duty. Contoh map switching ada di [Map Switching dan Second Table](tunerstudio-examples.md#blend-table).

---

## Generic PWM

**Advanced → Generic PWM → General Purpose PWM 1-4**

Empat output PWM umum yang duty-nya diambil dari tabel 2D dengan sumbu X dan Y yang bisa dipilih (RPM, TPS, CLT, MAP, dan channel lain).

- **Output**: pin output. Tabel muncul setelah pin diisi.
- **Frequency**: frekuensi PWM. **0 Hz = mode on/off**: output ON saat nilai tabel di atas **On above duty**, OFF saat di bawah **Off below duty** (hysteresis).
- **Duty if error**: duty saat sensor error. Isi nilai yang aman untuk perangkat yang terpasang.
- **X Axis**, **Y Axis**, **Note**: sumbu tabel dan catatan nama.

Untuk output yang hanya ON/OFF berdasarkan kondisi logika, lihat juga [Logic Outputs](firmware/logic-outputs.md).

---

## DC Motor dan Throttle Elektronik

Item motor DC dan ETB hanya bisa dipakai pada board yang punya H-bridge, yaitu **Mazduino Core** dan **Mazduino Mini 6CH**.

| Board | Menu | Catatan |
|---|---|---|
| Mazduino Core, Mini 6CH | **DC motor actuator(s) function**, ETB, EWG | Ada H-bridge. ETB **off secara default**. Menu hardware DC disembunyikan karena pin sudah ter-preset. |
| Mazduino LITE, Compact | Hanya kurva ETB tanpa dialog ETB | Tidak ada H-bridge. Fungsi throttle selalu dikosongkan, termasuk pada tune yang dibuat di board lain. |
| Mazduino Mega100 | Menu ETB ikut tampil | Board tidak punya H-bridge, jadi ETB tidak didukung. |
| Mazduino Mega100-512 | Tidak ada ETB | ETB tidak dibangun di firmware ini. |

### Sensor TPS dan Pedal untuk ETB

ETB butuh empat input sensor, semuanya diatur di menu Sensors:

| Sensor | Dialog | Field |
|---|---|---|
| **TPS1** | Sensors → TPS | **Primary sensor input** |
| **TPS2** (sensor kedua di throttle body yang sama) | Sensors → TPS | **Secondary sensor input** |
| **PPS1** | Sensors → Accelerator pedal | **Accelerator position primary sensor** |
| **PPS2** | Sensors → Accelerator pedal | **Accelerator position secondary sensor** |

- Throttle body elektronik dan pedal elektronik masing-masing punya **dua sensor**. Firmware membandingkan keduanya. Kalau salah satu tidak diisi, atau selisihnya melebihi **TPS/PPS Error Detection Threshold**, ETB tidak mau bergerak (status error *Redundancy*).
- Kedua sensor harus dikabel ke input terpisah. Kalau kalibrasi keduanya hampir sama persis, firmware menganggap satu sensor tersambung ke dua input dan menampilkan error.
- Kalibrasi pedal dengan tombol Grab di [Accelerator Pedal](tunerstudio-sensors.md#accelerator-pedal). Kalibrasi TPS memakai **Auto Calibrate ETB 1** di dialog ETB, bukan tombol Grab di dialog TPS. Lihat [TPS](tunerstudio-sensors.md#tps).
- Throttle body dengan sensor kedua berskala khusus memakai **Ford/Toyota redundant TPS mode** di dialog TPS.
- Throttle body kedua (ETB 2) memakai **Throttle Body #2 Sensor(s)** di dialog yang sama.

### DC Motor Actuator(s) Function

**Advanced → DC motor actuator(s) function**

![DC motor actuator(s) function](img/tunerstudio/advanced-dc-motor-function.jpg)

**H-Bridge #1 function** dan **H-Bridge #2 function**: **None**, **Throttle 1**, **Throttle 2**, **Idle Valve**, atau **Wastegate**.

Sejak firmware 24 November 2026, Core dan Mini 6CH keluar dengan kedua fungsi = **None**, supaya mobil dengan throttle kabel bisa memakai tombol kalibrasi TPS. Untuk memakai ETB, set **H-Bridge #1 function** = **Throttle 1** lalu burn. Selama fungsi throttle terisi, tombol grab TPS di kalibrasi TPS tidak aktif.

### Electronic Throttle Body

**Advanced → Electronic Throttle Body actuator**

![Electronic Throttle Body](img/tunerstudio/advanced-etb.jpg)

Urutan setup:

1. Kalibrasi sensor TPS (menu Sensors) dan burn.
2. **Bench Test ETB 1 (open 300ms)**: lihat throttle **membuka dulu, lalu menutup**. Kalau terbalik, tukar kabel ETB+ dan ETB-.
3. **Auto Calibrate ETB 1**: butuh tegangan ignition.
4. **Start ETB PID Autotune**, biarkan 10-15 detik, lalu **Stop ETB PID Autotune**. Hasil dipakai untuk semua ETB.

Pengaturan lain:

- **Disable ETB if engine is stopped**: motor dimatikan saat mesin mati, mengurangi arus dan bunyi PWM.
- **PWM Frequency**, **Minimum ETB position** (supaya throttle tidak menghantam stop mekanis), **Maximum ETB position**.
- **ETB idle maximum angle**: sama dengan Electronic throttle idle range di [Idle hardware](tunerstudio-idle.md#idle-hardware).
- **Jam detection**: ETB dimatikan kalau error posisi terlalu lama. Tombol **Temporarily disable jam detection** mematikannya sampai ECU dimatikan, hanya untuk tes.

**ETB bias curve (feed forward)**: duty dasar terhadap posisi TPS. **ETB pedal target**: target bukaan throttle (RPM x posisi pedal). **ETB #2 Trim**: hanya untuk throttle kedua.

### Electronic Wastegate

**Advanced → Electronic Wastegate actuator** dan **EWG bias curve**: muncul kalau salah satu H-bridge = **Wastegate** dan Boost Control enabled. Kalibrasi sensor posisi wastegate dulu (**Auto Calibrate EWG**), lalu atur PID. Dialog menandai PID ini untuk pengguna mahir.

---

## VVT

**Advanced → VVT outputs and PID**

![VVT](img/tunerstudio/advanced-vvt.jpg)

Dialog abu-abu sampai decoder cam VVT diisi di [Setup → Trigger](tunerstudio-setup.md#trigger), seperti di screenshot. Nilai di screenshot adalah nilai bawaan project contoh.

**Configuration**:

| Field | Keterangan |
|---|---|
| **Activation Delay** | Tunda kontrol VVT setelah start (ms) supaya tekanan oli terbentuk dulu. |
| **Do not control below RPM** / **CLT** | Di bawah batas ini VVT tidak dikontrol. |
| **VVT solenoid bank 1/2 intake/exhaust** | Pin solenoid VVT. |
| **VVT solenoid intake / exhaust cams control direction** | **advance** kalau duty lebih besar menaikkan sudut VVT, **retard** kalau menurunkan. Umumnya intake = advance, exhaust = retard. |

**Intake PID**: **offset** (feed forward, duty dasar), **P/I/D factor**, **Min** / **Max** duty. Tombol **Bench bank 1** / **Bench bank 2** untuk tes solenoid saat mesin mati.

**VVT intake target** / **VVT exhaust target**: tabel target sudut cam (RPM x load), 16x16 pada Compact, Core, LITE, dan Mini 6CH (8x8 pada Mega100). **VVT offset bank 1 intake** di dialog target = sudut antara sensor cam dan posisi nol VVT. Target exhaust muncul kalau decoder dan pin exhaust diisi.

!!! warning "Tune lama"
    Tabel target VVT diperbesar dari 8x8 ke 16x16. Tune lama tidak kompatibel: setelah update firmware, isi ulang tabel VVT.

---

## Analog Multi-Switch

**Advanced → Analog multi-switch → Analog multi-switch 1-4**

![Analog multi-switch](img/tunerstudio/advanced-analog-multi-switch.jpg)

Membaca sampai 16 posisi rotary switch dari satu input analog. Pilih **Analog input**, lalu isi kurva Voltage → Position. Di screenshot, kurva masih nilai awal 0-15 rata di 0-5 V.

Setup, nilai awal kurva, dan cara memakai posisi switch dijelaskan di [Analog Multi-Switch](firmware/analog-multi-switch.md).

---

## Lua

**Advanced → Lua** dan **Advanced → Lua Calibrations**

Lua tersedia di semua board Mazduino kecuali Mega100-512. Script Lua diedit lewat rusEFI console (`rusefi_console.jar` di bundle firmware), bukan dari dialog ini. Dialog hanya menyiapkan input, output, dan nilai kalibrasi untuk script:

- **Lua Analog Inputs**, **Lua Digital Inputs**: input yang dibaca script.
- **Lua Script PWM Outputs**: output #0-#7 untuk script. Script memanggil `startPwm`, lalu `setPwmDuty` / `setPwmFreq`.
- **Lua Buttons**: tombol perintah ke script.
- **Lua Script Settings**: nilai bernama yang dibaca script.
- **Script Table #1-4**, **Script Curve #1-6**: tabel dan kurva yang bisa diisi dari TunerStudio dan dibaca script.

Contoh script untuk menambah bahan bakar mengikuti katup idle ada di [halaman AC](tunerstudio-setup.md#mesin-alpha-n-tanpa-sensor-map).

---

## Transmission (alpha)

**Advanced → Transmission Settings (alpha)** dan halaman lain bertanda (alpha)

![Transmission Settings](img/tunerstudio/advanced-transmission.jpg)

Kontrol transmisi otomatis atau shift elektrik. Di firmware Mazduino, kontrol ini benar-benar berjalan pada semua board yang menampilkan halamannya (semua kecuali Mega100-512), tapi tetap diam sampai diaktifkan. Statusnya **alpha**: belum teruji luas, tes di bench dulu.

- **TCU Enabled**: nyalakan.
- **Gear Controller**: **None**, **Button Shift**, **Automatic**, atau **Generic**.
- **Transmission Controller**: **None**, **Simple Transmission**, **Generic 4-Speed**, atau **GM 4L6X**.
- **Shift Solenoids**: output solenoid 1-6 dan solenoid 3-2.
- **Other Solenoids**: TCC on/off, TCC PWM, dan pressure control solenoid.
- **Assumed Shift Time**: perkiraan lama perpindahan gigi.

Halaman lain:

| Halaman | Isi |
|---|---|
| **Gear Selection Settings** | Pin tombol upshift/downshift dan input range selector |
| **Input Speed Sensor** | Pin dan jumlah gigi sensor putaran input |
| **Automatic Shift Points** | Kecepatan pindah gigi terhadap TPS |
| **Shift Solenoids** | Solenoid mana yang aktif di tiap gigi |
| **TCC Lock/Unlock Speed** | Kecepatan lock dan unlock torque converter |
| **Line Pressure Per Gear** / **Per Shift** | Tekanan line |
| **3-2 Shift Solenoid Percent by Speed** | Duty solenoid 3-2 |
| **Range Selector Input Matrix** | Kombinasi pin untuk P/R/N/D/M. 0 = pin harus low, 1 = high, 2 = diabaikan |
