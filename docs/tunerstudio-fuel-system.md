# Menu Fuel

Menu **Fuel** berisi semua yang menentukan berapa banyak bahan bakar disuntikkan: tabel VE, data injector, target AFR, koreksi suhu, DFCO, closed loop (STFT/LTFT), dan acceleration enrichment. Bahan bakar saat start ada di [Menu Cranking](tunerstudio-cranking.md).

Lokasi: tombol **Fuel** di baris menu atas TunerStudio.

!!! note "Nilai di screenshot"
    Semua screenshot di halaman ini diambil dari project contoh Mazduino LITE. Angka di dalamnya adalah nilai project itu, **bukan rekomendasi** untuk mesin anda.

Beberapa item hanya tampil kalau **Tuning View** (Setup → Vehicle Information) diset **Full**, misalnya Injection hardware, Injector small-pulse correction, Barometric pressure correction dan MAP estimate table. Semua item menu Fuel abu-abu kalau **Injection** belum diset **enabled** (lihat [Injection configuration](#injection-configuration)).

## Isi Menu

- [VE](#ve)
- [VE 3D View](#ve-3d-view)
- [Second VE Table](#second-ve-table)
- [Injector Setup](#injector-setup)
- [Cylinder fuel trims](#cylinder-fuel-trims)
- [Staged injection](#staged-injection)
- [VE blend tables](#ve-blend-tables)
- [Target AFR](#target-afr)
- [Warmup enrichment](#warmup-enrichment)
- [IAT multiplier](#iat-multiplier)
- [Coasting Fuel Cutoff (DFCO)](#coasting-fuel-cutoff-dfco)
- [Fuel Consumption](#fuel-consumption)
- [Short term fuel trim/Closed loop](#short-term-fuel-trimclosed-loop)
- [Long term fuel trims](#long-term-fuel-trims)
- [Target AFR adder tables](#target-afr-adder-tables)
- [Fuel Corrections](#fuel-corrections)
- [TPS Acceleration Enrichment / Wall Wetting AE](#tps-acceleration-enrichment-wall-wetting-ae)
- [Wall wetting AE](#wall-wetting-ae)

---

## VE

**Fuel → VE**

![VE](img/tunerstudio/fuel-ve-table.jpg)

Tabel utama bahan bakar: volumetric efficiency (%) terhadap RPM (sumbu X) dan load (sumbu Y, biasanya MAP dalam kPa).

- **Fuel strategy**: cara ECU menghitung udara yang masuk.
    - **Speed Density**: dari MAP dan IAT. Pilihan umum untuk mesin dengan sensor MAP, NA maupun turbo.
    - **Alpha-N**: dari bukaan throttle (TPS). Untuk mesin individual throttle body atau tanpa sinyal MAP yang stabil.
    - Pilihan lain (MAF, Lua) jarang dipakai di Mazduino.
- **Override VE table load axis**: ganti sumbu Y tabel VE. Biarkan **None** kalau tidak yakin perlu.

Tips:

- Nilai VE yang wajar: sekitar 30–50% di idle, 80–100% di beban penuh mesin NA, bisa di atas 100% saat boost.
- Kalau VE jauh dari kisaran itu, biasanya data injector belum benar: **Injector flow**, deadtime, atau tekanan bensin.
- Ukuran tabel 16x16, atau 32x32 pada [varian BIGFUEL](firmware/bigfuel.md).
- VE Analyze (AutoTune) di TunerStudio butuh INI terbaru. INI lama membuat AutoTune selalu mengurangi bahan bakar walaupun mesin lean. Kalau tabel VE pernah di-tune dengan INI lama itu, kembalikan dari restore point.

## VE 3D View

**Fuel → VE 3D view**

Tabel VE yang sama dalam tampilan 3D. Berguna untuk melihat sel yang "melompat" dibanding tetangganya. Isi tabel tetap sama dengan dialog VE.

## Second VE Table

**Fuel → Second VE Table**

Tabel VE kedua yang **menggantikan** tabel utama, lewat switch (ON/OFF) atau blend bertahap (misalnya dari sensor flex fuel). Cocok untuk dua map yang benar-benar berbeda, misalnya bensin dan E85.

Penjelasan lengkap (pin switch, blend, burn saat mesin hidup, catatan firmware) ada di [Second VE Table dan Second Ignition Table](tunerstudio-examples.md#second-ve-table-dan-second-ignition-table).

## Injector Setup

### Injection configuration

**Fuel → Injector Setup → Injection configuration**

![Injection configuration](img/tunerstudio/fuel-injection-configuration.jpg)

**Injection**

- **Injection**: harus **enabled**, kalau tidak injector tidak pernah menyala.
- **Mode**:
    - **Sequential**: tiap injector menyemprot sesuai firing order. Butuh satu output per injector dan sensor cam (sinkron fase).
    - **Batch**: injector menyemprot berpasangan, dua kali per siklus.
    - **Simultaneous**: semua injector menyemprot bersamaan.
    - **Single Point**: satu injector untuk semua silinder (throttle body injection).
- **Alpha-N uses IAT density correction**: hanya aktif kalau Fuel strategy = Alpha-N.
- **Override VE table load axis** / **Override AFR table load axis**: biarkan **None** kecuali tahu alasannya.
- **Injection timing control mode**: patokan sudut di tabel [Injection Timing](#injection-timing): **End of injection** (default), **Start of injection**, atau **Center of injection**.

**Injector Settings**

- **Injector flow**: flow injector pada tekanan bensin yang dipakai di kendaraan.
- **Injector flow units**: **cc/min** atau **grams per second**.
- **Injector flow compensation mode**:
    - **None**: regulator tekanan bensin memakai referensi MAP (tekanan bensin naik-turun mengikuti vakum).
    - **Fixed rail pressure**: regulator referensi atmosfer (umumnya sistem returnless). Isi **Injector reference pressure**, tekanan saat flow injector diukur.
    - **Sensed Rail Pressure**: ada sensor tekanan bensin. **Fuel rail pressure sensor** baru aktif kalau sensornya sudah diset di menu Sensors.

**Fuel characteristics**

- **Stoichiometric ratio**: 14.7 untuk bensin (E10 sekitar 14.1, E85 sekitar 9.9).
- **E100 stoichiometric ratio**: hanya aktif kalau sensor flex fuel terpasang.

**Experimental settings, do not touch**: biarkan **Use absolute fuel pressure for dead time calculation** = **no**.

### Injection hardware

**Fuel → Injector Setup → Injection hardware**

![Injection hardware](img/tunerstudio/fuel-injection-hardware.jpg)

- **Firing order**: urutan pengapian mesin (misalnya 1-3-4-2).
- **Injection Output 1..n**: pin output injector. Pin sudah diisi sesuai board, misalnya **INJ 1 (PD8)** pada Mazduino LITE. Sambungkan output 1 ke injector silinder 1, output 2 ke silinder 2, dan seterusnya; firmware yang mengatur urutan menyemprot. Lihat halaman board anda, misalnya [Mazduino LITE v0.3](mazduino-lite-v0.3.md).
- **injection Output(s) Mode**: biarkan **default**.
- **Injector Test**: tombol **Injector #1..#n** menyalakan injector satu per satu untuk cek wiring (dengar bunyi klik). **Abort test** menghentikan tes.

!!! warning
    Tes injector menyemprotkan bensin kalau pompa menyala. Cabut soket injector atau matikan pompa kalau hanya ingin cek klik.

**Cylinder bank selection** (hanya di sebagian board) dipakai untuk mesin V dengan dua sensor O2 per bank. Mesin segaris biarkan semua di bank 1.

### Injector deadtime

**Fuel → Injector Setup → Injector deadtime (BatV vs fuel pressure)**

![Injector deadtime](img/tunerstudio/fuel-injector-deadtime.jpg)

Waktu (ms) yang dibutuhkan injector untuk mulai membuka, terhadap tegangan aki (sumbu X) dan tekanan bensin (sumbu Y). Makin rendah tegangan, makin lama deadtime.

- Isi dari data sheet injector anda. Nilai di screenshot adalah contoh project, bukan data injector anda.
- Deadtime yang salah paling terasa di idle dan beban rendah, karena pulsa injector di sana pendek.

### Injection Timing

**Fuel → Injector Setup → Injection Timing**

![Injection Timing](img/tunerstudio/fuel-injection-timing.jpg)

Sudut injeksi (derajat) terhadap RPM dan load. Patokannya mengikuti **Injection timing control mode** (default **End of injection**): sudut negatif = sebelum TDC kompresi silinder itu.

- Nilai **-400** di semua sel adalah default firmware untuk port injection: injeksi selesai 400° sebelum TDC kompresi, sedikit sebelum katup intake membuka.
- Tabel ini hanya berpengaruh di mode **Sequential**. Untuk mulai, biarkan default.

### Injector small-pulse correction

**Fuel → Injector Setup → Injector small-pulse correction**

Koreksi untuk pulsa sangat pendek, di mana flow injector tidak lagi linear. **Small pulse correction mode**: **None** (default), **Polynomial**, atau **Ford (dual slope)**. Biarkan **None** kecuali punya data karakterisasi injector.

## Cylinder fuel trims

**Fuel → Cylinder fuel trims → Fuel trim cyl 1..n**

Tabel koreksi bahan bakar per silinder dalam % (+5 = tambah 5%), terhadap RPM dan load. Item untuk silinder di atas jumlah silinder mesin tidak tampil. Dipakai kalau satu silinder terbukti lebih lean atau rich (dari EGT per silinder atau busi). Biarkan 0 untuk mulai.

## Staged injection

**Fuel → Staged injection**

Untuk injector kedua (secondary) yang ikut menyemprot di beban tinggi. Setelah **Enable** aktif, isi flow injector kedua dan deadtime-nya; item **Staged injection outputs** dan **Staged injection % table** baru tampil setelah itu. Kebanyakan mesin tidak memakai ini.

## VE blend tables

**Fuel → VE blend tables → VE blend 1..4 settings / VE blend table 1..4**

Tabel tambahan yang menambah atau mengurangi VE dalam % terhadap nilai sekarang, dengan bias dari sebuah parameter (misalnya sensor analog atau switch). Tabel blend baru tampil setelah **Blend parameter** diisi. Contoh pemakaian ada di [Map Switching](tunerstudio-examples.md).

## Target AFR

**Fuel → Target AFR** (atau **Target lambda**)

![Target AFR](img/tunerstudio/fuel-target-afr.jpg)

Target campuran udara-bensin terhadap RPM dan load. Dipakai oleh closed loop (STFT/LTFT) dan VE Analyze, juga oleh rumus bahan bakar.

- Menu bernama **Target lambda** kalau **Lambda display** (Setup → Vehicle Information) diset **Lambda**, dan **Target AFR** kalau diset **AFR**.
- Screenshot adalah contoh mesin turbo: 14.7 di vakum, makin rich saat boost (10.7–11.0 di 200–250 kPa). Mesin NA tidak butuh baris di atas 100 kPa.
- Patokan umum: sekitar stoikiometri di idle dan cruise, lebih rich di beban penuh untuk melindungi mesin.

## Warmup enrichment

**Fuel → Warmup enrichment**

![Warmup enrichment](img/tunerstudio/fuel-warmup-enrichment.jpg)

Pengali bahan bakar terhadap suhu coolant (CLT). **1.00** = tanpa koreksi, **1.20** = tambah 20%, **0.80** = kurang 20%.

- Mesin dingin butuh lebih banyak bahan bakar karena bensin kurang menguap. Nilai harus turun ke 1.00 di suhu kerja.
- Atur saat mesin masih dingin, setelah VE di suhu kerja sudah benar.

## IAT multiplier

**Fuel → IAT multiplier**

Pengali bahan bakar terhadap suhu udara masuk (IAT), sama seperti warmup enrichment. Rumus Speed Density sudah menghitung kepadatan udara dari IAT (lihat [Charge temperature estimation](#charge-temperature-estimation)), jadi kurva ini biasanya dibiarkan 1.00.

## Coasting Fuel Cutoff (DFCO)

**Fuel → Deceleration fuel cutoff (DFCO)**

![Fuel Cutoff Settings](img/tunerstudio/fuel-dfco.jpg)

DFCO memutus injeksi saat engine brake, yaitu gas dilepas pada RPM tinggi. Bahan bakar lebih hemat dan engine brake terasa lebih kuat.

Lokasi menu:

- TunerStudio: **Fuel → Deceleration fuel cutoff (DFCO)**
- Mazduino Tuner: **Fuel → Overrun cut**

DFCO hanya aktif kalau **semua** syarat di bawah terpenuhi: CLT, TPS, MAP, RPM, kecepatan kendaraan, dan switch (kalau dipasang). Semua field abu-abu sampai **Enable Coasting Fuel Cutoff** diset **enabled**.

### Enable/Disable Settings

**Enable Coasting Fuel Cutoff**: Mengaktifkan fuel cutoff selama coasting

**No cut below CLT(C)**: DFCO hanya aktif di atas suhu coolant ini. Default 60 °C, jadi mesin yang masih dingin tidak kena cut.

### Activation Thresholds

**RPM cut fuel above**: Fuel di-cut kalau RPM di atas nilai ini. Default 1500 RPM.

**RPM restore fuel below**: Fuel kembali disuntik kalau RPM turun di bawah nilai ini. Default 1300 RPM. Nilai ini harus lebih rendah dari RPM cut, selisihnya mencegah DFCO on-off terus.

**Vehicle speed cut above/restore below**: Batas kecepatan kendaraan untuk cut dan restore. **Kalau tidak ada sensor kecepatan (VSS), isi keduanya 0.** Kalau "cut above" diisi lebih dari 0 tanpa VSS, kecepatan terbaca 0 dan DFCO tidak pernah aktif.

**Cut fuel below TPS(%)**: DFCO hanya aktif kalau TPS (atau pedal, pada ETB) di bawah nilai ini. Default 2%. Cek nilai TPS di gauge saat gas dilepas penuh: TPS yang belum dikalibrasi sering terbaca 3–5% dan DFCO tidak pernah aktif.

**Cut fuel below MAP(kPa)**: DFCO hanya aktif kalau MAP di bawah nilai ini. Default 30 kPa. Saat engine brake MAP biasanya 20–30 kPa. Kalau di mesin anda MAP saat engine brake lebih tinggi, naikkan nilai ini sedikit di atasnya. Tanpa sensor MAP, syarat ini diabaikan.

### Advanced Settings

**Fuel cut delay**: Delay sebelum fuel cutoff engage setelah kondisi terpenuhi. 0 = langsung cut.

**Inhibit closed loop fuel after cut**: closed loop (STFT) berhenti selama sekian detik setelah bahan bakar kembali disuntik, supaya pembacaan O2 yang lean sisa cut tidak dikoreksi.

**Ignition retard during cut**: Timing dimundurkan sebanyak ini (maksimal 30°) selama cut, supaya hentakan saat fuel kembali lebih halus.

**After cut timing ramp-in time**: Waktu untuk mengembalikan timing ke normal setelah fuel kembali disuntik.

### Enable Switch (Opsional)

Switch untuk menyalakan atau mematikan DFCO dari kabin, misalnya saat balap atau saat setting.

- **Switch ON**: DFCO aktif mengikuti semua syarat di atas
- **Switch OFF**: DFCO tidak pernah aktif
- **Pin tidak diisi (unassigned)**: DFCO hanya mengikuti syarat di atas, tanpa switch

**Enable switch pin**: Pin input untuk switch.

**Enable switch pin mode**: Untuk switch yang menghubungkan pin ke ground, pilih **INVERTED PULLUP**: pull-up internal aktif, dan pin yang terhubung ke ground terbaca ON.

!!! note "Firmware sebelum Nightly 20 November 2026"
    Pada firmware lama, pin switch DFCO hanya dibaca tanpa di-setup sebagai input, jadi pull-up atau pull-down dari pin mode tidak aktif dan switch tidak terbaca dengan benar. Update ke firmware Nightly 20 November 2026 atau lebih baru. Kalau belum bisa update, kosongkan pin switch supaya DFCO mengikuti syarat saja.

### DFCO Tidak Aktif? Cek Ini

Tambahkan indikator **`dfcoActive`** ke dashboard, lalu cek satu per satu saat engine brake:

1. **Enable Coasting Fuel Cutoff** aktif dan tune sudah di-burn.
2. **Switch**: kalau pin switch diisi, switch harus ON. Kalau tidak memakai switch, kosongkan pin.
3. **CLT** di atas "No cut below CLT".
4. **TPS** saat gas dilepas di bawah "Cut fuel below TPS".
5. **MAP** saat engine brake di bawah "Cut fuel below MAP".
6. **RPM** di atas "RPM cut fuel above".
7. **Kecepatan kendaraan**: tanpa VSS, isi kedua nilai kecepatan 0.
8. **Sensor**: kalau sensor TPS atau CLT error, DFCO dimatikan. Begitu juga MAP kalau sensor MAP terpasang tapi error.
9. **Sedang setting VE**: kalau **Detect Tuning and Suspend** aktif (di pengaturan closed loop fuel), DFCO dan STFT berhenti selama 20 detik setelah setiap perubahan tabel VE, termasuk dari autotune. Indikator `isTuningNow` menyala selama masa itu.
10. **Fuel cut delay** yang terlalu panjang membuat cut baru terjadi lama setelah gas dilepas.

## Fuel Consumption

**Fuel → Fuel Consumption**

![Fuel Consumption](img/tunerstudio/fuel-consumption.jpg)

Menghitung konsumsi rata-rata perjalanan (L/100km) dan flow sesaat (L/jam).

- **Enable fuel consumption**: nyalakan fitur.
- **Fuel density (g/L)**: bensin sekitar 750, E85 sekitar 787, diesel sekitar 840.
- L/jam butuh injeksi aktif dan **Injector flow** terisi. L/100km juga butuh sensor kecepatan (VSS), dan baru tampil setelah minimal 100 m perjalanan.
- **Current vehicle speed (VSS check)** untuk cek VSS terbaca.

Penjelasan lengkap dan gauge-nya ada di [Konsumsi Bahan Bakar](firmware/fuel-consumption.md).

## Short term fuel trim/Closed loop

**Fuel → Short term fuel trim/Closed loop**

![Short term fuel trim](img/tunerstudio/fuel-stft.jpg)

STFT mengoreksi bahan bakar secara langsung dari sensor O2 (wideband) supaya AFR mendekati target. Semua field abu-abu sampai **Short term fuel trim** diset **enabled**.

**Settings used for both correction and learning**

- **Minimum CLT(C)**: STFT baru bekerja di atas suhu coolant ini.
- **Startup delay(seconds)**: jeda setelah mesin hidup sebelum STFT mulai, menunggu sensor O2 panas.
- **After DFCO delay(sec)**: jeda setelah DFCO selesai.
- **Detect Tuning and Suspend**: STFT dan DFCO berhenti sementara saat tabel VE sedang diubah.

**Settings used for learning only**

- **Minimum/Maximum AFR for learning(afr)**: di luar rentang ini koreksi berhenti (misalnya sensor O2 belum siap atau pembacaan tidak masuk akal).
- **Adjustment deadband(%)**: error sekecil ini diabaikan supaya koreksi tidak naik-turun terus.
- **Ignore error magnitude**: biarkan **no**.

**Region Configuration**

- **Idle region RPM**: di bawah RPM ini dianggap region Idle.
- **Overrun region load**: di bawah load ini dianggap region Overrun (engine brake).
- **Power region load**: di atas load ini dianggap region Power.
- Sisanya region Main.

Tiap region (Idle, Overrun, Power, Main) punya **Time const(sec)** (makin kecil makin cepat bereaksi), **Max add(%)** dan **Max remove(%)** (batas koreksi).

Panel kiri dan kanan menunjukkan error input dan koreksi untuk bank 1 dan bank 2, plus lampu alasan STFT tidak aktif (Tuning, RPM, Cranking Delay, CLT, AFR out of range, DFCO, TPS Accel, Fuel Cut, Rotational idle). Panel **Status** di tengah menunjukkan region yang sedang dipakai.

### Enable Switch STFT (Opsional)

Switch untuk menyalakan atau mematikan short term fuel trim (STFT) dari kabin, misalnya saat setting VE atau saat memakai bahan bakar lain.

- **Switch ON**: STFT bekerja mengikuti semua pengaturan closed loop
- **Switch OFF**: STFT berhenti, dan long term fuel trim (LTFT) juga berhenti belajar
- **Pin tidak diisi (unassigned)**: STFT bekerja tanpa switch

**Enable switch pin**: Pin input untuk switch.

**Enable switch pin mode**: Untuk switch yang menghubungkan pin ke ground, pilih **INVERTED PULLUP**.

!!! note "Firmware sebelum Nightly 20 November 2026"
    Pada firmware lama, pin switch STFT hanya dibaca tanpa di-setup sebagai input, jadi pin mode tidak berlaku dan switch tidak terbaca dengan benar. Update ke firmware Nightly 20 November 2026 atau lebih baru, atau kosongkan pin switch.

STFT juga berhenti sementara dengan sendirinya saat setting VE (kalau **Detect Tuning and Suspend** aktif) dan saat [Rotational Idle](firmware/rotational-idle.md) aktif dengan **Stop short term fuel trim while active**. Alasan STFT tidak aktif tampil di panel status closed loop.

## Long term fuel trims

**Fuel → Long term fuel trims**

![Long term fuel trims](img/tunerstudio/fuel-ltft.jpg)

LTFT mengumpulkan koreksi STFT ke tabel trim per RPM dan load, supaya koreksi tersimpan untuk kondisi yang sama berikutnya. STFT harus aktif dan sudah diatur dulu; tanpa itu semua field abu-abu.

- Dialog menyebut **Requires SD card**.
- **Gathering Data**: mulai mengumpulkan data.
- **Time const** per region: makin besar makin lambat belajar. Region sama dengan definisi di STFT.
- **Max add(%)** / **Max remove(%)**: batas trim.
- **Learning deadband(%)**: error kecil diabaikan.
- **Apply Correction**: pakai trim di atas tabel VE saat mesin jalan. Tabel VE sendiri tidak berubah.
- **Reset LTFT trims**: hapus trim. **Apply LTFT to VE and reset**: pindahkan trim ke tabel VE lalu reset.
- Tabel trimnya ada di **Long Term Fuel Trim Bank 1/2**, tampil setelah Gathering Data aktif.

Status di tengah menunjukkan apakah data sedang dikumpulkan, koreksi sedang dipakai, dan jumlah hit/miss/deadband.

## Target AFR adder tables

**Fuel → Target AFR adder tables → Target AFR 1..2 settings / table**

Sama seperti VE blend, tapi menambah atau mengurangi target AFR. Tabel baru tampil setelah **Blend parameter** diisi. Jarang dipakai.

## Fuel Corrections

### Charge temperature estimation

**Fuel → Fuel Corrections → Charge temperature estimation**

![Charge temperature estimation](img/tunerstudio/fuel-charge-temperature.jpg)

Memperkirakan suhu udara di dalam silinder dari IAT dan CLT, karena udara ikut panas melewati intake. Suhu ini dipakai Speed Density untuk menghitung kepadatan udara.

- **Mode**: **RPM+TPS (Default)**, **Air Mass Interpolation**, atau **Table**. Field yang tampil mengikuti mode.
- **Increase/Decrease rate limit(deg/sec)**: batas kecepatan perubahan perkiraan suhu.
- **RPM+TPS mode**: koefisien per kondisi. 0 = udara dianggap sepanas CLT, 1 = udara sesuai IAT. Di RPM dan bukaan tinggi udara lewat cepat, jadi koefisien lebih dekat ke 1.

Biarkan default kecuali campuran berubah jelas saat suhu mesin atau udara berubah.

### Barometric pressure correction

**Fuel → Fuel Corrections → Barometric pressure correction**

Hanya tampil di Speed Density. MAP sudah mengoreksi ketinggian di sisi intake; tabel ini koreksi kecil untuk sisi buang. Biarkan default.

## TPS Acceleration Enrichment / Wall Wetting AE

Bahan bakar tambahan saat gas dibuka cepat. Tanpa ini mesin bisa tersendat (lean sesaat) saat gas dibuka mendadak.

### Acceleration enrichment

**Fuel → TPS Acceleration Enrichment / Wall Wetting AE → Acceleration enrichment**

![Acceleration enrichment](img/tunerstudio/fuel-acceleration-enrichment.jpg)

**TPS**

- **Accel Enrichment Mode**:
    - **MS Adder**: nilai tabel [TPS/TPS](#tpstps-acceleration-extra-fuel) = milidetik yang ditambahkan ke setiap injeksi.
    - **Percent Adder**: nilai tabel dipakai sebagai pengali terhadap bahan bakar injeksi, bukan ms.
    - **MAP Prediction**: tidak memakai tabel TPS/TPS; MAP diprediksi dari [MAP estimate table](#map-estimate-dan-predictive-map-blend). Hanya untuk Speed Density.
- **Detect Tuning and Suspend**: AE berhenti saat tabel VE sedang diubah.
- **Length(sec)**: jendela waktu untuk melihat gerakan TPS. **0 = AE mati total.**
- **Inhibit closed loop fuel after accel(sec)**: STFT berhenti sebentar setelah AE.
- **Accel Activation Threshold(roc)**: AE aktif kalau TPS naik lebih dari nilai ini **dalam satu sampel 50 ms** (langkah terbesar di dalam jendela Length). Jadi 4 berarti 4% per 50 ms, atau 80%/detik. Teks bantuan di dialog menyebut "over the 'length'", tapi firmware membandingkan dengan langkah per 50 ms.
- **Decel Threshold(roc)**: batas untuk pengurangan saat gas ditutup. Biarkan default.
- **Fraction Period(cycles)**: membagi tambahan bahan bakar ke beberapa siklus (meniru pompa akselerasi karburator). 0 atau 1 = semua sekaligus.

**Wall Wetting**: model bensin yang menempel di dinding intake. Ini terpisah dari AE TPS dan tetap bekerja walaupun Length = 0.

- **Wall fueling model type**: **Basic (constants)** memakai tau dan beta di bawah; **Advanced (tables)** memakai kurva di [Wall wetting AE](#wall-wetting-ae).
- **evaporation time constant / tau**: berapa lama bensin di dinding menguap.
- **added to wall coef / beta**: bagian bahan bakar yang menempel di dinding. 0 = wall wetting mati.
- **Flex fuel transient compensation**: koreksi AE dan wall wetting berdasarkan kadar etanol dan CLT. Item **Flex fuel: ...** di menu baru tampil setelah ini aktif.

!!! warning "Nilai di screenshot adalah nilai lama"
    Project contoh dibuat dari default lama: **Length 0.00** (AE mati), **Accel Activation Threshold 40**, dan tabel TPS/TPS berisi 10–37. Jangan menyalin nilai itu. Kalau Length dinaikkan tanpa mengganti tabel, mode MS Adder akan menambah 10–37 ms per injeksi dan mesin banjir bensin.

**Default firmware sejak 26 November 2026** (tune baru atau reset konfigurasi; tune lama tetap memakai nilainya):

| Field | Default baru |
|---|---|
| Length | 0.3 detik |
| Accel Activation Threshold | 4 (% per 50 ms) |
| Tabel TPS/TPS | 0 sampai 5 ms (lihat di bawah) |

Untuk tune lama, isi nilai ini sendiri lalu sesuaikan dengan mesin: gas dibuka cepat masih tersendat = tambah nilai tabel; AFR terlalu rich sesaat setelah gas dibuka = kurangi.

### TPS/TPS acceleration extra fuel

**Fuel → TPS Acceleration Enrichment / Wall Wetting AE → TPS/TPS acceleration extra fuel**

![TPS/TPS table](img/tunerstudio/fuel-tps-tps-table.jpg)

Besar tambahan bahan bakar saat AE aktif.

- **Baris (tpsTo)**: posisi TPS tujuan. **Kolom (tpsFrom)**: posisi TPS awal.
- Isi bagian di mana tujuan lebih besar dari awal (di screenshot: kiri atas). Bagian lain tidak terpakai karena AE hanya aktif saat TPS naik.
- **Mode** di atas tabel sama dengan Accel Enrichment Mode. Di **MS Adder**, nilai adalah ms per injeksi. Injector yang biasa membuka 2–5 ms saat idle, jadi 10–37 ms (nilai di screenshot) adalah bahan bakar berlipat-lipat.
- Default baru: 5 ms untuk gas dari tertutup ke penuh, makin kecil kalau tujuan lebih rendah atau posisi awal sudah terbuka (nilai = 5 × to/100 × (1 − from/100)). Contoh: 0→100% = 5 ms, 0→60% = 3 ms, 40→100% = 3 ms.

### TPS/TPS extra fuel RPM correction

**Fuel → TPS Acceleration Enrichment / Wall Wetting AE → TPS/TPS extra fuel RPM correction**

Pengali AE terhadap RPM (4 titik). Default 1.0 semua. Di RPM tinggi waktu per siklus pendek, jadi AE bisa dikurangi di sana. Nilai 0 mematikan AE di RPM itu.

### MAP estimate dan Predictive MAP blend

**Fuel → TPS Acceleration Enrichment / Wall Wetting AE → MAP estimate table** dan **Predictive Map Blend Duration**

Hanya dipakai di mode **MAP Prediction** (MAP estimate juga hanya tampil di Speed Density). **MAP estimate table** berisi MAP yang diharapkan pada TPS dan RPM tertentu; tabel yang sama dipakai kalau sensor MAP rusak. **Predictive Map Blend Duration** mengatur berapa detik prediksi dicampur kembali ke MAP asli. Kalau memakai MS Adder, abaikan keduanya.

## Wall wetting AE

**Fuel → Wall wetting AE → Evap time / Impact fraction**

Kurva tau (waktu menguap) dan beta (bagian yang menempel) terhadap CLT dan MAP. Hanya tampil kalau **Wall fueling model type** = **Advanced (tables)**. Untuk mulai, cukup pakai mode Basic.

---

**Selanjutnya**: [Menu Ignition](tunerstudio-ignition.md)
