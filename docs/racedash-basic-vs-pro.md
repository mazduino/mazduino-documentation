# Racedash Basic vs Racedash Pro

Mazduino Racedash ada dalam dua lini:

- **Racedash Basic** — M1, M2, M3, C1. Layar 3.5" dan 4", tanpa layar sentuh,
  semua pengaturan dari HP lewat aplikasi DashTune.
- **Racedash Pro** — M4, M5, M7, M7 Pro. Layar 4.3" sampai 7" dengan layar
  sentuh, menu lengkap di layar, dan fitur tambahan seperti Switch Panel di
  layar, alarm, dan data log.

Keduanya membaca data dari ECU yang sama (decoder ECU-nya sama), tersambung ke
DashTune lewat **Bluetooth**, dan menerima update firmware dari DashTune.

## Perbandingan singkat

| | Racedash Basic | Racedash Pro |
| :---- | :---- | :---- |
| Model | M1, M2, M3, C1 | M4, M5, M7, M7 Pro |
| Ukuran layar | 3.5" dan 4" | 4.3", 5", dan 7" |
| Layar sentuh | Tidak | Ya |
| Pengaturan | DashTune (Bluetooth) | Menu di layar dan DashTune (Bluetooth) |
| Tampilan | Tema Classic bawaan, tema lain dipasang dari DashTune | Template bawaan dan tema dari Theme Store di DashTune |
| Pilihan ECU | M2, M3, C1: dipilih dari DashTune. M1: sesuai pesanan | Dipilih dari menu di layar atau DashTune |
| RPM shift light (LED) | Bar RPM, pada model yang punya strip LED | Atur tiap LED, Shift RPM per gigi, kedip di limiter, lampu sein di bar |
| Switch Panel (tombol CAN) | Diatur dan dinyalakan dari DashTune, setelah update firmware dash | Di layar dash, termasuk tombol START untuk Standalone ECU |
| Alarm di layar | — | Ya |
| Data log | — | Ya, disimpan di memori dash |
| Navigasi dan musik dari HP | — | Ya, lewat DashTune |
| Input saklar tambahan | — | M7 Pro dan M4 / M5 revisi baru |
| Sensor kemiringan (roll dan pitch) | — | Opsional pada M4 / M5 revisi baru |
| Modul GPS | — | Opsional, dipilih saat order |
| Update firmware | Dari DashTune, lewat Bluetooth | Dari DashTune, dash masuk mode OTA dan file dikirim lewat WiFi dash |
| Reset pabrik | Dari DashTune | Dari menu About di layar |

## ECU yang didukung

| ECU | Racedash Basic | Racedash Pro |
| :---- | :---- | :---- |
| rusEFI / Mazduino | Ya | Ya |
| Haltech Elite / Nexus | Ya | Ya |
| MaxxECU | Ya | Ya |
| ECUMASTER EMU Black | M2, M3, C1 | Ya |
| Link G4+ / G4X / G5 | M2, M3, C1 | Ya |
| aRacer Super X | Ya | Ya |
| Speeduino (Serial) | Ya | Ya |
| OBD-II (ECU standar mobil) | M2, M3, C1 | Ya |
| Megasquirt 3 / MS2-Extra | — | Ya (eksperimental) |
| M-Link ([CAN IO Extender](can-io-extender.md)) | — | Ya |
| Custom (peta data CAN sendiri) | Ya | — |

Pada **Racedash Pro** dan **Racedash Basic M2, M3, C1**, ECU cukup dipilih dari
menu, tanpa ganti firmware. **Racedash M1** memakai firmware untuk ECU sesuai
pesanan; kalau ECU di mobil diganti merek, firmware-nya bisa diganti dari
DashTune tanpa mengirim dash kembali. Speeduino memakai firmware Speeduino
tersendiri karena sambungannya serial.

Apa yang harus diaktifkan di sisi ECU dibahas di
[Konfigurasi ECU untuk Racedash](setting-ecu-racedash.md).

## Model dan statusnya

| Lini | Model | Layar | Status |
| :---- | :---- | :---- | :---- |
| Basic | M1 | 3.5" dan 4" | Tidak diproduksi lagi |
| Basic | M2 | 4", dengan LED RPM | Dijual |
| Basic | M3 | 4" | Tidak diproduksi lagi |
| Basic | C1 | 3.5" | Tidak diproduksi lagi |
| Pro | M4 | 4.3", dengan LED shift light | Dijual |
| Pro | M5 | 5", dengan LED shift light | Dijual |
| Pro | M7 | 7", dengan LED shift light | Dijual |
| Pro | M7 Pro | 7", layar paling tajam, speaker, slot microSD | Dijual |

Model yang tidak diproduksi lagi tetap mendapat update firmware dan tema dari
DashTune.

**M4 / M5 revisi baru** menambahkan buzzer untuk alarm, colokan 8 pin untuk
input saklar, dan sensor kemiringan sebagai opsi.

## Mana yang dipilih?

- **Racedash Basic** cocok kalau yang dibutuhkan adalah dash ringkas yang
  menampilkan data ECU dengan jelas, dan semua pengaturan cukup dari HP.
- **Racedash Pro** cocok kalau ingin layar lebih besar, mengatur langsung di
  layar, menekan tombol CAN dari dash (misalnya fan, launch control, atau
  START untuk Standalone ECU), mengatur shift light per gigi, alarm, atau
  data log.

Panduan lengkap masing-masing ada di halaman
[Racedash Basic](mazduino-racedash.md) dan [Racedash Pro](mazduino-racedash-pro.md).
