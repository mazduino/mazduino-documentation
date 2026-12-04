# Pit Limiter

Pit limiter menahan mobil di batas kecepatan pit lane selama tombolnya aktif. Di bawah target timing dikurangi, di atas target spark di-cut. Bahan bakar tidak pernah di-cut. Fitur ini khusus firmware Mazduino, ada mulai firmware Nightly 5 Desember 2026.

Lokasi menu: **Advanced → Pit Limiter** (di bawah Launch Control).

---

## Cara Kerja

- **Di bawah target**: timing mulai dikurangi sejauh **Timing band below target** sebelum target, dan mencapai **Max timing retard** tepat di target. Mobil mendekati batas dengan halus, tanpa tersendat.
- **Di atas target**: spark cut naik dari 0 di target sampai cut penuh di target + **Cut window above target**.
- **Throttle elektronik** (opsional): bukaan throttle dibatasi selama membatasi.
- **Saat tombol dilepas**: pengurangan timing dan batas throttle hilang perlahan selama **Ramp-out time on release**, supaya mobil tidak menghentak keluar pit.

---

## Pengaturan

### Aktivasi

| Field | Keterangan |
|---|---|
| **Pit Limiter** | enabled untuk menyalakan. |
| **Button mode** | **Hold**: aktif hanya selama tombol ditekan. **Toggle**: setiap tekan menyalakan atau mematikan. |
| **Activation switch pin** / **Switch pin mode** | Tombol fisik di konektor ECU, atau **CAN Switch 1–8** untuk tombol dari dash atau switch panel lewat CAN. Untuk tombol fisik ke ground pilih **INVERTED PULLUP**. |
| **Indicator light output** / **Indicator light mode** | Output lampu pit limiter (opsional). |

### Batas Kecepatan

| Field | Keterangan |
|---|---|
| **Pit lane speed** | Kecepatan yang ditahan. |
| **Timing band below target** | Timing mulai dikurangi sejauh ini di bawah target, dan mencapai pengurangan penuh di target. 0 = pengurangan penuh langsung di target. |
| **Cut window above target** | Spark cut naik dari 0 di target sampai cut penuh sejauh ini di atas target. 0 = semua spark di-cut di target. |
| **Max timing retard** | Pengurangan timing terbesar, dalam derajat (relatif terhadap tabel, bukan timing mutlak). |
| **Throttle cap (ETB only, 0 = off)** | Hanya untuk throttle elektronik: bukaan throttle maksimal selama membatasi. 0 = throttle tidak dibatasi. |
| **Ramp-out time on release** | Waktu pengurangan timing dan batas throttle hilang perlahan setelah tombol dilepas. 0 = langsung hilang. |

Nilai bawaan pada tune baru: Pit lane speed 60 km/h, Timing band 5 km/h, Cut window 3 km/h, Max timing retard 10°. Pada tune lama yang dibuat sebelum fitur ini ada, field ini bernilai 0, jadi isi dulu sebelum dipakai.

---

## Tombol dari Dash atau Switch Panel (CAN)

Ada dua cara memakai tombol yang datang lewat CAN.

### Cara 1: CAN Switch (tanpa script)

1. Di **CAN-bus → CAN Switch inputs**, isi satu slot (misalnya **CAN Switch 1**) dengan CAN ID, byte, dan bit tombol dari dash. Lihat [CAN Virtual Input](can-virtual-input.md).
2. Di **Advanced → Pit Limiter**, pilih **CAN Switch 1** di **Activation switch pin**.
3. Pilih **Button mode** sesuai tombol dash: **Hold** kalau dash mengirim bit ON selama tombol ditekan atau selama mode pit aktif, **Toggle** kalau dash mengirim bit ON sesaat setiap tombol ditekan.

Atur **Timeout** dan **Default value** di CAN Switch supaya pit limiter mati sendiri kalau dash berhenti mengirim (Default value = 0).

### Cara 2: Lua

Script Lua bisa menyalakan pit limiter dengan `setPitLimiterTrigger(1)` dan mematikannya dengan `setPitLimiterTrigger(0)`. Cara ini dipakai kalau syaratnya lebih rumit dari satu bit, misalnya dari posisi [Analog Multi-Switch](analog-multi-switch.md#contoh-pemakaian-dengan-lua).

Tombol fisik, CAN Switch, dan Lua bisa dipakai bersamaan: pit limiter aktif kalau salah satunya ON.

---

## Kalau Sinyal Kecepatan Hilang

Pit limiter butuh sinyal kecepatan: sensor VSS, CAN VSS, atau GPS. Kalau sinyal hilang saat pit limiter aktif (misalnya GPS kehilangan fix di pit lane), mobil tidak dibiarkan lepas. ECU menahan RPM yang tadi sesuai dengan kecepatan target, dihitung dari perbandingan RPM dan kecepatan sekitar 2 detik terakhir. Selama itu lampu pit limiter berkedip. Saat sinyal kembali, ECU pindah lagi ke kecepatan secara halus dalam 1 detik.

Kalau pit limiter dinyalakan tanpa pernah ada sinyal kecepatan, ECU menahan RPM saat tombol ditekan.

Untuk GPS M-Link, modul harus mengirim minimal 5 Hz. Lihat [GPS M-Link sebagai sumber kecepatan](../tunerstudio-canbus.md#gps-m-link-sebagai-sumber-kecepatan).

---

## Lampu Indikator

- **Menyala**: pit limiter sedang menahan kecepatan.
- **Berkedip**: pit limiter aktif tapi tidak ada sinyal kecepatan, ECU menahan RPM.
- **Mati**: pit limiter tidak aktif.

Status yang sama bisa dikirim ke dash lewat [frame CAN pit limiter](../tunerstudio-canbus.md#frame-base-12-pit-limiter) (base + 12, `0x20C`).

---

## Live Data

| Channel | Isi |
|---|---|
| **Pit Limiter: requested** | Tombol, CAN Switch, atau Lua ON |
| **Pit Limiter: limiting** | Sedang menahan kecepatan |
| **Pit Limiter: no speed signal** | Tidak ada sinyal kecepatan |
| **Pit Limiter: RPM fallback** | Menahan RPM karena kecepatan hilang |
| **Pit Limiter: ramp-out active** | Tombol baru dilepas, timing dan throttle kembali perlahan |
| **Pit Limiter: target speed** / **RPM target** | Target yang sedang dipakai |
| **Pit Limiter: spark skip ratio** / **timing retard** / **throttle cap** | Besar koreksi saat ini |

---

## Pit Limiter Tidak Bekerja? Cek Ini

1. **Pit Limiter: requested** harus ON saat tombol ditekan. Kalau tidak, cek pin dan pin mode, slot CAN Switch, atau script Lua.
2. **Pit Limiter: no speed signal** ON terus berarti ECU tidak membaca kecepatan. Cek sensor VSS atau CAN VSS.
3. Pengurangan timing hanya terasa kalau **Max timing retard** lebih dari 0, dan spark cut hanya terjadi di atas target.
