# Menu Setup

Menu **Setup** berisi pengaturan dasar yang diisi sebelum mesin pertama kali dihidupkan: data mesin, trigger, limiter dan proteksi, output relay, kipas radiator, AC, dan lampu check engine. Menu ini ada di tombol **Setup** pada baris menu atas TunerStudio.

Untuk unit **Plug and Play**, sebagian besar pengaturan ini sudah diisi oleh basemap; biasanya cukup menyesuaikan nilai yang berbeda di mesin Anda. Untuk unit **wire-in** atau kit, periksa setiap dialog di halaman ini sebelum start pertama.

!!! note
    Angka di semua screenshot berasal dari project contoh (Mazduino LITE), bukan rekomendasi.

## Isi Menu

| Item | Fungsi |
|---|---|
| [**Vehicle Information**](#vehicle-information) | Jumlah silinder, displacement, firing order, fuel strategy, satuan tampilan |
| [**Limits and protection**](#limits-and-fallbacks) | RPM limiter, boost cut, batas duty injektor, proteksi tekanan oli, lambda protection, misfire detection |
| [**Trigger**](#trigger) | Jenis roda trigger, sensor crank dan cam, Trigger Angle Advance |
| [**Advanced Trigger**](#advanced-trigger) | Sinkronisasi cam dan logging trigger (hanya Tuning View **Full**) |
| [**Trigger Gap Override**](#trigger-gap-override) | Override gap trigger untuk debugging (hanya Tuning View **Full**) |
| [**Battery and alternator**](#battery-and-alternator) | Kalibrasi tegangan aki dan kontrol alternator |
| [**Ignition key input Settings**](#ignition-key-input-settings) | Hanya untuk wiring power management khusus |
| [**Outputs**](#outputs) | Main relay, fuel pump, tachometer, starter, speedometer |
| [**Cooling Fans**](#cooling-fans) | Kipas radiator 1 dan 2, mode on/off atau PWM |
| [**Fan 1 / Fan 2 PWM Curve**](#pwm-mode) | Kurva duty kipas terhadap suhu, muncul setelah PWM mode aktif |
| [**Air Conditioning**](#air-conditioning) | Input AC request, relay kompresor, batas operasi, tambahan idle |
| [**Check Engine Light**](#check-engine-light) | Output lampu CEL, pemeriksaan sensor, shift light |
| [**Status LEDs**](#status-leds) | LED komunikasi dan LED error trigger |

---

## Vehicle Information

**Setup → Vehicle Information**

![Vehicle Information](img/tunerstudio/setup-vehicle-information.jpg)

| Field | Keterangan |
|---|---|
| **Number of cylinders** | Jumlah silinder. Mempengaruhi perhitungan timing dan bahan bakar. |
| **Displacement(L)** | Kapasitas mesin dalam liter. Dipakai untuk menghitung massa udara dan bahan bakar. |
| **Firing order** | Urutan pengapian. Output injektor dan coil diasumsikan dikabel urut: silinder 1 ke output 1, dan seterusnya. |
| **Tuning View** | **Full** menampilkan semua menu. **Tuning** menyembunyikan menu yang jarang dipakai, misalnya Advanced Trigger, Trigger Gap Override, dan Engine Metadata. |
| **Lambda display** | Tampilan target dan sensor dalam **AFR** atau **Lambda**. |
| **Temperature/Pressure display** | **Metric** (°C, kPa) atau **Imperial** (°F, psi). |
| **Engine Metadata** | Engine Make, Manufacturer Engine Code, Vehicle Name, VIN. Hanya catatan, tidak mempengaruhi kerja ECU. |
| **Fuel strategy** | Cara ECU menghitung bahan bakar, lihat di bawah. |

!!! warning
    Setelah mengubah **Lambda display** atau **Temperature/Pressure display**, buat project TunerStudio baru. TunerStudio tidak selalu mengganti satuan di project lama dengan benar (pesan merah di dialog).

### Fuel Strategy

- **Speed Density**: bahan bakar dihitung dari tekanan manifold (MAP) dan suhu udara (IAT). Pilihan umum untuk mesin NA maupun turbo yang punya sensor MAP.
- **Alpha-N**: bukaan throttle (TPS) dipakai sebagai load. Untuk mesin dengan throttle individual (ITB) atau tanpa sinyal MAP yang stabil. Baca juga [Mesin Alpha-N (Tanpa Sensor MAP)](#mesin-alpha-n-tanpa-sensor-map).
- **MAF Air Charge**: udara diukur langsung oleh sensor MAF.
- **Lua**: perhitungan sendiri lewat script Lua, untuk kasus khusus.

Kesalahan umum: firing order salah (idle kasar, misfire), displacement tidak sesuai (bahan bakar meleset), dan fuel strategy yang tidak cocok dengan sensor yang terpasang.

---

## Limits and Fallbacks

**Setup → Limits and protection → Limits and fallbacks**

![Limits and fallbacks](img/tunerstudio/setup-limits-fallbacks.jpg)

### Limits

| Field | Keterangan |
|---|---|
| **Cut fuel on RPM limit** | Limiter memotong bahan bakar. Lebih halus dan paling aman untuk mesin. |
| **Cut spark on RPM limit** | Limiter memotong pengapian. Bisa menimbulkan letupan di knalpot. Beberapa mesin bisa rusak di valvetrain dengan spark cut; fuel cut jauh lebih aman. |
| **Use Engine Temperature RPM limit curve** | **yes** = batas RPM diambil dari kurva suhu mesin di kanan (4 titik CLT → RPM). **RPM hard limit** dan Soft RPM Limit jadi abu-abu. Berguna untuk membatasi RPM saat mesin masih dingin. |
| **RPM hard limit** | RPM maksimum. Isi di bawah redline mesin, misalnya 500-1000 RPM di bawahnya untuk mesin standar. |
| **RPM limit hysteresis** | Cut berhenti setelah RPM turun sebesar nilai ini. Contoh: limit 7200, hysteresis 200, cut aktif sampai RPM turun ke 7000. |
| **Boost cut pressure** | Tekanan MAP absolut yang memicu fuel cut (overboost). **0 = boost cut mati.** |
| **Boost cut pressure hysteresis** | Bahan bakar kembali setelah MAP turun sebesar nilai ini. |

Field limiter abu-abu selama kedua pilihan cut **no**.

### Injector Duty Cycle Limiter

- **Instantaneous injector duty cycle limit**: injektor langsung di-cut begitu duty mencapai nilai ini.
- **Sustained injector duty cycle limit** dan **delay**: duty boleh di atas batas ini selama waktu delay; kalau masih di atas setelah itu, injektor di-cut. Melindungi mesin saat injektor sudah tidak sanggup memberi bahan bakar cukup.

### Soft RPM Limit dan Electronic Throttle Limiting

- **Timing retard**: derajat timing yang dikurangi mendekati limiter. Hanya aktif kalau spark cut dipakai.
- **Fuel added**: persen bahan bakar yang ditambah mendekati limiter. Hanya aktif kalau fuel cut dipakai.
- **Soft limiter start** / **Soft limiter range**: throttle elektronik (ETB) ditutup perlahan mulai RPM ini. Hanya berpengaruh pada mesin dengan ETB.

Untuk memantau berapa banyak cut yang sedang terjadi, pakai channel `totalFuelCut` dan `totalSparkCut`, lihat [Spark Cut & Fuel Cut](firmware/fuel-spark-cut.md).

---

## Oil Pressure Protection

**Setup → Limits and protection → Low oil pressure protection** dan **High oil pressure protection**

![Low oil pressure protection](img/tunerstudio/setup-low-oil-pressure.jpg)

Semua proteksi ini memotong bahan bakar dan butuh sensor tekanan oli yang sudah dikalibrasi di [Sensors → Oil sensors](tunerstudio-sensors.md#oil-sensors).

| Field | Keterangan |
|---|---|
| **After start Minimum oil pressure** | Tekanan yang harus tercapai dalam 5 detik setelah mesin hidup. Kalau tidak tercapai, bahan bakar di-cut. **0 = mati.** |
| **Running engine Low oil pressure** | **yes** = selama mesin hidup, tekanan dibandingkan dengan kurva **Minimum oil pressure** (8 titik RPM → kPa). |
| **Running engine protection timeout** | Tekanan harus di bawah kurva selama waktu ini sebelum cut, supaya lonjakan sesaat dan derau sensor diabaikan. |
| **High oil pressure protection** | Kurva tekanan maksimum (4 titik RPM → kPa) dan **High oil pressure protection timeout**. Nilai kurva 0 = mati. |

Tips:

- Isi kurva minimum dari spesifikasi mesin, dengan margin. Tekanan oli saat idle panas jauh lebih rendah daripada saat dingin.
- Kalau sering terjadi cut palsu: cek kalibrasi sensor, kabel dan ground sensor, lalu tambah timeout sedikit.

---

## Lambda Protection

**Setup → Limits and protection → Lambda protection**

![Lambda Protection](img/tunerstudio/setup-lambda-protection.jpg)

Memotong bahan bakar kalau campuran terlalu kurus dibanding target, misalnya karena pompa bensin lemah saat beban tinggi. Butuh sensor wideband. Menu ini hanya muncul kalau injeksi aktif.

1. **Lambda protection**: **enabled**. Field lain abu-abu selama disabled.
2. Kondisi pengecekan, semua harus terpenuhi: **Check above load**, **and above TPS**, **and above RPM**. Lambda harus di luar batas selama **and after delay** sebelum cut.
3. **Then cut fuel until**: bahan bakar kembali setelah **Load**, **TPS**, dan **RPM** turun di bawah nilai ini.
4. **Lambda Difference Table** (Maximum Lambda Deviation, sumbu RPM x load): selisih lambda yang diizinkan di atas target. Nilai dalam lambda, bukan AFR.

!!! warning
    Isi tabel deviasi sebelum mengaktifkan proteksi. Dengan tabel 0 seperti di screenshot, campuran sedikit saja lebih kurus dari target sudah dianggap bahaya. Contoh titik awal 0.10 (sekitar 1.5 AFR untuk bensin).

Pengecekan berhenti sementara selama sekitar 2 detik setelah ada fuel cut lain dan setelah DFCO, dan tidak dilakukan kalau sinyal wideband tidak valid. Kalau proteksi terlalu sensitif, naikkan ambang load/RPM, perbesar deviasi, atau tambah delay.

---

## Misfire Detection

**Setup → Limits and protection → Misfire Detection**

![Misfire Detection](img/tunerstudio/setup-misfire-detection.jpg)

Deteksi misfire dari putaran poros engkol, hanya saat idle dan untuk mesin secara keseluruhan (tidak per silinder). ECU mengukur waktu setiap langkah pembakaran dan membandingkannya dengan rata-rata (baseline) ditambah K kali variasi normal (wobble). Langkah yang terlalu lambat ditandai sebagai misfire. Setelah jumlah misfire mencapai ambang, ECU mencatat kode **P0300** dan lampu CEL menyala sampai ECU dimatikan.

!!! warning "Belum aktif di board Mazduino"
    Dialog ini tampil di TunerStudio, tetapi pada firmware Mazduino saat ini kode deteksinya tidak ikut di-build untuk prosesor STM32F4 yang dipakai semua board Mazduino. Karena itu indikator **misfireDetectionActive** tetap **No** dan grafik di kanan menampilkan angka acak seperti di screenshot. Biarkan **disabled**.

Field yang muncul setelah **Enable misfire detection** = enabled:

| Field | Keterangan |
|---|---|
| **Count threshold (latches MIL)** | Jumlah misfire sampai lampu CEL menyala. 0 = hanya memantau. |
| **Min flagged firings in window** / **Window size (recent firings)** | Misfire baru dihitung kalau minimal N langkah ditandai dalam M langkah terakhir. |
| **K multiplier (sensitivity)** | Ambang = baseline + K x wobble. Lebih besar = kurang sensitif. |
| **Window start / Window end (deg after TDC)** | Jendela pengukuran setelah TDC tiap silinder. Harus lebih lebar dari jarak antar gigi trigger. |
| **EMA alpha** dan **Wobble alpha** | Kecepatan baseline dan wobble mengikuti perubahan. Biarkan nilai bawaan. |
| **Settle cycles before detection** | Jumlah langkah setelah masuk idle sebelum deteksi dimulai. |

---

## Trigger

**Setup → Trigger**

![Trigger](img/tunerstudio/setup-trigger.jpg)

Trigger memberi tahu ECU posisi poros engkol. Tanpa sinkronisasi trigger yang benar, mesin tidak akan hidup, atau timing tidak sesuai tabel.

### Primary Trigger

| Field | Keterangan |
|---|---|
| **Strokes** | **Four Stroke** untuk mesin mobil dan motor 4-tak. |
| **Trigger type** | Jenis roda trigger, misalnya **60-2** atau **36-1**, atau pola khusus mesin tertentu. **custom toothed wheel** untuk roda dengan gigi hilang yang tidak ada di daftar: isi **Total tooth count** dan **Missing/skipped tooth count**. |
| **Skipped wheel location** | **On crankshaft** atau **On camshaft**, tempat roda bergigi itu dipasang. |
| **Trigger Angle Advance** | Sudut antara titik sinkron trigger dan TDC silinder 1, dalam derajat. Positif kalau titik sinkron sebelum TDC. |
| **Crank Sensor (Primary channel)** | Input sensor crank. Sudah terisi sesuai board. Labelnya menjadi **Cam Sensor (Primary channel)** kalau roda trigger ada di cam. |
| **Primary Edge** | **Rising** atau **Falling**, sisi sinyal yang dibaca. |
| **Secondary channel** / **Secondary Edge** | Hanya untuk jenis trigger dengan dua roda. Abu-abu untuk trigger lain. |

Satu siklus 4-tak = 720°. Untuk jenis trigger khusus mesin tertentu, offset sudah ada di dalam pola, jadi mulai dari **0**. Untuk roda umum seperti 60-2 dan 36-1, isi sudut dari gigi hilang ke TDC, lalu **selalu** cek dengan timing light: lihat [Cek Timing dengan Timing Light](tunerstudio-ignition.md#cek-timing-dengan-timing-light).

Pin input bawaan sudah sesuai revisi terbaru tiap board. Untuk revisi lama, lihat [pin yang perlu diubah](downloads.md#pin-yang-perlu-diubah-pada-revisi-lama).

### Cam Inputs

| Field | Keterangan |
|---|---|
| **Cam mode (intake)** / **Cam mode (exhaust)** | Pola gigi sensor cam. **Inactive** kalau tidak ada sensor cam. |
| **Cam sensor bank 1 intake** (dan lainnya) | Pin sensor cam. Aktif setelah Cam mode dipilih. |
| **intake / exhaust Cam Edge Select** | Sisi sinyal cam yang dibaca. |
| **VVT offset** | Atur sampai posisi VVT terbaca 0° saat cam di posisi bawaan (VVT tidak aktif). |
| **Cam for engine sync resolution** | Cam mana yang dipakai untuk sinkronisasi fase. Cam lain hanya dipakai untuk mengukur VVT. |

Tanpa sensor cam, ECU tidak tahu fase 720°, jadi pengapian harus **Wasted Spark** dan injeksi tidak bisa sequential penuh. Untuk **Individual Coils** dan injeksi sequential, pasang dan aktifkan sensor cam. Lihat [Ignition Hardware](tunerstudio-ignition.md#ignition-hardware).

### Mesin Tidak Hidup / RPM 0? Cek Trigger

Buka gauge RPM dan indikator trigger error, lalu cranking:

1. **RPM 0 saat cranking**: cek pin **Crank Sensor**, kabel sensor, dan jenis sensor (VR atau Hall) sesuai input board.
2. **RPM terbaca tapi tidak pernah sinkron**, atau trigger error terus bertambah: **Trigger type** atau jumlah gigi salah, atau **Primary Edge** terbalik. Coba edge yang lain.
3. **Sinkron tapi mesin tidak mau hidup atau meletup**: **Trigger Angle Advance** salah atau firing order salah. Cek dengan timing light.
4. **Sequential tidak jalan**: cek **Cam mode** dan pin sensor cam, lalu indikator sinkron cam.

---

## Advanced Trigger

**Setup → Advanced Trigger** (hanya Tuning View **Full**)

![Advanced Trigger](img/tunerstudio/setup-advanced-trigger.jpg)

| Field | Keterangan |
|---|---|
| **Require cam/VVT sync for ignition** | **yes** = pengapian baru mulai setelah sinkron cam. Ada mesin yang bisa hidup dengan sequential semi-acak, ada yang tidak. |
| **Cam sync crank revolution** | Putaran crank pertama atau kedua dari siklus 4-tak saat cam sinkron. |
| **Maximum cam/VVT sync RPM** | Di bawah RPM ini sensor cam dipakai untuk sinkronisasi fase. Isi kalau sensor cam bermasalah di RPM tinggi. **0 = cam selalu dipakai.** |
| **MAP readout angle** / **MAP delta threshold** | Hanya untuk Cam mode **Sync by MAP**. |
| **Enable noise filtering** | Filter derau untuk trigger **60-2** dan **36-1**. Coba kalau sinkron hilang karena sinyal kotor, setelah kabel dan ground diperiksa. |
| **Console Logging** | Pesan debug trigger dan VVT ke console. Biarkan default kecuali sedang mencari masalah sinkronisasi. |

---

## Trigger Gap Override

**Setup → Trigger Gap Override** (hanya Tuning View **Full**)

Fitur lanjutan untuk debugging sinkronisasi: mengganti rasio gap bawaan sebuah jenis trigger (dan VVT) dengan nilai sendiri. **Override well known trigger gaps** = no untuk pemakaian normal. Jangan diubah kecuali Anda tahu rasio gap roda trigger Anda dari hasil pengukuran.

---

## Battery and Alternator

**Setup → Battery and alternator**

![Battery and Alternator Settings](img/tunerstudio/setup-battery-alternator.jpg)

**Battery Input Divider Coefficient**: kalibrasi pembacaan tegangan aki. Ukur tegangan di aki dengan multimeter, lalu ubah nilai ini sampai gauge tegangan aki sama dengan multimeter. Pembacaan tegangan yang benar penting untuk deadtime injektor dan dwell coil.

**Alternator Settings**: kontrol alternator oleh ECU (smart alternator) lewat PWM dan PID, dengan target tegangan dari **Alternator Voltage Target Table** (RPM x load). Hanya untuk alternator yang regulatornya dikendalikan dari luar. Alternator biasa dengan regulator internal: biarkan **Enabled** = **disable**. **A/C duty adder** menambah duty saat kompresor AC masuk.

---

## Ignition Key Input Settings

**Setup → Ignition key input Settings**: hanya untuk wiring power management khusus (ECU membaca kunci kontak lewat input tersendiri). Tidak dipakai pada instalasi Mazduino biasa.

---

## Outputs

**Setup → Outputs**

![Outputs](img/tunerstudio/setup-outputs.jpg)

Pin output sudah terisi sesuai board. Pin dan namanya berbeda antar board: di sebagian board dropdown menampilkan nama fungsi (misalnya Main Relay atau Fuel Pump), di board lain hanya nama pin MCU. Cocokkan dengan tabel pin di halaman board Anda. **Output mode** biarkan **default** kecuali relay memang butuh sinyal terbalik. Setiap bagian punya tombol **Test** untuk mengecek wiring.

### Main Relay dan Fuel Pump

| Field | Keterangan |
|---|---|
| **Main relay output** | Relay utama yang memberi power ke injektor, coil, dan sistem lain. |
| **Main Relay Disable Time** | Berapa lama main relay tetap ON setelah kunci kontak OFF. |
| **Fuel Pump → Output** | Relay pompa bensin. |
| **Prime duration** | Lama pompa menyala saat kunci ON untuk membangun tekanan bensin, umumnya 2-5 detik. Sesuaikan dengan volume sistem bahan bakar. |

### Tachometer Output

| Field | Keterangan |
|---|---|
| **Output** | Pin sinyal ke tachometer dashboard. |
| **Pulse Mode** | **Duty cycle** atau **Constant time**. Dengan Duty cycle, **Pulse duration** 0.5 berarti 50%. |
| **Pulse duration** | Lebar pulsa (ms, atau duty kalau mode Duty cycle). |
| **Pulse per Rev** | Jumlah pulsa per putaran mesin. Untuk mesin 4-tak umumnya jumlah silinder dibagi 2 (4 silinder = 2). Ubah sampai tachometer sama dengan RPM di TunerStudio. |

!!! note "Tachometer jenis lama"
    Sebagian tachometer lama dibuat untuk membaca pulsa induksi dari negatif coil pengapian, sehingga kadang tidak mau bergerak dengan sinyal tacho dari ECU. Solusinya, pakai output tacho ECU untuk menggerakkan coil sebuah relay: pin 86 relay ke +12V, pin 85 ke output tacho ECU, lalu kabel sinyal tachometer disambung ke pin coil relay (pin 85). Saat coil relay dimatikan, relay menghasilkan pulsa induksi yang bisa dibaca tachometer. Setelah itu sesuaikan lagi **Pulse per Rev**.

### Starter Control dan Starter Disable

| Field | Keterangan |
|---|---|
| **Require Foot On Pedal To Crank** | **None**, **Brake**, **Clutch Up**, atau **Clutch Down**: starter hanya bisa jalan kalau pedal itu dalam kondisi yang dipilih. |
| **Start/Stop Button input** / **input mode** | Input tombol start untuk sistem push-button start. |
| **Start Button** | **Normal** atau **Inverted**. |
| **Starter Control** | Output relay starter yang dikendalikan ECU. **NONE** = ECU tidak mengatur starter. |
| **Start cranking maximum time** | Batas lama cranking saat tombol ditekan, melindungi starter dan aki. Aktif kalau tombol start diisi. |
| **Suppress On Start Up (Ms)** | Abaikan tombol start sesaat setelah ECU menyala, mencegah start palsu. |
| **Starter Disable** | Output yang memutus starter, misalnya saat mesin sudah hidup. |

### Speedometer Output

**Output** dan **Pulse per km**: sinyal kecepatan untuk speedometer elektronik. Kalibrasi Pulse per km sampai speedometer sama dengan kecepatan sebenarnya. Abu-abu selama Output = NONE.

---

## Cooling Fans

**Setup → Cooling Fans**

![Cooling Fans](img/tunerstudio/setup-cooling-fans.jpg)

ECU bisa mengendalikan dua kipas radiator secara terpisah. Fan 2 biasanya dipakai untuk kecepatan tinggi atau kipas kedua.

| Field | Keterangan |
|---|---|
| **Output** / **Output mode** | Pin relay kipas, sudah terisi sesuai board. Fan 2 = NONE kalau tidak dipakai. |
| **Enable with AC** | Kipas menyala setiap AC aktif. Disarankan **yes** kalau ada AC. |
| **Disable when engine stopped** | Kipas tidak menyala saat mesin mati, supaya aki tidak terkuras. |
| **Disable above vehicle speed** | Kipas dimatikan di atas kecepatan ini (km/jam), karena aliran udara sudah cukup. 0 = tidak dipakai. Butuh sensor kecepatan (VSS). |
| **Manual switch** / **Manual switch mode** | Switch untuk menyalakan kipas secara manual, misalnya **CAN Switch N** dari Switch Panel Racedash. Switch ON = kipas menyala berapa pun suhunya. Switch OFF atau NONE = kipas diatur otomatis seperti biasa. Lihat [Kipas manual](#kipas-manual). |
| **Idle adder** | Tambahan bukaan katup idle (%) saat kipas menyala, supaya RPM tidak turun. |
| **On temperature** / **Off temperature** | Kipas menyala di atas On dan mati di bawah Off. Buat Off 3-5 °C di bawah On supaya kipas tidak sering on-off. Fan 2 biasanya beberapa derajat di atas Fan 1. |

Kipas tidak pernah menyala saat cranking, dan menyala kalau sensor CLT error. Kolom **Status** di tengah menunjukkan alasannya: **cranking**, **notRunning**, **brokenClt**, **enabledForAc**, **hot**, **cold**, **disabledBySpeed**, **pwmActive**. Tombol **Test Fan 1** / **Test Fan 2** untuk cek wiring.

### Kipas manual {#kipas-manual}

Dengan **Manual switch**, kipas bisa dinyalakan dari switch, terpisah untuk Fan 1 dan Fan 2:

- **Switch ON**: kipas menyala walaupun mesin dingin, mesin mati (selama ECU menyala), atau di atas **Disable above vehicle speed**.
- **Saat cranking** kipas tetap mati, supaya aki fokus ke starter.
- **Switch OFF**: kipas kembali otomatis, jadi tetap menyala sendiri saat mesin panas.
- Dengan PWM mode, switch ON membuat kipas berputar di **Maximum PWM**.
- **Idle adder** tetap ikut, sama seperti saat kipas menyala otomatis.
- Fan 1 dan Fan 2 boleh memakai switch yang sama.

Untuk switch fisik yang menghubungkan pin ke ground, pilih mode **INVERTED PULLUP**. Untuk CAN Switch, pilih **DEFAULT**. Contoh dengan Racedash Pro ada di [Switch Panel Racedash Pro](racedash-switch-panel-ecu.md#more-features).

!!! note "Versi firmware"
    **Manual switch** ada mulai firmware Mazduino FW Nightly 2026-12-01.

### PWM Mode

Dengan **Enable PWM mode** = yes, kecepatan kipas diatur bertahap mengikuti suhu, bukan hanya on/off. Butuh kipas atau modul driver yang menerima sinyal PWM; relay biasa tidak bisa di-PWM.

| Field | Keterangan |
|---|---|
| **PWM frequency** | Frekuensi PWM sesuai kebutuhan kipas atau driver. |
| **Minimum PWM** / **Maximum PWM** | Batas bawah dan atas duty. |
| **AC compressor adder** | Duty tambahan saat AC aktif. |
| **Soft-start time** | Lama naik dari 0 ke 100%, supaya arus awal kipas tidak menghentak. Hanya berlaku saat duty naik. |

Setelah PWM aktif, menu **Fan 1 PWM Curve** / **Fan 2 PWM Curve** muncul di menu Setup: kurva 8 titik suhu CLT → duty (%).

Perbedaan dengan mode on/off:

- Duty = nilai kurva + AC compressor adder (saat AC aktif), lalu dibatasi Minimum dan Maximum PWM.
- **Minimum PWM** di atas 0 berarti kipas **tidak pernah berhenti**, termasuk saat mesin dingin. Isi 0 kalau kipas harus bisa mati.
- **On/Off temperature**, **Enable with AC**, **Disable when engine stopped**, **Disable above vehicle speed**, dan larangan saat cranking tidak dipakai di mode PWM.
- Kalau sensor CLT error, kipas jalan di **Maximum PWM**.
- Setelah mengaktifkan PWM mode atau mengubah PWM frequency, burn lalu matikan dan nyalakan ECU.

---

## Air Conditioning

**Setup → Air Conditioning**

![Air Conditioning](img/tunerstudio/setup-air-conditioning.jpg)

### Input dan Output

- **A/C switch**: input sinyal **AC request**, sudah terisi sesuai board. Sinyal ini datang dari thermostat AC, bukan langsung dari tombol AC di dashboard, jadi ON/OFF mengikuti suhu kabin. **NONE** = ECU tidak membaca AC request, kecuali dikendalikan cara lain seperti Lua.
- **A/C switch mode**: mode input sesuai wiring tombol.
- **A/C Relay** / **A/C Relay Mode**: output relay kompresor. Mode biarkan default.

### Batas Operasi dan Kompensasi Idle

| Field | Keterangan |
|---|---|
| **A/C compressor delay** | Jeda dari AC request sampai kompresor masuk, supaya udara idle bertambah lebih dulu. 0,3-0,5 detik sudah cukup; jeda lebih lama membuat RPM sempat naik sebelum kompresor masuk. 0 = langsung. |
| **Max RPM** | AC mati di atas RPM ini. 0 = tidak dicek. |
| **Max CLT** | AC mati di atas suhu mesin ini, mencegah overheat. 0 = tidak dicek. |
| **Max TPS** | AC mati di atas bukaan gas ini, supaya tenaga penuh saat akselerasi. 0 = tidak dicek. |
| **A/C Idle adder** | Tambahan bukaan katup idle (%) saat AC aktif. |
| **A/C Idle RPM** | Target idle mutlak saat AC aktif (bukan tambahan). |
| **A/C Idle fuel adder** | Tambahan bahan bakar saat idle selama AC request menyala. Hanya aktif kalau Fuel strategy = **Alpha-N** (abu-abu di screenshot karena project memakai Speed Density). Lihat [Mesin Alpha-N](#mesin-alpha-n-tanpa-sensor-map). |
| **RPM low threshold** | AC mati di bawah RPM ini, mencegah mesin mati. |
| **Pressure Low disable** / **Pressure High disable** | AC mati kalau tekanan freon di luar batas ini. Butuh sensor tekanan AC; isi sesuai spesifikasi sistem AC kendaraan. |
| **A/C Pressure Enable Hysteresis** | AC aktif lagi setelah tekanan kembali sebesar nilai ini ke dalam batas. Contoh: High disable 240 kPa dan hysteresis 20, AC mati di 240 dan aktif lagi di 220 kPa. |

Alternator yang dikendalikan ECU juga punya **A/C duty adder**, lihat [Battery and Alternator](#battery-and-alternator).

### AC Tidak Menyala? Cek Ini

Indikator di kanan dialog menunjukkan kenapa kompresor tidak masuk. Nyalakan AC dan lihat yang menyala:

- **m_acEnabled** = No: ECU tidak menerima AC request. Cek **A/C switch**, **switch mode**, dan kabel dari thermostat AC. Saat kabin sudah dingin, AC request memang mati.
- **engineTooSlow** / **engineTooFast**: RPM di luar **RPM low threshold** / **Max RPM**.
- **engineTooHot** / **noClt**: CLT di atas **Max CLT**, atau sensor CLT error.
- **tpsTooHigh**: TPS di atas **Max TPS**.
- **acPressureTooLow** / **acPressureTooHigh**: tekanan freon di luar batas.
- **isDisabledByLua**: AC dimatikan oleh script Lua.
- **acCompressorState**: status relay kompresor. Kalau Yes tapi kompresor tidak jalan, cek **A/C Relay** dan wiring relay.

---

## Mesin Alpha-N (Tanpa Sensor MAP)

### Kenapa RPM Turun Saat AC Menyala

Pada mode Alpha-N, ECU menghitung udara yang masuk hanya dari TPS dan RPM. Saat AC menyala, katup idle (stepper atau solenoid) membuka lebih lebar untuk menambah udara. Udara ini lewat jalur bypass, bukan lewat throttle, jadi TPS tidak berubah dan ECU tidak menambah bahan bakar.

Akibatnya campuran menjadi kurus tepat saat kompresor masuk, RPM turun tajam, dan katup idle membuka lebih lebar lagi sehingga campuran makin kurus. Gejala yang sama bisa muncul saat kipas radiator menyala atau setir diputar.

Mulai firmware Nightly 9 November 2026 ada **A/C Idle fuel adder** untuk masalah ini (langkah 3). Pengaturan AC lainnya berupa tambahan udara, target RPM, dan jeda kompresor. Pada mesin dengan sensor MAP, masalah ini tidak terjadi karena tekanan manifold ikut naik saat ada beban.

Pengecualian: jika idle diatur lewat throttle elektronik (ETB), throttle utama yang membuka sehingga TPS ikut naik dan bahan bakar bertambah dengan sendirinya.

### Langkah Mengatasi

Kerjakan berurutan, dan rekam log setiap selesai satu langkah.

**1. Tambah udara sebelum beban masuk**

- **A/C Idle adder**: naikkan 3-5% per percobaan sampai RPM hampir tidak turun saat kompresor masuk.
- **A/C compressor delay**: 0,3-0,5 detik sudah cukup agar udara bertambah lebih dulu. Jeda yang terlalu lama membuat RPM sempat naik sebelum kompresor masuk.
- **A/C Idle RPM**: nilai ini adalah target mutlak, bukan tambahan. Pastikan lebih tinggi dari target idle berdasarkan suhu mesin, misalnya 50-100 RPM di atas idle saat mesin panas.
- **Idle adder** kipas di [Cooling Fans](#cooling-fans): isi juga jika kipas membuat RPM turun.

**2. Aktifkan idle timing PID**

Timing pengapian bereaksi jauh lebih cepat dari katup idle, sehingga paling efektif menahan RPM saat kompresor masuk. Buka [Idle → Closed-loop Ignition idle timing](tunerstudio-idle.md#closed-loop-ignition-idle-timing):

- **Enable closed loop idle ignition timing**: aktifkan.
- **Proportional gain**: mulai dari 0,1 (sekitar 10° per 100 RPM dari target).
- **Min / Max adjustment**: -10° / +10°.

Lalu aktifkan **Separate idle ignition table** dan isi **Idle Ignition advance** sedikit mundur, misalnya 10-14°, agar PID punya ruang untuk memajukan timing.

**3. Tambah bahan bakar saat AC menyala**

Buka **Setup → Air Conditioning → A/C Idle fuel adder** (firmware Nightly 9 November 2026 atau lebih baru, semua board):

- Bahan bakar ditambah sebesar nilai ini (%) tepat saat ECU menambah udara dari A/C Idle adder: saat idle, saat taper setelah start, dan saat coasting kalau tabel coasting dipakai.
- Mulai bersamaan dengan AC request, jadi bahan bakar sudah bertambah sebelum kompresor masuk.
- Saat gas dibuka, ECU tidak menambah udara AC, jadi bahan bakar juga tidak ditambah. Tambahan beban saat jalan sudah tertutup tabel VE karena pengemudi membuka gas lebih dalam.
- Mulai dari 5-10%. Rekam log saat AC menyala setelah STFT stabil, lalu pindahkan sisa koreksi STFT idle ke nilai ini. Targetnya, STFT idle hampir sama saat AC menyala maupun mati.
- Biarkan 0 kalau idle diatur lewat throttle elektronik (ETB), karena TPS sudah melihat udara itu.

Fuel adder ini hanya untuk AC. Untuk beban lain seperti kipas radiator atau power steering, atau pada firmware lama, pakai cara di bawah: bahan bakar mengikuti bukaan katup idle lewat Lua.

Cara ini membutuhkan Lua, yang tersedia di semua board Mazduino kecuali Mega100-512.

Script Lua dimasukkan lewat `rusefi_console.jar` (ada di setiap bundle firmware) pada tab Lua, lalu burn. TunerStudio tidak memiliki editor script Lua.

```lua
setTickRate(50)
function onTick()
  setLuaGauge(1, getOutput("currentIdlePosition"))
end
```

Setelah itu buka **Fuel → VE blend tables → VE blend 1 settings**:

- **Blend parameter**: Lua Gauge 1.
- **Blend bins**: posisi katup idle (%). Isi bias 0% pada posisi katup saat idle normal tanpa beban, dan 100% pada posisi katup saat AC menyala. Contoh: katup di 25% saat idle normal dan 40% saat AC menyala, maka isi 25 → 0% dan 40 → 100%.
- **VE blend table 1**: isi +5% sampai +10% di area idle (600-1200 RPM, TPS 0-3%), dan 0 di area lain.

Untuk menyetelnya, rekam log saat AC menyala setelah koreksi STFT stabil. Jika STFT idle masih menambah sekitar 4%, naikkan nilai tabel kira-kira sebesar itu. Targetnya, STFT idle hampir sama saat AC menyala maupun mati.

**4. Percepat STFT di area idle**

Di menu **Fuel → Short term fuel trim/Closed loop**:

- **Idle region RPM**: sedikit di atas target idle saat AC menyala, misalnya 1100-1200 RPM.
- **Time const** (Idle Region): 3-5 detik.
- **Max add** (Idle Region): 8-10%.

Langkah ini membantu saat AC menyala lama, bukan saat kompresor baru masuk.

**5. Jika memungkinkan, pasang sensor MAP**

Fuel strategy tetap Alpha-N, lalu pakai VE blend dengan Blend parameter **MAP**. Beban apa pun akan menaikkan MAP pada bukaan throttle yang sama, sehingga bahan bakar bertambah otomatis.

### Data yang Perlu Direkam di Log

Rekam di idle saat mesin panas, nyalakan dan matikan AC beberapa kali dengan jeda sekitar 10 detik:

- RPM dan target idle
- Posisi katup idle (IAC)
- AFR atau lambda
- Koreksi timing idle
- Status AC request dan relay kompresor
- Koreksi STFT

Jika AFR naik (kurus) bersamaan dengan RPM turun, penyebabnya kekurangan bahan bakar (langkah 3). Jika AFR stabil tapi RPM tetap turun, penyebabnya udara atau timing (langkah 1 dan 2).

---

## Check Engine Light

**Setup → Check Engine Light**

![Check Engine Light](img/tunerstudio/setup-check-engine-light.jpg)

### Check Engine Settings

- **Output**: pin output untuk lampu check engine (NONE di screenshot).
- **Output mode**: biarkan default kecuali lampu menyala terbalik.
- **Warning Period**: berapa lama sebuah warning dianggap masih aktif setelah terjadi, dalam detik. Nilai di bawah 3 tetap dihitung 3 detik.
- **Test Check Engine**: menyalakan lampu sesaat untuk memastikan wiring benar.

Tanpa pemeriksaan sensor dan shift light, lampu berkedip sekali saat ECU menyala, lalu berkedip saat firmware mencatat warning.

### Pemeriksaan Sensor

Tambahan firmware Mazduino: lampu menyala kalau salah satu sensor yang dipilih berada di luar batas.

- **Enable sensor checking**: mengaktifkan pemeriksaan sensor. Semua field lain abu-abu selama **no**.
- **Active while engine not running**: jika aktif, lampu menyala selama ECU hidup dan mesin belum menyala, seperti lampu check engine bawaan pabrik saat kunci kontak ON (bulb check). Jika tidak aktif, lampu mati selama mesin belum menyala.
- **Delay after start**: jeda setelah mesin menyala sebelum sensor mulai diperiksa, agar pembacaan sensor stabil. Selama jeda ini lampu mati.

| Pemeriksaan | Batas |
|---|---|
| **Battery** | Min / max tegangan aki (V) |
| **MAP**, **TPS**, **AFR / EGO**, **Fuel Pressure**, **MAF** | Min / max tegangan sinyal sensor (V) |
| **IAT**, **CLT** | Min / max tegangan sensor, plus **Max temperature** (0 = tidak dicek) |
| **Oil Temperature** | **Max temperature** saja |
| **Oil Pressure** | Min / max tegangan sensor, plus **Min pressure** (kPa, 0 = tidak dicek) |
| **Sync Loss** | Jumlah trigger error yang diizinkan sejak ECU menyala |
| **Any Cut (fuel / spark)** | Lampu menyala selama ada fuel atau spark cut, dan tetap menyala selama **Time after cut** |
| **Error Codes** | Lampu menyala kalau ada warning atau kode error |

Pemeriksaan dengan batas min 0 dan max 0 dianggap tidak aktif. Untuk batas tegangan, pakai nilai sedikit di luar rentang normal sensor, supaya kabel putus (mendekati 0 V) atau korslet ke 5 V terdeteksi.

### Shift Light

- **Use CEL as shift light**: memakai lampu check engine sebagai shift light. Selama aktif, pemeriksaan sensor tidak dipakai.
- **RPM threshold** dan **RPM hysteresis**: lampu menyala di atas RPM threshold dan mati setelah RPM turun sebesar hysteresis.
- **Only above TPS**: lampu hanya menyala di atas bukaan gas ini.
- **Flash** dan **Flash frequency**: lampu berkedip dengan frekuensi ini, bukan menyala terus.

!!! note
    Saat pemeriksaan sensor atau shift light aktif, hanya fitur ini yang mengatur lampu, termasuk saat ada warning. Pada firmware sebelum Nightly 2026-11-04, lampu bisa berkedip-kedip sendiri atau tetap menyala setelah mesin mati.

---

## Status LEDs

**Setup → Status LEDs**: pin LED status di board, sudah terisi sesuai board. **Community Comms LED** berkedip saat ada komunikasi, **Trigger error LED** untuk debugging trigger. Biarkan nilai bawaan. Pada Mega100 dan Mega100-512, LED komunikasi kosong secara bawaan karena pin-nya dipakai LED error.
