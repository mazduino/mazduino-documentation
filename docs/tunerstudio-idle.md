# Menu Idle

Menu **Idle** mengatur putaran mesin saat gas dilepas: hardware katup idle, target RPM, posisi katup open loop, kontrol closed loop, timing idle, dan tabel khusus idle. Menu ini ada di tombol **Idle** pada baris menu atas TunerStudio.

Urutan setting yang disarankan: **Idle hardware** dulu, lalu **Idle settings** dengan mode **Open Loop**, isi **Idle Target RPM** dan **Idle Position** sampai RPM idle mendekati target tanpa bantuan PID, baru setelah itu nyalakan closed loop.

## Isi Menu

| Item | Fungsi |
|---|---|
| [**Idle settings**](#idle-settings) | Mode idle, batas deteksi idle, adder A/C dan fan, PID, fitur tambahan |
| [**Idle hardware**](#idle-hardware) | Katup idle: solenoid, stepper, atau ETB |
| [**Idle Target RPM from CLT**](#idle-target-rpm) | Target RPM idle terhadap suhu mesin |
| [**Idle Position from CLT vs Idle Target RPM**](#idle-position) | Posisi katup open loop |
| [**Idle After Start (Crank-to-Run) Taper vs CLT**](#idle-after-start-taper) | Transisi posisi katup dari cranking ke idle |
| [**Closed-loop Ignition idle timing**](#closed-loop-ignition-idle-timing) | PID timing untuk menahan RPM idle |
| [**IAC PID multiplier**](#iac-pid-multiplier) | Pengali PID (muncul kalau diaktifkan) |
| [**Coasting Idle position**](#coasting-idle-position) | Posisi katup saat coasting (muncul kalau diaktifkan) |
| [**Idle VE**](#idle-ve) | Tabel VE khusus idle (muncul kalau diaktifkan) |
| [**Idle Ignition advance**](#idle-ignition-advance) | Timing khusus idle (muncul kalau diaktifkan) |
| [**Rotational Idle**](#rotational-idle) | Idle "lumpy" dengan cut bergiliran |

---

## Idle Settings

**Idle → Idle settings**

![Idle settings](img/tunerstudio/idle-settings.jpg)

Angka di screenshot berasal dari project contoh, bukan rekomendasi.

**Idle control mode**:

- **Open Loop**: posisi katup hanya dari tabel (posisi CLT plus adder). Bagian Closed Loop Idle abu-abu, seperti di screenshot.
- **Open Loop + Closed Loop**: tabel open loop sebagai dasar, ditambah koreksi PID ke arah target RPM.

Kotak merah di dialog: **Solenoid idle control is disabled at zero RPM**. Solenoid idle tidak bekerja saat mesin mati, jadi tes solenoid lewat bench test, bukan dengan kunci kontak ON saja.

### Idle Detection Thresholds

Menentukan kapan ECU menganggap mesin sedang idle. Batas ini berlaku untuk open loop dan closed loop.

| Field | Keterangan |
|---|---|
| **TPS threshold** | Di bawah bukaan gas ini mesin dianggap idle. Dengan throttle elektronik yang dibaca adalah posisi pedal, isi 1-2%. |
| **RPM upper limit** | Batas di atas target idle. Contoh help: target 800 dan nilai 200, maka di bawah 1000 RPM dianggap idle. Di atasnya dianggap coasting. |
| **RPM deadzone** | Kalau RPM sedekat ini ke target, koreksi closed loop berhenti supaya tidak berosilasi. |
| **Max vehicle speed** | Di atas kecepatan ini closed loop idle mati. 0 = boleh di kecepatan berapa pun. |

### Open Loop Idle

| Field | Keterangan |
|---|---|
| **A/C adder** | Tambahan posisi katup (%) saat A/C menyala. |
| **A/C RPM target** | Target idle saat A/C menyala. Nilai ini target mutlak, bukan tambahan. Isi lebih tinggi dari target idle normal saat mesin panas. |
| **Fan #1 adder** / **Fan #2 adder** | Tambahan posisi katup (%) saat kipas radiator menyala. Isi kalau RPM turun saat kipas masuk. |

Untuk mesin Alpha-N yang RPM-nya drop saat A/C menyala, lihat [Mesin Alpha-N di halaman AC](tunerstudio-setup.md#mesin-alpha-n-tanpa-sensor-map).

### Closed Loop Idle

Aktif hanya pada mode **Open Loop + Closed Loop**.

- **P-factor**, **I-factor**, **D-factor**: gain PID. Naikkan sedikit demi sedikit. RPM naik-turun terus (hunting) = gain terlalu besar.
- **Min** / **Max**: batas koreksi PID dalam %.
- **iTerm Min** / **iTerm Max**: batas bagian integral, supaya tidak menumpuk terlalu jauh.
- **PID Extra for low RPM**: menambah reaksi PID saat RPM di bawah target, membantu mencegah mesin mati.
- **Use IAC PID Multiplier Table**: **yes** untuk memakai tabel IAC PID multiplier.

### Extra Idle Features

| Field | Keterangan |
|---|---|
| **Separate idle ignition table** | Memakai [Idle Ignition advance](#idle-ignition-advance) saat idle. |
| **Use idle ignition table while coasting** | Tabel timing idle juga dipakai saat coasting. Muncul setelah opsi di atas enabled. |
| **Separate idle VE table** | Memakai [Idle VE](#idle-ve) saat idle. |
| **Override Idle VE table load axis** | Sumbu load tabel Idle VE: None, MAP, atau TPS. |
| **Ramp target on return to idle** / **Ramp target duration** | Target idle diturunkan bertahap saat kembali dari coasting, supaya RPM tidak menukik di bawah target. Hanya pada mode closed loop. |
| **Separate idle tables for cranking taper** | Tabel timing dan VE idle juga dipakai selama taper setelah start. |
| **Separate coasting idle table** | Memakai [Coasting Idle position](#coasting-idle-position) saat coasting. |
| **Dashpot coasting-to-idle Initial idle Adder** | Tambahan posisi katup saat coasting dan masuk ke idle, supaya RPM tidak drop. |
| **Dashpot coasting-to-idle Hold time** / **Decay time** | Berapa lama adder ditahan, lalu berapa lama dihilangkan. |

---

## Idle Hardware

**Idle → Idle hardware**

![Idle hardware](img/tunerstudio/idle-hardware.jpg)

Kotak merah: **ECU reboot needed to apply these settings**. Setelah burn, matikan dan nyalakan ECU.

- **Use Stepper**: hanya ada pada Mazduino Core dan Mini 6CH. **yes** untuk katup idle stepper, **no** untuk solenoid. LITE dan Compact hanya mendukung solenoid, jadi field ini tidak muncul (seperti di screenshot dari LITE).
- **Electronic throttle idle range**: hanya berlaku kalau idle diatur lewat throttle elektronik (ETB). Bukaan throttle maksimal (%) untuk idle saat posisi idle 100%.

### Solenoid

| Field | Keterangan |
|---|---|
| **Idle Solenoid Primary output** | Output solenoid. Sudah ter-preset per board, misalnya **Idle Solenoid (PD9)** pada LITE. |
| **Double Solenoid Mode** | Untuk katup dua kumparan (gaya Subaru/BMW): solenoid pertama membuka lebih lebar, solenoid kedua menutup lebih rapat dari posisi diam. Katup idle biasa dua kabel: **no**. |
| **Idle Solenoid Secondary output** | Output solenoid kedua, hanya dipakai pada Double Solenoid Mode. |
| **Idle Solenoid output(s) Mode** | Biarkan **default**. |
| **Idle Solenoid Frequency** | Frekuensi PWM katup (Hz). Ikuti spesifikasi katup. Katup yang berdengung keras atau tidak bergerak halus bisa dicoba frekuensi lain. |

### Stepper (Core dan Mini 6CH)

Muncul setelah **Use Stepper** = yes.

- **Drive stepper with dual H bridges** / **Drive stepper with PushPull outputs**: pilih sesuai cara board menggerakkan stepper. Lihat halaman board Anda.
- **Stepper reaction time**, **Stepper total steps**: dari spesifikasi stepper.
- **Stepper parking extra steps** dan **Force parking every restart**: stepper digerakkan ke posisi nol saat ECU menyala supaya posisinya diketahui.
- **Micro-Stepping**: hanya untuk mode H-bridge.

---

## Idle Target RPM

**Idle → Idle Target RPM from CLT**

![Idle Target RPM](img/tunerstudio/idle-target-rpm.jpg)

Target RPM idle terhadap suhu mesin, 16 titik. Dipakai oleh closed loop idle dan sebagai sumbu tabel Idle Position.

- Mesin dingin butuh target lebih tinggi supaya tidak mati dan cepat panas.
- Turunkan ke idle normal saat mesin mencapai suhu kerja.
- Banyak tune menaikkan target sedikit di suhu sangat panas untuk membantu sirkulasi pendinginan, seperti di screenshot (110-120 °C). Angka di screenshot hanya contoh.

## Idle Position

**Idle → Idle Position from CLT vs Idle Target RPM**

Tabel posisi katup open loop (%) terhadap CLT, dengan dua baris target RPM. Ini dasar posisi katup, baik di mode Open Loop maupun Open Loop + Closed Loop.

Cara mengisi: dengan mode **Open Loop**, ubah nilai di suhu saat ini sampai RPM idle mendekati target tanpa A/C dan kipas. Ulangi di beberapa suhu saat mesin memanas. Semakin baik tabel ini, semakin kecil kerja PID.

## Idle After Start Taper

**Idle → Idle After Start (Crank-to-Run) Taper vs CLT**

Lama (dalam siklus mesin) katup idle bergerak dari posisi cranking ke posisi idle normal, terhadap CLT. Nilai lebih besar menahan idle lebih tinggi beberapa detik setelah start, membantu start dingin. Help dialog menyarankan sekitar 100 setelah tune sudah baik.

---

## Closed-loop Ignition Idle Timing

**Idle → Closed-loop Ignition idle timing**

Timing pengapian bereaksi jauh lebih cepat dari katup idle, jadi PID timing efektif menahan RPM saat ada beban tiba-tiba (A/C masuk, setir diputar, kipas menyala).

| Field | Keterangan |
|---|---|
| **Enable closed loop idle ignition timing** | Nyalakan. Field lain abu-abu selama no. |
| **Proportional gain** | Derajat per RPM dari target. Titik awal dari dialog: 0.1 = 10° per 100 RPM. |
| **Integral gain**, **Derivative gain** | Mulai dari 0 atau kecil. |
| **Min adjustment (retard)** / **Max adjustment (advance)** | Batas koreksi, misalnya -10 / +10. |
| **Soft entry time** | Masuk ke closed loop secara halus saat mulai idle, berguna kalau gain agresif. |

Aktifkan juga **Separate idle ignition table** dan isi [Idle Ignition advance](#idle-ignition-advance) sedikit mundur, misalnya 10-14°, supaya PID punya ruang untuk memajukan timing.

## IAC PID Multiplier

**Idle → IAC PID multiplier**

Tabel 8x8 (RPM x load) pengali PID katup idle, untuk mengkompensasi respon katup yang tidak linier. Muncul hanya kalau mode **Open Loop + Closed Loop** dan **Use IAC PID Multiplier Table** = yes.

## Coasting Idle Position

**Idle → Coasting Idle position**

Kurva posisi katup (%) terhadap RPM saat coasting (gas dilepas, RPM di atas batas idle). Muncul kalau **Separate coasting idle table** enabled. Gunanya mengurangi engine brake, atau membantu mesin yang susah kembali ke idle tanpa drop.

---

## Idle VE

**Idle → Idle VE**

Tabel VE 4x4 khusus idle (RPM x load). Muncul kalau **Separate idle VE table** enabled. Memudahkan menyetel campuran idle tanpa mengubah tabel VE utama di sekitar idle.

## Idle Ignition Advance

**Idle → Idle Ignition advance**

Kurva timing idle terhadap RPM, 8 titik. Muncul kalau **Separate idle ignition table** enabled. Saat aktif, indikator di [Ignition advance](tunerstudio-ignition.md#ignition-advance) menunjukkan **Using idle ignition table**.

Pola yang umum: timing lebih maju di RPM sedikit di bawah target (tenaga naik, mesin tidak mati) dan lebih mundur di RPM di atas target (tenaga turun, RPM kembali turun). Dengan cara ini timing ikut menstabilkan idle.

Tabel idle ini tetap dipakai di area idle walaupun Second Ignition Table sedang aktif.

---

## Rotational Idle

**Idle → Rotational Idle**

![Rotational Idle](img/tunerstudio/idle-rotational.jpg)

Memotong spark, fuel, atau keduanya secara bergiliran antar silinder untuk suara idle "lumpy". Fitur experimental. Menu ini pindah dari Advanced ke Idle di firmware Mazduino.

Semua pengaturan (cut mode, pemicu, batas CLT/TPS/RPM, accumulator, preset, live data) dijelaskan di halaman [Rotational Idle](firmware/rotational-idle.md). Nilai di screenshot hanya contoh.

!!! note
    Dialog **Advanced → Anti-Lag ALS** juga bertuliskan "Also known as Rotational Idle". Itu fitur anti-lag turbo yang berbeda. Rotational idle untuk suara idle ada di menu ini.

---

## Idle Tidak Stabil? Cek Ini

1. **Mode Open Loop dulu**: kalau RPM tidak bisa mendekati target dengan Idle Position saja, masalahnya bukan di PID. Cek kebocoran vakum, katup idle, dan campuran.
2. **Katup bergerak**: tes output katup idle lewat bench test. Solenoid tidak bekerja saat RPM nol.
3. **Idle terdeteksi**: TPS saat gas dilepas di bawah **TPS threshold**, dan RPM di bawah target + **RPM upper limit**. Kalau tidak, ECU menganggap mesin coasting.
4. **Hunting (RPM naik-turun)**: kurangi gain PID, naikkan **RPM deadzone** sedikit, atau pakai PID timing dengan gain lebih kecil.
5. **RPM drop saat A/C atau kipas**: isi **A/C adder**, **Fan #1/#2 adder**, dan aktifkan closed-loop ignition idle timing.
6. **RPM drop saat kembali dari coasting**: isi **Dashpot** adder dan hold time, atau aktifkan **Ramp target on return to idle**.
7. **Setelah ubah Idle hardware**: ECU sudah di-reboot.

---

**Sebelumnya**: [Menu Cranking](tunerstudio-cranking.md) | **Selanjutnya**: [Menu Advanced](tunerstudio-advanced.md)
