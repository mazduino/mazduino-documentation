# Wideband X1

## Gambaran Umum

![Mazduino Wideband X1](img/wbo/wideband-x1.jpg)

Wideband X1 adalah controller wideband satu channel. Modul ini membaca sensor
wideband Bosch, menghitung nilai lambda/AFR, lalu mengirimkannya ke bus CAN,
sehingga ECU membacanya tanpa memerlukan input analog khusus.

Modul memakai **protokol wideband rusEFI**, jadi hanya bisa dipasangkan dengan
**ECU berbasis rusEFI**, termasuk seluruh lini Mazduino.

Kegunaannya ada dua:

- **Menghemat pin ECU.** Sensor wideband butuh enam kabel dan rangkaian
  pengendali pemanas tersendiri. Dengan modul ini, ECU cukup terhubung ke bus
  CAN yang mungkin sudah terpasang.
- **Menambah sensor kedua.** Untuk mesin dengan dua bank, dua modul bisa
  dipasang di bus yang sama.

Sensor yang didukung: Bosch **LSU 4.9**, **LSU ADV**, dan **LSU 4.2**.

---

## Spesifikasi

- Satu channel (satu sensor)
- Sensor Bosch LSU 4.9, LSU ADV, dan LSU 4.2
- Komunikasi bus CAN
- 2x konektor DTM4 (CAN bus + power)
- 1x konektor DTM6 (sensor)
- Kabel sensor 1.5 meter, DTM6 ke konektor LSU 4.9 (opsional saat order)

---

## Pinout Konektor DTM4 (CAN Bus + Power)

![Konektor DTM4 Wideband X1 dan konektor kabel, tampak samping](img/wbo/wideband-x1-dtm4-side.png)

![Pinout konektor DTM4 Wideband X1](img/wbo/wideband-x1-dtm4-pinout.png)

Lihat konektor DTM4 di body Wideband X1 dari depan, dengan tab pengunci di atas:
posisi pinnya seperti gambar ini.

Saat merakit kabel sendiri, lihat konektor **male** di ujung kabel dari belakang
(sisi masuk kabel), dengan tab pengunci di atas: posisi pinnya juga seperti
gambar ini.

| Pin | Fungsi |
| :---- | :---- |
| 1 | +12V |
| 2 | Ground |
| 3 | CAN High |
| 4 | CAN Low |

Kedua konektor DTM4 tersambung ke jalur yang sama. Satu konektor ke ECU, dan
konektor lainnya bisa dipakai untuk menyambung bus CAN ke perangkat berikutnya.

---

## Pinout Konektor DTM6 (Sensor)

![Konektor DTM6 Wideband X1 dan konektor kabel, tampak samping](img/wbo/wideband-x1-dtm6-side.png)

![Pinout konektor DTM6 Wideband X1](img/wbo/wideband-x1-dtm6-pinout.png)

Lihat konektor DTM6 di ujung kabel pendek Wideband X1 dari depan, dengan tab
pengunci di atas: posisi pinnya seperti gambar ini.

Saat merakit kabel sensor sendiri, lihat konektor **male** di ujung kabel sensor
dari belakang (sisi masuk kabel), dengan tab pengunci di atas: posisi pinnya
juga seperti gambar ini.

Nomor pin sesuai yang tercetak di konektor DTM6. Warna kabel adalah warna
standar Bosch LSU 4.9, jadi kabel dari konektor sensor bisa diikuti warnanya.

| Pin DTM6 | Sinyal | Warna Kabel Sensor |
| :---- | :---- | :---- |
| 1 | Heater+ | Abu-abu |
| 2 | LSU_Vm (Input) | Kuning |
| 3 | LSU_Ip (Pump) | Merah |
| 4 | LSU_Un (Nernst) | Hitam |
| 5 | Heater- | Putih |
| 6 | LSU_Rtrim (Cal) | Hijau |

Tabel ini dipakai kalau merakit kabel sensor sendiri.

---

## Wiring Power dan CAN

**Power.** Ambil +12V dari jalur yang **ikut mati saat kunci kontak off**,
jangan langsung dari aki. Pemanas sensor menarik arus cukup besar dan akan
mengosongkan aki kalau modul tetap menyala saat mesin mati.

**Ground.** Sambungkan GND ke titik ground yang sama dengan ECU. Ground yang
berbeda antara modul dan ECU membuat pembacaan bergeser dan bisa mengganggu
komunikasi CAN.

**CAN.** CANH dan CANL harus berupa **kabel berpilin (twisted pair)**, dan bus
memerlukan resistor terminasi **120 Ω di kedua ujung** — bukan di setiap
perangkat.

**Wideband X1** dikirim tanpa resistor terminasi. Kalau X1 berada di salah
satu ujung bus, pasang resistor 120 Ω di antara CANH dan CANL di sisi X1,
misalnya di kabel dekat konektor. Kalau X1 berada di tengah bus, tidak perlu
terminasi.

Kesalahan paling umum: memasang terminasi di setiap perangkat. Tiga resistor
120 Ω paralel membuat impedansi bus terlalu rendah dan komunikasi berhenti
total.

---

## Menghubungkan ke ECU dan Dash

Alur datanya bertingkat, satu arah:

```
Sensor LSU 4.9  →  WBO CAN Controller  →  bus CAN  →  ECU Mazduino  →  Dash
```

**Dash tidak membaca modul ini secara langsung.** Yang ditampilkan dash adalah
nilai AFR yang sudah diolah ECU, dikirim lewat protokol ECU seperti data mesin
lainnya. Jadi tidak ada yang perlu dikonfigurasi di sisi dash — begitu ECU
membaca lambda dengan benar, angkanya ikut muncul.

### Setelan di ECU

**Bitrate bus CAN modul ini 500 kbps**, dan bus di sisi ECU harus diset sama.
Bitrate yang berbeda tidak membuat data "sebagian masuk" — sama sekali tidak ada
yang terbaca.

Lalu di bagian konfigurasi lambda sensor:

- **Wideband mode** — pilih mode wideband internal rusEFI, bukan *Analog*. ECU
  yang bukan rusEFI memakai tipe *AEM X-Series*, lihat
  [WBO Mazduino di Berbagai ECU](firmware/wbo-ecu.md)
- **Sensor index** — `0` untuk modul pertama, `1` untuk modul kedua

Dua modul dalam satu bus wajib memakai index yang berbeda. Kalau index-nya sama,
keduanya saling menimpa dan pembacaannya kacau.

### Wideband Tools di TunerStudio

Menu **Sensors → rusEFI Wideband Tools** dipakai untuk mengecek modul, membaca
versi firmware-nya, dan mengatur index serta tipe sensor.

- **Target device HW ID**: pilih **Idx 4**. Modul ini menjawab di HW ID 4.
  Dengan pilihan bawaan *Idx 0*, tombol *Ping/Get FW version*, *Set Index*, dan
  *Set sensor type* tidak sampai ke modul.
- **Ping/Get FW version**: kalau komunikasinya benar, versi dan tanggal
  firmware modul muncul di bawahnya.
- Kalau memakai dua modul, sambungkan **satu per satu** saat mengatur index,
  karena keduanya menjawab di HW ID yang sama.
- **All (broadcast)** mengirim perintah ke semua modul di bus. Pakai hanya
  untuk meng-update modul dengan firmware lama atau modul yang update-nya
  terputus, dan hanya dengan **satu modul** tersambung. Lihat
  [Update lewat ECU](#update-lewat-ecu-bus-can).
- **Update WBO firmware (built-in image)** meng-update modul lewat bus CAN,
  mulai firmware Mazduino Nightly 2026-12-10. Di firmware Mazduino yang lebih lama,
  tombol ini disembunyikan atau mem-flash firmware WBO standar yang tidak cocok
  untuk modul ini, jadi jangan dipakai.

### Pemakaian di ECU Lain dan Pump Gain

- **ECU Mazduino**: semua diatur dari TunerStudio, yaitu tipe *RusEFI*,
  Wideband Tools, dan *Pump gain reduction (all WBO)*.
- **ECU rusEFI lain** (misalnya MRE): tipe sensor dan pump gain lewat skrip Lua.
  Jangan memakai update wideband bawaan ECU itu.
- **ECU lain** (misalnya MaxxECU, Haltech): pilih tipe *AEM X-Series* di ECU,
  bus CAN 500 kbps, butuh firmware modul f0-module-v2-2026-12-13 atau yang lebih
  baru.
- **AFR berayun di kisaran 13–15** dengan sensor LSU 4.9 non-Bosch: turunkan
  pump gain.

**Firmware X1 hanya bisa di-update dari ECU Mazduino**, lewat bus CAN; X1 tidak
punya akses ST-Link. Di ECU rusEFI lain atau ECU lain, firmware X1 tidak bisa
diganti sendiri, termasuk ke varian gain50. Untuk sensor LSU 4.9 non-Bosch di
ECU seperti itu, pesan X1 dengan firmware gain50 dari pabrik, atau update dengan
ECU Mazduino.

Detail dan skripnya ada di **[WBO Mazduino di Berbagai ECU](firmware/wbo-ecu.md)**.

---

## Update Firmware Modul

Firmware modul di-update lewat ECU, melalui bus CAN, tanpa alat tambahan.

### Update lewat ECU (bus CAN)

Cara ini butuh firmware ECU Mazduino Nightly 2026-12-10 atau yang lebih baru.
Nightly 2026-12-10 sampai 2026-12-12 membawa firmware modul f0-module-v2-2026-12-08,
Nightly 2026-12-13 dan yang lebih baru membawa f0-module-v2-2026-12-13 versi
normal (bukan gain50).

1. Sambungkan modul ke bus CAN dan 12V seperti biasa. Mesin mati, kunci kontak
   ON.
2. Buka **Sensors → rusEFI Wideband Tools**.
3. Pilih **Target device HW ID**:
    - **Idx 4** untuk modul yang sudah memakai f0-module-v2-2026-12-08 atau
      yang lebih baru (*Ping/Get FW version* menampilkan versi dan tanggal).
    - **All (broadcast)** untuk modul dengan firmware lama (*Ping* dengan Idx 4
      tidak dijawab), atau modul yang update sebelumnya terputus. Dengan *All*,
      **hanya boleh ada satu modul** di bus: lepas modul kedua dulu.
4. Tekan **Update WBO firmware (built-in image)**. Update butuh sekitar
   4 detik, lalu status menunjukkan **Done**. Jangan matikan kunci kontak selama
   proses berjalan.
5. Lanjutkan ke [Setelah update](#setelah-update).

Kalau status menunjukkan **Failed** dengan Idx 4, belum ada yang terhapus di
modul: ulangi update dengan **All (broadcast)**. Kalau update terputus di
tengah jalan, modul menunggu di bootloader dan hanya menjawab
**All (broadcast)**, jadi ulangi update dengan pilihan itu.

### Setelah update

1. Di **Sensors → rusEFI Wideband Tools**, pilih **Idx 4** lalu tekan
   *Ping/Get FW version*. Versi dan tanggal firmware modul harus muncul.
2. Pilih **Sensor type** sesuai sensor yang terpasang (untuk sensor bawaan
   pilih *Bosch LSU4.9*), lalu tekan *Set sensor type*.
3. **Matikan dan nyalakan lagi modul.** Tipe sensor langsung berlaku, tetapi
   setelan pemanasnya baru berganti setelah modul di-restart.

Kalau LED hijau di modul **berkedip sangat lambat**, artinya pemanas belum
diizinkan oleh ECU, misalnya karena mesin belum hidup. Ini normal: pemanas baru
menyala setelah mesin hidup.

---

## Catatan Penting Sensor Wideband

Sensor LSU 4.9 adalah komponen habis pakai, dan sebagian besar kerusakannya
berasal dari pemasangan, bukan dari umur.

**Posisi pemasangan.** Pasang sensor **minimal 10° di atas garis horizontal**,
dengan ujung sensor mengarah sedikit ke atas. Kalau dipasang mendatar atau
menghadap ke bawah, air hasil kondensasi knalpot akan menggenang di ujung
sensor. Saat pemanas menyala, air itu mendidih seketika dan meretakkan keramik
di dalamnya.

**Jangan menyalakan modul tanpa sensor terpasang di knalpot.** Pemanas yang
menyala di udara terbuka membuat sensor kepanasan karena tidak ada aliran gas
yang mendinginkannya.

**Bahan bakar bertimbal (leaded) merusak sensor.** Timbal melapisi elemen
sensor secara permanen. Untuk mesin balap yang memakai avgas atau bensin
bertimbal, sensor ini tidak cocok dipakai permanen.

**Hindari silikon.** Uap dari sealant RTV, sebagian cairan pembersih, dan
beberapa jenis spray bisa meracuni sensor. Kalau memakai sealant di sistem
knalpot atau intake, pastikan jenisnya *sensor-safe*.

**Pembacaan baru valid setelah sensor panas.** Beberapa detik pertama setelah
modul menyala, angkanya belum bisa dipercaya. Ini normal dan bukan tanda
kerusakan.

---

## Troubleshooting

**Tidak ada data di bus CAN**

- Periksa CANH dan CANL tidak tertukar
- Pastikan terminasi 120 Ω ada di **kedua ujung** bus, bukan di tiap perangkat
- Pastikan bus CAN di ECU diset **500 kbps**
- Pastikan ECU memakai mode wideband rusEFI, dan sensor index-nya cocok
- Ukur tegangan di pin +12V dan GND langsung di konektor modul

**AFR terbaca tapi angkanya tidak masuk akal**

- Cek seluruh enam kabel sensor terpasang di posisi yang benar
- Cek ground modul dan ECU berada di titik yang sama
- Cek tidak ada kebocoran knalpot sebelum posisi sensor; udara luar yang masuk
  membuat pembacaan tampak jauh lebih miskin (lean) dari sebenarnya

**AFR berayun di kisaran 13–15 saat mesin stabil di sekitar stoikiometri**

- Sensor LSU 4.9 non-Bosch butuh gain pompa lebih rendah. Lihat
  [AFR berayun di sekitar lambda 1](firmware/wbo-ecu.md#afr-berayun-di-sekitar-lambda-1-sensor-lsu-49-non-bosch).

**AFR selalu menunjukkan sangat miskin (lean)**

- Kebocoran knalpot di antara mesin dan sensor adalah penyebab paling umum
- Pada mesin yang baru dihidupkan, tunggu sampai sensor mencapai suhu kerja

**Sensor cepat rusak berulang kali**

- Periksa sudut pemasangan; kondensasi adalah penyebab paling sering
- Periksa jenis bahan bakar yang dipakai
