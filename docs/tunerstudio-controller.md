# Menu Controller

Menu **Controller** berisi alat untuk mengetes dan merawat ECU, bukan untuk tuning mesin: bench test output, simulasi trigger, SD card logger, koneksi serial dan Bluetooth, daftar semua pin, serta beberapa fitur khusus (traction control, tune lock, rotary, dan lain-lain).

Menu ini ada di tombol **Controller** di bagian atas jendela TunerStudio. Di bagian akhir halaman ini juga dibahas menu **View**.

!!! note "Nilai di screenshot"
    Screenshot di halaman ini diambil dari project contoh Mazduino LITE. Angkanya adalah nilai project tersebut, bukan rekomendasi.

## Isi Menu

- [ECU Stimulator](#ecu-stimulator)
- [Bench Test](#bench-test)
- [Injector Test](#injector-test)
- [Base Tunes](#base-tunes)
- [SPI Buses dan SPI Devices](#spi-buses-dan-spi-devices)
- [rusEFI Console](#rusefi-console)
- [SD Card Logger](#sd-card-logger)
- [Connection](#connection)
- [Outputs Diagnostic](#outputs-diagnostic)
- [Full Pinout](#full-pinout)
- [Traction Control](#traction-control)
- [K-Line](#k-line)
- [Tune Lock](#tune-lock)
- [Fitur Khusus Lainnya](#fitur-khusus-lainnya)
- [Menu View](#menu-view)

---

## ECU Stimulator

**Controller → ECU stimulator**

Membuat sinyal trigger palsu, untuk mengetes ECU di meja tanpa mesin.

- **Trigger Simulator**: RPM yang disimulasikan.
- **Enable internal trigger simulation**: ECU memproses trigger buatan di dalam firmware, seolah mesin berputar pada RPM di atas.
- **Enable external trigger simulation**: sinyal trigger dikeluarkan di pin **trigger stimulator output #1/#2** dan **camSimulatorPin**, misalnya untuk mengetes ECU lain atau disambung balik ke input trigger.
- **Disable trigger simulation**: menghentikan simulasi.

!!! warning "Output ikut bekerja"
    Selama simulasi, ECU menganggap mesin hidup: injektor, coil, dan pompa bensin bisa ikut aktif. Lepas konektor injektor dan coil, atau pastikan pompa bensin tidak tersambung, sebelum memakai simulasi di mobil.

Untuk sinyal crank dan cam yang lebih realistis di bench, pakai alat simulator trigger terpisah.

## Bench Test

**Controller → Bench test**

![Bench Test & Commands](img/tunerstudio/controller-bench-test.jpg)

Mengetes output satu per satu dengan mesin mati: coil, injektor, solenoid transmisi, output Lua, relay A/C, dan katup idle.

- **Count**: jumlah pulsa.
- **On Time**: lama output menyala per pulsa (ms).
- **Off Time**: jeda antar pulsa (ms).

Tombol per kelompok:

- **Spark #1–#n**: pulsa ke coil. Dengar atau lihat percikan dengan busi di luar mesin dan terhubung ke ground.
- **Injector #1–#n**: pulsa ke injektor. Dengar bunyi klik injektor.
- **TCU Solenoid Test**: solenoid transmisi otomatis.
- **Lua Out Test**: output yang diatur dari script Lua.
- **Misc**: **A/C Relay**, **Idle Air Valve**, **Idle Second Air Valve**, **Stop Engine**, **Write Config**, **Reboot ECU**, **Reset to DFU**, **Reset to OpenBLT**, **No flash Burn mode**.
- **Abort test**: menghentikan tes yang sedang berjalan.

Jumlah tombol Spark dan Injector mengikuti jumlah silinder di tune.

Bench test dipakai untuk mengecek wiring sebelum start pertama: tekan **Injector #1** dan pastikan yang berbunyi memang injektor silinder 1, begitu juga coil. Kalau urutan tertukar, perbaiki kabel atau setting output di menu Setup.

!!! warning "Reset firmware settings"
    Tombol **Reset firmware settings** mengembalikan seluruh tune ke default firmware. Simpan tune (File → Save) sebelum menekannya.

**Reset to DFU** membuat ECU masuk mode DFU untuk update firmware lewat USB, lihat [DFU via USB](downloads.md#dfu-via-usb-update-firmware).

## Injector Test

**Controller → Injector test**

Dialog ringkas berisi **Iterations**, **On Time**, dan **Off Time**, yaitu nilai yang sama dengan **Count**, **On Time**, dan **Off Time** di Bench test, ditambah gauge tegangan aki dan hitungan pulsa. Pulsanya dijalankan dari tombol **Injector #n** di Bench test.

Untuk membandingkan aliran injektor, pakai jumlah pulsa yang sama untuk setiap injektor lalu ukur bensin yang keluar. Tegangan aki memengaruhi aliran, jadi jaga tegangan tetap stabil selama tes.

## Base Tunes

**Controller → Base Tunes**

Tombol yang mengisi tune dengan preset. Setelah menekan tombol, sambung ulang TunerStudio ke ECU supaya nilai baru terbaca.

Di Mazduino Mega100 dan Mega100-512, dialog ini berisi tombol **Speeduino pins** untuk memilih pin sesuai board Speeduino yang dipakai, lihat [Preset Pin Board Speeduino](mazduino-mega100.md#preset-pin-board-speeduino). Board lain tidak punya tombol preset di sini.

## SPI Buses dan SPI Devices

**Controller → SPI Buses** dan **SPI Devices**

Pin bus SPI dan perangkat SPI (misalnya akselerometer). Pin SPI sudah diisi sesuai board, termasuk SPI untuk SD card. Jangan diubah. Perubahan baru berlaku setelah ECU di-restart.

## rusEFI Console

**Controller → rusEFI console**

Hanya berisi **Engine Sniffer Threshold**: engine sniffer (tampilan sinyal trigger dan output di rusEFI console) mati di atas RPM ini. Varian [BIGFUEL](firmware/bigfuel.md) tidak punya engine sniffer.

## SD Card Logger

**Controller → SD Card Logger**

![SD Card](img/tunerstudio/controller-sd-card.jpg)

ECU bisa menulis datalog ke microSD tanpa laptop. Tidak semua board punya slot SD, dan Mega100-512 tidak punya SD card logging.

**SD Card Interface:**

- **SD Card Logging**: enable.
- **CS Pin** dan **SPI**: sudah diisi sesuai board. Jangan diubah.

Indikator di bawahnya: **SD card present**, aktivitas **SD WR**/**SD RD**.

**SD Card Logging:**

- ECU mulai menulis log saat menyala **tanpa** USB, dan USB tidak tersambung selama 15 detik.
- Saat ECU mendapat listrik dari USB, SD card muncul di komputer sebagai drive, dan ECU tidak menulis log.
- **Always start in Logging mode**: tetap menulis log walaupun USB tersambung.
- **SD logger mode**: **Full MLG** (log sensor dan fungsi mesin, seperti datalog TunerStudio) atau **Trigger** (log trigger kecepatan tinggi, sangat boros tempat).
- **MLG logger rate**: baris log per detik (Hz).
- **Trigger logger foramt**: format log mode Trigger.

### SD Conditional Logging

Tanpa syarat, ECU menulis log terus selama mesin hidup, termasuk berjam-jam idle dan jalan santai. **Conditional logging** membuat ECU hanya menulis log saat syarat terpenuhi, misalnya saat dyno atau launch.

| Field | Keterangan |
|---|---|
| **Conditional logging** | **enabled** untuk memakai syarat. **disabled** = log terus seperti biasa. |
| **Start RPM** | Log mulai di RPM ini atau lebih. |
| **Stop RPM** | Batas bawah, harus lebih kecil dari Start RPM. |
| **Stop delay** | Log berhenti setelah RPM berada di bawah Stop RPM selama waktu ini (detik). |
| **Also require TPS above** | Syarat tambahan untuk mulai. 0 = diabaikan. |
| **Also require MAP above** | Syarat tambahan untuk mulai. 0 = diabaikan. |
| **Also require speed above** | Syarat tambahan untuk mulai. 0 = diabaikan. |
| **Toggle button pin** | Tombol tekan-nyala tekan-mati. Kalau diisi, tombol yang menentukan, bukan RPM. |
| **Toggle button mode** | Mode pin tombol. |

Syarat TPS, MAP, dan kecepatan hanya dicek saat mulai, bukan untuk berhenti. Setiap sesi logging menjadi file sendiri.

**Logging state** menampilkan alasan log berjalan atau tidak: 3 = log tanpa syarat, 4 = sedang log, 5 = stop delay, 6 = menunggu RPM, 7 = menunggu syarat tambahan, 8 = tombol OFF.

Nilai di screenshot (800, 700, 30) adalah nilai awal firmware saat fitur ini belum pernah diisi.

**SD commands:**

- **Mount to PC** / **Mount to ECU** / **Unmount**: memindahkan akses SD card antara komputer dan ECU.
- **Format**: menghapus semua isi SD card.
- **Remove all fail reports**: menghapus laporan error yang disimpan ECU di SD card. Hanya berjalan saat SD card ter-mount ke ECU.

Indikator **SD error** dan **FRESULT** menunjukkan error kartu. Kalau error, coba format kartu atau ganti kartu.

## Connection

**Controller → Connection**

![Connection](img/tunerstudio/controller-connection.jpg)

- **uartConsoleSerialSpeed**: baud rate port serial utama (TTL). Di Mazduino Core, port ini dipakai untuk Bluetooth.
- **enableKline**: lihat [K-Line](#k-line).
- **Calibration Secondary Serial**: port serial kedua untuk TunerStudio, dipakai untuk modul Bluetooth di board selain Core.
  - **tunerStudioSerialSpeed**: baud rate, harus sama dengan modul Bluetooth.
  - **TX pin** / **RX pin**: biarkan sesuai default board. Hanya pin USART tertentu yang bekerja.

Port serial hanya dibuka sekali saat ECU menyala. Setelah mengubah baud rate, burn lalu **restart ECU**.

Pin, wiring, dan cara pairing ada di [TunerStudio lewat Bluetooth](firmware/bluetooth.md).

## Outputs Diagnostic

**Controller → Outputs diagnostic**

Indikator status diagnosa setiap output ignition dan injektor (misalnya open load atau short). Indikator ini hanya berisi informasi kalau driver output di board melaporkan diagnosa.

## Full Pinout

**Controller → Full pinout - Output**, **Full pinout - Input**, **Full pinout - Internal**

![All IO - Outputs](img/tunerstudio/controller-pinout-outputs.jpg)

Daftar semua pin yang dipakai, dikumpulkan di satu tempat: output (coil, injektor, relay, solenoid, GP PWM), input, dan pin internal. Dialog ini untuk melihat pin mana yang sudah terpakai dan mencari pin yang dipakai dua fungsi sekaligus. Pengaturan fiturnya tetap di menu masing-masing.

Pin yang sama tidak boleh dipakai dua fungsi. Kalau bentrok, ECU melaporkan error pin saat menyala.

## Traction Control

**Controller → Traction Control ETB Drop**, **Traction Control Timing Adjustment**, **Traction Control Skip Ignition**

Mengurangi tenaga saat roda penggerak slip. Butuh rasio slip roda, yang dihitung dari dua sensor kecepatan roda: atur di [Aux Sensors](tunerstudio-sensors.md#aux-sensors) (**Use Aux Speed Sensors for slip ratio** atau **Use VSS As Second Wheel Speed**).

Ketiga tabel memakai sumbu yang sama:

- **Sumbu X**: kecepatan kendaraan (km/h).
- **Sumbu Y**: rasio slip roda. 1.0 = tidak slip, 1.1 = slip 10%.

| Tabel | Isi |
|---|---|
| **ETB Drop** | Pengurangan bukaan throttle elektronik dalam %, nilai negatif. Hanya ada di board dengan ETB (Mazduino Core, Mini 6CH, Mega100). |
| **Timing Adjustment** | Koreksi timing dalam derajat. Nilai negatif mengurangi timing. |
| **Skip Ignition** | Persentase event ignition yang dilewati, misalnya 50% = setengah percikan dilewati. |

Di dialog Skip Ignition ada **useHardSkipInTraction**, yang memilih limiter skip mana yang dipakai traction control: hard skip limiter (**yes**) atau soft (**no**).

Mulai dengan nilai kecil, tes di tempat yang aman, lalu cek hasilnya di datalog.

## K-Line

**Controller → K-Line**

Komunikasi K-Line untuk beberapa mesin Honda. Tidak dipakai di instalasi Mazduino biasa. Biarkan **enableKline** di dialog Connection pada **disabled**.

## Tune Lock

**Controller → Tune Lock**

Mengunci tune dengan pincode supaya tidak bisa dibaca atau diubah.

- **I understand ECU Locking**: harus **yes** dulu sebelum pincode bisa diisi.
- **Tune read/write pincode**: pincode.

!!! warning "Pincode hilang"
    Membuka kunci hanya bisa lewat rusEFI console. Kalau pincode lupa, satu-satunya jalan adalah mengembalikan firmware ke default, dan tune ikut hilang. Simpan tune dan catat pincode sebelum mengaktifkan fitur ini.

## Fitur Khusus Lainnya

Item berikut hanya untuk mesin atau keperluan tertentu. Instalasi biasa tidak perlu mengubahnya.

- **Harley**: Automatic Compression Release untuk mesin Harley-Davidson. Pin ACR, kapan dimatikan, dan tombol tes.
- **Idle flow estimate** dan **Idle airmass/timing equivalence**: kurva untuk model aliran udara idle. Aktif hanya kalau model idle tersebut dipakai.
- **Rotary**: **Enable Trailing Sparks** dan pin coil trailing, untuk mesin rotary atau mesin dua busi per silinder.
- **Torque**: **Throttle effective area**, tabel **Torque**, **Torque Table Generator**, dan **TMF**. Estimasi torsi mesin.
- **Help → Mazduino Help**: membuka [wiki.mazduino.com](https://wiki.mazduino.com/).

Di Mazduino Mega100, menu ini juga menampilkan item GDI dan HPFP (pompa bensin tekanan tinggi). Item itu untuk mesin injeksi langsung dan tidak dipakai pada mesin injeksi port.

## Menu View

Menu **View** berisi dialog live data yang hanya bisa dibaca: nilai internal firmware per modul, ditampilkan saat ECU terhubung. Nama dialognya mengikuti nama modul di firmware, misalnya:

- **fuel_computer**, **injector_model**, **wall_fuel_state**: perhitungan bahan bakar.
- **ignition_state**: perhitungan timing.
- **trigger_central**, **trigger_state_primary**: status trigger, berguna saat sinyal crank atau cam bermasalah.
- **idle_state**, **closed_loop_idle**: status idle.
- **short_term_fuel_trim_state**, **long_term_fuel_trim_state**: status fuel trim.
- **launch_control_state**, **boost_control**, **ac_control**, **fan_control0/1**, **fuel_pump_control**, **main_relay**: status masing-masing fitur.
- **live_data_rotational_idle**: status [Rotational Idle](firmware/rotational-idle.md).

Dialog ini membantu mencari tahu kenapa sebuah fitur tidak aktif. Tidak ada setting yang bisa diubah di sini.
