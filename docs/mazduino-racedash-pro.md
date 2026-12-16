# Mazduino Racedash Pro

## Gambaran Umum

![Mazduino Racedash Pro M4](img/dash/racedash-pro-m4.jpeg)

*Racedash Pro M4 (4.3") — delapan LED shift light di atas layar, dengan
tema Apex dan sebuah switch "Start Engine" dari Switch Panel*

Mazduino Racedash Pro adalah lini dash display digital dengan layar **4.3" sampai 7"** dan layar sentuh. Semua pengaturan bisa dilakukan **langsung di layar**, tanpa HP atau laptop. Aplikasi Android **DashTune** tersambung lewat Bluetooth untuk memasang tema, update firmware, dan pengaturan yang tidak ada di menu layar.

Untuk dash yang lebih ringkas (3.5" dan 4"), lihat
[Racedash Basic](mazduino-racedash.md). Perbedaan kedua lini dirangkum di
[Racedash Basic vs Racedash Pro](racedash-basic-vs-pro.md).

| Model | Ukuran Layar | Catatan |
| :---- | :---- | :---- |
| M4 | 4.3 inch | LED shift light di atas layar |
| M5 | 5 inch | LED shift light di atas layar |
| M7 | 7 inch | LED shift light di atas layar |
| M7 Pro | 7 inch | Layar paling tajam, speaker, slot microSD, input saklar, strip shift light eksternal |

**M4 / M5 revisi baru** menambahkan buzzer untuk alarm, colokan 8 pin untuk
input saklar, dan sensor kemiringan (roll dan pitch) sebagai opsi.

## Fitur Utama

- **Layar sentuh dengan menu di layar** — menu bergaya ubin (tile). Pilih ubin
  mana yang tampil di **Setting > Menu**
- **Tampilan** — tema bawaan Apex dan tema dari **Theme Store** yang dipasang
  lewat DashTune. Tiap tema dibuat untuk model tertentu
- **Semua ECU sudah ada di dash** — rusEFI, Haltech, MaxxECU, ECUMASTER, Link,
  Megasquirt, aRacer, Speeduino, OBD-II, dan M-Link. Ganti ECU cukup dari
  menu, tanpa ganti firmware. Lihat [ECU yang didukung](#ecu-yang-didukung)
- **Switch Panel** — tombol di layar yang mengirim perintah CAN ke ECU,
  misalnya fan atau launch control. Bisa diatur ikon, ukuran, posisi, "tahan
  untuk aktif", dan tetap ON setelah dash mati. Ada tombol **START** untuk
  Standalone ECU (START, CRANK, STOP mengikuti kondisi mesin)
- **Shift light** — bar RPM, sumber dan warna tiap LED, **Shift RPM per gigi**,
  kedip saat menyentuh limiter, lampu sein di ujung bar, dan tes sweep
- **Alarm** — peringatan di layar, dengan bunyi pada model yang punya buzzer
- **Data log** — rekam data ke memori dash, lihat daftar log, dan hapus semua log
- **Navigasi dan musik dari HP** — petunjuk arah dan lagu yang sedang diputar
  diteruskan dari HP lewat DashTune
- **Input saklar** — pada M7 Pro dan M4 / M5 revisi baru. Tiap input bisa
  diatur pull, invert, lampu indikator, dan level-nya
- **Sensor kemiringan** (opsional, M4 / M5 revisi baru) — roll dan pitch, untuk
  tema yang menampilkannya
- **Lainnya** — preset warna, layar redup saat lampu besar menyala, mode
  **Listen only** (dash tidak mengirim apa pun ke CAN bus), touch beep,
  kecerahan layar, dan reset pabrik
- **Modul GPS** — opsional, dipilih saat order. Lihat
  [Pengaturan lain yang hanya ada di DashTune](#pengaturan-lain-yang-hanya-ada-di-dashtune)
- Kendaraan tanpa CAN bus bisa memakai protokol **M-Link** bersama [CAN IO Extender](can-io-extender.md#kendaraan-tanpa-can-bus-protokol-m-link), yang membaca sensor, saklar, dan RPM lalu mengirimnya ke dash

## Konektor DTM4 / 4 Pin

Racedash Pro menggunakan konektor **DTM4 (Deutsch DTM 4 Pin)** yang sama dengan varian [Racedash 4"](mazduino-racedash.md#racedash-4-cabus-konektor-dtm4), baik dari sisi bentuk fisik konektor maupun fungsi pin.

![Sisi konektor Racedash](img/dash/racedash-dtm4-connector-side.png)

*Dash connector side*

![Sisi konektor kabel](img/dash/racedash-dtm4-cable-connector.png)

*Cable connector side*

| No. Pin | Deskripsi |
| :---- | :---- |
| 1 | 12V Power Supply |
| 2 | Ground |
| 3 | CAN High / TX |
| 4 | CAN Low / RX |

**Catatan:**

- Pin 3 dan 4 berfungsi sebagai **CAN High/CAN Low** untuk ECU **rusEFI**, **Haltech**, dan **MaxxECU** (mode CAN Bus).
- Khusus untuk ECU **Speeduino**, pin 3 dan 4 berfungsi sebagai **TX/RX Serial**, karena Speeduino tidak memiliki CAN Bus native.

## Racedash Pro M4 / M5 / M7

Bagian ini membahas M4 (4.3"), M5 (5"), dan M7 (7"). Konektor dan
pemasangan kabelnya sama persis dengan yang dijelaskan di
[Konektor DTM4 / 4 Pin](#konektor-dtm4-4-pin) di atas.

![Mazduino Racedash Pro M7](img/dash/racedash-pro-m7.jpeg)

*Racedash Pro M7 (7") — tampak depan saat menyala, tampak depan, sisi belakang
beserta dudukannya, dan tampak samping*

![Sisi belakang Racedash Pro M7](img/dash/racedash-pro-m7-belakang.jpeg)

*Sisi belakang dengan konektor terpasang*

### ECU yang didukung

| ECU | Cara sambung | Catatan |
| :---- | :---- | :---- |
| rusEFI / Mazduino | CAN Bus 500 kbps | Paling lengkap datanya |
| Haltech Elite / Nexus | CAN Bus 1 Mbps | Satu-satunya yang mengirim data lampu sein, rem tangan, dan tekanan ban |
| MaxxECU | CAN Bus 500 kbps | |
| ECUMASTER EMU Black | CAN Bus 1 Mbps | |
| Link G4+ / G4X / G5 | CAN Bus 1 Mbps | Stream Generic Dash |
| aRacer Super X | CAN Bus 250 kbps | |
| Megasquirt 3 / MS2-Extra | CAN Bus 500 kbps | Eksperimental |
| Speeduino | Serial | Speeduino tidak punya CAN, jadi pin 3 dan 4 dipakai sebagai TX/RX |
| OBD-II | CAN Bus (ISO 15765-4) | Untuk ECU standar bawaan mobil — [baca batasannya](#batasan-obd-ii) |
| M-Link | CAN Bus 500 kbps | Untuk mobil tanpa CAN bus, bersama [CAN IO Extender](can-io-extender.md#kendaraan-tanpa-can-bus-protokol-m-link) |

Tipe ECU dipilih dari aplikasi DashTune atau dari menu di layar, dan **tidak
perlu ganti firmware**. Kecepatan CAN mengikuti ECU yang dipilih secara
otomatis.

Apa yang harus diaktifkan di masing-masing ECU dibahas di
[Konfigurasi ECU untuk Racedash](setting-ecu-racedash.md).

Data yang tampil di semua ECU: RPM, MAP, TPS, timing pengapian, duty injektor,
AFR/lambda, tekanan dan suhu (air, oli, bahan bakar, udara masuk), EGT 1–4,
gigi, kadar etanol, dan tegangan aki.

> **Catatan**: Lampu **sein**, **rem tangan**, dan **tekanan ban** hanya
> menyala kalau memakai **Haltech**, karena hanya Haltech yang mengirimkan
> datanya. Pada rusEFI dan MaxxECU ketiga lampu itu memang tidak akan menyala —
> bukan kerusakan.

#### Batasan OBD-II

> **Tidak semua mobil OBD-II dapat dibaca dash ini, dan kami tidak menjamin
> mobil Anda termasuk yang bisa.** Pastikan hal berikut sebelum membeli untuk
> keperluan OBD-II.

Yang didukung hanya **OBD-II di atas CAN Bus**, yaitu **ISO 15765-4** dengan
**identifier 11-bit**, pada kecepatan **500 kbps**.

Yang **tidak** didukung:

| Protokol | Keterangan |
| :---- | :---- |
| ISO 9141-2 | K-line, umum pada mobil lama |
| ISO 14230-4 (KWP2000) | K-line |
| SAE J1850 PWM / VPW | Umum pada mobil Amerika lama |
| ISO 15765-4 identifier 29-bit | Varian CAN yang dipakai sebagian kendaraan |

Secara umum, mobil produksi **2008 ke atas** di banyak pasar sudah memakai
OBD-II di atas CAN, tetapi ini bukan jaminan — tahun peralihan berbeda-beda
antar merek dan negara.

Meski protokolnya cocok, data yang muncul **bergantung pada apa yang direspons
mobil Anda**. Dash menanyakan dulu PID mana yang didukung, lalu hanya membaca
yang dijawab. PID yang dibaca: RPM, kecepatan, TPS, MAP, suhu coolant, suhu udara
masuk, tegangan, dan suhu oli. Banyak
mobil tidak menjawab sebagian di antaranya — suhu oli termasuk yang paling
sering tidak tersedia.

OBD-II juga lebih lambat dibanding protokol CAN khusus ECU standalone, karena
dash harus bertanya lalu menunggu jawaban untuk tiap nilai, bukan menerima
broadcast berkala.

### Tema (tampilan dashboard)

Racedash Pro punya satu tema bawaan, **Apex**: bar RPM di bagian atas dan grid
panel di bawahnya yang isinya bisa diatur. Apex tertanam di firmware, jadi dash
selalu punya tampilan walaupun semua tema lain dihapus.

Tema lain dipasang dari **Theme Store** lewat DashTune (lihat
[Tema dan Theme Store](#tema-dan-theme-store)). Tiap tema dibuat untuk model
tertentu, dan dash bisa menyimpan hingga 10 tema. Tema yang tidak dipakai bisa
dihapus dari DashTune.

Untuk berpindah tema, **geser kiri atau kanan di bagian atas layar** (di area
bar RPM), atau buka tile **THEMES** di menu utama. Bagian bawah layar sengaja
tidak menerima geseran supaya switch di sana tidak ikut tersentuh. Di
**THEMES → More themes**, dash menampilkan kode untuk membuka halaman unduh
DashTune.

Tema terakhir yang dipakai akan diingat, jadi saat dinyalakan lagi dash
langsung membuka tema yang sama.

### Menu di layar (M4 / M5 / M7)

#### Gerakan di layar

| Gerakan | Hasil |
| :---- | :---- |
| Geser kiri / kanan **di bar RPM (bagian atas layar)** | Ganti tampilan dashboard |
| Geser ke atas | Buka **Switch Panel** |
| **Cubit dua jari** (pinch) | Buka menu utama |

Geseran hanya ditangkap di bagian atas layar. Bagian bawah sengaja dibiarkan
bebas supaya switch yang diletakkan di sana tidak ikut tersentuh saat
berpindah tampilan.

![Menu utama Racedash Pro M7](img/dash/racedash-pro-m7-menu.jpeg)

*Menu utama, dibuka dengan cubit dua jari*

![Switch Panel](img/dash/racedash-pro-m7-can-buttons.jpeg)

*Switch Panel, dibuka dengan geser ke atas*

#### Susunan menu

Menu utama berisi tile seperti **DASHBOARD**, **THEMES**, **SWITCH PANEL** dan
**SETTING**; tile yang tampil dipilih di **Setting → Menu**. Isi **Setting**,
berurutan seperti di layar:

```
Setting
├── General          → satuan, RPM maksimum, navigasi, rentang tiap data
├── Theme Settings   → atur isi tiap tema
├── CAN              → tipe ECU dan Switch Panel
├── Panel Buttons    → hanya M7 Pro
├── LED              → hanya dash yang punya strip LED
├── Connectivity     → Bluetooth dan WiFi
├── Data log
├── Menu             → tile yang tampil di menu utama
├── Switch inputs    → dash dengan konektor 8 pin, muncul setelah konektornya terbaca
├── Tilt sensor      → muncul bila dash punya sensor kemiringan
├── GPS              → muncul bila GPS terdeteksi
├── Colors
├── About
└── Firmware update
```

#### Theme Settings — mengatur isi tiap tema

**Menu → Setting → Theme Settings** ("Edit what each theme shows"), lalu pilih
tema yang ingin diubah. Kotak data pada tema bisa diganti isinya, misalnya dari
tekanan oli menjadi suhu gearbox. Isi tema juga bisa diatur dari DashTune
(**Tema**, lalu **Sesuaikan** pada tema).

Tekan **Save** untuk menyimpan, atau **Discard** untuk membatalkan. Pengaturan
tersimpan di dash dan tidak hilang saat mesin dimatikan.

#### General Setting — satuan dan rentang data

**Menu → Setting → General Setting**:

- **Satuan tekanan** — kPa atau PSI
- **Satuan suhu** — °C atau °F
- **RPM maksimum** — skala penuh semua gauge RPM, diatur naik-turun 250 RPM;
  garis merah otomatis di sekitar 5/6 dari angka ini
- **Data Source** — daftar semua data source. Pilih salah satu untuk mengatur
  **nilai minimum dan maksimum**-nya, yang menentukan rentang gauge dan angka
  min/max yang tercetak di layar

Perubahan satuan dan RPM maksimum langsung terlihat di semua tema.

#### CAN — tipe ECU dan Switch Panel

**Menu → Setting → CAN** berisi dua hal:

- **Protokol** — memilih tipe ECU (rusEFI, Haltech, MaxxECU, Speeduino, OBD-II).
  Kecepatan CAN ikut menyesuaikan sendiri. **Tidak perlu ganti firmware dan
  tidak perlu restart** — begitu disimpan, dash langsung membaca dengan
  protokol yang baru.
- **Switch Panel** — membuat dan mengubah switch: nama, CAN ID, dan data yang
  dikirim. Switch yang sudah dibuat muncul di halaman Switch Panel.

![Pengaturan protokol ECU di layar dash](img/dash/racedash-pro-m7-ecu-protocol.jpeg)

*Menu → Setting → CAN → Protokol*

#### Switch Panel

Geser ke atas dari dashboard untuk membuka **Switch Panel**. Halaman ini dipakai
untuk mengirim perintah ke ECU atau perangkat lain di jaringan CAN — misalnya
menyalakan fan atau nitrous, atau memicu launch control — cukup dengan menekan
switch di layar. Tekan **DASHBOARD** untuk kembali ke dashboard. Switch Panel
juga bisa dijadikan tile di menu utama lewat **Setting → Menu**.

Switch bisa diatur dari layar (Setting → CAN → Switch Panel) maupun dari
aplikasi DashTune. Ada dua jenis switch:

- **SWITCH** — tekan sekali untuk ON, tekan lagi untuk OFF. Selama ON, dash
  terus mengirim perintah ON. Dulu bernama Toggle.
- **PUSH** — mengirim perintah sekali setiap ditekan. Dulu bernama Momentary.

Pada Racedash Pro dengan firmware terbaru, setiap switch punya tiga pengaturan
tambahan. Ikon diatur di DashTune (**Switch Panel**, lalu edit switch-nya). **Tahan untuk aktif** dan **Tetap ON setelah dash mati** bisa diatur di DashTune maupun di layar (Setting → CAN → Switch Panel).

- **Ikon** — pilih dari daftar ikon otomotif, misalnya engine, fan, nitrous,
  launch, anti-lag, turbo, lampu, horn, A/C, dan wiper. Ikonnya tampil di kartu
  switch di dash dan di aplikasi.
- **Tahan untuk aktif** (*Hold to activate*) — mati, 0,5, 1, 2, atau 3 detik.
  Switch baru bekerja setelah ditekan selama waktu itu; selama ditahan, sebuah
  bar terisi di bagian bawah kartu. Pengaturan ini mencegah switch tertekan
  tanpa sengaja di jalan bergelombang. Mematikan switch yang sedang ON tidak
  perlu ditahan.
- **Tetap ON setelah dash mati** (*Stay ON after power-off*, khusus jenis
  SWITCH) — bawaannya mati, artinya setiap switch mulai dalam keadaan OFF tiap
  kali dash dinyalakan. Ini lebih aman untuk nitrous, anti-lag, dan launch.
  Nyalakan pengaturan ini per switch kalau switch itu memang harus kembali ON.

> **Perubahan untuk pemilik lama**: sebelum update ini, switch yang dibiarkan ON
> akan kembali ON setelah dash dimatikan dan dinyalakan lagi. Sekarang setiap
> switch mulai OFF, kecuali switch yang pengaturan **Tetap ON setelah dash
> mati**-nya dinyalakan.

Cara memakai Switch Panel untuk start engine, rotational idle, DFCO, STFT,
launch control dan anti-lag: [Switch Panel untuk Fitur ECU](racedash-switch-panel-ecu.md).

#### Tombol panel (M7 Pro)

M7 Pro punya empat tombol di panel, dengan tanda **▲** (kiri atas), **▼** (kiri
bawah), **+** (kanan atas) dan **−** (kanan bawah). Dengan firmware terbaru,
menu dan semua pengaturan bisa dipakai tanpa menyentuh layar, misalnya saat
memakai sarung tangan atau saat dash terpasang jauh dari jangkauan.

**Di dashboard**, tiap tombol menjalankan fungsi yang dipilih di
**Setting → Panel Buttons**. Bawaannya:

| Tombol | Ditekan | Ditahan |
| :---- | :---- | :---- |
| ▲ | Dashboard berikutnya | — |
| ▼ | Dashboard sebelumnya | — |
| + | Buka menu | Brightness naik |
| − | Brightness turun | Brightness terus turun |

**Di menu dan pengaturan**, tombol selalu mengikuti tandanya, apa pun yang
dipilih untuk dashboard:

| Tombol | Ditekan | Ditahan |
| :---- | :---- | :---- |
| ▲ / ▼ | Pindah pilihan ke atas / bawah (bingkai putih) | Pindah terus |
| + | Buka atau tekan pilihan | Switch tetap tertekan selama ditahan |
| − | Kembali satu halaman | Kembali ke dashboard |

- Baris dengan **< nilai >**: tekan **+**, bingkai berubah warna, lalu **▲ / ▼**
  mengubah nilainya. Tekan **+** atau **−** untuk selesai. Baris ON / OFF
  langsung berganti dengan **+**.
- Switch dengan **Tahan untuk aktif** bekerja seperti disentuh: tahan **+**
  sampai bar-nya penuh.
- Di akhir daftar, dash berbunyi bip dua kali; pilihan tidak melompat ke awal.
- Begitu layar disentuh, bingkai pilihan hilang. Touchscreen tetap bekerja
  seperti biasa.
- Mengetik teks (nama, password WiFi) dan mengatur posisi elemen tema tetap
  memerlukan layar sentuh atau DashTune.

### Pengaturan lain yang hanya ada di DashTune

Beberapa pengaturan tidak tersedia di menu layar dan hanya bisa diubah dari
aplikasi:

- **Mode MAP** — *Absolute* (angka apa adanya, sekitar 101 kPa saat idle) atau
  *Boost* (dihitung dari tekanan udara luar, jadi saat vakum angkanya minus dan
  0 berarti belum ada boost)
- **Lama splash screen** saat dinyalakan
- **Modul GPS** — hanya untuk unit yang memang dipasangi modul GPS

> **Modul GPS bersifat opsional dan tidak termasuk dalam unit yang dijual.**
> Racedash Pro dikirim tanpa modul GPS, sehingga pengaturan ini tidak perlu
> dinyalakan pada unit standar. Modul GPS hanya dipasang atas permintaan khusus
> saat pemesanan. Tanpa modul tersebut, data kecepatan tetap dibaca dari ECU
> seperti biasa.

Pengaturan splash dan GPS baru berlaku setelah dash dimatikan dan dinyalakan
kembali.

### Lampu indikator

Lampu-lampu peringatan menyala otomatis:

| Lampu | Menyala saat |
| :---- | :---- |
| Check engine | ECU melaporkan ada kode kesalahan |
| Aki | Tegangan di luar 11,5–15,5 V |
| Suhu air | Di atas 105 °C |
| Suhu oli | Di atas 130 °C |
| Tekanan oli | Mesin hidup (di atas 800 RPM) tapi tekanan di bawah 100 kPa |
| Sein kiri/kanan, rem tangan, tekanan ban | Hanya pada Haltech |

Semua lampu ikut padam kalau sambungan ke ECU terputus, jadi tidak ada lampu
yang menyala terus setelah kunci kontak dimatikan.

Untuk ECU selain Haltech, lampu sein, rem tangan, lampu jauh, dan lampu kota
tetap bisa dinyalakan dari saklar kendaraan dengan menambahkan
[CAN IO Extender](can-io-extender.md).

---

## Panduan Aplikasi DashTune

DashTune adalah aplikasi Android untuk mengatur dash dari HP. Untuk Racedash
Pro M4/M5/M7, sambungannya lewat **Bluetooth** — tidak perlu WiFi dan tidak
perlu mencabut apa pun.

> **Mendapatkan aplikasinya:** cari **DashTune** di Play Store, atau buka
> [halaman DashTune di Google Play](https://play.google.com/store/apps/details?id=com.mazduino.dashtune). Mau coba fitur baru sebelum
> dirilis? Gabung jadi tester lewat [www.mazduino.com/dashtune/tester](https://www.mazduino.com/dashtune/tester). Ini opsional.

#### Kalau Play Store menampilkan "Can't download DashTune"

Pesan ini biasanya muncul tepat setelah menekan **Install** atau **Update**,
sebelum unduhan sempat berjalan. Penyebabnya ada di Play Store di HP, bukan di
aplikasinya.

1. Buka **Settings → Apps → Google Play Store → Storage**, lalu tekan
   **Clear cache** (bukan Clear storage).
2. Buka lagi Play Store, cari DashTune, dan tekan **Install** sekali lagi.
3. Kalau masih gagal, pastikan akun Google yang aktif di Play Store (foto profil
   di kanan atas) adalah akun yang emailnya didaftarkan untuk uji DashTune.
   Kalau HP punya beberapa akun, ganti ke akun itu.
4. Versi yang baru dirilis kadang belum siap diunduh selama beberapa menit.
   Kalau langkah di atas belum berhasil, tunggu sebentar lalu coba lagi.

Kalau tetap gagal, hubungi **support@mazduino.com** dengan menyebutkan model HP
dan email akun Play Store yang dipakai.

### Menyambungkan pertama kali

1. Nyalakan kunci kontak sampai dash menyala.
2. Buka DashTune, masuk ke tab **Perangkat**, tekan **Tambah Dash**.
3. Tekan **Pindai**. Dash akan muncul dengan sendirinya.
4. Pilih dash tersebut. Setelah tersambung, aplikasi langsung membuka halaman
   menu.

Kalau tidak ketemu: pastikan Bluetooth HP menyala, dash dalam keadaan hidup,
dan dash tidak sedang tersambung ke HP lain. Bisa juga memilih modelnya secara
manual di bagian **Model Dash** di layar yang sama.

Dash yang sudah pernah disambungkan akan diingat, dan aplikasi menyambung
sendiri saat dibuka berikutnya.

### Isi menu DashTune

![Beranda DashTune dan layar Racedash Pro M7](img/dash/dashtune-pro-home.png)

*Kiri: beranda DashTune saat tersambung ke Racedash Pro M7. Kanan: layar dash
dengan tema bawaan.*

Urutan menu di beranda DashTune:

| Menu | Fungsi |
| :---- | :---- |
| **Tema** | Memilih tema yang tampil di dash dan memasang tema baru dari Theme Store. Pada firmware lama menu ini bernama **Dashboard** dan mengatur data yang tampil pada tiap template |
| **Switch Panel** | Membuat dan mengatur switch yang tampil di Switch Panel dash. Pada firmware lama menu ini bernama **CAN Buttons** |
| **General Setting** | Satuan, mode MAP, RPM maksimum, rentang tiap data — sama dengan menu di layar dash |
| **Data log** | Merekam data perjalanan ke memori dash. Saat memori penuh, log terlama dihapus. Untuk mengambil log, HP tersambung sebentar ke WiFi dash |
| **Lampu LED** | Shift light dan indikator, hanya pada dash yang memiliki strip LED |
| **Splash** | Membuat gambar pembuka sendiri (lihat di bawah) |
| **Update Firmware** | Memperbarui firmware dash. Di bagian bawahnya ada **Mode WiFi OTA** untuk menyalakan WiFi dash agar bisa dijangkau dari komputer |
| **Info** | Kondisi dash (battery voltage, suhu, memori, penyimpanan, uptime), diperbarui setiap 2 detik, plus versi firmware dan sumber data |

#### Tema dan Theme Store

![Menu Tema dan Theme Store di DashTune](img/dash/dashtune-pro-themes.png)

Buka **Tema** untuk melihat tema yang ada di dash dan memilih yang ditampilkan.
Satu tema bawaan selalu terpasang. Tekan **Theme Store** untuk melihat
tema lain beserta preview-nya, lalu pilih tema dan tekan **Pasang**. Selama
pemasangan HP masuk sebentar ke WiFi dash **Mazduino-Dash**; dashboard tetap
berjalan seperti biasa.

#### General Setting dan Switch Panel

![General Setting dan Switch Panel di DashTune](img/dash/dashtune-pro-general.png)

Di **General Setting**, protokol ECU diganti langsung tanpa flash ulang
firmware. Di sini juga ada satuan tekanan dan suhu, mode MAP, kecerahan layar,
Max RPM, rentang tiap data, Custom Channels, sumber fuel level, dan sumber tiap
indikator. **Switch Panel** berisi switch yang tampil di layar dash; tekan ikon
pensil untuk mengubah switch, atau **+** untuk menambah switch baru. Ikon,
**Tahan untuk aktif**, dan **Tetap ON setelah dash mati** diatur di sini (lihat
[Switch Panel](#switch-panel)).

Kalau fuel level diambil dari sender FUEL M-Link atau dari Custom Channel,
firmware dash **2026-12-16** atau lebih baru meredam pembacaannya. Angka dan
bar fuel jadi lebih tenang saat mobil berjalan, tidak ikut naik-turun karena
bensin di tangki bergoyang. Fuel level dari ECU tidak berubah, tetap tampil
apa adanya.

**Riwayat Pengaturan** ada di tab **Lainnya → Akun**. Di sana tersimpan
pengaturan dash dari waktu ke waktu. Periksa dulu isinya, lalu pilih yang
ingin dikembalikan ke dash.

### Membuat splash screen sendiri

![Editor Splash di DashTune](img/dash/dashtune-pro-splash.png)

Masuk ke menu **Splash**. Di sana bisa menambahkan gambar dari galeri,
menambah tulisan, menggeser dan memperbesar-kecilkan, lalu memilih warna latar.
Setelah selesai tekan kirim.

Karena gambar dikirim lewat WiFi, dash akan otomatis menyalakan WiFi-nya
sendiri sebentar, HP berpindah ke sana, gambar dikirim, lalu HP kembali ke
jaringan semula. Prosesnya berjalan sendiri — cukup **biarkan layar HP menyala
dan jangan tutup aplikasi** sampai selesai.

Tersedia juga pengaturan **lama tampil** splash, dan tombol untuk menghapusnya
kembali ke gambar bawaan.

#### Kalau kirim splash gagal atau splash hilang

Di Racedash Pro M4, M4.1, M5, M5.1, M5.2, dan M7 dengan firmware sebelum
6 November 2026, penyimpanan dash bisa macet setelah beberapa kali mengganti
splash, template, atau animasi. M7 Pro tidak terkena masalah ini. Gejalanya:

- Kirim splash gagal, misalnya muncul **"connection reset by peer"** atau
  **"Dash tidak bisa menyimpan file"**.
- Splash lama ikut hilang, sehingga dash menyala tanpa gambar pembuka.

Cara mengatasinya:

1. Update aplikasi DashTune ke versi **1.2.11** atau lebih baru.
2. Update firmware dash lewat menu **Update Firmware** ke versi
   **2026-11-06** atau lebih baru. Update firmware tetap bisa dilakukan
   walaupun kirim splash gagal.
3. Kirim splash lagi. Kiriman pertama setelah update bisa makan waktu sekitar
   satu menit lebih lama, karena dash merapikan penyimpanannya dulu. Biarkan
   layar HP menyala dan aplikasi terbuka sampai selesai.

Mulai firmware tersebut, splash lama tidak lagi terhapus kalau pengiriman
gagal. Kalau file memang terlalu besar, DashTune menampilkan **"Ruang di dash
tidak cukup"**; hapus tema atau animasi yang tidak dipakai, atau perpendek
splash, lalu coba lagi.

Kalau HP sudah masuk WiFi **Mazduino-Dash** tetapi muncul **"connection timed
out"** atau pesan bahwa dash tidak terjangkau, matikan dulu VPN atau aplikasi
pemblokir iklan di HP. Aplikasi seperti itu membelokkan koneksi sehingga tidak
sampai ke dash.

Kalau masih gagal, hubungi support@mazduino.com dengan menyebut model dash,
versi firmware (Setting > About), dan pesan error yang muncul.

### Update firmware

![Menu Update Firmware di DashTune](img/dash/dashtune-pro-update.png)

Masuk ke menu **Update Firmware**, aplikasi akan memeriksa versi terbaru dan
menampilkan versi yang terpasang sekarang. Kalau ada versi baru, tekan tombol
update.

> **Peringatan**: Jangan lakukan update sambil berkendara. Selama update layar
> dash akan mati beberapa saat lalu menyala kembali sendiri. Pastikan kendaraan
> dalam keadaan aman, listrik tidak terputus, dan aplikasi tidak ditutup sampai
> selesai. Update yang terputus di tengah jalan bisa membuat dash gagal menyala.

### Fitur relay: Google Maps dan musik

DashTune bisa meneruskan **petunjuk arah Google Maps** dan **lagu yang sedang
diputar di HP** ke layar dash. Pengaturannya ada di tab **Lainnya → Relay**.

Dash tidak memutar musik. Musik tetap diputar dari HP,
atau dari head unit yang tersambung ke HP. Halaman **Phone music** di dash hanya
menampilkan judul lagu, artis, dan cover, serta tombol play, jeda, dan lompat
lagu untuk mengontrol HP. Tile **PHONE MUSIC** bisa dimunculkan lewat
**Setting → Menu**.

Fitur ini perlu izin akses notifikasi di HP, dan aplikasi akan mengarahkan ke
halaman pengaturannya saat pertama kali diaktifkan.

## Referensi

- Website Mazduino - [https://www.mazduino.com/](https://www.mazduino.com/)
- Wiki Mazduino - [https://wiki.mazduino.com/](https://wiki.mazduino.com/)
- Github Mazduino - [https://github.com/mazduino/mazduino](https://github.com/mazduino/mazduino)
