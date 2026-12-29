# Update Firmware dengan Mazduino Flasher

**Mazduino Flasher** adalah aplikasi desktop untuk mengupdate firmware ECU Mazduino, dash Racedash, dan CAN IO Extender. Untuk ECU, aplikasi ini memasukkan ECU ke mode update sendiri, jadi tidak perlu jumper BOOT0, tidak perlu membuka case, dan tidak perlu software lain.

Cara lain untuk update firmware ECU adalah lewat [Mazduino Tuner](mazduino-tuner-update-firmware.md). Pakai salah satu saja.

!!! warning "Masih versi alpha"
    Mazduino Flasher masih dalam tahap uji dan saat ini baru tersedia untuk **macOS di Mac Apple Silicon (M1 atau lebih baru)**. Mac Intel belum didukung, dan versi Windows menyusul.

## Isi

- [Download dan Instalasi](#download-dan-instalasi)
- [Sebelum Update ECU](#sebelum-update-ecu)
- [Langkah Update ECU](#langkah-update-ecu)
- [Memakai File Sendiri](#memakai-file-sendiri)
- [ECU yang Sudah dalam Mode Update](#ecu-yang-sudah-dalam-mode-update)
- [Setelah Update](#setelah-update)
- [Racedash dan CAN IO Extender](#racedash-dan-can-io-extender)
- [Jika Update Gagal](#jika-update-gagal)

## Download dan Instalasi

1. Download file `MazduinoFlasher-<versi>-macos.zip` dari [halaman Releases Mazduino Flasher](https://github.com/mazduino/mazduino-flasher/releases).
2. Unzip, lalu pindahkan **Mazduino Flasher** ke folder **Applications**.
3. Buka aplikasinya. Versi alpha belum dinotarisasi Apple, jadi macOS menampilkan pesan bahwa aplikasi tidak bisa diperiksa. Klik **Done**, buka **System Settings › Privacy & Security**, lalu klik **Open Anyway** di samping Mazduino Flasher.
4. Login dengan akun Mazduino (**Sign in with Google**). Login dibutuhkan untuk firmware dash; untuk ECU, daftar rilis diambil dari halaman rilis [mazduino-fw](https://github.com/mazduino/mazduino-fw/releases).

Tidak ada software lain yang perlu dipasang. Semua alat untuk menulis firmware sudah ada di dalam aplikasi.

## Sebelum Update ECU

- **Lepas suplai 12V dan pastikan mesin mati.** Selama update, ECU hanya mendapat power dari USB.
- Jangan cabut kabel USB sampai proses selesai.
- Simpan tune ECU dulu (file `.msq` dari TunerStudio atau proyek dari Mazduino Tuner). Mazduino Flasher hanya menulis firmware dan tidak menyimpan tune.
- Firmware untuk board yang salah membuat ECU mati sampai di-flash ulang secara manual dalam mode update. Pastikan **Board** sesuai dengan ECU Anda.

<a id="tune-firmware-lama"></a>

### Firmware ECU Lebih Lama dari 2026-08-20

!!! warning "Tune di ECU kembali ke nilai bawaan"
    Kalau firmware di ECU lebih lama dari 2026-08-20, update mengembalikan tune
    ke nilai bawaan. Simpan tune ke file sebelum update.

Cek tanggal firmware di signature, misalnya `master.2026.08.20` = 20 Agustus
2026:

- **Mazduino Tuner**: tertulis di kanan atas saat ECU terhubung.
- **Mazduino Flasher**: klik **Read**, lihat tanggal **built**.
- **TunerStudio**: baris `signature` di file
  [`projectCfg/mainController.ini`](downloads.md#file-ini-per-versi-firmware).

Update dari firmware yang lebih lama:

1. Simpan tune ke file: `.msq` dari TunerStudio, atau proyek dari Mazduino Tuner.
2. Update firmware.
3. Pakai file `.ini` firmware baru, lalu muat kembali tune Anda. Kalau update
   lewat Mazduino Tuner, pilih **Restore the tune from before the update**.
4. Cek injector, coil, trigger, sensor, dwell, dan pin.
5. Burn.
6. Baru hidupkan mesin.

Firmware 2026-08-20 atau lebih baru: tune tetap ada saat di-update. Tetap simpan
tune sebelum setiap update.

## Langkah Update ECU

<a id="nightly-2026-12-29-2"></a>

!!! warning "Mega100 dengan Mazduino Tuner 0.1.0-alpha.3: hati-hati dengan Restore"
    **Pasang [Mazduino Tuner 0.1.0-alpha.4](https://github.com/mazduino/mazduino-tuner/releases/tag/v0.1.0-alpha.4) dulu, baru update firmware.** Versi itu tidak lagi mengubah pin sensor menjadi `INVALID`. Pilihan tombol menurut tanggal firmware di bawah tetap berlaku. Dengan firmware lama sebelum 2026-08-20, cek juga pin sensor di alpha.4: isinya pin bawaan Speeduino v0.4.

    - **Firmware lama 2026-08-20 atau lebih baru:** pilih **Keep what the ECU has now** (**Pakai isi ECU sekarang**).
    - **Firmware lama sebelum 2026-08-20:** pilih **Restore the tune from before the update** (**Pulihkan tune sebelum update**), jangan hidupkan mesin, lalu [pilih ulang pin sensor](mazduino-mega100.md#mazduino-tuner-alpha3).

    Kalau muncul dialog **The tunes in Mazduino Tuner and in the ECU are not the
    same** (juga saat membuka proyek lama), salin file proyek dulu, karena **Use
    the ECU tune** (**Pakai tune ECU**) menimpa file proyek dengan isi ECU. Lalu:

    - Firmware lama 2026-08-20 atau lebih baru, atau tune sudah dikembalikan dengan Restore: pilih **Use the ECU tune** (**Pakai tune ECU**).
    - Firmware lama sebelum 2026-08-20 dan tune belum dikembalikan: pilih **Send the Mazduino Tuner tune to the ECU** (**Kirim tune Mazduino Tuner ke ECU**), jangan hidupkan mesin, lalu pilih ulang pin sensor.

    Tombol **Send the Mazduino Tuner tune to the ECU**
    (**Kirim tune Mazduino Tuner ke ECU**) sama dengan Restore. Kalau sudah
    telanjur, jangan hidupkan mesin dan ikuti [langkah perbaikan](mazduino-mega100.md#mazduino-tuner-alpha3).

!!! info "Ada dua rilis tanggal 29 Desember 2026"
    Pakai yang berakhiran **-2**:
    [Nightly 2026-12-29-2](https://github.com/mazduino/mazduino-fw/releases/tag/2026-12-29-2),
    bukan `2026-12-29`.

1. Pilih tab **ECU** di bagian atas.
2. Hubungkan ECU ke Mac dengan kabel USB. Dalam beberapa detik ECU muncul di **Serial port**. Hanya ECU Mazduino yang ditampilkan di daftar ini.
3. Klik **Read** kalau board belum terbaca. Di bawah port akan tertulis nama board dan tanggal build firmware yang sekarang terpasang, misalnya `mazduino-core, built 2026-10-22`.

    ![Mazduino Flasher, tab ECU](img/flasher/flasher-ecu.png)

4. Di bagian **Firmware**, pilih **Published Release**, lalu pilih tanggal di **Release**. **Board** terisi otomatis dari hasil Read.
5. Klik **Flash ECU**. Aplikasi menampilkan ringkasan **Write this firmware to the ECU?**. Periksa board dan rilisnya, lalu konfirmasi.

Aplikasi lalu bekerja sendiri:

1. meminta ECU masuk ke mode update (*Putting the ECU into update mode...*)
2. menghapus dan menulis flash. Progresnya terlihat di panel **Status** sebelah kanan
3. menunggu ECU restart dan membaca ulang board-nya

![Proses menulis firmware](img/flasher/flasher-ecu-writing.png)

Update selesai jika status berubah menjadi **DONE** dan di **Activity** tertulis *Done - the ECU is restarting on the new firmware*.

![Update selesai](img/flasher/flasher-ecu-done.png)

## Memakai File Sendiri

Pilih **Your Own File** di bagian **Firmware**, klik **Choose File**, lalu pilih file `.bin` atau `.hex`. Aplikasi tidak bisa memastikan file itu dibuat untuk board yang terhubung, jadi muncul peringatan merah dan kotak **I understand the risk, continue**. Centang kotak itu setelah Anda yakin filenya benar, lalu klik **Flash ECU**.

Peringatan dan kotak yang sama juga muncul kalau board belum dibaca (**Read**), kalau ECU dalam mode update, atau kalau board yang dipilih berbeda dari board yang dilaporkan ECU.

## ECU yang Sudah dalam Mode Update

ECU yang sudah berada dalam mode update (misalnya setelah update sebelumnya gagal, atau setelah BOOT0 ditahan) dikenali langsung. Bagian ECU menampilkan **UPDATE MODE - Ready to flash**, dan serial port tidak dibutuhkan.

![ECU dalam mode update](img/flasher/flasher-ecu-update-mode.png)

Dalam mode ini ECU tidak bisa melaporkan board-nya, jadi **Board** harus dipilih sendiri. Pilih dengan teliti, centang **I understand the risk, continue**, lalu klik **Flash ECU**.

## Setelah Update

- Pasang kembali suplai 12V setelah ECU menyala lagi.
- Ganti file `.ini` di project TunerStudio dengan file dari rilis yang sama. Lihat [File INI per Versi Firmware](downloads.md#file-ini-per-versi-firmware). Mazduino Tuner membaca menu langsung dari ECU, jadi tidak perlu file `.ini`.
- Periksa tune. Firmware baru bisa mengembalikan sebagian pengaturan ke nilai bawaan. Bandingkan dengan tune yang disimpan sebelum update, lalu burn kalau perlu.

## Racedash dan CAN IO Extender

Mazduino Flasher juga dipakai untuk:

- **Racedash** (tab **DASH**): lewat USB atau WiFi dash. Model dan revisi hardware dibaca dari dash sendiri. **Update firmware** mempertahankan pengaturan dash, sedangkan **Full flash** (hanya lewat USB) menulis ulang semuanya dan menghapus pengaturan. Firmware dash diambil dari akun Mazduino, jadi harus login dulu. Lihat juga [Update Firmware Racedash](mazduino-racedash.md#update-firmware).
- **CAN IO Extender** (tab **IO EXTENDER**): menulis rilis yang sesuai dengan kristal board dan nomor node CAN. Lihat [CAN IO Extender → Firmware](can-io-extender.md#firmware).

## Jika Update Gagal

| Pesan / masalah | Solusi |
|---|---|
| **No ECU found** | Cek kabel USB dan pastikan kabelnya bisa untuk data, bukan kabel khusus charging. ECU muncul beberapa detik setelah dicolok. |
| **The ECU did not enter update mode** | Masuk mode update secara manual: tahan BOOT0, tekan reset atau cabut lalu colok lagi USB, lepas BOOT0, lalu klik **Flash ECU** lagi. ECU akan terdeteksi sebagai **UPDATE MODE**. |
| **Writing did not finish** | Cek kabel, lalu ulangi. Kalau ECU tidak menyala lagi, ulangi dari mode update. |
| **Could not load the firmware list** | Cek koneksi internet, lalu tekan tombol refresh di kanan atas. |
| ECU mati setelah flash board yang salah | Masuk mode update secara manual, pilih board yang benar, lalu flash ulang. |

Log tersimpan di `~/Library/Logs/MazduinoFlasher/flasher.log`. Tombol **Log file** di panel Activity membuka file ini. Untuk melaporkan masalah, pakai **Report a problem** di menu aplikasi (ikon titik tiga) dan lampirkan log, atau buka [issue di GitHub](https://github.com/mazduino/mazduino-flasher/issues). Sertakan versi aplikasi (menu › **About Mazduino Flasher**), board dan firmware yang ditulis, serta apa yang terjadi.
