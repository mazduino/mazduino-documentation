# WBO Mazduino di Berbagai ECU

Halaman ini berlaku untuk **[WBO CAN Controller](../wbo-can-controller.md)** dan
**[Wideband X1](../wideband-x1.md)**. Keduanya memakai hardware dan firmware yang
sama; X1 adalah generasi kedua dengan konektor DTM. Wiring dan pinout ada di
halaman produk masing-masing.

## Pemakaian per Jenis ECU

### ECU Mazduino

- **Sensors → CAN O2 sensors**: *Enable CAN Wideband* = `yes`, *UEGO type* =
  **RusEFI**. Tipe *AEM X-Series* juga membaca lambda, tetapi status modul
  (suhu sensor, pemanas, pompa) hanya tampil lengkap dengan tipe RusEFI.
- **Sensor type** dan **index** diatur dari **Sensors → rusEFI Wideband Tools**.
- **Update firmware modul** dari ECU lewat bus CAN, dengan tombol
  *Update WBO firmware (built-in image)*. Langkahnya ada di halaman produk.
- **Pump gain** untuk sensor LSU 4.9 non-Bosch diatur dengan
  *Pump gain reduction (all WBO)*, lihat [AFR berayun](#afr-berayun-di-sekitar-lambda-1-sensor-lsu-49-non-bosch).

### ECU rusEFI Lain (misalnya MRE)

- Pakai input wideband CAN rusEFI di ECU, bus CAN **500 kbps**.
- **Jangan** memakai update firmware wideband bawaan ECU tersebut untuk modul
  ini. ECU itu memasang firmware modul standar rusEFI yang tidak cocok dengan
  hardware modul ini.
- **Sensor type** diganti dengan [skrip Lua](#set-tipe-sensor-dari-ecu-rusefi-non-mazduino).
- **Pump gain** diturunkan dengan [skrip Lua](#skrip-lua-pump-gain) atau
  firmware modul varian gain50.
- **Update firmware modul**: WBO CAN Controller dengan [ST-Link](../wbo-can-controller.md#update-dengan-st-link). Wideband X1 hanya dari ECU Mazduino, lihat [catatan X1](#catatan-wideband-x1).

### ECU Lain (misalnya MaxxECU, Haltech)

- Di ECU, pilih input wideband/UEGO lewat CAN dengan tipe **AEM X-Series**.
  Bus CAN **500 kbps**. Modul dengan index 0 mengirim di ID 29-bit `0x180`,
  modul dengan index 1 di `0x181`.
- Bus CAN-nya harus bisa diset **500 kbps**. Sebagian ECU memakai 1 Mbps di bus
  utamanya; pasang modul di bus lain yang bisa 500 kbps.
- Butuh firmware modul **f0-module-v2-2026-12-13** atau yang lebih baru.
- Tanpa ECU rusEFI, modul **menyalakan pemanas sendiri begitu mendapat power**.
  Ambil +12V modul dari sumber yang hanya hidup saat mesin hidup, misalnya
  output relay fuel pump, supaya sensor yang panas tidak terkena air kondensasi
  saat mesin masih dingin.
- ECU tidak bisa mengubah gain pompa. Untuk sensor LSU 4.9 non-Bosch pakai
  firmware modul varian gain50.
- **Index modul** (untuk dua modul di satu bus) dan **update firmware modul**
  dilakukan dari ECU Mazduino, atau untuk WBO CAN Controller dengan
  [ST-Link](../wbo-can-controller.md#update-dengan-st-link). Wideband X1: lihat
  [catatan X1](#catatan-wideband-x1).

### Catatan Wideband X1

Firmware X1 hanya bisa di-update dari ECU Mazduino, lewat bus CAN; X1 tidak
punya akses ST-Link. Di ECU rusEFI lain atau ECU lain, firmware X1 tidak bisa
diganti sendiri, termasuk ke varian gain50. Untuk sensor LSU 4.9 non-Bosch di
ECU seperti itu, pesan X1 dengan firmware gain50 dari pabrik, atau update dengan
ECU Mazduino.

## Set Tipe Sensor dari ECU rusEFI Non-Mazduino

Modul keluar dari pabrik dengan tipe sensor **LSU 4.9**. Di ECU rusEFI selain
Mazduino, Wideband Tools di TunerStudio tidak menampilkan tombol
*Set sensor type*, jadi tipe sensor tidak bisa diganti dari sana. Kalau sensor
yang terpasang **LSU ADV** atau **LSU 4.2**, ganti tipenya dengan skrip Lua di
bawah. Cukup dijalankan sekali, karena tipe sensor tersimpan di modul.

Tanda tipe sensor belum cocok: AFR melompat-lompat dari sangat kaya ke sangat
miskin walaupun mesin stabil, dan status valid-nya sering mati.

1. Download skrip **[wbo_set_sensor_type.lua](../myfiles/wbo/wbo_set_sensor_type.lua)**.
2. Buka skrip dengan text editor dan cek tiga baris di bagian atas:
    - `B`: bus CAN tempat modul tersambung (`1` = CAN1, `2` = CAN2).
    - `T`: `2` untuk LSU ADV (bawaan skrip), `1` untuk LSU 4.2.
    - `D`: ID frame data modul, `0x190` untuk modul dengan index 0 (bawaan
      skrip), `0x192` untuk index 1.
3. Mesin mati, kunci kontak ON. Tutup TunerStudio, lalu sambungkan ECU ke
   **rusEFI console**.
4. Buka tab **Lua Scripting**. Hapus isi editor, salin seluruh isi skrip ke
   editor, lalu tekan **Write to ECU**. Jangan tekan *Burn to ECU*.
5. Tunggu sekitar 5 detik. Di panel pesan console muncul baris berawalan
   `WBO:`:

    | Pesan | Arti |
    | :---- | :---- |
    | `WBO: done, turn the ignition off and on again` | **Berhasil** |
    | `WBO: no answer, check wiring and B` | Modul tidak menjawab: cek kabel CAN dan nilai `B` |
    | `WBO: engine running, stop it` | Mesin hidup: matikan mesin, kunci kontak tetap ON |
    | `WBO: more than one wideband, nothing changed` | Ada lebih dari satu modul di bus: lepas modul lain dulu |
    | `WBO: wideband firmware too old, update it first` | Firmware modul terlalu lama: update firmware modul dulu |
    | `WBO: no data frame, check D` | Data modul tidak terbaca: cek nilai `D` sesuai index modul |
    | `WBO: type is not LSU 4.9 already, nothing changed` | Tipe sensor modul sudah bukan LSU 4.9, tidak ada yang diubah |
    | `WBO: no confirmation, nothing changed` | Modul tidak mengonfirmasi, tidak ada yang diubah |

6. Setelah muncul `WBO: done`, **matikan kunci kontak lalu nyalakan lagi**.
   Modul memakai setelan sensor yang baru, dan skrip hilang dengan sendirinya
   karena tidak di-burn. Skrip Lua lama di ECU, kalau ada, kembali seperti
   semula.

Progres yang sama juga tampil sebagai angka di **Lua: Gauge 1** (6 = selesai),
untuk yang ingin memantau dari TunerStudio.

## AFR Berayun di Sekitar Lambda 1 (Sensor LSU 4.9 Non-Bosch)

**Gejala:** mesin stabil di sekitar stoikiometri, tetapi AFR terus melompat di
kisaran 13–15, dan pump duty di Wideband Tools naik-turun tanpa henti.

**Penyebab:** sensor LSU 4.9 OEM yang bukan buatan Bosch butuh gain kontrol
pompa sekitar setengah dari bawaan. Sensor Bosch LSU 4.9 asli dan LSU 4.2 normal
di gain bawaan dan tidak perlu setelan ini.

Pilih **satu** cara saja:

| ECU | Cara |
| :---- | :---- |
| ECU Mazduino | **Sensors → rusEFI Wideband Tools → Pump gain reduction (all WBO)** = `50`, lalu Burn. Butuh firmware Mazduino Nightly 2026-12-13 atau yang lebih baru |
| ECU rusEFI lain (misalnya MRE) | Skrip Lua [di bawah](#skrip-lua-pump-gain) dengan `G=50` |
| ECU apa saja | Firmware modul varian gain50: WBO CAN Controller di-flash dengan [ST-Link](../wbo-can-controller.md#update-dengan-st-link) (`wideband_f0_module_v2_gain50_with_bl.bin`), Wideband X1 dipesan dengan firmware gain50 dari pabrik ([catatan X1](#catatan-wideband-x1)) |

- **Jangan digabung.** Firmware gain50 ditambah reduction 50 atau skrip Lua
  menghasilkan gain 25%, dan pompa tidak lagi sanggup membaca udara bebas. Gain
  paling rendah 40%.
- Setelan di ECU dan skrip Lua butuh firmware modul 2025-07 atau yang lebih
  baru. Semua release firmware modul di halaman ini sudah memenuhi.
- Gain dari ECU tidak tersimpan di modul: ECU mengirimnya terus selama setelan
  aktif. Mengembalikan setelan ke `0` langsung mengembalikan gain normal.
- Update lewat **Update WBO firmware (built-in image)** di ECU Mazduino
  memasang firmware modul normal. Modul yang sebelumnya memakai firmware gain50
  kembali ke gain normal, jadi di ECU Mazduino lebih baik memakai setelan ECU.

## Skrip Lua Pump Gain

Untuk ECU rusEFI selain Mazduino.

1. Download skrip **[wbo_pump_gain.lua](../myfiles/wbo/wbo_pump_gain.lua)**.
2. `G` di baris atas adalah gain pompa dalam persen: `50` (bawaan skrip) untuk
   sensor non-Bosch, `100` sama dengan tanpa skrip, jangan di bawah `40`. Bus
   CAN mengikuti setelan *Wideband CAN bus* di ECU.
3. ECU hanya menjalankan **satu** skrip Lua. Kalau ECU sudah memakai skrip,
   gabungkan isi skrip ini ke skrip yang ada: hanya boleh ada satu
   `setTickRate` dan satu `function onTick`, dan frame-nya dikirim kira-kira
   sekali per detik.
4. Tempel skrip ke editor Lua di TunerStudio atau di tab **Lua Scripting**
   rusEFI console, lalu **Burn**. Berbeda dengan skrip set tipe sensor, skrip
   ini harus tetap tersimpan karena gain-nya dikirim terus.
5. Console menampilkan `WBO: pump gain 50% on CAN1` (atau CAN2) saat skrip
   mulai berjalan.
