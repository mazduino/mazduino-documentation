# Map Switching: Second Table dan Blend Table

Dengan map switching, satu ECU bisa memakai lebih dari satu map. Contohnya map
harian dan map balap, bensin dan E85, atau timing yang dikurangi di gigi 1.

Ada dua cara, dan keduanya bisa dipakai bersamaan:

| | **Second table** | **Blend table** |
| :--- | :--- | :--- |
| Fungsi | **Mengganti** tabel utama dengan tabel kedua | **Menambah atau mengurangi** sedikit dari tabel utama |
| Cocok untuk | Dua map yang benar-benar berbeda | Koreksi kecil di kondisi tertentu |
| Dipilih dengan | Switch ON/OFF (switch fisik atau CAN Switch), atau nilai sensor | Nilai sensor (misalnya gigi, suhu, Ethanol %) |
| Tersedia untuk | VE dan Ignition | VE, Ignition, Target AFR, Boost |

## Isi Halaman

- [Second table: pindah map dengan switch](#second-ve-table-dan-second-ignition-table)
- [Second table: campur bertahap dari sensor](#second-table-blend)
- [Blend table: koreksi kecil dari tabel utama](#blend-table)
- [Contoh pemakaian](#contoh)
- [Kalau tidak bekerja](#troubleshooting)

## Second table: pindah map dengan switch {#second-ve-table-dan-second-ignition-table}

ECU punya dua tabel kedua:

- **Second VE Table**: bahan bakar, di menu **Fuel → Second VE Table**.
- **Second Ignition Table**: timing, di menu **Ignition → Second Ignition
  Table**.

Di Mazduino Tuner: **Tuning → Extra fuel tables → Second fuel table** dan
**Tuning → Extra ignition tables → Second ignition table**.

Saat switch **ON**, ECU memakai tabel kedua sepenuhnya. Saat switch **OFF**,
ECU kembali ke tabel utama.

### Langkah setting

1. Buka **Fuel → Second VE Table**, isi:

    | Field | Isi |
    | :--- | :--- |
    | **Second VE table input pin** | Pin switch, atau **CAN Switch N** kalau dari dash |
    | **Second VE table input mode** | Lihat tabel di bawah |
    | **Blend parameter** | **Zero** |

2. Buka **Ignition → Second Ignition Table**, isi sama: **Second Ignition
   table input pin**, **Second Ignition table input mode**, dan **Blend
   parameter** = Zero.
3. Isi tabel kedua. Awalnya isinya salinan tabel utama, jadi ubah bagian yang
   perlu berbeda saja.
4. **Burn**. Tidak perlu mematikan ECU.

Pilihan **input mode**:

| Switch | Input mode |
| :--- | :--- |
| Switch fisik yang menghubungkan pin ke ground saat ON | **INVERTED PULLUP** |
| CAN Switch dari Racedash Pro atau perangkat CAN lain | **DEFAULT** |

- Fuel dan ignition **boleh memakai switch yang sama**, jadi satu tombol
  memindahkan keduanya. Boleh juga hanya salah satu (misalnya timing saja).
- Tabel kedua punya sumbu RPM dan load sendiri. Kalau sumbu tabel utama
  diubah, sumbu tabel kedua tidak ikut berubah.

### Pakai tombol di Racedash Pro

Siapkan dulu satu switch di dash dan satu baris di **CAN Switch inputs**,
seperti di [Switch Panel Racedash Pro](racedash-switch-panel-ecu.md). Untuk
tombol ini:

- Mode di dash **SWITCH**, supaya tekan sekali ON dan tekan lagi OFF.
- Di CAN Switch inputs: **Timeout** 1.0 dan **Default value** 0. Kalau dash
  mati atau kabel CAN lepas, ECU kembali ke tabel utama.
- Contoh alamat yang belum dipakai tombol bawaan: CAN ID `0x100`, Byte 1,
  Bit 2.

### Cek tabel yang aktif

Di dialog Second VE Table dan Second Ignition Table ada indikator yang
menunjukkan tabel yang sedang dipakai: **Primary VE table** atau **Second VE
table**, dan **Primary Ignition table** atau **Second Ignition table**.

### Hal yang perlu diperhatikan

- **Perpindahan langsung, tanpa transisi.** Kalau switch dipindah saat gas
  terbuka lebar dan isi kedua tabel jauh berbeda, mesin bisa tersentak.
  Pindahkan switch saat beban ringan, atau buat kedua tabel tidak terlalu
  jauh berbeda.
- **Saat idle**: kalau **Separate idle VE table** atau **Separate idle
  ignition table** di menu Idle aktif, tabel idle tetap dipakai saat idle.
  Perbedaan dua map baru terasa saat gas dibuka.
- **Koreksi lain tetap berlaku**: koreksi suhu, blend table, dan lainnya tetap
  ditambahkan ke tabel yang aktif.
- Kalau dialog tidak muncul, cek apakah injeksi (untuk VE) atau pengapian
  (untuk Ignition) sudah diaktifkan.

!!! note "Firmware lama"
    - Sebelum Nightly 20 November 2026: switch tabel kedua tidak terbaca dengan
      benar, tabel tidak berpindah walaupun switch ON.
    - Sebelum Nightly 21 November 2026: Burn tabel kedua saat mesin hidup
      membuat mesin mati. Burn hanya saat mesin mati.

    Update firmware ke versi yang lebih baru.

## Second table: campur bertahap dari sensor {#second-table-blend}

Tanpa switch, tabel kedua juga bisa dicampur bertahap dengan tabel utama
mengikuti nilai sebuah sensor. Contoh paling umum: sensor flex fuel, supaya
map berpindah pelan-pelan dari bensin ke E85 sesuai kadar ethanol.

1. Kosongkan **input pin** (isi NONE).
2. Pilih sensornya di **Blend parameter**, misalnya **Ethanol (Flex) %**.
3. Isi kurva **blend bias**: berapa persen tabel kedua dipakai di setiap nilai
   sensor.

| Bias | Hasil |
| :---: | :--- |
| 0% | Tabel utama saja |
| 50% | Nilai tengah antara tabel utama dan tabel kedua |
| 100% | Tabel kedua saja |

Contoh kurva untuk flex fuel: Ethanol 10% → bias 0%, Ethanol 85% → bias 100%.

Kalau input pin diisi dan switch ON, tabel kedua dipakai penuh dan kurva bias
diabaikan.

## Blend table: koreksi kecil dari tabel utama {#blend-table}

Blend table tidak mengganti tabel utama. Isinya hanya **tambahan atau
pengurangan** yang diberikan ke tabel utama di kondisi tertentu.

| Blend table | Menu | Isi tabel berarti |
| :--- | :--- | :--- |
| VE blend 1–4 | **Fuel → VE blend tables** | % VE: `+5` = VE naik 5%, `-5` = turun 5% |
| Ignition blend 1–4 | **Ignition → Ignition blend tables** | Derajat timing: `+2` = advance 2°, `-2` = retard 2° |
| Target AFR adder 1–2 | **Fuel → Target AFR adder tables** | Tambahan target AFR |
| Boost blend | **Advanced → Boost blend tables** | Tambahan duty atau target boost |

### Langkah setting

1. Buka dialog pengaturan blend (misalnya **VE blend 1 settings** atau
   **Ignition blend 1 bias**) dan pilih **Blend parameter**:
   sumber yang menentukan kapan koreksi dipakai, misalnya **Gear
   (detected)**, **CLT**, **Ethanol (Flex) %**, **Vehicle speed** atau **Aux
   Linear 1**. Tabel blend baru bisa diisi setelah Blend parameter dipilih.
2. Isi kurva **bias**: berapa persen isi tabel blend dipakai di setiap nilai
   parameter. 0% = tidak dipakai, 100% = dipakai penuh.
3. Biarkan **Y axis override** = **Zero**, supaya tabel blend memakai sumbu
   load yang sama dengan tabel utama.
4. Isi **blend table N** dengan koreksi yang diinginkan, lalu **Burn**.

Contoh hitungan: isi tabel blend `+10`, bias 50% → yang ditambahkan `+5`.

!!! note "Blend table tidak bisa dipilih langsung dengan switch"
    Blend parameter hanya berisi nilai sensor, bukan switch ON/OFF atau CAN
    Switch. Untuk pindah map dengan tombol, pakai
    [Second table](#second-ve-table-dan-second-ignition-table).

## Contoh pemakaian {#contoh}

### Map harian dan map balap dengan satu tombol

- Tabel utama: map harian.
- Second VE Table dan Second Ignition Table: map balap.
- Input pin kedua tabel: switch yang sama (switch fisik atau CAN Switch dari
  dash).

### Bensin dan E85 otomatis dari sensor flex fuel

- Tabel utama: map bensin. Tabel kedua: map E85.
- Blend parameter kedua tabel: **Ethanol (Flex) %**, dengan kurva bias seperti
  contoh di [atas](#second-table-blend).

### Timing dikurangi di gigi 1

- **Ignition blend 1**, Blend parameter **Gear (detected)**. Deteksi gigi
  harus sudah disetting supaya nilai gigi terbaca.
- Kurva bias: gigi 1 = 100%, gigi 2 ke atas = 0%.
- Isi tabel blend `-3` di area beban tinggi, `0` di area lain.

## Kalau tidak bekerja {#troubleshooting}

1. **Tabel tidak berpindah saat switch ON**:
    - Cek **input pin** dan **input mode** (switch ke ground: INVERTED
      PULLUP; CAN Switch: DEFAULT).
    - Untuk CAN Switch, cek dulu dengan fitur lain atau indikator di dialog
      bahwa switch-nya terbaca. Lihat
      [Kalau tidak bekerja di halaman Switch Panel](racedash-switch-panel-ecu.md#troubleshooting).
    - Firmware lebih lama dari Nightly 20 November 2026: update.
2. **Indikator sudah Second, tapi mesin terasa sama**: tabel kedua masih
   salinan tabel utama, atau mesin sedang idle dengan tabel idle terpisah
   aktif.
3. **Tabel blend abu-abu**: Blend parameter masih Zero.
4. **Blend tidak berpengaruh**: kurva bias masih 0% di nilai parameter saat
   itu, atau tabel blend masih 0 di area RPM dan load yang sedang dipakai.
5. **Perubahan hilang setelah ECU mati**: belum di-**Burn**.
