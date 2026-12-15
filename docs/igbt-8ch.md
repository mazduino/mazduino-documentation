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
boleh disambung langsung ke coil.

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

- **IGN** (DTM8): input sinyal ignition 1–8 dari ECU. Letaknya di sisi case
  yang ada kuping bautnya.
- **COIL** (DTM8): output ke negatif coil 1–8. Letaknya di sisi sebelahnya,
  berdampingan dengan GND.
- **GND** (DT2): ground modul. Seluruh arus coil kembali lewat konektor ini.

Nomor pin sama dengan nomor channel: pin 1 adalah channel 1, pin 2 channel 2,
dan seterusnya sampai pin 8.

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

| | Part number Deutsch |
| :--- | :--- |
| Konektor IGN dan COIL di modul | DTM04-08PA (2x) |
| Konektor kabel IGN dan COIL | DTM06-08SA, dengan wedgelock WM-8S dan terminal socket DTM |
| Konektor GND di modul | DT04-2P |
| Konektor kabel GND | DT06-2S, dengan wedgelock W2S dan terminal socket DT |

Dilihat ke arah muka konektor DTM8, baris atas berisi pin 1–4 dari kiri ke
kanan, dan baris bawah berisi pin 8–5 dari kiri ke kanan, sehingga pin 8 ada
tepat di bawah pin 1. Nomor pin juga tercetak di muka konektor.

<table class="pin-grid">
<tr><th>Atas</th><td align="center"><b>1</b><br>CH1</td><td align="center"><b>2</b><br>CH2</td><td align="center"><b>3</b><br>CH3</td><td align="center"><b>4</b><br>CH4</td></tr>
<tr><th>Bawah</th><td align="center"><b>8</b><br>CH8</td><td align="center"><b>7</b><br>CH7</td><td align="center"><b>6</b><br>CH6</td><td align="center"><b>5</b><br>CH5</td></tr>
</table>

Konektor IGN dan COIL sama persis bentuknya. Beri tanda pada harness supaya
keduanya tidak tertukar.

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
