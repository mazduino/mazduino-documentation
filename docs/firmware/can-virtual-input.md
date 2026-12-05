# CAN Virtual Input (Digital)

CAN Virtual Input membuat satu bit dalam frame CAN dibaca sebagai **switch
digital** di ECU, sama seperti switch fisik yang tersambung ke konektor ECU.

Berguna untuk menerima sinyal ON/OFF dari perangkat CAN, misalnya tombol di
setir, Switch Panel di Racedash Pro, atau modul eksternal.

---

## Cara Kerja

- Ada 8 slot, **CAN Switch 1** sampai **CAN Switch 8**.
- Setiap slot membaca satu bit dari satu byte pada satu CAN ID. Nilai bit itu
  menjadi status switch (1 = ON).
- Setiap frame dengan CAN ID itu memperbarui status dan mengulang hitungan
  **Timeout**.
- Kalau tidak ada frame selama **Timeout**, switch terbaca sesuai **Default
  value**. Sejak ECU menyala sampai frame pertama datang, switch juga terbaca
  Default value.
- **Timeout** 0: ECU menahan status terakhir sampai frame berikutnya datang
  atau ECU dimatikan.

CAN Switch 1–8 muncul di daftar pin input, sehingga bisa dipilih di field pin
switch fitur apa pun: launch, [pit limiter](pit-limiter.md), anti-lag, DFCO, STFT, rotational idle, tombol
start, dan lainnya.

!!! note "Versi firmware"
    **Timeout** dan **Default value** bekerja mulai firmware Mazduino FW yang
    lebih baru dari Nightly 2026-11-29. Firmware yang lebih lama mengabaikan
    keduanya dan selalu menahan status terakhir.

---

## Konfigurasi di TunerStudio

Buka **CAN-bus → CAN Switch inputs**. Satu baris per slot:

![CAN Switch inputs](../img/tunerstudio/canbus-switch-inputs.jpg)

| Kolom | Keterangan |
| :--- | :--- |
| **CAN ID** | ID frame dari perangkat pengirim, desimal (`256`) atau heksadesimal dengan awalan `0x` (`0x100`) |
| **Byte** | Posisi byte di data frame (0–7) |
| **Bit** | Posisi bit di byte itu (0–7) |
| **Timeout (sec)** | Lama tanpa frame sebelum switch kembali ke Default value (0–10 detik, 0 = tahan status terakhir). Tune baru mulai dengan 1,0 |
| **Default value** | Status switch saat timeout atau sebelum frame pertama: 0 = OFF, 1 = ON |
| **Mode** | **Momentary**: switch ON selama bit bernilai 1. **Latch**: setiap tekanan (bit berubah dari 0 ke 1) menyalakan atau mematikan switch. Lihat [Mode Latch](#mode-latch) |

!!! warning "Cara menulis CAN ID di TunerStudio"
    Kolom **CAN ID** menerima heksadesimal **dengan awalan `0x`** (`0x100`,
    huruf besar atau kecil) atau desimal (`256`). Isian disimpan apa adanya:
    `0x100` tetap tampil `0x100` setelah Burn dan dibaca ulang dari ECU.

    - Heksadesimal tanpa `0x` dibaca sebagai desimal dan berhenti di huruf
      pertama: `7E0` terbaca 7, `100` terbaca 100 (`0x64`).
    - Akhiran `h` tidak dikenali: `100h` terbaca 100.
    - Isian tanpa angka, atau `0`, berarti slot mati. Tidak ada pesan error,
      jadi CAN ID yang salah tulis membuat switch diam saja.

    Aturan yang sama berlaku untuk CAN Sensor inputs, CAN Analog inputs dan
    CAN Outputs.

Lalu di dialog fitur, pilih **CAN Switch N** di field pin-nya dan set mode
pin ke **DEFAULT**. Slot CAN Switch tidak punya pilihan active-low; untuk
membalik status, pakai mode pin INVERTED di dialog fitur.

### Memilih Timeout

- Isi lebih dari dua kali jarak kirim perangkat pengirim, supaya satu frame
  yang terlambat tidak membuat switch berkedip. Untuk Racedash Pro (kirim
  ulang tiap 400 ms) pakai 1,0 detik.
- Kalau perangkat hanya mengirim saat tombol ditekan, Timeout membuat
  tekanan itu menjadi pulsa sepanjang Timeout.
- Isi 0 hanya kalau perangkat mengirim frame OFF sendiri dan status harus
  tertahan walau pengiriman berhenti.

### Memilih Default value

Isi dengan status yang aman saat perangkat pengirim mati atau kabel CAN
lepas. Untuk launch, anti-lag, atau tombol start: 0. Untuk fitur yang
normalnya boleh bekerja, seperti DFCO dan STFT: 1.

---

## Mode Latch

Mode **Latch** dipakai untuk keypad CAN yang tombolnya hanya mengirim 1 selama
ditekan. Satu tekanan menyalakan switch, tekanan berikutnya mematikannya,
seperti saklar on/off.

- Setelah ECU menyala, switch mulai OFF. Frame pertama hanya dipakai sebagai
  acuan: tombol yang sudah tertahan saat frame pertama datang tidak dihitung
  sebagai tekanan.
- Kalau frame berhenti lebih lama dari **Timeout**, switch terbaca **Default
  value** dan status latch dilupakan. Saat frame datang lagi, switch mulai
  OFF lagi.
- Timeout tetap perlu diisi lebih dari dua kali jarak kirim keypad. Kalau
  keypad hanya mengirim frame saat tombol berubah, isi Timeout 0 supaya status
  latch tidak hilang di antara tekanan.
- Kembali ke Momentary melupakan status latch.

!!! note "Versi firmware"
    Kolom **Mode** ada di firmware Mazduino FW yang lebih baru dari Nightly
    2026-12-05. Tune lama terbaca dengan Mode Momentary, sama seperti
    sebelumnya.

Untuk kondisi yang lebih rumit, misalnya tombol yang hanya berlaku di bawah
kecepatan tertentu, gabungkan CAN Switch dengan
[Logic Outputs](logic-outputs.md).

---

## Contoh: Tombol Launch Control via CAN

Tombol launch di setir mengirim status di CAN ID `0x101`, byte 0, bit 3,
diulang tiap 100 ms:

| Kolom | Isi |
| :--- | :--- |
| **CAN ID** | `0x101` |
| **Byte** | 0 |
| **Bit** | 3 |
| **Timeout (sec)** | 0.5 |
| **Default value** | 0 |

Di **Advanced → Launch Control**, set **Activation Mode** ke **Launch
Button** dan pilih **CAN Switch 1** di **Launch Button**. Kalau modul setir
mati, launch mati sendiri setelah 0,5 detik.

Contoh lengkap dengan Racedash Pro:
[Switch Panel Racedash Pro untuk Fitur ECU](../racedash-switch-panel-ecu.md).
