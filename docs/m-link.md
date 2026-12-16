# MLink Extra Input

## Gambaran Umum

![MLink Extra Input varian GPS, dengan antena GPS](img/mlink/m-link-gps-kit.jpg)

MLink Extra Input adalah modul tambahan untuk **Racedash Pro** (M4, M5, M7,
dan M7 Pro). Modul ini membaca sensor, saklar, dan sinyal RPM dari kendaraan,
lalu mengirimnya ke dash lewat CAN bus. Varian GPS dan IMU juga mengirim
kecepatan, posisi, dan gaya G ke dash.

Kegunaannya ada dua:

- **Menambah input untuk ECU apa pun.** ECU tetap menjadi sumber data utama
  dash. MLink menambahkan lampu indikator (sein, lampu jauh, rem tangan, lampu
  utama, lampu kota), sensor tambahan, serta GPS dan IMU. Gauge coolant dan
  fuel level dash juga bisa diambil dari sender CLT dan FUEL modul.
- **Sumber data untuk kendaraan tanpa CAN bus.** Contohnya mesin karburator atau
  ECU lama tanpa CAN. Dengan protokol ECU **M-Link** di dash, modul memberikan
  RPM, battery voltage, Coolant Temperature (CLT), dan Fuel Level.

Semua pengaturan modul dilakukan dari **DashTune** lewat dash, termasuk update
firmware modul. Tidak perlu kabel USB.

Di layar dash dan di DashTune, modul ini dan protokolnya disebut **M-Link**.

!!! note "Hanya Racedash Pro"
    MLink Extra Input bekerja dengan Racedash Pro. Racedash Basic (M1, M2, M3,
    C1) tidak mendukungnya.

---

## Varian

| Varian | Isi |
| :--- | :--- |
| **Standar** | Input saja |
| **GPS** | Input, plus GPS di dalam modul dan antena GPS eksternal (konektor SMA di case) |
| **IMU** | Input, plus sensor gerak (IMU) di dalam modul untuk gaya G |

GPS dan IMU dipasang di pabrik. Pemilik tidak perlu menyambung apa pun di dalam
case.

---

## Spesifikasi

- Supply 12 V dari kunci kontak (IGN), dengan proteksi polaritas terbalik dan
  sekring resettable
- 8 universal input (UIN1–UIN8): switch ke ground, switch 12 V, atau sensor
  0–5 V / tegangan sampai sekitar 18 V
- 2 input sender resistif ke ground: Coolant Temperature (CLT) dan Fuel Level
- 2 input RPM: tach output dari ECU, dan negatif ignition coil
- CAN bus ke dash, bitrate mengikuti bus secara otomatis
- Output 12 V untuk dash, dengan sekring resettable 1,1 A
- Konektor Molex Micro-Fit 3.0: 24-pin (kendaraan) dan 6-pin (dash)
- Varian GPS: update 10 Hz

!!! warning "Tidak ada output 5 V untuk sensor"
    Modul tidak menyediakan supply 5 V. Sensor 0–5 V mengambil supply dari
    tempat lain, misalnya 5 V reference ECU.

## Dimensi

![Case MLink Extra Input](img/mlink/m-link-case.png)

![Drawing case MLink Extra Input: tampak atas dan tampak depan, dalam mm](img/mlink/m-link-case-drawing.png)

Ukuran dalam mm. Slot mounting untuk baut M6. Titik merah adalah posisi pin 1
di tiap konektor.

---

## Pinout Konektor 24-pin (Kendaraan)

Tampak dari luar case, dengan konektor 24-pin di sisi bawah: pin 1–12 ada di
baris dalam (jauh dari tepi case), dari kiri ke kanan. Pin 13–24 ada di baris
luar (sisi latch, di tepi case), dengan pin 13 tepat di bawah pin 1.

Posisi pin 1 ditandai titik merah di [drawing case](#dimensi).

| Pin | Fungsi |
| :---: | :--- |
| 1 | Supply 12 V dari kunci kontak (IGN) |
| 2 | UIN1 |
| 3 | UIN2 |
| 4 | UIN3 |
| 5 | UIN4 |
| 6 | UIN5 |
| 7 | CAN H |
| 8 | Tidak dipakai, biarkan kosong |
| 9 | RPM: tach output dari ECU (sinyal kotak) |
| 10 | Tidak dipakai, biarkan kosong |
| 11 | Biarkan kosong (jarak aman dari input coil) |
| 12 | RPM: negatif ignition coil |
| 13 | Ground |
| 14 | UIN6 |
| 15 | UIN7 |
| 16 | UIN8 |
| 17 | Sender Coolant Temperature ke ground |
| 18 | Sender Fuel Level ke ground |
| 19 | CAN L |
| 20 | Tidak dipakai, biarkan kosong |
| 21 | Ground |
| 22 | Terminator CAN: sambung ke pin 7 bila perlu |
| 23 | Tidak dipakai, biarkan kosong |
| 24 | Biarkan kosong |

## Pinout Konektor 6-pin (Dash)

Tampak dari luar case: pin 1–3 ada di baris dalam, mulai dari ujung yang dekat
konektor 24-pin. Pin 4–6 ada di baris luar (sisi latch), dengan pin 4 di sebelah
pin 1.

| Pin | Fungsi |
| :---: | :--- |
| 1 | 12 V ke dash (dari supply modul, lewat sekring resettable 1,1 A) |
| 2 | CAN H |
| 3 | Jangan disambung |
| 4 | Ground |
| 5 | CAN L |
| 6 | Ground |

Konektor ini memberi dash power dan CAN dalam satu kabel. CAN di konektor 6-pin
dan 24-pin adalah bus yang sama.

!!! note "Nomor pin di sisi kabel terbalik"
    Nomor pin di atas dilihat dari muka konektor modul. Dilihat dari sisi kabel
    pada konektor pasangan, urutannya tampak terbalik (cermin). Cocokkan dengan
    posisi latch.

## Konektor Pasangan

Pakai housing kabel **Molex Micro-Fit 3.0** dua baris, 24-pin dan 6-pin,
dengan terminal crimp Micro-Fit untuk kabel 20–24 AWG.

---

## Pemasangan

1. **Power.** Sambungkan pin 1 ke 12 V yang menyala saat kunci kontak ON, dan
   pin 13 serta 21 ke ground bodi.
2. **CAN.** Sambungkan CAN H dan CAN L ke CAN bus dash, yaitu bus yang sama
   dengan ECU bila ECU memakai CAN. Bila dash diberi power dari modul, cukup
   pakai konektor 6-pin.
3. **Terminator.** CAN bus butuh tepat dua terminator 120 Ω, satu di tiap ujung.
   Bila modul berada di ujung bus, jumper pin 7 ke pin 22 di harness untuk
   menyalakan terminator modul. Bila modul berada di tengah bus, biarkan pin 22
   kosong.
4. **Input.** Sambungkan saklar, sensor, dan sinyal RPM sesuai bagian di bawah.
5. **Atur dari DashTune.** Buka DashTune, sambungkan ke dash, lalu buka kartu
   **M-Link**. Lihat [Pengaturan di DashTune](#pengaturan-di-dashtune).

!!! warning "Jangan beri 12 V ke pin terminator"
    Pin 22 hanya boleh disambung ke pin 7. Tegangan 12 V di pin ini merusak
    terminator modul.

!!! tip "Modul diam sampai ada lalu lintas di bus"
    Modul mencari kecepatan CAN dari frame node lain. Dengan protokol ECU
    M-Link, dash selalu mengirim sinyal "hidup" ke modul. Dengan protokol lain,
    modul mengikuti frame dari ECU, jadi modul diam selama ECU mati.

### Antena GPS

Pasang antena GPS di tempat yang melihat langit terbuka, misalnya di atas
dashboard dekat kaca depan. Atap logam, kaca film metalik, dan kap mesin
menghalangi sinyal. Fix pertama butuh sekitar satu menit di tempat terbuka.

### Varian IMU

Pasang modul dengan kuat ke bodi, tidak di atas busa atau karet, supaya gaya G
yang terbaca adalah gerakan mobil, bukan getaran modul.

---

## Input

### Universal input (UIN1–UIN8)

Setiap UIN dipilih fungsinya di DashTune (di sana namanya Input 1–8):

| Fungsi | Untuk | Sambungan |
| :--- | :--- | :--- |
| **Switch, nyala saat ground** | Saklar yang menyambung ke ground: rem tangan, oil pressure switch, tombol | Satu kabel dari saklar ke UIN. Tidak perlu resistor tambahan |
| **Switch, nyala saat 12 V** | Lampu dan indikator OEM: sein, lampu jauh, lampu utama | Kabel dari lampu atau indikator ke UIN |
| **Sensor** | Sensor 0–5 V, atau tegangan sampai sekitar 18 V | Sinyal sensor ke UIN. Kurva dan satuan diatur di DashTune |

Input sensor tampil di dash lewat **Custom Channel**. Dash punya 12 Custom
Channel.

!!! tip "Membaca sensor yang juga tersambung ke ECU"
    Sebuah UIN dengan fungsi sensor bisa ikut membaca kabel sinyal sensor ECU.
    Nilai di bawah sekitar 2,7 V bisa terbaca sedikit lebih tinggi, jadi
    kalibrasi kurvanya di DashTune dengan membandingkan nilai di ECU.

### Lampu indikator dari UIN1–UIN6

Switch di UIN1–UIN6 langsung menyalakan lampu indikator dash di **semua
protokol ECU**, tanpa pengaturan di dash:

| Input | Lampu dash |
| :--- | :--- |
| UIN1 | Sein kiri |
| UIN2 | Sein kanan |
| UIN3 | Lampu jauh |
| UIN4 | Rem tangan |
| UIN5 | Lampu utama |
| UIN6 | Lampu kota |

UIN yang dipakai sebagai sensor atau sebagai tombol dash tidak menyalakan
lampunya.

### UIN sebagai tombol dash

Switch di UIN juga bisa dipakai sebagai tombol dash. Setiap UIN punya **aksi
tekan** dan **aksi tahan**: dashboard berikutnya atau sebelumnya, menu, kembali
ke dashboard, atau brightness. Atur di DashTune.

### Coolant Temperature dan Fuel Level (CLT, FUEL)

Input ini untuk **sender resistif ke ground** yang hanya tersambung ke modul.
Kurva resistansi (Ω) ke suhu atau persen diatur di DashTune.

- **Protokol ECU M-Link:** nilainya langsung mengisi gauge Coolant Temperature
  dan Fuel Level bawaan dash.
- **Protokol ECU lain:** sejak DashTune 1.2.33, tiap sender bisa menggantikan
  nilai dari ECU di gauge dash. Lihat [Gauge dash dari CLT dan FUEL](#gauge-dash-dari-clt-dan-fuel).

!!! danger "Jangan berbagi sender dengan ECU atau gauge asli"
    Jangan sambungkan CLT atau FUEL ke sender yang juga tersambung ke ECU atau
    ke gauge asli mobil, karena pembacaan keduanya akan salah. Untuk membaca
    sensor yang sudah dipakai, gunakan UIN dengan fungsi sensor.

### RPM

- **Pin 9:** tach output dari ECU, sinyal kotak.
- **Pin 12:** negatif ignition coil, untuk mesin tanpa tach output.
  Pin 11 di sebelahnya harus tetap kosong.

Bila keduanya tersambung, dash memakai RPM dari ECU selama ada pulsa, lalu dari
coil. Atur **pulsa per putaran** untuk tiap input di DashTune:

| Mesin | Pulsa per putaran |
| :--- | :---: |
| 4 silinder, wasted spark (coil ganda) | 2 |
| 4 silinder COP, satu coil saja yang disadap | 0.5 |

Rentangnya 0.1 sampai 24, dengan satu desimal.

### Battery voltage

Modul mengukur tegangan supply-nya sendiri. Pada protokol ECU M-Link, nilai ini
tampil sebagai battery voltage di dash.

---

## Protokol ECU di Dash

| Kendaraan | Protokol di dash | Yang didapat dari MLink |
| :--- | :--- | :--- |
| ECU dengan CAN (rusEFI, Haltech, MaxxECU, ECUMASTER, dan lainnya) | Tetap protokol ECU-nya | Lampu indikator UIN1–UIN6, sensor UIN lewat Custom Channel, GPS, IMU, dan bila dipilih, gauge Coolant Temperature dan Fuel Level dari sender CLT dan FUEL |
| Tanpa CAN bus | **M-Link** | Semua di atas, plus RPM, battery voltage, CLT, dan Fuel Level |

Untuk memilih protokol M-Link: di dash buka **Setting → CAN → ECU protocol →
M-Link**, atau di DashTune **General Setting → ECU → M-Link**.

!!! note "OBD-II"
    Pengaturan M-Link dari DashTune tidak tersedia selama protokol ECU OBD-II.

---

## Pengaturan di DashTune

Buka kartu **M-Link** di beranda DashTune. Kartu ini muncul bila dash mendukung
MLink.

![Kartu M-Link di beranda DashTune](img/mlink/dashtune-id-home-card.png){ width="260" }
![Status modul di DashTune](img/mlink/dashtune-id-module.png){ width="260" }

- **Modul:** node, versi firmware, status input, serta status GPS dan IMU.
- **Pengaturan:**
    - **Pulsa tach coil per putaran** dan **Pulsa tach ECU per putaran**.
    - **Kirim GPS dan IMU:** nyalakan hanya di satu MLink dalam mobil.
    - **Ganti node:** setiap MLink dan CAN IO Extender di bus perlu node
      sendiri. Custom Channel untuk node lama berhenti terbarui.
    - Tekan **Simpan** setelah mengubah nilai.

![Pengaturan MLink di DashTune](img/mlink/dashtune-id-settings.png){ width="260" }

- **Input:** fungsi Input 1–8, yaitu UIN1–UIN8. Pilih **Switch** (nyala saat
  12 V atau saat ground) atau **Sensor** (dengan nama, satuan, dan jumlah
  desimal).

![Daftar input MLink di DashTune](img/mlink/dashtune-id-inputs.png){ width="260" }
![Memilih fungsi input](img/mlink/dashtune-id-input-used-for.png){ width="260" }

- **Kurva input:** ubah tegangan input atau resistansi sender menjadi nilai
  sendiri, 2 sampai 8 titik.
- **Update firmware** dan **Restart M-Link**.

![Kurva CLT dalam ohm di DashTune](img/mlink/dashtune-id-curve-clt.png){ width="260" }

#### Mengisi kurva dari pembacaan langsung

Dengan Racedash Pro berfirmware **2026-12-16** atau lebih baru, editor kurva
menampilkan pembacaan langsung dari modul di baris **Terbaca sekarang**: ohm
untuk sender CLT dan FUEL, mV untuk input UIN. Pembacaan ini hanya muncul bila
modul M-Link terdeteksi di bus CAN.

- **Sender terputus: pin tidak membaca apa pun** berarti tidak ada sender yang
  tersambung ke pin itu, atau kabelnya putus.
- **Belum ada bacaan dari modul** berarti dash belum menerima data dari modul.
  Periksa supply dan kabel CAN modul.

Tiap baris kurva punya tombol panah **Pakai nilai sekarang**. Tombol ini
menyalin pembacaan saat itu ke nilai x baris tersebut, lalu nilai y (suhu, %,
dan sebagainya) diisi sendiri. Cara paling mudah mengisi kurva:

1. Taruh sender di titik yang diketahui, misalnya tangki kosong, tangki
   penuh, atau suhu tertentu yang dicocokkan dengan termometer.
2. Tekan panah **Pakai nilai sekarang** di satu baris.
3. Ketik nilai y untuk kondisi itu, misalnya 50 %.
4. Ulangi untuk kondisi berikutnya, lalu simpan.

Update firmware dash ke versi terbaru dulu kalau pembacaan langsung belum
tampil.

Layar M-Link juga bisa dibuka dari **Custom Channels → Preset modul → M-Link**
(DashTune 1.2.34).

### Gauge dash dari CLT dan FUEL

Dengan protokol ECU selain M-Link, layar M-Link di DashTune 1.2.33 atau lebih
baru punya kartu **Gauge dash** dengan dua saklar:

- **Coolant temp dari CLT**
- **Fuel level dari FUEL**

Saklar yang dinyalakan membuat dash memakai sender itu, bukan nilai dari ECU.
DashTune menyiapkan satu Custom Channel untuknya sendiri, jadi tidak ada CAN ID
yang perlu diketik.

1. Atur dulu kurva sender di **Kurva input**, minimal 2 titik. Kurva CLT harus
   menghasilkan °C, kurva FUEL 0–100 %. Selama kurva belum ada, barisnya
   menulis "Atur kurva CLT dulu" (atau FUEL); ketuk untuk membuka kurvanya.
2. Nyalakan saklarnya.

- Bila kurva sender dihapus, saklarnya ikut mati dan gauge itu kembali memakai
  ECU.
- **Fuel level dari FUEL** juga bisa dipilih di **General Setting → Sumber fuel
  level → Sender FUEL M-Link**. Pilihan ini juga butuh kurva FUEL.
- Bila semua Custom Channel sudah terpakai, DashTune memberi tahu. Hapus satu
  dulu di Custom Channels.
- Dengan protokol M-Link kartu ini tidak muncul, karena sender sudah mengisi
  kedua gauge.

Aturan pemasangan tetap sama: CLT dan FUEL hanya untuk sender yang tersambung ke
modul saja (lihat [Coolant Temperature dan Fuel Level](#coolant-temperature-dan-fuel-level-clt-fuel)).

### GPS dan IMU di dash

Dengan varian GPS, **Setting → GPS** di dash menampilkan sumber **M-Link GPS**,
status fix, jumlah satelit, kecepatan, dan posisi. Kecepatan dari GPS dipakai
dash selama ada fix. Dengan varian IMU, G meter di dash memakai gaya G dari
modul.

### Kecepatan GPS ke ECU rusEFI

Mulai firmware modul **0.6**, varian GPS bisa mengirim kecepatan GPS ke ECU
rusEFI sebagai CAN VSS, misalnya untuk mobil tanpa sensor kecepatan.

1. Update firmware modul ke 0.6 atau lebih baru (lihat
   [Update Firmware Modul](#update-firmware-modul)).
2. Di dash buka **Setting → GPS**, lalu nyalakan **M-Link speed to ECU**.
3. Di TunerStudio, menu **CAN-bus**: nyalakan CAN read dan **Enable CAN VSS**,
   pilih **CAN VSS type** = **BMW E8x/E9x**, dengan scaling 1.0.

- Kecepatan hanya dikirim selama GPS fix. Tanpa fix, ECU membaca tidak ada
  kecepatan.
- Saat mobil diam, kecepatan tetap 0.
- Default mati, dan mati sendiri di protokol ECU OBD-II. Modul juga berhenti
  mengirim bila di bus ada perangkat OBD-II atau sumber kecepatan lain.

!!! note "ECU Mazduino"
    ECU Mazduino dengan firmware terbaru bisa langsung memilih **CAN VSS type
    = M-Link GPS** (lihat [GPS M-Link sebagai Sumber Kecepatan](tunerstudio-canbus.md#gps-m-link-sebagai-sumber-kecepatan)),
    tanpa menyalakan fitur ini.

---

## Update Firmware Modul

1. Mesin mati, kunci kontak ON, dan HP dekat dash.
2. Di DashTune buka **M-Link → Update firmware**. DashTune mengunduh firmware
   terbaru dan mengirimnya lewat dash.
3. Biarkan layar terbuka sampai selesai. Dash tetap jalan; input MLink berhenti
   sekitar setengah menit.

![Update firmware MLink di DashTune](img/mlink/dashtune-id-update.png){ width="260" }

Bila firmware baru gagal berjalan, modul kembali sendiri ke firmware lamanya.
Modul dengan firmware lebih lama dari 0.4 perlu satu kali update lewat USB:
hubungi support Mazduino.

!!! note
    Modul dengan firmware lebih lama dari 0.5 hanya melaporkan versinya saat
    **Kirim GPS dan IMU** aktif. Mulai 0.5, versi selalu terbaca.

---

## Troubleshooting

| Gejala | Periksa |
| :--- | :--- |
| DashTune: "No M-Link found" | Supply 12 V di pin 1 dan ground; kabel CAN H/L tidak tertukar; ada lalu lintas di bus (ECU menyala, atau protokol dash M-Link) |
| Data tidak stabil atau hilang-hilang | Jumlah terminator di bus harus tepat dua |
| Lampu indikator berkedip saat input dipakai sensor | Pastikan fungsi input itu di DashTune adalah **Sensor**, bukan switch |
| RPM dua kali lipat atau setengah | Pulsa per putaran di DashTune |
| GPS tidak fix | Posisi antena; lihat [Antena GPS](#antena-gps) |
| Dua MLink di satu bus | Beri node berbeda, dan nyalakan **Kirim GPS dan IMU** hanya di satu modul |
