# IGBT 4CH

## Gambaran Umum

![Modul IGBT 4CH dengan konektor DTM12 dan dua kuping baut](img/igbt-4ch/igbt-4ch.jpg)

IGBT 4CH adalah modul **coil driver** (ignitor) empat channel untuk
**dumb coil**: coil tanpa ignitor di dalamnya, yang hanya punya dua kabel
(+12 V dan negatif). Modul menerima sinyal ignition dari ECU, lalu menghubungkan
dan memutus negatif coil ke ground sesuai sinyal itu (coil dump).

Modul ini untuk mesin sampai 4 silinder. Untuk mesin 5 sampai 8 silinder dengan
coil per silinder (COP), lihat [IGBT 8CH](igbt-8ch.md).

Output ignition ECU Mazduino ditujukan untuk **smart coil** (coil dengan
ignitor terpasang). Untuk dumb coil, output ECU harus lewat modul ini dan tidak
boleh disambung langsung ke coil. Cara membedakan keduanya ada di
[FAQ Pengapian](faq-pengapian.md).

| | |
| :--- | :--- |
| Jumlah channel | 4 |
| Untuk coil | Dumb coil (2 kabel), satu channel per coil atau per pasangan wasted spark |
| Konektor | Deutsch **DTM 12 pin** |
| Input | Sinyal ignition dari ECU, satu per channel |
| Output | Ke negatif coil, satu per channel |

---

## Konektor DTM12

Semua kabel masuk lewat satu konektor **Deutsch DTM 12 pin**. Sinyal coil 1
sampai 4 ada di pin 1–4, dan output ke coil 1 sampai 4 ada di pin 12, 11, 10,
dan 9.

| Pin | Fungsi | Pin | Fungsi |
| :---: | :--- | :---: | :--- |
| 1 | Sinyal coil 1 (dari ECU) | 12 | Output coil 1 (ke negatif coil 1) |
| 2 | Sinyal coil 2 (dari ECU) | 11 | Output coil 2 (ke negatif coil 2) |
| 3 | Sinyal coil 3 (dari ECU) | 10 | Output coil 3 (ke negatif coil 3) |
| 4 | Sinyal coil 4 (dari ECU) | 9 | Output coil 4 (ke negatif coil 4) |
| 5 | Tidak dipakai | 8 | Tidak dipakai |
| 6 | Ground | 7 | Ground |

| | Part number Deutsch |
| :--- | :--- |
| Konektor di modul | DTM04-12PA |
| Konektor kabel (pasangannya) | DTM06-12SA, dengan wedgelock WM-12S dan terminal socket DTM |

Dilihat dari luar ke arah muka konektor, dengan case tegak (pelat dasar di
bawah), **pin 1 ada di kiri atas**. Baris atas berisi pin 1–6 dari kiri ke
kanan, dan baris bawah berisi pin 12–7 dari kiri ke kanan, sehingga pin 12 ada
tepat di bawah pin 1. Input dan output tiap channel ada di satu kolom. Konektor
kabel terkunci di kedua sisi pendek konektor (kiri dan kanan).

<table class="pin-grid">
<tr><th>Atas</th><td align="center"><b>1</b><br>IN1</td><td align="center"><b>2</b><br>IN2</td><td align="center"><b>3</b><br>IN3</td><td align="center"><b>4</b><br>IN4</td><td align="center"><b>5</b><br>—</td><td align="center"><b>6</b><br>GND</td></tr>
<tr><th>Bawah</th><td align="center"><b>12</b><br>OUT1</td><td align="center"><b>11</b><br>OUT2</td><td align="center"><b>10</b><br>OUT3</td><td align="center"><b>9</b><br>OUT4</td><td align="center"><b>8</b><br>—</td><td align="center"><b>7</b><br>GND</td></tr>
</table>

Nomor pin juga tercetak di muka konektor, di sebelah lubang terminal.

---

## Wiring

```
ECU ignition 1 ──► IN1      OUT1 ──► negatif coil 1
ECU ignition 2 ──► IN2      OUT2 ──► negatif coil 2
ECU ignition 3 ──► IN3      OUT3 ──► negatif coil 3
ECU ignition 4 ──► IN4      OUT4 ──► negatif coil 4
Ground mesin   ──► kedua pin GND

+12 V dari relay ignition ──► positif semua coil (tidak lewat modul)
```

- **Sinyal (IN1–IN4).** Sambungkan ke output ignition ECU sesuai urutan
  ignition di ECU, bukan urutan silinder di blok mesin. Firing order diatur di
  ECU.
- **Tegangan sinyal.** Satu output ECU ke satu input modul: set jumper tegangan
  ignition di ECU ke **5V**. Kalau coil tidak menyala, cek kabel, ground, dan
  sinyal.
- **Output (OUT1–OUT4).** Sambungkan ke kabel negatif coil. Arus coil mengalir
  lewat kabel ini, jadi pakai kabel yang lebih besar daripada kabel sinyal.
  Lihat [Rekomendasi Ukuran Kabel](rekomendasi-ukuran-kabel.md).
- **Ground (GND).** Sambungkan **kedua** pin ke titik ground mesin yang
  sama dengan ground ECU, dengan kabel sebesar kabel output. Seluruh arus coil
  kembali ke ground lewat dua pin ini.
- **+12 V coil** diambil langsung dari relay ignition ke positif coil. Modul ini
  tidak menyalurkan +12 V ke coil.
- Untuk mesin **wasted spark** dengan dua coil, pakai dua channel saja. Channel
  yang tidak dipakai biarkan kosong.
- **4 dumb coil dengan Mazduino LITE**: ikuti
  [langkah di bawah](#4-dumb-coil-dengan-lite).

<a id="4-dumb-coil-dengan-lite"></a>

### 4 dumb coil dengan LITE

Pakai LITE varian **COP only**.

1. Matikan ECU.
2. Pasang jumper **JP10** dan **JP3** (v0.1: sambung).
3. Set jumper **Coil Voltage** ke **12V**. Boleh mencoba **5V** dulu; kalau ada
   coil yang tidak menyala, matikan ECU, lalu ubah ke 12V.
4. Sambungkan **Ignition 1** ke **IN1** dan **IN4** (silinder 1 & 4), dan
   **Ignition 2** ke **IN2** dan **IN3** (silinder 2 & 3), untuk firing order
   1-3-4-2.
5. Di TunerStudio set **Ignition Mode** ke `Wasted Spark`, lalu isi dwell sesuai
   data coil.

!!! warning "12V merusak smart coil 5V"
    Pakai 12V hanya kalau tidak ada smart coil 5V yang tersambung ke output
    ignition ECU.

!!! warning "LITE varian IGBT"
    Jangan pasang JP10 dan JP3 pada LITE yang IGBT internalnya terpasang, dan
    jangan sambungkan output coilnya ke modul ini. Kalau LITE Anda varian IGBT,
    tanyakan ke kami dulu.

---

## Setting di ECU Mazduino

Di TunerStudio (atau Mazduino Tuner):

1. **Ignition > Ignition hardware**, bagian **Ignition Outputs**:
   - **Ignition Output Mode**: `default`. Jangan pakai mode `inverted`:
     dengan modul ini mode inverted membuat coil terus dialiri arus dan bisa
     merusak coil maupun modul.
   - **Ignition Cylinder 1–4**: pin output ignition ECU yang disambung ke
     IN1–IN4 modul.
2. **Ignition > Dwell**: isi dwell sesuai data coil. Dwell yang terlalu panjang
   membuat coil dan modul panas.

!!! warning "Uji dulu dengan mesin mati"
    Sebelum menyalakan mesin, pakai fitur test coil di ECU untuk memastikan
    tiap channel menyalakan coil yang benar. Lepas busi dari mesin dan
    groundkan ke blok saat menguji percikan.

---

## Dimensi

![Gambar dimensi case IGBT 4CH: tampak atas, samping, dan sisi konektor, dalam mm](img/igbt-4ch/igbt-4ch-dimensions.png)

Sediakan ruang di depan konektor untuk konektor kabel dan tekukan kabelnya.
