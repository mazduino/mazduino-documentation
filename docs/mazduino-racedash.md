# Mazduino Racedash Basic

## Gambaran Umum

Mazduino Racedash Basic adalah dash display digital ringkas (3.5" dan 4") yang
menampilkan data real-time dari ECU, seperti RPM, gear indicator, kecepatan,
dan data sensor lainnya. Semua pengaturan dilakukan dari HP dengan aplikasi
**DashTune** lewat **Bluetooth**.

| Model | Ukuran Layar | Status |
| :---- | :---- | :---- |
| M1 | 3.5" dan 4" | Tidak diproduksi lagi |
| M2 | 4", dengan LED RPM | Dijual |
| M3 | 4" | Tidak diproduksi lagi |
| C1 | 3.5" | Tidak diproduksi lagi |

Model yang tidak diproduksi lagi tetap mendapat update firmware dan tema dari
DashTune. Dash 3.5" memakai [konektor JST 4 Pin](#racedash-35-konektor-jst-4-pin),
dash 4" memakai [konektor DTM4](#racedash-4-cabus-konektor-dtm4).

Untuk layar lebih besar dengan layar sentuh (4.3", 5", dan 7"), lihat
**[Racedash Pro](mazduino-racedash-pro.md)**. Perbedaan kedua lini dirangkum di
[Racedash Basic vs Racedash Pro](racedash-basic-vs-pro.md).

Langsung ke [Pengaturan lewat DashTune](#pengaturan-lewat-dashtune).

## Fitur Utama

- Menampilkan RPM, gear indicator, kecepatan, dan data sensor lain secara real-time
- Diatur dari aplikasi Android **DashTune** lewat **Bluetooth**: tema, data
  tiap panel, lampu indikator, LED RPM, protokol ECU, splash, background, dan
  update firmware. HP tidak perlu tersambung ke WiFi dash
- **Tema**: tema Classic bawaan, dan tema lain dari **Galeri tema** di
  DashTune, lengkap dengan background-nya
- **ECU**: rusEFI, Haltech, MaxxECU, aRacer, dan Speeduino (Serial), ECUMASTER
  dan Link (khusus M2), plus **Custom** untuk peta data CAN sendiri. Protokol ECU
  mengikuti firmware sesuai pesanan, dan bisa diganti dari DashTune tanpa
  mengirim dash balik. Lihat [Protokol CAN](#5-protokol-can)
- **LED RPM** pada dash yang punya strip LED: RPM mulai menyala, Shift RPM,
  kecerahan, empat pola bar, dan tes LED
- **Reset pabrik** dari DashTune

> **Sisi ECU juga harus diatur.** Dash hanya mendengarkan — ECU yang harus
> menyiarkan datanya, pada kecepatan CAN yang tepat. Lihat
> [Konfigurasi ECU untuk Racedash](setting-ecu-racedash.md).

## Racedash 3.5" (Konektor JST 4 Pin)

![Mazduino Racedash 3.5 inch JST 4 Pin](img/dash/racedash-jst4-product.png)

Varian ini menggunakan konektor **JST 4 Pin** yang ringkas untuk instalasi cepat. Tidak ada port USB yang terekspos di luar case — update firmware dilakukan dari DashTune, lihat bagian [Update Firmware](#update-firmware).

### Konektor JST 4 Pin (Wiring ke Kendaraan)

Konektor eksternal yang digunakan untuk menghubungkan Racedash ke kendaraan/ECU.

![Wiring Konektor JST 4 Pin](img/dash/racedash-jst4-wiring.png)

| Pin | Fungsi |
| :---- | :---- |
| 1 | 12V |
| 2 | GND |
| 3 | RX / CANL |
| 4 | TX / CANH |

## Racedash 4" / Cabus (Konektor DTM4)

![Racedash 4 inci menyala](img/dash/racedash-4inch-dtm4.jpeg)

*Racedash 4" saat menyala — bar RPM, indikator gigi, dan deretan lampu
peringatan di bawah layar*

Varian ini menggunakan konektor **DTM4 (Deutsch DTM 4 Pin)** yang tahan getaran dan cuaca, cocok untuk aplikasi racing. Komunikasi ke ECU dilakukan melalui **CAN Bus**, kecuali untuk ECU **Speeduino** yang menggunakan mode **Serial** (secondary serial dari Arduino Mega).

### Konektor DTM4 / 4 Pin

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
- Khusus untuk ECU **Speeduino**, pin 3 dan 4 berfungsi sebagai **TX/RX Serial** — Speeduino tidak memiliki CAN Bus native, sehingga data diambil melalui **secondary serial (Serial3) Arduino Mega**.

## Pengaturan lewat DashTune

**DashTune** adalah aplikasi Android resmi untuk mengatur Racedash. Racedash
Basic tersambung ke DashTune lewat **Bluetooth**, sama seperti Racedash Pro.
HP tidak perlu tersambung ke WiFi dash, dan dashboard tetap berjalan selama
pengaturan dikirim.

Panduan ini untuk firmware **1.8 ke atas** dan DashTune **1.2.22 ke atas**.
Dash dengan firmware lama yang masih memakai WiFi dibahas di
[Firmware lama lewat WiFi](#firmware-lama-lewat-wifi).

### 1. Pasang DashTune

DashTune ada di Play Store untuk HP Android (belum ada versi iPhone). Cari
**DashTune** di Play Store, atau langsung buka
[halaman DashTune di Google Play](https://play.google.com/store/apps/details?id=com.mazduino.dashtune), lalu **Install**.

Mau coba fitur baru sebelum dirilis? Gabung jadi tester lewat [www.mazduino.com/dashtune/tester](https://www.mazduino.com/dashtune/tester). Ini
opsional, tanpa itu pun DashTune sudah bisa dipakai penuh.

Kalau Play Store menampilkan **"Can't download DashTune"**, lihat
[langkah perbaikannya](mazduino-racedash-pro.md#kalau-play-store-menampilkan-cant-download-dashtune).

### 2. Sambungkan ke dash

1. Nyalakan dash dan aktifkan Bluetooth di HP.
2. Buka DashTune, masuk ke tab **Perangkat**, lalu tekan **Tambah Dash**.
3. Di bagian **Model Dash**, pilih model dash Anda (M1, M2, M3, atau C1).
4. Saat ditanya **"Dash ini tersambung lewat apa?"**, pilih **Bluetooth**.
5. Kalau Android minta izin Bluetooth atau **Perangkat di sekitar**, pilih
   izinkan.
6. Tunggu sebentar sampai dash muncul dengan nama **MazduinoDash-M2** (atau
   M1, M3, C1), lalu ketuk. Tidak perlu PIN, dan tidak perlu pairing dari menu
   Bluetooth HP.

Langkah ini cukup sekali. Berikutnya, begitu dash menyala dan DashTune dibuka,
keduanya langsung tersambung sendiri.

Dash tidak muncul? Coba cek ini:

- Dash sudah menyala dan HP tidak jauh dari dash.
- Dash sedang tidak tersambung ke HP lain. Kalau iya, tutup dulu DashTune di
  HP itu.
- Dash dengan firmware di bawah 1.7 belum punya Bluetooth. Di langkah 4 pilih
  **WiFi**, lalu ikuti [Firmware lama lewat WiFi](#firmware-lama-lewat-wifi).

Setelah tersambung, dash muncul di tab **Beranda** dalam bentuk kartu-kartu
menu: **Tema**, **General Setting**, **Indikator**, **Lampu LED**, **Sumber
Data**, **Protokol CAN**, **Splash**, **Latar**, **Update Firmware**, dan
**Info**. Kartu **Lampu LED** hanya muncul pada dash yang punya strip LED, dan
kartu **Protokol CAN** tidak muncul pada dash Speeduino. Punya M1 atau M2 dan
Mazduino WBO di CAN bus yang sama? Kartu **Wideband** ikut muncul. Cara
pakainya ada di halaman
[WBO CAN Controller](wbo-can-controller.md#update-lewat-racedash-dashtune).

Mulai DashTune **1.2.35**, kartu **Switch Panel** juga muncul setelah firmware
dash diupdate. Lihat [Switch Panel](#switch-panel) di bawah.

### 3. Tema

Tema menentukan tampilan layar utama dash. Buka kartu **Tema**:

- **Di dash** — tema yang sudah terpasang. **Classic** adalah tema bawaan.
  Tekan **Tampilkan di dash** untuk memakainya, atau **Hapus** untuk
  menghapus tema yang tidak dipakai (tema bawaan tidak bisa dihapus).
- **Galeri tema** — tema siap pakai untuk Racedash Basic. Ketuk tema untuk
  melihatnya, lalu tekan **Pasang**. Kalau ada versi baru, tombolnya menjadi
  **Perbarui**. Banyak tema membawa background sendiri; biarkan **Pasang juga
  background tema ini** tercentang untuk memasangnya sekaligus.
- **Pasang dari file** — memasang file tema `.rdt` yang ada di HP.

Tema untuk Racedash Pro tidak bisa dipasang di Racedash Basic, dan sebaliknya.

### 4. Tampilan dan data

**General Setting**

- **Kecerahan layar**
- **Skala bar RPM** — RPM maksimum bar di layar
- **Perintah serial Speeduino** — hanya pada dash Speeduino

**Indikator**

- **Baris indikator (Klasik)** — **Selalu tampil**: lampu status selalu
  terlihat. **Notifikasi + fuel bar**: lampu muncul beberapa detik saat
  berubah, dan separuh baris lainnya menjadi fuel level bar. Untuk pilihan ini,
  isi **Kapasitas tangki (liter)**.
- **Indikator** — nyalakan atau matikan tiap lampu: SYNC, FAN, ASE, WUE, REV,
  LCH, AC, DFCO, FPMP, CEL, FAN2, KNOCK, TC, ANTL, SCUT. Mematikan lampu hanya
  menyembunyikannya di layar, terlepas apakah ECU mengirimnya.

**Lampu LED** (hanya pada dash yang punya strip LED)

- **RPM mulai menyala** dan **Shift RPM**
- **Kecerahan LED** — 0 berarti mati
- **Bar RPM** — empat pola: Kiri ke kanan, Bertemu di tengah, F1, Dari tengah
- **Tes LED** — mencoba LED tanpa menggeber mesin

**Sumber Data**

Pilih data yang tampil di tiap panel, misalnya AFR, TPS, IAT, MAP, Coolant,
Voltage, atau ADV. Pilih **Nonaktif** untuk mengosongkan panel. Daftar panel
mengikuti tema yang aktif: panel yang tidak dipakai tema itu dikelompokkan di
**Tidak tampil di tema ini**.

### 5. Protokol CAN

Menu ini menunjukkan protokol ECU yang dibaca dash dan bitrate CAN-nya. Pada
Racedash Basic, protokol ECU ditentukan oleh firmware sesuai pesanan. Karena
itu, di sini hanya tampil ECU tersebut dan **Custom**, dengan catatan "Dash ini
dibuat untuk satu ECU". Bitrate mengikuti protokolnya, misalnya Link 1000 kbps
dan rusEFI 500 kbps.

![Protokol CAN dan Update Firmware di DashTune pada dash dengan firmware Link](img/dash/dashtune-basic-can-protocol.png)

Protokol yang dipakai dash juga terlihat di:

- **Layar splash** saat dash baru menyala, di pojok kanan bawah, misalnya
  **LINK** atau **RUSEFI**
- Kartu **Protokol ECU** di [Update Firmware](#7-update-firmware): "Dash ini
  memakai build …"

Kalau ECU di mobil berbeda dari firmware dash, atau mobil ganti ECU, dash tidak
perlu dikirim balik: buka [Update Firmware](#7-update-firmware), pilih **Flash
protokol lain**, lalu pilih ECU-nya. DashTune akan meminta konfirmasi sebelum
mem-flash. Mengganti protokol tanpa ganti firmware hanya ada di Racedash Pro.

**Custom** dipakai untuk ECU yang tidak ada di daftar, dengan peta data CAN
yang diatur sendiri.

Dash **Speeduino** tersambung lewat serial dan memakai firmware Speeduino
tersendiri, jadi kartu ini tidak muncul. Pindah dari Speeduino ke ECU CAN (atau
sebaliknya) berarti mem-flash firmware lain lewat
[Update Firmware](#7-update-firmware).

Pastikan juga ECU sudah menyiarkan data CAN-nya — lihat
[Konfigurasi ECU untuk Racedash](setting-ecu-racedash.md).

### 6. Splash dan Latar

![Editor Splash di DashTune dan hasilnya di dash](img/dash/dashtune-splash.png)

Splash adalah gambar pembuka yang tampil saat dash baru menyala.

1. Buka kartu **Splash** di Beranda.
2. Tekan **+ Gambar** untuk memasang foto atau logo dari galeri HP, dan
   **+ Teks** untuk menulis teks. Bisa lebih dari satu layer, misalnya gambar
   background lalu logo di atasnya.
3. Ketuk layer untuk memilihnya, geser untuk memindahkan, dan cubit untuk
   memperbesar atau memperkecil. Untuk teks, atur isi, ukuran, dan font-nya.
   Warna background dipilih dari deretan warna di bawah preview.
4. Tekan **Kirim ke Dash**. Dash langsung menampilkan splash barunya beberapa
   detik, tanpa perlu dimatikan.

Untuk kembali ke splash bawaan, tekan **Hapus splash (kembali default)**.

Kartu **Latar** mengatur gambar di belakang tampilan dashboard: gambar sendiri,
sama dengan splash, atau tanpa latar. Latar baru langsung tampil.

### 7. Update Firmware

Buka kartu **Update Firmware**. DashTune memeriksa versi terbaru untuk dash
Anda dan menampilkan versi yang terpasang sekarang. Firmware dikirim ke dash
lewat **Bluetooth**.

- **Dari server** → **Unduh dan update** — mengunduh versi terbaru lewat
  internet HP (data seluler atau WiFi), lalu memasangnya.
- **Image sudah terunduh** → **Flash** — memasang firmware yang sudah diunduh
  sebelumnya, tanpa perlu internet.
- **Dari file** → **Pilih file** — memasang file firmware yang ada di HP,
  misalnya file dari tim support.
- **Flash protokol lain** — mengganti firmware ke ECU lain (lihat
  [Protokol CAN](#5-protokol-can)).

Update firmware dash harus memakai DashTune versi terbaru. Kalau DashTune
meminta update aplikasi dulu, perbarui DashTune di semua HP yang dipakai untuk
dash ini.

Saat pertama menyala setelah update dari versi sebelum 1.8, M1, M2, dan M3
menampilkan **"Updating storage"** sekitar 15–20 detik. Jangan matikan dash;
splash, background, tema, dan pengaturan tetap tersimpan.

> **Peringatan**: Jangan lakukan update sambil berkendara. Pastikan listrik
> dash tidak terputus dan aplikasi tidak ditutup sampai proses selesai. Update
> yang terputus di tengah jalan bisa membuat dash gagal menyala.

### Switch Panel

Racedash Basic tidak punya layar sentuh, jadi switch diatur dan dinyalakan
dari aplikasi DashTune di HP, lewat Bluetooth. Layarnya sama dengan
[Switch Panel di Racedash Pro](mazduino-racedash-pro.md#switch-panel): tekan
**+** untuk menambah switch, ikon pensil untuk mengubahnya, lalu ketuk switch
untuk menyalakan atau mematikannya.

- Bisa sampai 16 switch.
- Dash menyimpan status ON/OFF tiap switch, juga setelah dash dimatikan, lalu
  mengirimnya ke ECU lewat CAN.
- Switch tidak bisa ditekan dari layar atau tombol di dash.
- Kartu **Switch Panel** baru muncul setelah firmware dash diupdate. Kalau
  kartunya belum ada, update dulu lewat [Update Firmware](#7-update-firmware).

Contoh pemakaian switch untuk fitur ECU Mazduino ada di
[Switch Panel untuk Fitur ECU](racedash-switch-panel-ecu.md).

### 8. Info dan Reset pabrik

Kartu **Info** membuka layar Info yang sama dengan Racedash Pro (DashTune
1.2.35 ke atas). Di bagian atas tampil kondisi dash: battery voltage, suhu,
memori, penyimpanan, dan uptime (sudah berapa lama dash menyala). Angkanya
diperbarui setiap 2 detik. Di bawahnya ada detail dash: versi firmware dan
sumber data (protokol ECU).

Paling bawah, di bawah detail dash, ada **Reset pabrik**: semua pengaturan kembali ke bawaan, lalu dash menyala
ulang. Tema yang sudah dipasang, splash, dan background tetap ada.

### Tanya Dina

Tombol **Tanya Dina** di Beranda membuka asisten di dalam DashTune. Tanyakan
apa saja seputar pemasangan dan pengaturan dash, misalnya "kenapa RPM tidak
muncul?".

## Update Firmware

Cara yang disarankan adalah lewat DashTune, lihat
[Update Firmware di DashTune](#7-update-firmware). Cara lain adalah
**[Mazduino Flasher](mazduino-flasher.md#racedash-dan-can-io-extender)**,
aplikasi desktop yang bisa mengupdate dash lewat USB.

## Firmware lama lewat WiFi

Dash dengan firmware sebelum 1.7 belum memakai Bluetooth. Dash seperti ini
tersambung ke DashTune lewat WiFi yang dipancarkan dash: saat **Tambah Dash**,
pilih **WiFi** lalu sambungkan HP ke WiFi dash terlebih dahulu
(**"MAZDUINO_Display"**, password **"12345678"**; kalau Android bertanya karena
WiFi ini tidak punya internet, pilih tetap tersambung). Karena WiFi dash tidak
punya internet, firmware diunduh lewat data seluler, atau diunduh dulu dari
menu **⋮** dash di tab **Perangkat** (**Unduh firmware**) selagi HP punya
internet. Setelah
firmware-nya diupdate ke versi terbaru dari DashTune, dash bisa disambungkan
lagi lewat Bluetooth.

<details markdown="1">
<summary><strong>Display Control di mazduino.com</strong> (klik untuk membuka)</summary>

1. Sebelum berpindah WiFi, buka browser dan akses **[https://www.mazduino.com/display-control](https://www.mazduino.com/display-control)** terlebih dahulu selagi HP/laptop masih terhubung internet.
2. Setelah halaman terbuka, hubungkan WiFi HP/laptop ke **"MAZDUINO_Display"** dengan password **"12345678"** yang dipancarkan oleh Racedash. Koneksi internet akan terputus, namun halaman yang sudah terbuka tetap dapat digunakan.
3. Tunggu hingga Racedash terdeteksi otomatis pada **Network Scanner**. Jika tidak terdeteksi otomatis, masukkan IP Racedash secara manual pada kolom **Manual IP Address**: **192.168.4.1**, lalu klik **Test Connection**.

   ![Network Scanner Mazduino Display Control](img/dash/mazduino-display-control-1.png)

4. Setelah terhubung, halaman **Display Control** menampilkan informasi device serta data CAN Bus/ECU secara real-time.

   ![Halaman Display Control](img/dash/mazduino-display-control-2.png)

5. Atur data yang ditampilkan pada tiap posisi panel, template layar, brightness, dan mode komunikasi (CAN Bus/Serial) sesuai kebutuhan pada bagian **Display Configuration**.

   ![Display Configuration pada Mazduino Display Control](img/dash/mazduino-display-control-3.png)

</details>

<details markdown="1">
<summary><strong>Splash Screen Generator di mazduino.com</strong> (klik untuk membuka)</summary>

1. Buka **[mazduino.com/splash-generator](https://www.mazduino.com/splash-generator)** melalui browser HP/laptop.
2. Buat splash screen sesuai keinginan mengikuti instruksi pada halaman tersebut.
3. Unggah hasilnya ke Racedash melalui koneksi WiFi **"MAZDUINO_Display"**.

</details>

<details markdown="1">
<summary><strong>Firmware lama — konfigurasi lewat 192.168.4.1</strong> (klik untuk membuka)</summary>

Bagian ini hanya berlaku untuk firmware versi lama, yang masih memakai halaman
konfigurasi lokal di `192.168.4.1`. Kalau Racedash Anda sudah menjalankan
firmware terbaru, pakai DashTune dan lewati bagian ini.

1. Hubungkan HP/laptop ke WiFi **"MAZDUINO_Display"** dengan password **"12345678"**.

   ![Hubungkan ke WiFi Mazduino Display](img/dash/racedash-jst4-wifi-connect.png)

2. Setelah terhubung, buka browser dan akses [http://192.168.4.1](http://192.168.4.1).

   ![Halaman Konfigurasi Mazduino Display](img/dash/racedash-jst4-config-main.png)

3. Atur data yang ditampilkan pada tiap posisi panel sesuai kebutuhan.

   ![Pengaturan Display Configuration](img/dash/racedash-jst4-config-display.png)

   ![Pilihan Data Panel](img/dash/racedash-jst4-config-dropdown.png)

</details>

## Referensi

- Website Mazduino - [https://www.mazduino.com/](https://www.mazduino.com/)
- Wiki Mazduino - [https://wiki.mazduino.com/](https://wiki.mazduino.com/)
- Github Mazduino - [https://github.com/mazduino/mazduino](https://github.com/mazduino/mazduino)

Jika butuh skematik dan file pendukung lainnya, tersedia di website Mazduino.
