# IGBT 8CH

## Gambaran Umum

![Modul IGBT 8CH dengan konektor IGN, COIL, dan GND yang labelnya tercetak di tutup case](img/igbt-8ch/igbt-8ch.jpg)

IGBT 8CH adalah modul **coil driver** (ignitor) delapan channel untuk
**dumb coil**: coil tanpa ignitor di dalamnya, yang hanya punya dua kabel
(+12 V dan negatif). Modul menerima sinyal ignition dari ECU, lalu menghubungkan
dan memutus negatif coil ke ground sesuai sinyal itu (coil dump).

Modul ini cocok untuk mesin 5 sampai 8 silinder dengan coil per silinder
(COP). Untuk mesin 4 silinder atau kurang, lihat [IGBT 4CH](igbt-4ch.md).

Output ignition ECU Mazduino ditujukan untuk **smart coil** (coil dengan
ignitor terpasang). Untuk dumb coil, output ECU harus lewat modul ini dan tidak
boleh disambung langsung ke coil. Cara membedakan keduanya ada di
[FAQ Pengapian](faq-pengapian.md).

| | |
| :--- | :--- |
| Jumlah channel | 8 |
| Untuk coil | Dumb coil (2 kabel), satu channel per coil atau per pasangan wasted spark |
| Konektor | 2x Deutsch **DTM 8 pin** (sinyal dan output), 1x Deutsch **DT 2 pin** (ground) |
| Input | Sinyal ignition dari ECU, satu per channel |
| Output | Ke negatif coil, satu per channel |

---

## Konektor

Modul punya tiga konektor. Namanya tercetak di tutup case, di dekat
konektornya:

- **IGN** (DTM8): input sinyal ignition 1–8 dari ECU. Letaknya di tengah sisi
  case yang ada dua kuping bautnya.
- **COIL** (DTM8): output ke negatif coil 1–8. Letaknya di sisi sebelahnya, di
  ujung yang lebih dekat ke sisi IGN.
- **GND** (DT2): ground modul. Letaknya di samping COIL. Seluruh arus coil
  kembali lewat konektor ini.

Nomor pin sama dengan nomor channel: pin 1 adalah channel 1, pin 2 channel 2,
dan seterusnya sampai pin 8.

![Pinout konektor IGBT 8CH dilihat dari luar dengan tutup case di atas: IGN di sisi kuping baut, COIL dan GND di sisi sebelahnya, pin 1 ditandai merah](img/igbt-8ch/igbt-8ch-pinout.png)

Dilihat dari luar ke arah muka konektor, dengan tutup case di atas:

- **IGN dan COIL (DTM8)**: baris atas berisi pin 1–4 dari kiri ke kanan, dan
  baris bawah berisi pin 8–5 dari kiri ke kanan, sehingga pin 8 ada tepat di
  bawah pin 1. Konektor kabel terkunci di kedua sisi pendek konektor.
- **GND (DT2)**: pin 1 ada di sisi yang dekat COIL, pin 2 di sisi luar.
  Pengunci konektor ada di atas (sisi tutup case).

Nomor pin juga tercetak di konektor kabel, di sisi masuknya kabel. Cocokkan
posisi pin 1 di sana sebelum memasang terminal.

### IGN (DTM8)

| Pin | Fungsi |
| :---: | :--- |
| 1 | Sinyal ignition 1 (dari ECU) |
| 2 | Sinyal ignition 2 (dari ECU) |
| 3 | Sinyal ignition 3 (dari ECU) |
| 4 | Sinyal ignition 4 (dari ECU) |
| 5 | Sinyal ignition 5 (dari ECU) |
| 6 | Sinyal ignition 6 (dari ECU) |
| 7 | Sinyal ignition 7 (dari ECU) |
| 8 | Sinyal ignition 8 (dari ECU) |

### COIL (DTM8)

| Pin | Fungsi |
| :---: | :--- |
| 1 | Output coil 1 (ke negatif coil 1) |
| 2 | Output coil 2 (ke negatif coil 2) |
| 3 | Output coil 3 (ke negatif coil 3) |
| 4 | Output coil 4 (ke negatif coil 4) |
| 5 | Output coil 5 (ke negatif coil 5) |
| 6 | Output coil 6 (ke negatif coil 6) |
| 7 | Output coil 7 (ke negatif coil 7) |
| 8 | Output coil 8 (ke negatif coil 8) |

### GND (DT2)

| Pin | Fungsi |
| :---: | :--- |
| 1 | Ground |
| 2 | Ground |

### Part Number Konektor Kabel

| Konektor | Di modul | Konektor kabel (pasangannya) | Terminal di kabel |
| :--- | :--- | :--- | :--- |
| IGN | DTM04-08PB | DTM06-08SB + wedgelock WM-8S | Socket DTM size 20 (0462-201-20141) |
| COIL | DTM04-08PA | DTM06-08SA + wedgelock WM-8S | Socket DTM size 20 (0462-201-20141) |
| GND | DT04-2P | DT06-2S + wedgelock W2S | Socket DT size 16 (0462-201-16141) |

IGN memakai key **B** dan COIL memakai key **A**, jadi konektor kabel IGN dan
COIL tidak bisa tertukar. Pastikan membeli konektor kabel dengan key yang
benar: DTM06-08**SB** untuk IGN dan DTM06-08**SA** untuk COIL.

---

## Wiring

```
IGN                             COIL
ECU ignition 1 ──► pin 1        pin 1 ──► negatif coil 1
ECU ignition 2 ──► pin 2        pin 2 ──► negatif coil 2
      ...                             ...
ECU ignition 8 ──► pin 8        pin 8 ──► negatif coil 8

GND: pin 1 dan pin 2 ──► ground mesin

+12 V dari relay ignition ──► positif semua coil (tidak lewat modul)
```

- **Sinyal (IGN).** Sambungkan ke output ignition ECU sesuai urutan
  ignition di ECU, bukan urutan silinder di blok mesin. Firing order diatur di
  ECU.
- **Tegangan sinyal.** Satu output ECU ke satu input modul: set jumper tegangan
  ignition di ECU ke **5V**. Kalau tidak terpicu, cek kabel, ground, dan sinyal.
- **Output (COIL).** Sambungkan ke kabel negatif coil. Arus coil mengalir
  lewat kabel ini, jadi pakai kabel yang lebih besar daripada kabel sinyal.
  Lihat [Rekomendasi Ukuran Kabel](rekomendasi-ukuran-kabel.md).
- **Ground (GND).** Sambungkan **kedua** pin ke titik ground mesin yang sama
  dengan ground ECU. Arus delapan coil kembali lewat konektor ini, jadi pakai
  kabel yang lebih besar daripada kabel output coil.
- **+12 V coil** diambil langsung dari relay ignition ke positif coil. Modul ini
  tidak menyalurkan +12 V ke coil.
- Channel yang tidak dipakai biarkan kosong.

---

## Setting di ECU Mazduino

Di TunerStudio (atau Mazduino Tuner):

1. **Ignition > Ignition hardware**, bagian **Ignition Outputs**:
   - **Ignition Output Mode**: `default`. Jangan pakai mode `inverted`:
     dengan modul ini mode inverted membuat coil terus dialiri arus dan bisa
     merusak coil maupun modul.
   - **Ignition Cylinder 1–8**: pin output ignition ECU yang disambung ke pin
     1–8 konektor IGN modul.
2. **Ignition > Dwell**: isi dwell sesuai spesifikasi coil. Dumb coil
   umumnya butuh dwell lebih panjang daripada smart coil. Dwell yang terlalu
   panjang membuat coil dan modul panas.

!!! warning "Uji dulu dengan mesin mati"
    Sebelum menyalakan mesin, pakai fitur test coil di ECU untuk memastikan
    tiap channel menyalakan coil yang benar. Lepas busi dari mesin dan
    groundkan ke blok saat menguji percikan.

---

## Dimensi

![Gambar dimensi case IGBT 8CH: tampak atas, sisi IGN, dan sisi COIL/GND, dalam mm, dengan slot baut M6](img/igbt-8ch/igbt-8ch-dimensions.png)

Case dipasang dengan baut M6. Sediakan ruang di depan ketiga konektor untuk
konektor kabel dan tekukan kabelnya.
