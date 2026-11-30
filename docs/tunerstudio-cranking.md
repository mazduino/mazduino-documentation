# Menu Cranking

Menu **Cranking** mengatur bahan bakar, pengapian dan udara idle saat mesin di-starter, ditambah enrichment sesaat setelah mesin hidup. Bahan bakar saat mesin sudah jalan ada di [Menu Fuel](tunerstudio-fuel-system.md).

Lokasi: tombol **Cranking** di baris menu atas TunerStudio.

!!! note "Nilai di screenshot"
    Screenshot di halaman ini diambil dari project contoh Mazduino LITE. Angka di dalamnya adalah nilai project itu, **bukan rekomendasi** untuk mesin anda.

Item **Cranking Air Amount vs CLT**, **After-start enrichment**, **Priming pulse**, **Fuel Engine Temp (Flex Fuel E85)** dan **Cranking ignition advance** hanya tampil kalau **Tuning View** (Setup → Vehicle Information) diset **Full**.

## Isi Menu

- [Cara ECU Menghitung Bahan Bakar Saat Cranking](#cara-ecu-menghitung-bahan-bakar-saat-cranking)
- [Cranking settings](#cranking-settings)
- [Cranking Air Amount vs CLT](#cranking-air-amount-vs-clt)
- [After-start enrichment](#after-start-enrichment)
- [Priming pulse](#priming-pulse)
- [Cranking Base Fuel](#cranking-base-fuel)
- [Cranking Fuel multiplier](#cranking-fuel-multiplier)
- [Fuel Engine Temp (Flex Fuel E85)](#fuel-engine-temp-flex-fuel-e85)
- [Cranking Fuel TPS multiplier](#cranking-fuel-tps-multiplier)
- [Cranking ignition advance](#cranking-ignition-advance)

---

## Cara ECU Menghitung Bahan Bakar Saat Cranking

Selama RPM di bawah **Cranking RPM limit**, bahan bakar per silinder dihitung begini:

**bahan bakar cranking = base fuel × Cranking Fuel multiplier (CLT) × Cranking Fuel TPS multiplier**

- **Base fuel** diambil dari tabel [Cranking Base Fuel](#cranking-base-fuel) (kalau **Fuel Source For Cranking** = **Fixed**) atau dari rumus VE biasa (kalau **Fuel Map**).
- Setelah RPM melewati batas cranking, ECU pindah ke rumus normal dan [After-start enrichment](#after-start-enrichment) menambah bahan bakar beberapa saat.

Urutan setting yang disarankan: Cranking settings, Cranking Base Fuel, lalu Cranking Fuel multiplier untuk start dingin.

## Cranking settings

**Cranking → Cranking settings**

![Cranking settings](img/tunerstudio/cranking-settings.jpg)

- **Cranking RPM limit(RPM)**: di bawah RPM ini ECU memakai logika cranking (bahan bakar dan pengapian). Default firmware 550 RPM. Teks bantuan menyebut 350–450 RPM sebagai nilai umum. Batas harus di atas RPM starter tapi di bawah RPM idle.

**Fuel**

- **Injection mode**: cara injeksi saat cranking. Disarankan **Simultaneous** (default): semua injector menyemprot bersamaan, jadi mesin bisa hidup sebelum ECU tahu fase cam.
- **Fuel Source For Cranking**:
    - **Fixed**: base fuel dari tabel [Cranking Base Fuel](#cranking-base-fuel). Paling mudah diatur.
    - **Fuel Map**: base fuel dari tabel VE dan rumus biasa.

**Ignition**

- **Timing Advance mode**:
    - **Fixed (auto taper)**: timing tetap di **Fixed cranking advance** saat cranking, lalu pelan-pelan pindah ke timing normal saat RPM naik.
    - **Table**: memakai tabel [Cranking ignition advance](#cranking-ignition-advance) secara langsung.
- **Fixed cranking advance(deg)**: timing saat cranking. Teks bantuan: 5–10° cocok untuk kebanyakan mesin. Hanya aktif di mode Fixed.
- **Fixed Cranking Dwell(ms)**: dwell coil saat cranking.

**Advanced**

- **Flood clear**: kalau aktif, injeksi dihentikan saat cranking dengan pedal/TPS ditekan hampir penuh (firmware memakai batas di atas 90%; teks bantuan menyebut 95%). Dipakai untuk membuang bensin berlebih dari silinder saat mesin banjir. Priming pulse juga dilewati kalau gas ditekan saat kunci kontak ON.
- **Faster engine spin-up**: injeksi dan pengapian dimulai sebelum satu siklus penuh selesai, segera setelah trigger sinkron. Tanpa ini, bisa butuh sampai 4 putaran engkol sebelum ada injeksi. Biarkan **enabled** (default).
- **Use Advance Corrections for cranking**: memakai koreksi timing (IAT, CLT, idle) saat cranking. Teks bantuan: biasanya tidak perlu. Biarkan **no**.
- **Separate Flex Fuel cranking table**: hanya aktif kalau sensor flex fuel terpasang. Kalau aktif, item [Flex E85](#fuel-engine-temp-flex-fuel-e85) tampil di menu.

!!! tip "Mesin susah hidup?"
    Lihat gauge RPM saat starter. Kalau RPM tetap 0, masalahnya trigger (lihat [Troubleshooting](tunerstudio-troubleshooting.md)), bukan setting cranking. Kalau RPM terbaca tapi mesin tidak menyala, cek busi basah (terlalu banyak bensin) atau kering (terlalu sedikit), lalu atur Cranking Base Fuel.

## Cranking Air Amount vs CLT

**Cranking → Cranking Air Amount vs CLT**

Posisi katup idle (%) saat cranking terhadap suhu coolant. Default firmware 50% di semua suhu. Setelah mesin hidup, posisi pindah pelan-pelan ke kontrol idle normal (lihat [Menu Idle](tunerstudio-idle.md)).

- Mesin dingin biasanya butuh udara lebih banyak.
- Dialog juga memuat **ETB idle maximum angle**: hanya berlaku untuk throttle elektronik (ETB). Di sana nilai kurva adalah persen dari sudut ini, misalnya 10 dan 70% = bukaan ETB 7%.

## After-start enrichment

**Cranking → After-start enrichment**

Pengali bahan bakar sesaat setelah mesin hidup, terhadap jumlah putaran sejak start (sumbu X, "Engine Cycles") dan suhu coolant (sumbu Y). Default firmware 1.2 (tambah 20%) di semua sel.

- Nilai di bawah 1.0 dianggap 1.0: tabel ini hanya bisa menambah bahan bakar.
- Lewat kolom terakhir, enrichment berhenti.
- Mesin langsung mati setelah hidup sebentar: naikkan nilai di kolom awal. Mesin terlalu rich (asap hitam, bau bensin) sesaat setelah start: turunkan.

## Priming pulse

**Cranking → Priming pulse**

Satu semprotan dari semua injector sekaligus saat kunci kontak ON, untuk membasahi intake sebelum starter. Besarnya dalam mg terhadap suhu coolant (mesin dingin butuh lebih banyak).

- **Priming delay**: jeda setelah kunci kontak ON sebelum priming, supaya tekanan bensin naik dulu.
- Priming hanya terjadi kalau mesin diam. Kunci kontak ON-OFF berkali-kali tanpa start tidak menyemprot setiap kali, supaya intake tidak banjir.
- Priming dilewati kalau sensor CLT error, atau kalau **Flood clear** aktif dan gas ditekan.

Kalau mesin banjir saat start dingin, coba kurangi priming dulu sebelum mengurangi bahan bakar cranking.

## Cranking Base Fuel

**Cranking → Cranking Base Fuel (Engine Cycle vs CLT)**

![Cranking Base Fuel](img/tunerstudio/cranking-base-fuel.jpg)

Massa bahan bakar dasar per silinder (mg) saat cranking, terhadap putaran ke-1 sampai ke-8 sejak start (sumbu X, "Engine Cycles") dan suhu coolant (sumbu Y). Hanya dipakai kalau **Fuel Source For Cranking** = **Fixed**.

- Default firmware 27 mg di semua sel (screenshot menunjukkan nilai default ini).
- Titik awal dari teks bantuan: sekitar 60 mg per liter isi silinder. Contoh: mesin 2.0 L 4 silinder = 500 cc per silinder, jadi sekitar 30 mg.
- Kolom awal bisa dibuat lebih besar untuk membasahi intake, lalu turun di putaran berikutnya.
- Nilai ini kemudian dikali Cranking Fuel multiplier (CLT) dan Cranking Fuel TPS multiplier.

## Cranking Fuel multiplier

**Cranking → Cranking Fuel multiplier**

Pengali bahan bakar cranking terhadap suhu coolant. Default firmware: 2.8 di -20 °C, turun ke 1.0 di 65 °C ke atas. Kalau sensor CLT error, ECU memakai nilai untuk 20 °C.

Atur kurva ini setelah base fuel benar di mesin panas: start dingin susah = naikkan nilai di suhu itu.

## Fuel Engine Temp (Flex Fuel E85)

**Cranking → Fuel Engine Temp (Flex Fuel E85)**

Kurva pengali cranking kedua untuk E100. ECU mencampur kurva ini dengan Cranking Fuel multiplier sesuai kadar etanol dari sensor flex fuel. Hanya tampil kalau sensor flex fuel terpasang dan **Separate Flex Fuel cranking table** aktif. Kalau sensor flex error, ECU memakai 50% etanol.

## Cranking Fuel TPS multiplier

**Cranking → Cranking Fuel TPS multiplier**

Pengali bahan bakar cranking terhadap posisi TPS (atau pedal). Default 1.0 di semua posisi. Bisa dipakai untuk mengurangi bahan bakar saat gas ditekan sambil starter. Kalau TPS error, pengali dianggap 1.0.

## Cranking ignition advance

**Cranking → Cranking ignition advance**

Kurva timing saat cranking terhadap RPM (4 titik). Hanya tampil dan dipakai kalau **Timing Advance mode** = **Table**. Default firmware 0° di semua titik. Kalau memakai mode **Fixed (auto taper)**, kurva ini tidak dipakai.

---

**Sebelumnya**: [Menu Ignition](tunerstudio-ignition.md) | **Selanjutnya**: [Menu Idle](tunerstudio-idle.md)
