# WBO CAN Controller

## Gambaran Umum

![Mazduino WBO CAN Controller](img/wbo/wbo-can-controller.png)

WBO CAN Controller adalah controller wideband satu channel. Modul ini membaca
sensor wideband Bosch, menghitung nilai lambda/AFR, lalu mengirimkannya ke bus
CAN, sehingga ECU membacanya tanpa memerlukan input analog khusus.

Modul memakai **protokol wideband rusEFI**, jadi hanya bisa dipasangkan dengan
**ECU berbasis rusEFI**, termasuk seluruh lini Mazduino.

Kegunaannya ada dua:

- **Menghemat pin ECU.** Sensor wideband butuh enam kabel dan rangkaian
  pengendali pemanas tersendiri. Dengan modul ini, ECU cukup terhubung ke bus
  CAN yang mungkin sudah terpasang.
- **Menambah sensor kedua.** Untuk mesin dengan dua bank, dua modul bisa
  dipasang di bus yang sama.

Sensor yang didukung: Bosch **LSU 4.9**, **LSU ADV**, dan **LSU 4.2**.

Modul memakai satu konektor **Molex 2x6 (12 pin)** yang membawa power, CAN, dan
seluruh enam kabel sensor.

---

## Pinout Konektor

Konektor Molex 2x6, dilihat dari sisi kabel:

| Baris | Pin 1 | Pin 2 | Pin 3 | Pin 4 | Pin 5 | Pin 6 |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| **Baris 1 (atas)** | Heater+ | CANH | LSU_Un | LSU_Rtrim | LSU_Vm | *kosong* |
| **Baris 2 (bawah)** | +12V | CANL | *kosong* | Heater- | LSU_Ip | GND |

Ringkasnya per fungsi:

| Fungsi | Pin |
| :---- | :---- |
| Power | +12V (Baris 2, Pin 1) dan GND (Baris 2, Pin 6) |
| CAN | CANH (Baris 1, Pin 2) dan CANL (Baris 2, Pin 2) |
| Pemanas sensor | Heater+ (Baris 1, Pin 1) dan Heater- (Baris 2, Pin 4) |
| Sinyal sensor | LSU_Un, LSU_Rtrim, LSU_Vm, LSU_Ip |

> **Perhatikan Heater+ dan +12V.** Keduanya sama-sama Pin 1, hanya beda baris.
> Tertukar berarti pemanas sensor tersambung langsung ke 12V tanpa kendali
> modul, dan sensor akan rusak karena kepanasan. Pastikan baris konektornya
> benar sebelum menyalakan modul.

---

## Wiring Sensor LSU 4.9

![Konektor LSU 4.9](img/wbo/lsu49-connector.png)

Warna kabel di bawah adalah warna standar Bosch LSU 4.9, jadi berlaku untuk
sensor asli maupun konektor penggantinya.

Tabel ini menyambungkan dua konektor yang berbeda, jadi perhatikan kolomnya:
**Pin Sensor** adalah nomor pin di konektor LSU 4.9 milik sensor, sedangkan
**Posisi di Konektor Modul** adalah tujuannya di konektor Molex 2x6 milik WBO
CAN Controller.

| Pin Sensor (LSU) | Warna Kabel | Sinyal | Posisi di Konektor Modul |
| :---- | :---- | :---- | :---- |
| 1 | Merah | LSU_Ip | Baris 2, Pin 5 |
| 2 | Kuning | LSU_Vm | Baris 1, Pin 5 |
| 3 | Putih | Heater- | Baris 2, Pin 4 |
| 4 | Abu-abu | Heater+ | Baris 1, Pin 1 |
| 5 | Hijau | LSU_Rtrim | Baris 1, Pin 4 |
| 6 | Hitam | LSU_Un | Baris 1, Pin 3 |

Nomor pin di kedua sisi tidak berurutan satu sama lain — Pin 1 sensor tidak
menuju Pin 1 modul. Ikuti **warna kabelnya**, jangan mencocokkan nomor pin.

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
perangkat. Kalau modul ini berada di ujung bus, salah satu terminasi ada di
sini; kalau di tengah, tidak perlu terminasi sama sekali.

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
  Update firmware modul dengan ST-Link, jangan dengan update wideband bawaan ECU
  itu.
- **ECU lain** (misalnya MaxxECU, Haltech): pilih tipe *AEM X-Series* di ECU,
  bus CAN 500 kbps, butuh firmware modul f0-module-v2-2026-12-13 atau yang lebih
  baru.
- **AFR berayun di kisaran 13–15** dengan sensor LSU 4.9 non-Bosch: turunkan
  pump gain.

Detail dan skripnya ada di **[WBO Mazduino di Berbagai ECU](firmware/wbo-ecu.md)**.

---

## Update Firmware Modul

Firmware terbaru: **[f0-module-v2-2026-12-13](https://github.com/mazduino/wideband/releases/tag/f0-module-v2-2026-12-13)**

| File | Kegunaan |
| :---- | :---- |
| `wideband_f0_module_v2_with_bl.bin` | **File yang dipakai.** Bootloader dan firmware sekaligus |
| `wideband_f0_module_v2_app.bin` | Firmware saja, tanpa bootloader. Tidak dipakai untuk update biasa |
| `wideband_f0_module_v2_gain50_with_bl.bin` | Varian gain pompa 50% untuk sensor LSU 4.9 non-Bosch, lihat [AFR berayun](firmware/wbo-ecu.md#afr-berayun-di-sekitar-lambda-1-sensor-lsu-49-non-bosch) |
| `wideband_f0_module_v2_gain50_app.bin` | Varian gain50 tanpa bootloader. Tidak dipakai untuk update biasa |
| `SHA256SUMS.txt` | Checksum untuk mengecek file hasil download |

Perubahan dibanding firmware modul sebelumnya:

- ECU tidak lagi menampilkan status *Preheat* untuk modul yang sehat
- Tombol *Ping/Get FW version* di TunerStudio menampilkan versi dan tanggal
  firmware modul
- Tidak ada lagi timeout atau modul macet
- Kalau terjadi error, modul me-restart sendiri lalu kembali normal, tidak
  berhenti di tempat
- Mendukung sensor Bosch LSU 4.9, LSU 4.9 FAE, LSU 4.2, dan LSU ADV
- Varian gain50 untuk sensor LSU 4.9 non-Bosch

Ada tiga cara update:

- **Lewat Racedash, dari aplikasi DashTune.** Cukup HP, kalau di mobil sudah
  ada Racedash M1, M2, atau Racedash Pro di bus CAN yang sama.
- **Lewat ECU, melalui bus CAN.** Tidak perlu alat tambahan. ECU memasang
  firmware modul yang ikut di dalam firmware ECU.
- **Dengan ST-Link.** Memasang file dari halaman release di atas, dan juga bisa
  memperbaiki modul yang tidak bisa dijangkau ECU.

### Update lewat Racedash (DashTune)

Kalau di mobil sudah ada Racedash M1, M2, atau Racedash Pro (M4, M5, M7, M7 Pro),
modul ini bisa diatur dan di-update langsung dari HP. Tidak perlu buka laptop,
tidak perlu ST-Link. Syaratnya DashTune versi terbaru, dash memakai firmware
terbaru (M1 dan M2: **1.8.4** ke atas), dan dash ada di bus CAN yang sama
dengan modul.

Kartu **Wideband** muncul di Beranda DashTune begitu dash mendengar modul ini di
bus CAN.

> **Kalau ECU memakai CAN VSS**: di ECU rusEFI, termasuk Mazduino, yang fitur
> **Enable CAN VSS**-nya menyala (kecepatan kendaraan dibaca dari CAN),
> perintah dari dash ke wideband bisa membuat ECU menghentikan kontrol mesin
> dengan kode **P0606**. Jadi:
>
> - Pindai, Jenis sensor, dan Update hanya dilakukan dengan mesin mati. Dash
>   memang menolak kalau mesin masih hidup.
> - Setelah selesai, matikan lalu nyalakan lagi kunci kontak sebelum
>   menghidupkan mesin.
> - Tidak memakai kecepatan dari CAN? Matikan **Enable CAN VSS** di
>   TunerStudio lalu burn, maka masalah ini tidak akan muncul.
>
> DashTune menampilkan peringatan ini setiap kali sebelum perintah dikirim.

1. Putar kunci kontak ke ON, tapi jangan hidupkan mesin. Buka kartu
   **Wideband**, lalu ketuk **Pindai**. Modul yang terdeteksi tampil lengkap
   dengan ID dan tanggal firmware-nya.
2. Di **Jenis sensor**, pilih sensor oksigen yang terpasang. Setelah disimpan,
   matikan kunci kontak lalu nyalakan lagi supaya setelan barunya terpakai.
3. Ketuk **Update firmware** untuk memasang versi terbaru. Butuh versi
   tertentu, termasuk versi lama? Pakai **Pilih versi**. Pilih **Firmware
   Original**. **Firmware Custom** adalah varian gain50 di tabel atas, pakai
   hanya kalau tim support memintanya.

Firmware modul tersimpan di HP setelah sekali diunduh, jadi update tetap bisa
jalan walaupun di bengkel tidak ada sinyal.

> **Penting**: Fitur ini khusus WBO CAN Controller dari Mazduino. Wideband
> merek lain bisa berhenti bekerja kalau di-update dari sini, karena itu
> DashTune akan menanyakannya dulu. Selama update berjalan, biarkan kunci
> kontak ON dan mesin mati. Kalau update terputus di tengah jalan, nyalakan lagi
> modul, ketuk **Pindai**, lalu **Selesaikan update**.

Setelah selesai, lanjutkan ke [Setelah update](#setelah-update).

### Update lewat ECU (bus CAN)

Cara ini butuh firmware ECU Mazduino Nightly 2026-12-10 atau yang lebih baru.
Nightly 2026-12-10 sampai 2026-12-12 membawa firmware modul f0-module-v2-2026-12-08,
Nightly 2026-12-13 dan yang lebih baru membawa f0-module-v2-2026-12-13 versi
normal (bukan gain50).

Di ECU rusEFI selain Mazduino, **jangan** memakai update firmware wideband
bawaan ECU itu untuk modul ini. ECU tersebut memasang firmware modul standar
yang tidak cocok dengan hardware modul ini. Pakai [ST-Link](#update-dengan-st-link).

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

### Update dengan ST-Link

#### Yang dibutuhkan

- **ST-Link** (ST-Link V2 atau yang lebih baru) dan empat kabel jumper
- **STM32CubeProgrammer** dari situs ST, atau versi command line-nya
  (`STM32_Programmer_CLI`)

#### Langkah update

1. Download `wideband_f0_module_v2_with_bl.bin` dari halaman release di atas.
   Kalau ingin memastikan file tidak rusak, bandingkan checksum-nya dengan isi
   `SHA256SUMS.txt`:
    - macOS/Linux: `shasum -a 256 wideband_f0_module_v2_with_bl.bin`
    - Windows: `certutil -hashfile wideband_f0_module_v2_with_bl.bin SHA256`
2. Sambungkan ST-Link ke header SWD di modul, sesuai label yang tercetak di
   board: **GND**, **3.3V**, **SWDIO**, dan **SWCLK**.
    - ST-Link V2 model dongle memberi power ke modul lewat pin 3.3V, jadi modul
      tidak perlu disambung ke 12V.
    - ST-Link yang pin 3.3V-nya hanya membaca tegangan (misalnya ST-Link
      original di board Nucleo/Discovery) tidak memberi power, jadi nyalakan
      modul dari 12V seperti biasa.
3. Buka STM32CubeProgrammer, pilih **ST-LINK**, port **SWD**, mode
   **Under reset**, lalu **Connect**.
4. Buka tab **Erasing & Programming**, pilih file
   `wideband_f0_module_v2_with_bl.bin`, isi **Start address** `0x08000000`,
   centang **Verify programming** dan **Run after programming**, lalu
   **Start Programming**.

Dengan command line, langkah 3 dan 4 cukup satu perintah:

```
STM32_Programmer_CLI -c port=SWD mode=UR -w wideband_f0_module_v2_with_bl.bin 0x08000000 -v -rst
```

### Setelah update

1. Kalau memakai ST-Link, lepas ST-Link lalu sambungkan modul ke bus CAN dan
   12V seperti biasa.
2. Di **Sensors → rusEFI Wideband Tools**, pilih **Idx 4** lalu tekan
   *Ping/Get FW version*. Versi dan tanggal firmware modul harus muncul.
3. Pilih **Sensor type** sesuai sensor yang terpasang (untuk sensor bawaan
   pilih *Bosch LSU4.9*), lalu tekan *Set sensor type*.
4. **Matikan dan nyalakan lagi modul.** Tipe sensor langsung berlaku, tetapi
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

**TunerStudio menampilkan "ECU stopped engine control" atau P0606
"Unexpected processCanRxSecondVss"**

- Ini terjadi di ECU yang **Enable CAN VSS**-nya menyala, setelah ada perangkat
  di bus yang mengirim perintah ke wideband. Lihat
  [peringatan CAN VSS](#update-lewat-racedash-dashtune).
- Matikan lalu nyalakan lagi kunci kontak, lalu hidupkan mesin seperti biasa.
- Racedash M1 dan M2 dengan firmware sebelum 1.8.4 mengirim perintah itu
  sendiri setiap kunci kontak ON. Update dash ke firmware terbaru lewat
  DashTune.
- Tidak memakai kecepatan dari CAN? Matikan **Enable CAN VSS** di TunerStudio
  lalu burn.

**Update wideband dari Racedash Pro gagal dengan "Tidak berhasil (link)"**

- Di beberapa HP, update firmware wideband lewat Bluetooth dari Racedash Pro
  bisa gagal dengan pesan ini. Update DashTune ke versi **1.2.35** atau lebih
  baru, lalu ulangi update. Kalau update sempat terputus, ketuk **Pindai**,
  lalu **Selesaikan update**.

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

**AFR melompat-lompat antara sangat kaya dan sangat miskin**

- Tipe sensor di modul tidak cocok dengan sensor yang terpasang, misalnya sensor
  LSU ADV dengan modul masih di LSU 4.9. Set tipe sensor lewat Wideband Tools,
  atau dengan [skrip Lua](firmware/wbo-ecu.md#set-tipe-sensor-dari-ecu-rusefi-non-mazduino) di ECU
  rusEFI non-Mazduino.

**AFR berayun di kisaran 13–15 saat mesin stabil di sekitar stoikiometri**

- Sensor LSU 4.9 non-Bosch butuh gain pompa lebih rendah. Lihat
  [AFR berayun di sekitar lambda 1](firmware/wbo-ecu.md#afr-berayun-di-sekitar-lambda-1-sensor-lsu-49-non-bosch).

**AFR selalu menunjukkan sangat miskin (lean)**

- Kebocoran knalpot di antara mesin dan sensor adalah penyebab paling umum
- Pada mesin yang baru dihidupkan, tunggu sampai sensor mencapai suhu kerja

**Sensor cepat rusak berulang kali**

- Periksa sudut pemasangan; kondensasi adalah penyebab paling sering
- Periksa jenis bahan bakar yang dipakai
