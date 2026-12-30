# Kirim Data Log

Kirim data log kalau mesin tidak mau hidup, atau hidup tapi bermasalah: brebet,
mati sendiri, idle tidak stabil, atau tenaga hilang. Data log dikirim bersama
file tune lewat satu link.

## 1. Rekam Data Log

Sambungkan laptop ke ECU, lalu rekam sesuai keadaan mesin:

- **Mesin tidak mau hidup**: pastikan aki penuh, mulai rekam, lalu starter
  sekitar 10 detik.
- **Mesin hidup tapi bermasalah**: rekam saat masalahnya muncul.

!!! warning "Jangan operasikan laptop sambil menyetir"
    Kalau masalahnya muncul saat jalan, ajak orang kedua untuk memegang laptop.

### TunerStudio

1. Pilih **Data Logging → Start Logging**, lalu beri nama file.
2. Starter mesin, atau tunggu sampai masalahnya muncul.
3. Pilih **Data Logging → Stop Logging**.
4. Simpan tune: **File → Save Tune As** (file `.msq`).

File log bisa dibuka lewat **Data Logging → Show DataLog Folder**.

### Mazduino Tuner

Selama ECU terhubung, data sudah direkam otomatis.

1. Starter mesin, atau tunggu sampai masalahnya muncul.
2. Buka tab **Logger**, lalu klik **Save** (file `.mlg`).
3. Simpan proyek dengan **Save** di toolbar (file `.mdt`).

Lihat [Logger dan Real Time](mazduino-tuner-logger.md).

## 2. Unggah ke mazduino.com/tune

1. Masuk dulu ke akun Anda di [mazduino.com](https://mazduino.com/auth/login).
2. Buka [mazduino.com/tune](https://mazduino.com/tune), lalu klik
   **Buka file tune** dan pilih file `.msq` atau `.mdt`. Kalau diminta INI,
   pilih atau upload file `.ini` firmware ECU Anda.
3. Di bagian **Bagikan tune ini**, isi **Kendaraan dan mesin**, lalu klik
   **Buat link**.
4. Klik **Buka** di samping link.
5. Di halaman tune itu, klik **Buka log** dan pilih file log.
6. Klik **Lampirkan log**, lalu tunggu sampai selesai.
7. Klik **Salin link**.

!!! warning "Link bisa dibuka siapa saja"
    Siapa pun yang punya link bisa melihat tune, mengunduh file `.msq`, dan
    membuka log. Klik **Berhenti membagikan** kalau sudah selesai.

## 3. Kirim Link ke Chat Toko

Tempel link di chat toko di [mazduino.com](https://mazduino.com), lalu tulis:

- board dan revisinya, misalnya LITE v0.3;
- mesin;
- trigger: jenis dan jumlah tooth, sensor crank dan cam;
- apa yang terjadi, dan kapan.
