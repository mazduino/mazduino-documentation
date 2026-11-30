# Switch Panel Racedash Pro untuk Fitur ECU

Dengan Switch Panel di layar sentuh Racedash Pro, fitur ECU Mazduino bisa
dinyalakan dan dimatikan dari dash: **Start Engine**, **Rotational Idle**,
**DFCO**, **STFT**, **Launch Control** dan **Anti-Lag (ALS)**.

Pengaturannya ada di tiga tempat:

1. [Switch di dash](#step-dash): jenis switch dan alamat CAN-nya.
2. [CAN Switch inputs di TunerStudio](#step-can-switch): supaya ECU membaca
   switch dari dash.
3. [Dialog tiap fitur di TunerStudio](#step-features): supaya fitur memakai
   switch itu.

Ketiganya harus diisi. Kalau satu terlewat, tombol di dash tidak berpengaruh
apa-apa.

![Switch Panel di Racedash Pro M7](img/dash/racedash-pro-m7-can-buttons.jpeg)

## Isi

- [Sebelum mulai](#before-you-start)
- [Langkah 1: Switch di dash](#step-dash)
- [Langkah 2: CAN Switch inputs](#step-can-switch)
- [Langkah 3: Pilih switch di tiap fitur](#step-features)
- [Start Engine dan relay starter](#start-engine)
- [Fitur lain yang bisa memakai switch](#more-features)
- [Cek hasilnya](#check)
- [Kalau tidak bekerja](#troubleshooting)
- [Butuh CAN ID lain?](#can-id-range)

## Sebelum mulai {#before-you-start}

- Dash dan ECU tersambung di bus CAN yang sama, dan data ECU sudah tampil di
  dash. Di ECU, **Enable rusEFI CAN broadcast** harus menyala (pada tune baru
  masih mati) dan **CAN read enabled** menyala. Lihat
  [Menyalakan broadcast di Mazduino FW](setting-ecu-racedash.md#rusefi).
- Protokol dash **bukan OBD-II**, dan **Setting → CAN → Listen only** di dash
  **OFF**. Dalam dua kondisi itu dash tidak mengirim apa pun dari Switch Panel.
- Firmware Mazduino FW versi terbaru (lebih baru dari Nightly 2026-11-29) dan
  firmware Racedash Pro terbaru.

## Langkah 1: Switch di dash {#step-dash}

Dash sudah punya switch bawaan dengan nama di bawah ini. CAN ID, byte dan
bit-nya sudah benar. Yang perlu dicek hanya **Mode**: fitur yang harus tetap
ON memakai **SWITCH**.

- Dash dengan firmware **2026-11-30 atau lebih baru** yang belum pernah
  menyimpan setting Switch Panel (dash baru atau setelah reset): Rotation
  Idle, DFCO, STFT, Launch, Antilag dan FAN sudah **SWITCH**.
- Dash yang lebih lama, atau yang setting Switch Panel-nya pernah disimpan:
  semua switch masih **PUSH**. Ubah Mode-nya sesuai tabel.

![Halaman Switch Panel dengan 8 switch bawaan](img/dash/switch-panel-list.png)

| Switch | Mode | CAN ID | Byte | Bit | Hold to activate | Stay ON after power-off |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| Start Engine | PUSH | `0x100` | 0 | 0 | 1 s | — |
| Rotation Idle | **SWITCH** | `0x100` | 0 | 1 | OFF | OFF |
| DFCO | **SWITCH** | `0x100` | 0 | 2 | OFF | **ON** |
| STFT | **SWITCH** | `0x100` | 0 | 3 | OFF | **ON** |
| Launch | **SWITCH** | `0x100` | 0 | 4 | 0,5 s | OFF |
| Antilag | **SWITCH** | `0x100` | 0 | 5 | 0,5 s | OFF |

- **PUSH**: sekali tekan, satu perintah. Dipakai untuk Start Engine.
- **SWITCH**: tekan sekali ON, tekan lagi OFF.
- **Hold to activate**: switch harus ditahan selama waktu itu, supaya tidak
  aktif karena tersentuh tanpa sengaja.
- **Stay ON after power-off**: switch tetap ON saat dash dinyalakan lagi.
  DFCO dan STFT dibuat ON supaya keduanya selalu aktif seperti biasa.

### Mengisi dari layar dash

**Menu → Setting → CAN → Switch Panel**, pilih switch-nya, lalu isi sesuai
tabel. **Value** diisi 1. Tekan **SAVE**.

![Setting → CAN](img/dash/switch-panel-can-setting.png)

![Daftar switch di Setting → CAN → Switch Panel](img/dash/switch-panel-buttons.png)

![Mengisi switch Start Engine](img/dash/switch-panel-edit.png)

**Value**, **Hold to activate** dan **Stay ON after power-off** ada
di bawah, geser layar ke bawah untuk melihatnya. **Label** bisa diganti
dengan nama lain.

### Mengisi dari DashTune

Buka **Switch Panel**, tekan ikon pensil di switch-nya. DashTune tidak punya
kolom bit; bit dipilih lewat **Nilai saat ON**:

| Switch | Jenis | Byte ke- | Nilai saat ON | Nilai saat OFF |
| :--- | :--- | :---: | :---: | :---: |
| Start Engine | Push | Byte 0 | 1 | 0 |
| Rotation Idle | Switch (ON/OFF) | Byte 0 | 2 | 0 |
| DFCO | Switch (ON/OFF) | Byte 0 | 4 | 0 |
| STFT | Switch (ON/OFF) | Byte 0 | 8 | 0 |
| Launch | Switch (ON/OFF) | Byte 0 | 16 | 0 |
| Antilag | Switch (ON/OFF) | Byte 0 | 32 | 0 |

**CAN ID** `0x100` sama dengan `256`. Kalau di DashTune **Settings → Format
CAN ID** dipilih **Desimal**, dash menampilkan dan meminta `256`.

## Langkah 2: CAN Switch inputs {#step-can-switch}

**TunerStudio → CAN-bus → CAN Switch inputs**. Isi satu baris per switch,
lalu **Burn**:

![CAN Switch inputs berisi enam switch Racedash Pro](img/tunerstudio/canbus-switch-inputs.jpg)

| Baris | Untuk | CAN ID | Byte | Bit | Timeout (sec) | Default value |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| CAN Switch 1 | Start Engine | `0x100` | 0 | 0 | 1.0 | 0 |
| CAN Switch 2 | Rotational Idle | `0x100` | 0 | 1 | 1.0 | 0 |
| CAN Switch 3 | DFCO | `0x100` | 0 | 2 | 1.0 | 1 |
| CAN Switch 4 | STFT | `0x100` | 0 | 3 | 1.0 | 1 |
| CAN Switch 5 | Launch | `0x100` | 0 | 4 | 1.0 | 0 |
| CAN Switch 6 | Antilag | `0x100` | 0 | 5 | 1.0 | 0 |

- **CAN ID**: tulis `0x100` atau `256`. Jangan tulis `100` saja, karena itu
  dibaca sebagai angka lain.
- **Byte** dan **Bit**: harus sama dengan di dash.
- **Timeout (sec)**: kalau dash mati atau kabel CAN lepas, setelah waktu ini
  switch kembali ke Default value. Isi 1.0.
- **Default value**: status switch saat dash tidak terbaca. DFCO dan STFT 1
  (tetap aktif), yang lain 0 (mati).

## Langkah 3: Pilih switch di tiap fitur {#step-features}

Di dialog tiap fitur, nyalakan fiturnya dan pilih CAN Switch-nya. Untuk
semua field **mode** (pin mode / button mode) pilih **DEFAULT**. Lalu
**Burn**.

| Fitur | Menu di TunerStudio | Yang diisi |
| :--- | :--- | :--- |
| Start Engine | Setup → Outputs | **Start/Stop Button input** = CAN Switch 1, **Starter Control** = output relay starter (lihat [di bawah](#start-engine)) |
| Rotational Idle | Idle → Rotational Idle | **Enable** = enabled, **Switch pin** = CAN Switch 2 |
| DFCO | Fuel → Deceleration fuel cutoff (DFCO) | **Enable Coasting Fuel Cutoff** = enabled, **Enable switch pin** = CAN Switch 3 |
| STFT | Fuel → Short term fuel trim/Closed loop | **Short term fuel trim** = enabled, **Enable switch pin** = CAN Switch 4 |
| Launch Control | Advanced → Launch Control | **Launch Control** = enabled, **Activation Mode** = Launch Button, **Launch Button** = CAN Switch 5 |
| Anti-Lag (ALS) | Advanced → Anti-Lag ALS | **AntiLag** = enabled, **Activation Mode** = Switch Input, **Switch Input** = CAN Switch 6 |

Setelah Burn, matikan dan nyalakan ECU sekali (dibutuhkan tombol Start
Engine).

Switch ON hanya mengizinkan fitur bekerja. Fiturnya tetap mengikuti
pengaturannya sendiri, misalnya batas RPM dan TPS untuk Launch, atau suhu
mesin untuk Rotational Idle. Pengaturan itu ada di
[Launch Control](tunerstudio-advanced.md#launch-control),
[Anti-Lag ALS](tunerstudio-advanced.md#anti-lag-als),
[Rotational Idle](firmware/rotational-idle.md#pemicu),
[DFCO](tunerstudio-fuel-system.md#enable-switch-opsional) dan
[STFT](tunerstudio-fuel-system.md#enable-switch-stft-opsional).

## Start Engine dan relay starter {#start-engine}

ECU tidak menggerakkan dinamo starter langsung, tetapi lewat relay. Pakai
satu **output low-side** ECU yang belum dipakai untuk menyalakan relay itu.

| Kaki relay | Sambung ke |
| :--- | :--- |
| **85** | Output low-side ECU yang dipilih di **Starter Control** |
| **86** | +12 V dari kunci kontak posisi ON |
| **30** | +12 V dari aki, lewat sekring |
| **87** | Kabel solenoid starter (kabel yang biasanya mendapat +12 V dari kunci kontak posisi START) |

- Pakai output yang belum dipakai. Contoh: kalau output **Main relay** tidak
  dipakai, set **Output** di panel **Main relay output** ke **NONE**, lalu
  pilih pin yang sama di **Starter Control**. Satu pin hanya untuk satu
  fungsi.
- Pakai relay otomotif 12 V biasa. Jangan sambungkan solenoid starter
  langsung ke output ECU.
- Kabel START dari kunci kontak boleh tetap terpasang, jadi mesin masih bisa
  dinyalakan dengan kunci.

**Setup → Outputs**, panel **Starter Control**:

![Starter Control dengan Start/Stop Button input CAN Switch 1](img/tunerstudio/setup-starter-can-switch.jpg)

| Field | Isi |
| :--- | :--- |
| **Start/Stop Button input** | CAN Switch 1 |
| **Start/Stop Button input mode** | DEFAULT |
| **Start Button** | Normal |
| **Starter Control** | Output low-side untuk relay starter (nama pin berbeda per board) |
| **Start cranking maximum time** | Batas lama starter berputar (bawaan 3 detik) |
| **Require Foot On Pedal To Crank** | Opsional: starter hanya jalan kalau rem atau kopling diinjak |

Tekan **Test Starter Relay** dengan transmisi netral: relay harus bunyi dan
starter berputar sebentar.

Cara pakai: mesin mati, tahan **Start Engine** 1 detik, starter jalan sampai
mesin hidup. Mesin hidup, tahan lagi 1 detik, mesin mati.

Mulai firmware Racedash Pro 2026-11-30, tulisan di tombol Start Engine
mengikuti kondisi mesin (protokol rusEFI saja):

| Tulisan | Kondisi | Kalau ditekan |
| :--- | :--- | :--- |
| **START** | Mesin mati | Starter berputar |
| **CRANK** | Starter berputar, mesin belum hidup | Tidak terjadi apa-apa |
| **STOP** | Mesin hidup | Mesin mati |

Kalau dash tidak menerima data ECU, tombol menampilkan namanya sendiri
(Start Engine).

## Fitur lain yang bisa memakai switch {#more-features}

Selain enam switch di atas, fitur di bawah ini juga bisa dinyalakan dari
Switch Panel. Caranya sama: buat switch di dash, isi satu baris di **CAN
Switch inputs**, lalu pilih **CAN Switch N** di field fitur itu dengan mode
**DEFAULT**.

| Fitur | Menu di TunerStudio | Field | Mode di dash |
| :--- | :--- | :--- | :---: |
| Pindah ke map kedua | Fuel → Second VE Table dan Ignition → Second Ignition Table | **Second VE table input pin** dan **Second Ignition table input pin** | SWITCH |
| Kipas manual (Fan 1, Fan 2) | Setup → Cooling Fans | **Manual switch** di kolom Fan 1 dan/atau Fan 2 | SWITCH |
| Nitrous | Advanced → Nitrous Control | **Arming Method** = Digital Switch Input, **Nitrous Control Button** | SWITCH |
| A/C | Setup → Air Conditioning | **A/C switch** | SWITCH |
| Rekam log ke SD card | Controller → SD Card Logger | **Toggle button pin** | PUSH |
| Pindah gigi (transmisi dikontrol ECU) | Advanced → Transmission Settings | **Upshift Pin** dan **Downshift Pin** | PUSH |
| Kirim perintah CAN ke modul lain | CAN-bus → Triggered CAN Outputs | Pin pemicu | SWITCH |
| Script Lua sendiri | Advanced → Lua | **Lua Digital Inputs** (Digital #1–#8) | sesuai script |

- **Pindah ke map kedua**: satu switch boleh dipakai untuk VE dan Ignition
  sekaligus. Penjelasan lengkap di
  [Map Switching dan Second Table](tunerstudio-examples.md#second-ve-table-dan-second-ignition-table).
- **Kipas manual**: dash sudah punya switch bawaan **FAN** (`0x100`, Byte 1,
  Bit 0). Ubah mode-nya ke SWITCH. Switch ON = kipas menyala walaupun mesin
  dingin; switch OFF = kipas kembali otomatis dari suhu. Untuk Fan 2 terpisah,
  buat switch baru, misalnya Byte 1 Bit 3. Saat cranking kipas tetap mati.
  Butuh firmware Mazduino FW yang lebih baru dari Nightly 2026-11-30. Lihat
  [Kipas manual](tunerstudio-setup.md#kipas-manual).
- **Nitrous**: dash sudah punya switch bawaan **NOS** (`0x100`, Byte 1,
  Bit 1). Ubah mode-nya ke SWITCH. Nitrous tetap hanya aktif kalau syarat
  RPM, TPS, suhu dan lainnya di dialog Nitrous Control terpenuhi.
- **A/C**: kompresor A/C menyala dan idle naik. Kalau **Enable with AC** di
  Setup → Cooling Fans aktif, kipas ikut menyala.
- **Rekam log ke SD card**: tekan sekali mulai merekam, tekan lagi berhenti.
  Field ini baru muncul kalau SD card logging aktif.
- **Kirim perintah CAN**: tombol di dash membuat ECU mengirim frame ke modul
  lain, misalnya CAN IO Extender untuk menyalakan relay. Lihat
  [Triggered CAN Output](firmware/can-output.md#triggered-can-output).

Alamat yang masih kosong di `0x100`: Byte 1 Bit 2 sampai Bit 7 (di DashTune,
**Nilai saat ON** 4, 8, 16, 32, 64, 128). Byte 1 Bit 0 dan Bit 1 dipakai
switch bawaan FAN dan NOS.

!!! tip "Switch bawaan boleh diganti"
    Switch bawaan di dash yang tidak dipakai boleh diubah untuk fitur lain.
    Misalnya mobil tanpa nitrous: ganti nama switch **NOS** menjadi **MAP 2**,
    ubah mode-nya ke SWITCH, lalu pakai alamatnya (`0x100`, Byte 1, Bit 1)
    untuk pindah ke map kedua. Yang penting CAN ID, Byte dan Bit di dash sama
    dengan baris CAN Switch di TunerStudio.

!!! note "Hanya 8 CAN Switch"
    ECU punya 8 baris CAN Switch, dan enam switch di atas sudah memakai enam.
    Untuk fitur tambahan, pakai CAN Switch 7 dan 8, atau ganti baris yang
    fiturnya tidak dipakai (misalnya mobil tanpa Antilag: baris CAN Switch 6
    dan switch Antilag di dash dipakai untuk fitur lain). Satu baris boleh dipakai beberapa fitur kalau
    semuanya memang harus menyala bersamaan.

!!! note "Fuel pump dan output lain"
    Firmware belum punya pilihan switch untuk menyalakan fuel pump atau output
    lain secara manual. Untuk sekarang, pakai script Lua atau CAN IO Extender
    lewat Triggered CAN Output.

## Cek hasilnya {#check}

Buka dialog fiturnya di TunerStudio saat terhubung ke ECU. Panel di sebelah
kanan dialog menampilkan status switch:

| Fitur | Yang dilihat | Switch ON | Switch OFF |
| :--- | :--- | :---: | :---: |
| Start Engine | Starter | berputar | — |
| Rotational Idle | `rotationalIdleEngaged` (saat idle) | Yes | No |
| DFCO | Indikator **Decel fuel cut** saat engine brake | menyala | tidak menyala |
| STFT | Status closed loop | bukan **Not active: Settings** | **Not active: Settings** |
| Launch Control | `launchActivatePinState` | Yes | No |
| Anti-Lag (ALS) | `ALSActivatePinState` (View → antilag_system_state) | Yes | No |

## Kalau tidak bekerja {#troubleshooting}

1. **Data ECU tidak tampil di dash**: sambungan CAN belum benar, atau
   broadcast rusEFI di ECU belum dinyalakan. Selesaikan dulu
   [Konfigurasi ECU untuk Racedash](setting-ecu-racedash.md#rusefi).
2. **Muncul pesan "This ECU takes no buttons"** dan tombol redup: protokol
   dash Speeduino atau OBD-II, atau **Listen only** menyala. Pilih protokol
   rusEFI dan matikan Listen only.
3. **CAN ID**: di TunerStudio harus `0x100` atau `256`, bukan `100`.
4. **Byte dan bit** di dash dan di CAN Switch inputs harus sama. Di
   DashTune, cek **Nilai saat ON** (1, 2, 4, 8, 16, 32).
5. **Mode** di dialog fitur harus **DEFAULT**.
6. **Launch dan ALS**: **Activation Mode** harus Launch Button / Switch
   Input.
7. **Fitur mati sendiri sesaat**: Timeout terlalu kecil, isi 1.0.
8. **Fitur tidak mati saat switch OFF**: switch di dash masih **PUSH**, ubah
   ke **SWITCH**. Atau Timeout masih 0, isi 1.0.
9. **Beberapa fitur ikut menyala bersamaan**: beberapa switch memakai bit
   (atau Nilai saat ON) yang sama.
10. Sudah **Burn**, dan ECU sudah dimatikan-nyalakan sekali.

## Butuh CAN ID lain? {#can-id-range}

Kalau butuh CAN ID tambahan, misalnya untuk switch lebih dari 8, pakai ID di
range **`0x100`–`0x17F`** (desimal **256–383**). Range ini aman dipakai
bersama ECU Mazduino dan Racedash Pro. Isi CAN ID yang sama di dash dan di
CAN Switch inputs.
