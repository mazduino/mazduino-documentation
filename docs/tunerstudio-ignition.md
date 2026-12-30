# Menu Ignition

Menu **Ignition** berisi semua pengaturan pengapian: tabel timing, koreksi timing dari suhu, dwell coil, output coil, dan knock control. Menu ini ada di tombol **Ignition** pada baris menu atas TunerStudio.

Pengaturan trigger (CKP/CMP, Trigger Angle Advance) tidak ada di sini, tapi di menu Setup. Lihat [Setup → Trigger](tunerstudio-setup.md#trigger). Timing yang benar di tabel tidak ada artinya kalau trigger offset belum dicek dengan timing light.

<a id="ignition-menu-overview"></a>

## Isi Menu

| Item | Fungsi |
|---|---|
| [**Ignition advance**](#ignition-advance) | Tabel timing utama (RPM x load) |
| [**Second Ignition Table**](#second-ignition-table) | Tabel timing kedua, dipilih dengan switch atau blend |
| [**CLT timing correction**](#clt-timing-correction) | Koreksi timing dari suhu mesin |
| [**IAT timing correction**](#iat-timing-correction) | Koreksi timing dari suhu udara masuk |
| [**Dwell**](#dwell) | Waktu pengisian coil |
| [**Ignition hardware**](#ignition-hardware) | Mode pengapian, firing order, output coil, fixed timing |
| [**Ignition blend tables**](#ignition-blend-tables) | 4 tabel tambahan timing (map switching) |
| [**Cylinder ign trims**](#cylinder-ign-trims) | Koreksi timing per silinder |
| [**Multispark**](#multispark) | Beberapa spark per siklus di RPM rendah |
| [**Knock Control**, **Max knock retard**, **Knock sensor gain**](#knock-control) | Deteksi knock dan respon retard (hanya board dengan input knock) |

Ignition advance sampai Dwell, Multispark, dan blend tables abu-abu selama **Spark** di Ignition hardware masih **disabled**.

---

<a id="ignition-timing-table"></a>

## Ignition Advance

**Ignition → Ignition advance**

![Ignition advance](img/tunerstudio/ignition-advance.jpg)

Tabel timing utama dalam derajat BTDC. Sumbu X = RPM, sumbu Y = load (default MAP dalam kPa). Ukuran 16x16, atau 32x32 pada board BIGFUEL.

!!! note
    Angka di screenshot berasal dari project contoh, bukan rekomendasi. Timing sangat tergantung desain mesin, kompresi, dan bahan bakar.

- **Indikator di atas tabel**: **Using normal ignition table**, atau **Using idle ignition table** saat mesin idle dan **Separate idle ignition table** (menu Idle) aktif. Saat indikator itu hijau, perubahan di tabel ini tidak berpengaruh ke idle. Lihat [Idle Ignition Advance](tunerstudio-idle.md#idle-ignition-advance).
- **Override ignition table load axis**: mengganti sumbu Y: **None** (load default), **MAP**, **TPS**, **Acc Pedal**, atau **Cyl Filling %**. Untuk mesin Alpha-N tanpa MAP, pilih **TPS**. Kalau tidak yakin, biarkan **None**. Field yang sama ada di Ignition hardware.

### Panduan Mengisi

- **Area boost** (MAP di atas 100 kPa): timing konservatif untuk mencegah knock. Naikkan sedikit demi sedikit sambil memantau knock.
- **Area load rendah / cruise**: timing paling advance, misalnya 30-40°, karena campuran lean terbakar lebih lambat.
- **Area deselerasi**: timing rendah atau negatif hanya untuk efek burble, dan sebaiknya hanya di area yang fuel-nya di-cut oleh DFCO, supaya tidak membuang bahan bakar.
- **RPM tinggi**: timing biasanya naik dari mid-range lalu mendatar.
- Mulai dari tabel yang aman, lalu tambah timing bertahap. Tambahan timing yang tidak menambah tenaga hanya mendekatkan mesin ke knock.

---

## Second Ignition Table

**Ignition → Second Ignition Table**

Tabel timing kedua yang **menggantikan** tabel utama, untuk dua map yang benar-benar berbeda (misalnya bensin dan E85, atau map harian dan balap). Dipilih dengan switch digital (**Second Ignition table input pin**) atau dicampur bertahap lewat **Blend parameter** dan kurva bias.

Penjelasan lengkap, termasuk catatan firmware lama, ada di [Second VE Table dan Second Ignition Table](tunerstudio-examples.md#second-ve-table-dan-second-ignition-table).

---

## CLT Timing Correction

**Ignition → CLT timing correction**

![CLT timing correction](img/tunerstudio/ignition-clt-correction.jpg)

Dialog berjudul **Warmup timing correction**. Tabel 5x5 dalam derajat yang **ditambahkan** ke timing: sumbu X = suhu CLT, sumbu Y = ignition load.

- Nilai positif = timing advance, negatif = timing retard. 0 = tidak ada koreksi (seperti di screenshot).
- Mesin dingin biasanya boleh sedikit lebih advance untuk idle dan respon yang lebih baik saat warm-up.
- Mesin terlalu panas (misalnya di atas 100 °C) bisa diberi sedikit retard sebagai pengaman knock.

## IAT Timing Correction

**Ignition → IAT timing correction**

Tabel 8x8 yang sama konsepnya dengan CLT, tapi sumbu X = suhu udara masuk (IAT). Dipakai terutama pada mesin turbo atau intake yang menyedot udara panas: kurangi timing saat IAT tinggi, terutama di load tinggi.

---

<a id="dwell-configuration"></a>

## Dwell

**Ignition → Dwell**

![Dwell](img/tunerstudio/ignition-dwell.jpg)

Dwell adalah lama coil diisi sebelum spark. Terlalu pendek membuat spark lemah dan misfire di RPM tinggi atau beban tinggi. Terlalu panjang membuat coil dan driver panas, sampai rusak.

!!! note "Dwell bisa diubah di TunerStudio"
    Dwell bawaan firmware adalah base map, yaitu nilai awal. Sesuaikan dengan
    data coil Anda:

    1. Pastikan tegangan aki di TunerStudio sama dengan multimeter. Kalau beda,
       [kalibrasi dulu](kalibrasi-tegangan-aki.md). Di Mini 6CH v1.0–v1.3,
       pilih dulu pin tegangan aki (**vBatt ADC input**).
    2. Dwell saat mesin jalan: **Ignition → Dwell → Dwell time base**.
    3. Koreksi tegangan aki: **Ignition → Dwell → Dwell voltage correction**.
    4. Dwell saat cranking: **Cranking → Cranking settings → Fixed Cranking
       Dwell**. Nilai ini tidak kena koreksi tegangan aki.

!!! info "Nilai bawaan mulai Nightly 2026-12-29-2"
    Tune baru atau tune yang di-reset di [Nightly 2026-12-29-2](mazduino-flasher.md#nightly-2026-12-29-2)
    berisi:

    - Dwell saat mesin jalan: **3 ms** pada 14 V.
    - Dwell saat cranking: **4 ms**.
    - Koreksi tegangan aki:

    | Tegangan aki | 8 V | 9 V | 10 V | 11 V | 12 V | 13 V | 14 V | 15 V |
    |---|---|---|---|---|---|---|---|---|
    | Pengali | 1,60 | 1,46 | 1,34 | 1,24 | 1,14 | 1,06 | 1,00 | 0,92 |
    | Dwell jalan (ms) | 4,80 | 4,38 | 4,02 | 3,72 | 3,42 | 3,18 | 3,00 | 2,76 |

    Tune yang sudah disimpan tetap memakai nilainya sendiri.

!!! warning "Isi dwell sesuai data coil"
    Nilai bawaan belum tentu aman untuk coil Anda. Isi dwell sesuai data coil
    sebelum tes pertama. Kalau tegangan aki tidak terbaca atau salah, dwell
    jalan bisa mencapai 4,8 ms.

**Dwell time base** (kurva atas): dwell dalam ms terhadap RPM, 8 titik.

**Dwell voltage correction** (kurva bawah): pengali dwell terhadap tegangan aki. 1.00 = tanpa koreksi. Saat tegangan rendah (misalnya saat cranking) coil butuh waktu lebih lama untuk terisi, jadi pengali di atas 1.00. Saat tegangan tinggi, pengali di bawah 1.00 supaya coil tidak terlalu panas.

Nilai di screenshot berasal dari project contoh, bukan nilai bawaan dan bukan spesifikasi coil Anda.

Tips:

- Ikuti data coil. Tanpa data, jangan mulai dengan nilai bawaan. Lihat
  [FAQ Pengapian](faq-pengapian.md#berapa-dwell-yang-benar).
- Kalau dwell harus diturunkan di RPM tinggi, turunkan bertahap dan cek misfire di log.
- Coil terasa sangat panas setelah idle beberapa menit = dwell terlalu panjang.

---

<a id="ignition-settings"></a>

## Ignition Hardware

**Ignition → Ignition hardware**

![Ignition hardware](img/tunerstudio/ignition-hardware.jpg)

### Pengaturan Dasar

| Field | Keterangan |
|---|---|
| **Spark** | **enabled** untuk menyalakan pengapian. Menu timing abu-abu selama disabled. |
| **Mode** | **Single Coil** (distributor), **Individual Coils** (satu coil per silinder, butuh mode sequential dengan sensor cam), **Wasted Spark** (dua silinder berpasangan menyala bersamaan, tidak butuh sensor cam), **Two Distributors**. |
| **Spark hardware latency correction** | Kompensasi delay dalam µs. Menaikkan nilai ini **meng-advance** timing. Biarkan 0 kecuali timing light menunjukkan selisih yang naik seiring RPM. |
| **Individually wired Wasted Spark** | Muncul pada mode Wasted Spark. **yes** kalau setiap silinder punya coil sendiri (COP) yang dikabel ke output masing-masing, tapi tetap dijalankan wasted spark. |
| **Override ignition table load axis** | Sama dengan field di Ignition advance. |
| **Timing Mode** | **dynamic** = timing dari tabel. **fixed** = timing dikunci ke **Fixed Timing**. |
| **Fixed Timing** | Aktif saat Timing Mode = fixed. |

### Cek Timing dengan Timing Light

1. Set **Timing Mode** = **fixed** dan **Fixed Timing** misalnya 10°. Burn.
2. Hidupkan mesin dan arahkan timing light ke tanda timing di pulley.
3. Kalau tanda tidak di 10°, ubah **Trigger Angle Advance** di [Setup → Trigger](tunerstudio-setup.md#trigger) sampai pas.
4. Kembalikan **Timing Mode** ke **dynamic** dan burn.

Selama Timing Mode = fixed, semua koreksi timing tidak dipakai, termasuk Timing while active dari Rotational Idle.

### Ignition Outputs

- **Firing order**: pilih sesuai mesin. Firmware yang mengatur urutan pengapian.
- **Ignition Output Mode**: biarkan **default**. Mode inverted bisa membuat coil menyala terus dan terbakar. Hanya ubah kalau modul coil memang butuh sinyal terbalik.
- **Ignition Cylinder 1..N**: output coil per silinder. Wire setiap output ke silinder yang namanya sama, bukan ke urutan firing order. Pin sudah ter-preset per board. Lihat halaman board Anda untuk label konektornya.

Pada **Wasted Spark** tanpa Individually wired, hanya output silinder pertama dari tiap pasangan yang muncul. Contoh 4 silinder 1-3-4-2: **Ignition Cylinder 1** (silinder 1 dan 4) dan **Ignition Cylinder 3** (silinder 3 dan 2). Cylinder 2 dan 4 abu-abu, seperti di screenshot.

---

## Ignition Blend Tables

**Ignition → Ignition blend tables → Ignition blend 1-4 bias / Ignition blend table 1-4**

Empat tabel tambahan yang **ditambahkan** ke timing utama, untuk map switching (misalnya +3° saat memakai bahan bakar oktan tinggi).

- **Ignition blend N bias**: pilih **Blend parameter** (sumber, misalnya input analog atau posisi switch), lalu isi kurva bias 0-100%. Contoh dari dialog: nilai +10 di tabel dengan bias 50% menambah 5° timing.
- **Y axis override**: mengganti sumbu Y tabel blend. Isi Zero untuk memakai load biasa.
- **Ignition blend table N**: abu-abu sampai Blend parameter diisi.

Cara kerja bias dan contohnya ada di [Map Switching dan Second Table](tunerstudio-examples.md#blend-table). Untuk switch beberapa posisi dari satu input analog, lihat [Analog Multi-Switch](firmware/analog-multi-switch.md).

---

<a id="cylinder-individual-trims"></a>

## Cylinder Ign Trims

**Ignition → Cylinder ign trims → Ignition trim cyl 1..N**

Tabel 4x4 (RPM x load) per silinder, dalam derajat, -25 sampai +25. Dipakai untuk menyamakan silinder yang lebih cepat knock, misalnya silinder yang paling panas. Item hanya muncul sampai jumlah silinder mesin.

Biarkan 0 kecuali ada data per silinder (knock per silinder atau EGT per silinder) yang menunjukkan perbedaan.

---

<a id="advanced-ignition-features"></a>
<a id="multispark-configuration"></a>

## Multispark

**Ignition → Multispark**

Menembakkan beberapa spark tambahan per siklus di RPM rendah, untuk idle yang lebih stabil pada mesin yang susah terbakar.

!!! warning
    Dialog memperingatkan multispark bisa membuat komponen pengapian terlalu panas. **Tidak disarankan untuk distributor atau wasted spark.**

| Field | Keterangan |
|---|---|
| **Enable multiple sparks** | Nyalakan fitur. Field lain abu-abu selama **no**. |
| **Maximum engine speed** | Multispark mati di atas RPM ini (maksimal 3000). |
| **Fire sparks for this angle duration** | Batas sudut setelah spark utama. Contoh dari help: timing 30° BTDC dan nilai 45 = tidak ada spark tambahan setelah 15° ATDC. |
| **Maximum extra spark count** | Jumlah spark tambahan, 1-5, tidak termasuk spark utama. |
| **Spark duration** | Waktu tunggu spark selesai sebelum coil diisi lagi. |
| **Subsequent spark dwell** | Dwell untuk spark tambahan. Dwell spark utama tetap dari tabel Dwell. |

---

<a id="knock-control-system"></a>

## Knock Control

**Ignition → Knock Control**, **Max knock retard**, **Knock sensor gain**

Menu knock hanya muncul pada board yang firmware-nya punya software knock:

| Board | Menu knock | Catatan |
|---|---|---|
| Mazduino LITE | Tidak ada | |
| Mazduino Compact | Ada | Input knock tersedia |
| Mazduino Mini 6CH | Ada | Input knock tersedia |
| Mazduino Core | Ada | **Default off.** Konektor 48-pin tidak membawa input knock keluar, jadi biarkan off. Tune lama yang sudah on tetap on. |
| Mazduino Mega100 | Ada | Pin knock dipakai untuk MAP pada pinout Speeduino v0.4, jadi biarkan off |
| Mazduino Mega100-512 | Tidak ada | |

### Knock Control (Software Knock)

**Sense**:

- **Knock sensing**: enabled untuk menyalakan. Field lain abu-abu selama disabled.
- **Cylinder Bore**: diameter silinder dalam mm, dipakai untuk memperkirakan frekuensi knock.
- **Estimated Knock Frequency**: kalau diisi lebih dari 0, nilai ini yang dipakai dan Cylinder Bore diabaikan.
- **Detection mode**: **first harmonic** atau **second harmonic**. Second harmonic biasanya derau latarnya lebih kecil.
- **Detection Window Start** dan **Sampling Duration**: jendela sudut tempat sinyal knock dibaca.
- **Select the nearest sensor for each cylinder**: sensor terdekat untuk tiap silinder.

**Response**:

- **Retard Aggression**: persentase timing yang dikurangi setiap ada knock. Saran dari help: 5% (ringan), 10% (turbo / kompresi tinggi), 15%, sampai 20%.
- **Retard Reapply Rate**: kecepatan timing dikembalikan setelah knock (deg/s).
- **Fuel Trim Aggression**, **Fuel Trim Reapply Rate**, **Fuel Trim**: tambahan bahan bakar saat knock, kecepatan pengembaliannya, dan batas maksimalnya.
- **Suppress Min Tps**: di bawah TPS ini, semua respon knock dimatikan.

**Engine Knock Threshold RPM Based**: kurva ambang knock terhadap RPM. Rekam log level knock di berbagai RPM tanpa knock, lalu set ambang sedikit di atas derau latar.

Knock spectrogram tidak ada di firmware Mazduino (dihapus untuk memberi Lua lebih banyak memori). Deteksi knock, channel level knock, dan knock retard tetap jalan.

### Max Knock Retard

Tabel 6x6 (RPM x load): retard maksimal dalam derajat yang boleh diberikan knock control, 0-30°.

### Knock Sensor Gain

Tabel gain per silinder dalam dB (RPM x load). Muncul setelah Knock sensing enabled. Dipakai untuk menyamakan silinder yang jauh dari sensor.

---

<a id="troubleshooting-ignition-issues"></a>

## Masalah Pengapian? Cek Ini

**Tidak ada spark sama sekali**

1. **Spark** di Ignition hardware = enabled, dan tune sudah di-burn.
2. RPM terbaca saat cranking. Kalau RPM 0, masalahnya di trigger, lihat [Setup → Trigger](tunerstudio-setup.md#trigger).
3. **Ignition Cylinder** terisi pin, bukan NONE.
4. **Mode** Individual Coils tanpa sensor cam yang tersinkron tidak akan menembak. Coba Wasted Spark dulu.

**Misfire, idle kasar, akselerasi berat**

- Cek timing aktual dengan timing light (fixed timing) dibanding timing yang diperintahkan.
- Dwell terlalu pendek untuk coil yang dipakai.
- Firing order atau kabel output tertukar antar silinder.
- Nilai tabel timing tidak wajar di area yang sedang dipakai.

**Coil panas atau rusak**

- Dwell terlalu panjang, terutama di RPM tinggi atau tegangan tinggi. Cek kurva voltage correction.
- **Ignition Output Mode** tidak default.
- Multispark aktif pada wasted spark atau distributor.

**Knock terbaca palsu atau tidak terbaca**

- Ambang knock terlalu rendah atau terlalu tinggi dibanding derau latar di log.
- Sensor knock longgar, kabel tidak berpelindung, atau board tidak membawa input knock (lihat tabel board di atas).
- Timing terlalu advance di area boost.

---

## Rekomendasi Sesuai Pemakaian

- **Harian**: timing konservatif, prioritaskan idle halus dan tidak ada knock. Aktifkan knock control kalau board punya input knock.
- **Performa / balap**: tambah timing bertahap dengan logging terus-menerus, dan pakai komponen pengapian yang sesuai.
- **Turbo / supercharger**: timing konservatif di area boost, aktifkan koreksi IAT, dan beri margin aman lebih besar.
