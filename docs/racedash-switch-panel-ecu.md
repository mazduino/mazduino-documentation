# Switch Panel Racedash Pro untuk Fitur ECU

Halaman ini menjelaskan cara menyalakan fitur ECU Mazduino FW dari **Switch
Panel** di layar sentuh Racedash Pro, lewat CAN. Setiap fitur diatur di dua
tempat: switch di dash, dan **CAN Switch input** di TunerStudio yang lalu
dipilih sebagai pin switch fitur tersebut.

Cara membuka dan mengubah Switch Panel di dash dijelaskan di
[Switch Panel](mazduino-racedash-pro.md#switch-panel). Halaman ini hanya
membahas pengaturan yang dibutuhkan ECU.

![Switch Panel di Racedash Pro M7](img/dash/racedash-pro-m7-can-buttons.jpeg)

## Isi

- [Sebelum mulai](#before-you-start)
- [Ringkasan pengaturan](#setup-summary)
- [Cara kerja](#how-it-works)
- [Rencana CAN ID](#can-id-plan)
- [Langkah umum di TunerStudio](#ecu-common-steps)
- [Start Engine](#start-engine)
- [Rotational Idle](#rotational-idle)
- [DFCO](#dfco)
- [STFT](#stft)
- [Launch Control](#launch-control)
- [Anti-Lag (ALS)](#anti-lag-als)
- [Troubleshooting](#troubleshooting)
- [Firmware lama](#older-firmware)

## Sebelum mulai {#before-you-start}

- Dash dan ECU berada di bus CAN yang sama dan sudah saling terbaca. Lihat
  [Konfigurasi ECU untuk Racedash](setting-ecu-racedash.md#rusefi) dan
  [CAN Bus Settings](tunerstudio-canbus.md#can-bus-settings).
- Switch Panel dipakai di bus CAN ECU Mazduino (atau bus bersama CAN IO
  Extender), bukan di port OBD mobil. Saat protokol dash diset ke **OBD-II**,
  firmware dash terbaru tidak mengirim apa pun dari Switch Panel.
- Kalau dash punya pengaturan **Setting → CAN → Listen only**, pengaturan itu
  harus **OFF**. Saat Listen only ON, dash tidak mengirim apa pun.
- Pakai firmware Mazduino FW dan firmware Racedash Pro terbaru. Kolom
  **Timeout** dan **Default value** di CAN Switch inputs bekerja mulai
  firmware Mazduino FW yang lebih baru dari Nightly 2026-11-29. Di firmware
  yang lebih lama kedua kolom itu diabaikan; lihat
  [Firmware lama](#older-firmware).

## Ringkasan pengaturan {#setup-summary}

Mengisi **CAN Switch inputs** saja belum membuat tombol di dash mengontrol
fitur. Slot itu hanya membuat ECU membaca bit dari dash. Tune bawaan tidak
menyambungkan CAN Switch ke fitur mana pun, jadi ada tiga tempat yang diatur:

1. **Di dash**: ubah jenis Rotation Idle, DFCO, STFT, Launch dan Antilag dari
   **PUSH** (bawaan) menjadi **SWITCH**. Start Engine tetap PUSH.
2. **Di TunerStudio, CAN Switch inputs**: isi CAN ID, byte, bit, Timeout dan
   Default value. Lihat [Langkah umum di TunerStudio](#ecu-common-steps).
3. **Di TunerStudio, dialog tiap fitur**: nyalakan fiturnya, pilih CAN
   Switch-nya, dan set mode pin ke **DEFAULT**.

| Fitur | Menu | Yang diisi |
| :--- | :--- | :--- |
| [Start Engine](#start-engine) | Setup → Outputs | **Start/Stop Button input** = CAN Switch 1, **Starter Control** = output relay starter |
| [Rotational Idle](#rotational-idle) | Idle → Rotational Idle | **Enable** = enabled, **Switch pin** = CAN Switch 2 |
| [DFCO](#dfco) | Fuel → Deceleration fuel cutoff (DFCO) | **Enable Coasting Fuel Cutoff** = enabled, **Enable switch pin** = CAN Switch 3 |
| [STFT](#stft) | Fuel → Short term fuel trim/Closed loop | **Short term fuel trim** = enabled, **Enable switch pin** = CAN Switch 4 |
| [Launch Control](#launch-control) | Advanced → Launch Control | **Launch Control** = enabled, **Activation Mode** = **Launch Button**, **Launch Button** = CAN Switch 5 |
| [Anti-Lag (ALS)](#anti-lag-als) | Advanced → Anti-Lag ALS | **AntiLag** = enabled, **Activation Mode** = **Switch Input**, **Switch Input** = CAN Switch 6 |

Setelah Burn:

- Start Engine butuh ECU dimatikan dan dinyalakan lagi sekali.
- Switch ON hanya *mengizinkan* fitur bekerja. Fitur baru aktif kalau
  syaratnya sendiri terpenuhi: batas CLT, TPS dan RPM untuk Rotational Idle,
  RPM dan TPS untuk Launch, RPM, TPS dan CLT untuk ALS, serta syarat RPM,
  TPS, MAP dan CLT untuk DFCO.

## Cara kerja {#how-it-works}

**Yang dikirim dash:**

- CAN ID selalu standar 11-bit. Panjang data (DLC) = nomor byte + 1, byte yang
  tidak dipakai berisi 0.
- **SWITCH**: dash mengirim frame setiap kali switch diubah, lalu mengirim
  ulang tiap 400 ms. Semua SWITCH dengan CAN ID yang sama digabung dalam satu
  frame. Saat switch OFF, bit-nya 0 di frame gabungan itu. Tidak ada frame OFF
  terpisah. Pengiriman ulang mulai setelah ada SWITCH yang ON (ditekan, atau
  ON dari awal karena **Stay ON after power-off**), lalu terus berjalan selama
  dash menyala.
- **PUSH**: satu frame setiap kali ditekan, hanya berisi bit switch itu. Tidak
  ada frame OFF dan tidak ada pengiriman ulang. Tekanan yang lebih rapat dari
  250 ms diabaikan.
- **Hold to activate**: switch baru bekerja setelah ditahan selama waktu itu
  (OFF, 0,5, 1, 2 atau 3 detik). Mematikan SWITCH yang ON tidak perlu ditahan.
- **Stay ON after power-off** (khusus SWITCH): bawaannya OFF, jadi setiap
  switch mulai OFF setiap kali dash menyala.

**Yang dibaca ECU:**

- Setiap slot **CAN Switch 1–8** membaca satu bit dari satu byte pada satu
  CAN ID. Nilai bit itu menjadi status switch (1 = ON).
- Setiap frame dengan CAN ID itu memperbarui status dan mengulang hitungan
  **Timeout**.
- Kalau tidak ada frame selama **Timeout (sec)**, switch terbaca sesuai
  **Default value** (0 = OFF, 1 = ON). Sejak ECU menyala sampai frame pertama
  datang, switch juga terbaca Default value.
- **Timeout** 0 mematikan fitur ini: ECU menahan status terakhir sampai frame
  berikutnya datang, atau sampai ECU dimatikan.

Akibatnya, dengan **Timeout** 1,0 detik seperti di halaman ini:

- SWITCH tetap terbaca ON karena dash mengirim ulang tiap 400 ms, jauh di
  bawah 1 detik.
- PUSH menjadi pulsa: bit-nya 1 saat frame datang, lalu kembali ke Default
  value paling lama 1 detik kemudian.
- Kalau dash mati atau kabel CAN lepas, setiap switch kembali ke Default
  value dalam 1 detik. Launch dan ALS mati sendiri.

Jangan isi **Timeout** di bawah 1,0 detik. Dash mengirim ulang tiap 400 ms,
jadi timeout yang terlalu pendek membuat switch berkedip OFF saat satu frame
terlambat.

## Rencana CAN ID {#can-id-plan}

Halaman ini memakai susunan bawaan Switch Panel: semua switch di CAN ID
**`0x100` heksadesimal = `256` desimal**, ID standar 11-bit, satu bit per
switch. `0x100` dan `256` adalah angka yang sama, hanya cara tulisnya yang
berbeda.

| Ditulis di | Heksadesimal | Desimal |
| :--- | :---: | :---: |
| Layar dash dan DashTune (format **Heksadesimal**, bawaan) | `0x100` | — |
| Layar dash dan DashTune (format **Desimal**) | — | `256` |
| TunerStudio, kolom **CAN ID** | `0x100` | `256` |

- Format tampilan CAN ID di dash diatur di DashTune: **Settings → Format CAN
  ID**, pilih **Heksadesimal** atau **Desimal**. Pilihan ini dikirim ke dash,
  lalu layar edit dash ikut memakai format itu. Di layar dash, awalan `0x`
  selalu berarti heksadesimal.
- Di TunerStudio, tulis `0x100` atau `256`. Jangan tulis `100` saja: itu
  berarti 100 desimal (`0x64`), bukan `0x100`. Heksadesimal harus selalu
  memakai awalan `0x`; detailnya di
  [CAN Virtual Input](firmware/can-virtual-input.md).

### Range CAN ID yang aman

Kalau butuh CAN ID tambahan, misalnya untuk switch lebih dari 8 atau
perangkat lain, pakai ID di range **`0x100`–`0x17F`** (desimal **256–383**).
Range ini aman dipakai bersama ECU Mazduino FW dan Racedash Pro dengan
pengaturan bawaan. Pastikan ID itu belum dipakai di pengaturan CAN lain di
TunerStudio.

### Susunan switch

| Switch di dash | Jenis | Hold to activate | CAN ID | Byte | Bit | Nilai ON di DashTune | Slot di ECU |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| Start Engine | PUSH | 1 s | `0x100` | 0 | 0 | 1 | CAN Switch 1 |
| Rotation Idle | SWITCH | OFF | `0x100` | 0 | 1 | 2 | CAN Switch 2 |
| DFCO | SWITCH | OFF | `0x100` | 0 | 2 | 4 | CAN Switch 3 |
| STFT | SWITCH | OFF | `0x100` | 0 | 3 | 8 | CAN Switch 4 |
| Launch | SWITCH | 0,5 s | `0x100` | 0 | 4 | 16 | CAN Switch 5 |
| Antilag | SWITCH | 0,5 s | `0x100` | 0 | 5 | 32 | CAN Switch 6 |

!!! warning "Jenis bawaan semuanya PUSH"
    Delapan switch bawaan sudah memakai CAN ID, byte, bit dan Hold to
    activate di atas, tetapi jenisnya bawaan **PUSH**. Ubah Rotation Idle,
    DFCO, STFT, Launch dan Antilag menjadi **SWITCH**. Switch bawaan FAN
    (byte 1 bit 0) dan NOS (byte 1 bit 1) tidak dibahas di halaman ini.

Nilai **Stay ON after power-off** yang disarankan ada di bagian tiap fitur.

### Mengisi switch di layar dash

**Menu → Setting → CAN → Switch Panel**, lalu pilih switch-nya:

| Baris | Isi |
| :--- | :--- |
| **Label** | Nama switch |
| **CAN ID** | `0x100` (atau `256` kalau format CAN ID desimal) |
| **Mode** | **SWITCH** atau **PUSH** sesuai tabel |
| **Byte** | Sesuai tabel |
| **Bit** | Sesuai tabel (0–7) |
| **Value** | 1 |
| **Hold to activate** | Sesuai tabel |
| **Stay ON after power-off** | Lihat bagian tiap fitur (hanya muncul untuk SWITCH) |

### Mengisi switch di DashTune

Di DashTune tidak ada pilihan bit. Switch yang dibuat atau diubah di DashTune
selalu menulis satu byte penuh, dan dash menggabungkan (OR) semua switch yang
memakai byte yang sama. Jadi bit dipilih lewat nilai ON:

| Bit | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Nilai saat ON** | 1 | 2 | 4 | 8 | 16 | 32 | 64 | 128 |

Buka **Switch Panel**, tekan ikon pensil, lalu isi:

- **Jenis**: **Push** atau **Switch (ON/OFF)**
- **Tahan untuk aktif** dan **Tetap ON setelah dash mati**
- **CAN ID**: `0x100`
- **Byte ke- (posisi di pesan)**: Byte 0
- **Nilai saat ON (desimal)**: dari tabel di atas
- **Nilai saat OFF (desimal)**: 0

!!! warning
    Jangan isi nilai ON 1 untuk semua switch di byte yang sama. Semua switch
    itu akan menulis bit 0, sehingga ECU membacanya sebagai satu switch.

## Langkah umum di TunerStudio {#ecu-common-steps}

**CAN-bus → CAN Switch inputs**

1. Isi satu baris per switch:

    | Slot | Fitur | CAN ID | Byte | Bit | Timeout (sec) | Default value |
    | :--- | :--- | :---: | :---: | :---: | :---: | :---: |
    | CAN Switch 1 | Start Engine | `0x100` | 0 | 0 | 1.0 | 0 |
    | CAN Switch 2 | Rotational Idle | `0x100` | 0 | 1 | 1.0 | 0 |
    | CAN Switch 3 | DFCO | `0x100` | 0 | 2 | 1.0 | 1 |
    | CAN Switch 4 | STFT | `0x100` | 0 | 3 | 1.0 | 1 |
    | CAN Switch 5 | Launch | `0x100` | 0 | 4 | 1.0 | 0 |
    | CAN Switch 6 | Antilag | `0x100` | 0 | 5 | 1.0 | 0 |

    CAN ID boleh ditulis heksadesimal dengan awalan `0x` (`0x100`) atau desimal
    (`256`). **Default value** adalah status fitur saat dash mati atau
    dilepas: DFCO dan STFT tetap boleh bekerja (1), fitur lain mati (0).

    ![CAN Switch inputs berisi enam switch Racedash Pro](img/tunerstudio/canbus-switch-inputs.jpg)

2. **Burn**.
3. Di dialog fitur, pilih **CAN Switch N** di field pin switch-nya. CAN Switch
   1–8 muncul di daftar pin input, sama seperti pin fisik.
4. Set mode pin-nya ke **DEFAULT**. Mode INVERTED membalik switch (ON terbaca
   OFF), dan untuk tombol start mode **PULLUP** juga membalik. Tidak ada
   pilihan active-low di slot CAN Switch; pembalikan hanya lewat mode pin
   fitur.
5. **Burn**.

Penjelasan dialog CAN Switch inputs:
[CAN Switch Inputs](tunerstudio-canbus.md#can-switch-inputs).

## Start Engine {#start-engine}

Menyalakan mesin dengan starter yang dikendalikan ECU (push start).

Ringkasnya: dash mengirim bit 0 di CAN ID `0x100` (`256`) saat Start Engine
ditahan 1 detik, ECU membacanya sebagai **CAN Switch 1**, dan CAN Switch 1
dipakai sebagai tombol start.

### Wiring relay starter {#starter-relay-wiring}

ECU tidak menggerakkan dinamo starter langsung. **Starter Control** adalah
output **low-side** ECU yang menghubungkan kaki koil relay ke ground. Relay
itulah yang mengalirkan arus ke solenoid starter.

| Kaki relay | Sambung ke |
| :--- | :--- |
| **85** (koil) | Output low-side ECU yang dipilih di **Starter Control** |
| **86** (koil) | +12 V dari kunci kontak posisi ON |
| **30** (kontak) | +12 V dari aki, lewat sekring |
| **87** (kontak) | Kabel solenoid starter (kabel yang biasanya mendapat +12 V dari kunci kontak posisi START) |

- Pakai output ECU yang **belum dipakai**. Contoh: kalau output **Main relay**
  tidak dipakai, set **Output** di panel **Main relay output** (**Setup →
  Outputs**) ke **NONE**, lalu pilih pin yang sama di **Starter Control**. Satu pin hanya
  boleh dipakai satu fungsi; pin yang dipakai dua fungsi membuat ECU
  menampilkan error saat menyala.
- Pakai relay otomotif 12 V biasa. Jangan sambungkan solenoid starter
  langsung ke output ECU, karena arusnya jauh lebih besar dari kemampuan
  output.
- Kabel START dari kunci kontak boleh tetap terpasang, sehingga mesin masih
  bisa dinyalakan dengan kunci.
- Untuk transmisi manual atau otomatis, tetap pakai pengaman netral/kopling
  bawaan mobil, atau isi **Require Foot On Pedal To Crank**.

Setelah wiring selesai, tekan **Test Starter Relay** di panel Starter Control
dengan mesin dalam posisi netral: relay harus bunyi dan starter berputar
sebentar.

### Di Dash

Switch bawaan **Start Engine** sudah memakai pengaturan ini. Cukup periksa
isinya.

**Di layar dash**: **Menu → Setting → CAN → Switch Panel → Start Engine**.

| Baris | Isi |
| :--- | :--- |
| **Label** | Start Engine |
| **CAN ID** | `0x100` (format desimal: `256`) |
| **Mode** | **PUSH** |
| **Byte** | 0 |
| **Bit** | 0 |
| **Value** | 1 |
| **Hold to activate** | 1 s |

**Di DashTune**: **Switch Panel**, ikon pensil di Start Engine.

| Field | Isi |
| :--- | :--- |
| **Jenis** | **Push** |
| **Tahan untuk aktif** | 1 detik |
| **CAN ID** | `0x100` (format desimal: `256`) |
| **Byte ke- (posisi di pesan)** | Byte 0 |
| **Nilai saat ON (desimal)** | 1 |
| **Nilai saat OFF (desimal)** | 0 |

**Hold to activate** 1 detik mencegah starter jalan karena layar tersentuh
tanpa sengaja.

Jangan pakai jenis SWITCH. ECU hanya bereaksi pada perubahan OFF → ON. Kalau
bit tetap 1, ECU menganggap tombol ditahan terus dan membaca tekanan baru
setiap **Start cranking maximum time**.

### Di TunerStudio

**1. CAN-bus → CAN Switch inputs**, baris **CAN Switch 1**:

| Kolom | Isi |
| :--- | :--- |
| **CAN ID** | `0x100` atau `256` |
| **Byte** | 0 |
| **Bit** | 0 |
| **Timeout (sec)** | 1.0 |
| **Default value** | 0 |

Burn.

**2. Setup → Outputs**, panel **Starter Control**:

![Starter Control dengan Start/Stop Button input CAN Switch 1](img/tunerstudio/setup-starter-can-switch.jpg)

| Field | Isi |
| :--- | :--- |
| **Start/Stop Button input** | CAN Switch 1 |
| **Start/Stop Button input mode** | DEFAULT |
| **Start Button** | Normal |
| **Starter Control** | Output low-side yang menggerakkan relay starter (lihat [Wiring relay starter](#starter-relay-wiring); nama pin berbeda per board) |
| **Start cranking maximum time** | Batas lama cranking (bawaan 3 detik) |
| **Require Foot On Pedal To Crank** | Opsional: **Brake**, **Clutch Up** atau **Clutch Down** sebagai pengaman tambahan |

Burn, lalu matikan dan nyalakan ECU (field tombol start butuh restart).
Penjelasan field lain:
[Starter Control dan Starter Disable](tunerstudio-setup.md#starter-control-dan-starter-disable).

Cara kerja tombol start di ECU:

- Mesin mati: tekan sekali, starter jalan sampai mesin hidup atau sampai
  **Start cranking maximum time** habis.
- Mesin hidup: tekan sekali, mesin **dimatikan**.

!!! warning "Timeout CAN Switch 1 wajib diisi"
    Frame PUSH hanya membawa bit 1, tanpa frame OFF. **Timeout** 1,0 detik
    dengan **Default value** 0 mengembalikan bit start ke 0, sehingga satu
    tekanan terbaca satu kali. Timeout harus lebih pendek dari **Start
    cranking maximum time**.

    Dengan **Timeout** 0 (atau firmware lama), bit start bisa tertahan 1.
    Setiap **Start cranking maximum time** ECU lalu membaca tekanan baru:
    mesin yang hidup dimatikan, lalu mesin yang mati di-crank lagi.

### Cek

1. Kunci kontak ON, mesin mati. Tahan Start Engine 1 detik: starter harus
   jalan.
2. Rekam data log di TunerStudio. Channel `startStopStateToggleCounter` naik 1
   setiap Start ditekan, dan `startStopPhysicalState` kembali 0 dalam
   setengah detik.
3. Biarkan beberapa detik tanpa menekan apa pun. Kalau
   `startStopStateToggleCounter` naik sendiri setiap beberapa detik, bit start
   tertahan 1. Cek **Timeout** CAN Switch 1 dan versi firmware sebelum memakai
   Start Engine.

Kadang tekanan tidak terbaca kalau frame ulang dash datang sangat cepat
setelah frame PUSH. Tekan lagi.

## Rotational Idle {#rotational-idle}

### Di Dash

- Jenis **SWITCH**, CAN ID `0x100`, byte 0, bit 1 (DashTune: nilai ON 2).
- **Hold to activate**: OFF.
- **Stay ON after power-off**: OFF (bawaan), kecuali rotational idle memang
  ingin selalu aktif.

### Di TunerStudio

**Idle → Rotational Idle**:

| Field | Isi |
| :--- | :--- |
| **Enable** | enabled |
| **Switch pin** | CAN Switch 2 |
| **Switch pin mode** | DEFAULT |

Rotational idle aktif saat switch ON, atau saat salah satu auto enable aktif,
dan selama batas CLT, TPS/PPS dan RPM terpenuhi. Pengaturan lengkap:
[Rotational Idle](firmware/rotational-idle.md#pemicu).

### Cek

Mesin idle, switch ON. Di panel live data sebelah kanan dialog Rotational
Idle, `rotationalIdleEngaged` harus **Yes**. Kalau tetap **No**, lihat
indikator batas di panel yang sama (`rotIdleEngineTooSlow`,
`rotIdleTpsTooHigh`, dan lainnya).

## DFCO {#dfco}

### Di Dash

- Jenis **SWITCH**, CAN ID `0x100`, byte 0, bit 2 (DashTune: nilai ON 4).
- **Hold to activate**: OFF.
- **Stay ON after power-off**: **ON** disarankan. Saat switch OFF, DFCO tidak
  pernah aktif, jadi kondisi normal (DFCO boleh aktif) sebaiknya kembali
  setiap dash menyala. Switch yang ON sejak dash menyala juga membuat dash
  langsung mengirim frame ulang, sehingga tampilan dash dan ECU sama.

### Di TunerStudio

**Fuel → Deceleration fuel cutoff (DFCO)**:

| Field | Isi |
| :--- | :--- |
| **Enable Coasting Fuel Cutoff** | enabled |
| **Enable switch pin** | CAN Switch 3 |
| **Enable switch pin mode** | DEFAULT |

Switch ON: DFCO aktif mengikuti syarat RPM, TPS, MAP, CLT dan kecepatan.
Switch OFF: DFCO tidak pernah aktif. Lihat
[Enable Switch (Opsional)](tunerstudio-fuel-system.md#enable-switch-opsional).

### Cek

Tambahkan indikator `dfcoActive` (**Decel fuel cut**). Switch ON, lakukan
engine brake: indikator menyala. Switch OFF, ulangi: indikator tetap mati.

## STFT {#stft}

### Di Dash

- Jenis **SWITCH**, CAN ID `0x100`, byte 0, bit 3 (DashTune: nilai ON 8).
- **Hold to activate**: OFF.
- **Stay ON after power-off**: **ON** disarankan. Saat switch OFF, STFT
  berhenti dan LTFT tidak belajar.

### Di TunerStudio

**Fuel → Short term fuel trim/Closed loop**, panel **Short term fuel trim**:

| Field | Isi |
| :--- | :--- |
| **Short term fuel trim** | enabled |
| **Enable switch pin** | CAN Switch 4 |
| **Enable switch pin mode** | DEFAULT |

Lihat
[Enable Switch STFT (Opsional)](tunerstudio-fuel-system.md#enable-switch-stft-opsional).

### Cek

Mesin hidup dan sudah panas. Switch OFF: panel status closed loop
menampilkan **Not active: Settings**. Switch ON: alasan itu hilang (STFT bisa
saja tetap tidak aktif karena alasan lain, misalnya CLT atau RPM).

## Launch Control {#launch-control}

### Di Dash

- Jenis **SWITCH**, CAN ID `0x100`, byte 0, bit 4 (DashTune: nilai ON 16).
- **Hold to activate**: 0,5 s.
- **Stay ON after power-off**: OFF.

Jangan pakai PUSH. Launch membutuhkan switch yang tetap ON selama menunggu
start, dan PUSH tidak pernah mengirim OFF.

### Di TunerStudio

**Advanced → Launch Control**:

| Field | Isi |
| :--- | :--- |
| **Launch Control** | enabled |
| **Activation Mode** | **Launch Button** |
| **Launch Button** | CAN Switch 5 |
| **Launch Button mode** | DEFAULT |

Field **Launch Button** hanya bisa diisi kalau Activation Mode = Launch
Button. Pengaturan RPM, TPS dan cut:
[Launch Control](tunerstudio-advanced.md#launch-control).

### Cek

Di panel **launch_control_state** sebelah kanan dialog Launch Control,
`launchActivatePinState` harus **Yes** saat switch ON dan **No** saat OFF.

!!! tip
    Kalau dash mati saat switch Launch ON, launch mati sendiri setelah
    **Timeout** (1 detik). Isi juga **Speed Threshold** kalau ada sensor
    kecepatan, supaya launch tidak bekerja saat mobil sudah jalan.

## Anti-Lag (ALS) {#anti-lag-als}

### Di Dash

- Jenis **SWITCH**, CAN ID `0x100`, byte 0, bit 5 (DashTune: nilai ON 32).
- **Hold to activate**: 0,5 s.
- **Stay ON after power-off**: OFF.

Jangan pakai PUSH, alasannya sama dengan Launch.

### Di TunerStudio

**Advanced → Anti-Lag ALS** (judul dialog: AntiLag/Rotational Idle Settings):

| Field | Isi |
| :--- | :--- |
| **AntiLag** | enabled |
| **Activation Mode** | **Switch Input** |
| **Switch Input** | CAN Switch 6 |
| **ALS Button mode** | DEFAULT |

Field **Switch Input** hanya muncul kalau Activation Mode = Switch Input.
Syarat RPM, TPS dan CLT: [Anti-Lag ALS](tunerstudio-advanced.md#anti-lag-als).

### Cek

Buka **View → antilag_system_state**. `ALSActivatePinState` harus **Yes** saat
switch ON dan **No** saat OFF.

!!! warning
    ALS tetap aktif selama switch ON dan syaratnya terpenuhi. Jangan andalkan
    **ALS timeout** untuk mematikannya; matikan switch setelah dipakai. Kalau
    dash mati saat switch ON, ALS mati sendiri setelah **Timeout** CAN Switch
    (1 detik).

## Troubleshooting {#troubleshooting}

**Switch ditekan, ECU tidak bereaksi**

1. Dash: **Listen only** OFF, protokol bukan OBD-II, dan data ECU tampil di
   dash (bus tersambung).
2. CAN ID sama di dash dan ECU. `0x100` = 256 desimal; `100` di TunerStudio
   berarti 100 desimal.
3. Byte dan bit sama. Di DashTune, nilai ON harus nilai bit (1, 2, 4, 8, ...).
4. Mode pin fitur **DEFAULT**. Mode INVERTED (dan PULLUP untuk tombol start)
   membalik status.
5. Untuk Launch dan ALS: Activation Mode sudah **Launch Button** /
   **Switch Input**.
6. Sudah Burn. Tombol start butuh ECU dimatikan dan dinyalakan lagi.

**Fitur tetap ON setelah switch OFF atau setelah dash mati**

- **Timeout** di CAN Switch inputs masih 0: isi 1.0 dan Burn.
- Firmware lama yang belum memakai Timeout: perbarui firmware, atau lihat
  [Firmware lama](#older-firmware).

**Launch atau ALS lepas sendiri sesaat, atau fitur OFF sebentar**

**Timeout** terlalu pendek. Isi minimal 1.0 detik.

**Fitur bekerja padahal switch di dash OFF**

Dash belum mengirim apa pun (belum ada SWITCH yang pernah ON sejak dash
menyala), sehingga ECU memakai **Default value**. Untuk DFCO dan STFT
(Default 1) ini disengaja. Nyalakan **Stay ON after power-off** pada switch
DFCO supaya dash langsung mengirim sejak menyala.

**DFCO atau STFT mati setiap kali mobil dinyalakan**

Switch-nya mulai OFF setiap dash menyala. Nyalakan **Stay ON after
power-off**. Kalau dash dilepas dari mobil, **Default value** 1 membuat DFCO
dan STFT tetap bekerja.

**Beberapa fitur ikut menyala bersamaan**

Beberapa switch di DashTune memakai nilai ON yang sama. Beri setiap switch
nilai bit sendiri.

**Mesin mati sendiri atau starter jalan lagi beberapa detik setelah Start**

Bit start tertahan 1. Lihat peringatan di [Start Engine](#start-engine).

**Switch lain OFF sesaat saat Start ditekan**

Frame PUSH Start hanya membawa bit-nya sendiri, jadi bit lain di byte 0
terbaca 0 sampai frame ulang SWITCH berikutnya (paling lama 400 ms). Efek
ini singkat dan hanya terjadi saat Start ditekan.

## Firmware lama {#older-firmware}

Di firmware Mazduino FW sampai Nightly 2026-11-29, kolom **Timeout** dan
**Default value** diabaikan. ECU menahan status terakhir setiap switch sampai
frame berikutnya datang atau ECU dimatikan:

- Kalau dash mati saat Launch atau ALS ON, fitur itu tetap ON sampai ECU
  dimatikan.
- Bit Start Engine kembali 0 hanya kalau ada frame lain di CAN ID yang sama
  dengan bit itu 0, yaitu frame gabungan SWITCH yang dikirim ulang tiap
  400 ms. Supaya aman, nyalakan **Stay ON after power-off** pada switch DFCO
  atau STFT, lalu lakukan tes di [Start Engine](#start-engine) bagian Cek.
- Tanpa frame dari dash, semua switch terbaca OFF, termasuk DFCO dan STFT.

Perbarui firmware supaya Timeout dan Default value bekerja.
