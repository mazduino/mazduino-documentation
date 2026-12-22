# Konfigurasi ECU untuk Racedash

Halaman ini membahas sisi **ECU**-nya: apa yang harus diaktifkan di ECU supaya
datanya sampai ke dash. Untuk pengaturan dash-nya sendiri, lihat
[Racedash Basic](mazduino-racedash.md) atau
[Racedash Pro](mazduino-racedash-pro.md).

## Tiga hal yang menentukan berhasil atau tidak

**1. Dash hanya mendengarkan.** Racedash tidak mengirim apa pun ke bus CAN —
ia menunggu ECU mem-broadcast datanya. Jadi kalau broadcast (dash stream) di
ECU belum diaktifkan, dash tidak akan menampilkan apa-apa meskipun kabelnya
benar. Satu-satunya pengecualian adalah OBD-II, yang memang harus bertanya
lebih dulu.

**2. Kecepatan CAN ditentukan oleh tipe ECU yang dipilih, bukan oleh Anda.**
Begitu tipe ECU dipilih, dash otomatis memakai kecepatan protokol itu dan
kecepatan tersebut tidak bisa diubah sendiri. Kalau ECU Anda diatur di
kecepatan yang berbeda, **dash tidak menerima satu frame pun** — layarnya
kosong, bukan salah nilai. Satu-satunya pengecualian adalah mode **Custom**
pada Racedash Basic, di mana kecepatannya memang Anda yang pilih.

**3. Tipe ECU di dash harus cocok dengan yang dikirim ECU.** Frame Haltech
yang dibaca dengan profil rusEFI tidak akan menghasilkan data yang benar.

## Ringkasan per ECU

| ECU | Racedash Basic | Racedash Pro | Kecepatan |
| :--- | :---: | :---: | :--- |
| rusEFI | Ya | Ya | 500 kbps |
| Haltech | Ya | Ya | **1 Mbps** |
| MaxxECU | Ya | Ya | 500 kbps |
| aRacer | Ya | Ya (firmware 2026-11-30 atau lebih baru) | **250 kbps** |
| Megasquirt | — | Ya (eksperimental, firmware 2026-11-30 atau lebih baru) | 500 kbps |
| ECUMASTER EMU Black | Ya (M2, M3, C1) | Ya | **1 Mbps** |
| Link G4+/G4X/G5 | Ya (M2, M3, C1) | Ya | **1 Mbps** |
| OBD-II (ECU standar) | Ya (M2, M3, C1) | Ya | 500 kbps |
| Speeduino | Ya | Ya | Serial 115200 |

Pada **Racedash Pro**, tipe ECU dipilih dari DashTune atau menu di layar tanpa
ganti firmware. Pada **Racedash Basic** (M1, M2, M3, C1), tipe ECU melekat
pada firmware sesuai pesanan; menggantinya berarti mem-flash firmware protokol
lain lewat DashTune (**Update Firmware** → **Flash protokol lain**), tanpa
mengirim dash balik.
Speeduino memakai firmware Speeduino tersendiri, karena sambungannya serial.

---

## rusEFI

- **Kecepatan CAN:** 500 kbps
- **Yang harus aktif di ECU:** broadcast rusEFI. Pada tune baru broadcast ini
  **mati**, jadi harus dinyalakan dulu. Tanpa broadcast, dash tidak menampilkan
  data apa pun, dan tombol Start Engine tidak berubah menjadi START / CRANK /
  STOP.

### Menyalakan broadcast di Mazduino FW

Di TunerStudio, buka **CAN-bus → CAN Bus Settings** lalu isi:

| Field | Isi |
| :--- | :--- |
| **CAN read enabled** | true (dibutuhkan Switch Panel untuk menerima tombol dari dash) |
| **CAN write enabled** | true |
| **Enable rusEFI CAN broadcast** | true |
| **rusEFI CAN data bus** | first (pilih second hanya kalau dash disambung ke CAN kedua ECU) |
| **rusEFI CAN data base address** | 512 (sama dengan `0x200`). Jangan diubah: dash hanya membaca ID `0x200`–`0x20B` |
| **rusEFI CAN data address type** | 11 bit |
| **rusEFI CAN data period** | biarkan bawaan |
| **CAN dash type** | None |

Di panel **Primary CAN** di halaman yang sama, set **Bitrate** ke **500kbps**.
**Burn**, lalu matikan dan nyalakan ECU.

Di dash, buka **Setting → CAN → ECU Protocol** dan pilih **rusEFI**. Di
DashTune, pilih rusEFI sebagai protokol ECU.

Pada rusEFI versi lain, nama menunya bisa sedikit berbeda, tetapi yang harus
benar tetap sama: CAN aktif, 500 kbps, broadcast menyala, base address `0x200`.

Racedash Basic juga membaca frame bench test rusEFI, sehingga fitur bench
test di dash hanya tersedia pada ECU rusEFI.

## Haltech

- **Kecepatan CAN:** **1 Mbps** — ini yang paling sering terlewat
- **Yang harus aktif di ECU:** broadcast standar Haltech (Haltech CAN), pada
  port CAN tempat dash tersambung. Pada ESP dan NSP, port itu harus dipilih

Haltech adalah satu-satunya protokol yang mengirim data **lampu sein, rem
tangan, dan tekanan ban**, jadi hanya di Haltech ketiga indikator itu bisa
menyala. Pada ECU lain ketiganya memang tidak akan aktif — bukan kerusakan.

## MaxxECU

- **Kecepatan CAN:** 500 kbps
- **Yang harus aktif di ECU:** di MTune, **Settings > CAN Bus > CAN Protocols**,
  set output protocol ke **MaxxECU Default 1.3**

Kalau ECU Anda memakai User Channel untuk sensor tambahan, channel itu bisa
ditampilkan lewat Custom Channel — lihat [bagian Custom](#ecu-yang-tidak-ada-di-daftar).

## aRacer

**Untuk Racedash Basic dan Racedash Pro** (Racedash Pro mulai firmware
2026-11-30). Di Racedash Pro, pilih protokol **aRacer**.

- **Kecepatan CAN:** **250 kbps**

aRacer hanya mengirim kecepatan roda per gardan, sehingga channel roda kanan
depan dan kanan belakang memang tidak terisi.

## Megasquirt

**Untuk Racedash Pro, mulai firmware 2026-11-30. Masih eksperimental**: belum
dicoba dengan ECU Megasquirt asli.

- **Kecepatan CAN:** 500 kbps
- **Yang harus aktif di ECU:** CAN broadcast Megasquirt dengan base ID bawaan:
  **Simplified Dash Broadcast** di `0x5E8` (1512) atau **Advanced Real-Time
  Data Broadcast** di `0x5F0` (1520).

Di dash, pilih protokol **Megasquirt**.

## ECUMASTER EMU Black

**Untuk Racedash Pro dan Racedash Basic M2, M3, C1.** Di Racedash Pro, pilih
protokol **ECUMASTER**. Racedash Basic memakai firmware **ECUMASTER**; kalau splash dash
menampilkan ECU lain, ganti lewat DashTune: **Update Firmware** → **Flash
protokol lain** → **ECUMASTER**.

- **Kecepatan CAN:** **1 Mbps** — nilai bawaan EMU Black
- **Yang harus aktif di ECU:** "EMU stream" dengan **base ID `0x600`** (bawaan
  software EMU)

EMU Black bisa diatur ke 500 kbps, tetapi dash membaca profil ini **hanya pada
1 Mbps**. Kalau ECU Anda terlanjur diatur 500 kbps, kembalikan ke 1 Mbps.

## Link G4+ / G4X / G5

**Untuk Racedash Pro dan Racedash Basic M2, M3, C1.** Di Racedash Pro, pilih
protokol **Link**. Racedash Basic memakai firmware **Link**; kalau splash dash
menampilkan ECU lain, ganti lewat DashTune: **Update Firmware** → **Flash
protokol lain** → **Link**.

- **Kecepatan CAN:** **1 Mbps**
- **Yang harus aktif di ECU:** stream **Generic Dash** di PCLink dengan **CAN ID
  1000**, dan transmisinya harus dinyalakan sendiri — tidak aktif secara bawaan

## OBD-II (ECU standar bawaan mobil)

Tidak ada yang perlu diatur di mobil — dash yang bertanya. Yang perlu
dipastikan justru mobilnya memang mendukung: hanya **OBD-II di atas CAN
(ISO 15765-4, identifier 11-bit, 500 kbps)** yang bisa dibaca, dan data yang
muncul bergantung pada PID yang dijawab mobil Anda.

Baca [batasan OBD-II](mazduino-racedash-pro.md#batasan-obd-ii) sebelum
mengandalkan mode ini.

Pada Racedash Basic, OBD-II bisa dipilih di M2, M3, dan C1, tetapi tidak
di M1.

## Speeduino

Speeduino tidak punya CAN, jadi sambungannya lewat **serial**: pin TX/RX dash
ke secondary serial Speeduino, dengan ground yang sama.

- **Kecepatan:** 115200 baud
- **Yang harus aktif di ECU:** **Secondary Serial** dinyalakan
- **Protokol secondary serial:** **`Generic (Fixed List)`**

Pilihan protokol itu yang paling sering salah, dan salahnya sulit dikenali:

> Kalau dipilih **`Generic (ini File)`**, sambungannya tetap "jalan" — panjang
> datanya benar, tidak ada error, tetapi **semua nilainya salah** karena
> byte order-nya berbeda.

Catatan versi firmware Speeduino:

| Rilis Speeduino | Keterangan |
| :--- | :--- |
| 202402 ke atas | Ada pilihan protokol — pilih **Generic (Fixed List)** |
| 202310 | Selalu mengirim urutan ini File, **tidak bisa dipakai** dengan dash ini |
| 202305 ke bawah | Selalu mengirim fixed list, langsung cocok |

---

## ECU yang tidak ada di daftar

Kalau ECU Anda mem-broadcast data lewat CAN tetapi protokolnya tidak ada di
daftar di atas, datanya masih bisa ditampilkan dengan memetakan sendiri CAN ID,
posisi byte, dan skalanya:

- **Racedash Basic** — pilih protokol **Custom**, lalu susun petanya lewat
  DashTune. Hanya pada mode inilah kecepatan CAN bisa Anda pilih sendiri
  (125 kbps, 250 kbps, 500 kbps, atau 1 Mbps)
- **Racedash Pro** — pakai **Custom Channel** di DashTune. Kanal custom di sini
  menumpang pada protokol yang sedang aktif, jadi kecepatannya tetap mengikuti
  protokol tersebut

Cara ini juga berguna untuk channel tambahan pada ECU yang sudah didukung,
misalnya User Channel MaxxECU atau output CAN cadangan rusEFI.

Kalau data yang Anda inginkan memang tidak diketahui ECU sama sekali — saklar
lampu, sensor tambahan, atau sensor kecepatan roda — data itu bisa dimasukkan ke
bus dengan [CAN IO Extender](can-io-extender.md).

## Kalau dash tidak menampilkan data

| Gejala | Penyebab yang paling sering |
| :--- | :--- |
| Sama sekali tidak ada data | Kecepatan CAN tidak cocok, CANH/CANL tertukar, atau broadcast di ECU belum diaktifkan |
| Sama sekali tidak ada data, kecepatan sudah benar | Terminasi bus: sebuah bus CAN perlu tepat **dua** resistor 120 Ω. Ukur dengan multimeter (lihat [Cek terminasi CAN dengan multimeter](#cek-terminasi-can-dengan-multimeter)); hasil yang benar sekitar 60 Ω |
| Sebagian channel kosong terus | Memang tidak dikirim ECU itu. Setiap ECU punya kumpulan channel berbeda |
| Data muncul tetapi nilainya aneh | Tipe ECU di dash tidak cocok dengan ECU sebenarnya. Pada Speeduino, hampir selalu karena protokol secondary serial-nya `Generic (ini File)` |
| Data sempat muncul lalu hilang | Kabel/ground, atau ECU berhenti broadcast |

Pastikan juga **ground dash dan ground ECU tersambung**. CAN memerlukan acuan
tegangan yang sama di kedua ujungnya.

### Cek terminasi CAN dengan multimeter

Dash tidak bisa mengukur terminasi sendiri; yang bisa hanya multimeter. Cek ini
dilakukan kalau data tidak masuk padahal kecepatan CAN dan broadcast di ECU sudah
benar.

1. Matikan semua power: kunci kontak OFF. Lebih aman lagi, lepas terminal negatif
   aki. Mengukur ohm saat bus bertegangan memberi angka yang salah.
2. Pasang multimeter di mode ohm (Ω), lalu ukur antara **CAN H** dan **CAN L** di
   salah satu konektor, misalnya di konektor dash.
3. Bandingkan hasilnya:

| Hasil ukur | Artinya | Yang dilakukan |
| :--- | :--- | :--- |
| Sekitar **60 Ω** (kira-kira 55–65 Ω) | Benar: dua resistor 120 Ω, satu di tiap ujung | Terminasi bukan masalahnya; lanjut cek kabel, ground, dan setting ECU |
| Sekitar **120 Ω** | Hanya satu terminator | Aktifkan atau pasang terminator di ujung bus yang lain |
| Sekitar **40 Ω** | Tiga terminator | Matikan terminator pada perangkat yang tidak berada di ujung bus |
| Sangat besar atau tidak terbaca | Tidak ada terminator, atau kabel CAN putus | Periksa kabel dan sambungan, lalu pasang terminator di kedua ujung |
| Mendekati **0 Ω** | CAN H dan CAN L korsleting | Cari kabel yang terjepit atau saling menempel |

"Ujung bus" adalah dua perangkat yang paling jauh di sepanjang kabel CAN.
Perangkat di tengah tidak boleh memasang terminator. Bus CAN mobil standar
(OBD-II) sudah punya terminasi sendiri; jangan menambah resistor di sana.
