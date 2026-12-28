# FAQ Pengapian

Halaman ini membantu Anda mengenali coil di mesin, lalu memilih cara
menyambungnya ke ECU Mazduino.

**Semua coil yang punya ignitor (IGBT) di dalamnya bisa dipakai dengan output
sinyal ECU Mazduino.** Jadi yang paling penting: cek dulu apakah ignitornya ada
di dalam coil. Coil seperti ini biasanya punya 3 atau 4 kabel, tetapi
[jumlah kabel saja bukan bukti](#coil-dengan-3-4-atau-5-pin-pasti-smart-coil).

| Coil Anda | Sambungan ke ECU |
| :--- | :--- |
| **Smart coil** (ignitor di dalam coil) | Langsung ke output sinyal ignition ECU |
| **Dumb coil** (tanpa ignitor) | Lewat modul IGBT. Untuk 2 coil wasted spark bisa juga ke LITE varian IGBT |
| Belum tahu | [Kenali dulu](#smart-coil-atau-dumb-coil-bagaimana-cara-mengetahuinya), jangan disambung |

!!! warning "Empat hal yang merusak coil atau ECU, atau berbahaya"
    - **Dumb coil langsung ke output sinyal merusak ECU.** Output itu tidak
      dibuat untuk arus coil, dan coil membalas dengan lonjakan ratusan volt
      setiap kali arusnya diputus.
    - **Smart coil di belakang IGBT tidak bekerja.** Smart coil menunggu
      tegangan sinyal, sedangkan IGBT hanya menghubungkan kabel ke ground.
    - **Dwell yang salah membakar coil.** Isi dwell sesuai data coil sebelum
      tes pertama.
    - **Jangan tes percikan di dekat bensin.** Pastikan tidak ada bocoran atau
      uap bensin, matikan pompa, dan lepas soket injector.

---

## Apakah coil saya bisa dipakai?

Umumnya bisa, selama cara menyambungnya sesuai jenis coil dan dwell-nya
diketahui. Yang menentukan bukan merek mobilnya, tetapi ada tidaknya
**ignitor** (saklar arus besar) di dalam coil.

Output ignition ECU bisa berupa **sinyal** 5V atau 12V, atau **IGBT** yang
langsung memutus arus coil. Ini yang ada di tiap board:

| Board | Output ignition | Boleh langsung |
| :--- | :--- | :--- |
| [LITE v0.1](mazduino-lite-v0.1.md) | 2 sinyal | Smart coil |
| LITE [v0.2](mazduino-lite-v0.2.md) dan [v0.3](mazduino-lite-v0.3.md), **COP only** | 2 sinyal | Smart coil |
| LITE v0.2 dan v0.3, **IGBT** | 2 IGBT | Dumb coil |
| [Compact 4CH](mazduino-compact-4ch-v2.5.md) | 4 sinyal | Smart coil |
| [Mini 6CH](mazduino-mini-6ch-v1.3e.md) | 6 sinyal | Smart coil |
| [Core](mazduino-core-rev1.md) | 6 sinyal | Smart coil |
| [X600](mazduino-x600.md) | 6 sinyal | Smart coil |
| [Mega100](mazduino-mega100.md) | Ikut board Speeduino | Ikut board Speeduino |

Pada output sinyal, dumb coil harus lewat modul IGBT. Pada LITE varian IGBT,
smart coil tidak bisa dipakai, dan satu output hanya untuk satu dumb coil.

Modulnya: [IGBT 4CH](igbt-4ch.md) untuk mesin sampai 4 silinder dan
[IGBT 8CH](igbt-8ch.md) untuk 5 sampai 8 silinder.

Tegangan sinyal dipilih dengan jumper di board. Untuk smart coil pakai **5V**,
kecuali data coil meminta 12V. Cek posisi jumper sebelum coil disambung, karena
level yang salah bisa merusak coil.

Untuk IGBT di LITE dan modul IGBT Mazduino, kalau satu output menggerakkan satu
IGBT, pakai **5V** juga, biasanya cukup. Kalau tidak terpicu, cek kabel, ground, dan sinyal.
Igniter merek lain: ikuti datanya.

Untuk 4 dumb coil di LITE, satu output memicu dua IGBT: pakai **12V** supaya
aman. Boleh mencoba 5V dulu; kalau ada coil yang tidak menyala, ubah ke 12V.
Pakai 12V hanya kalau tidak ada smart coil di output ignition, karena sinyal
12V merusak smart coil 5V. Matikan ECU sebelum mengubah jumper.

## Kenapa kebanyakan ECU tidak punya IGBT di dalamnya?

- **Panas dan arus.** Arus coil bisa beberapa ampere sampai belasan ampere.
  Saklar untuk arus itu butuh pembuangan panas.
- **Gangguan sinyal.** Arus sebesar itu putus-sambung terus. Lebih baik jalurnya
  jauh dari bagian ECU yang membaca sensor.
- **Mudah diganti.** Kalau driver coil rusak, yang diganti modul atau coilnya,
  bukan ECU.
- **Smart coil tidak membutuhkannya**, karena ignitor sudah ada di coil.

LITE varian IGBT dibuat untuk satu kebutuhan yang umum: mesin 4 silinder dengan
2 dumb coil wasted spark.

## Coil apa yang sebaiknya saya beli?

Kalau memang harus membeli, pilih **smart coil COP** yang:

- punya data jelas: fungsi setiap pin, tegangan sinyal, dan dwell;
- pas panjang dan dudukannya di lubang busi;
- mudah didapat lagi, lengkap dengan soketnya.

Kalau coil bawaan masih bagus, tidak perlu diganti. Dumb coil dengan modul IGBT
juga bekerja baik.

**Toyota Avanza** dan **Suzuki Ertiga**: coilnya bisa dipakai dengan ECU
Mazduino. Tetap cek coil di mobil Anda, karena bisa berbeda antar tahun, dan isi
dwell dari data coil itu.

Menurut [data teknis yang tersedia](#sumber-dan-bacaan-lanjutan), coil berikut juga
smart coil. Daftar ini dari data, bukan hasil tes kami:

- **Honda L12, L13, dan L15 non-turbo**, bukan i-DSI (antara lain Jazz, Brio,
  City), dan **Honda K20**. Pin 1 = sinyal, pin 2 = ground ke kepala silinder,
  pin 3 = +12V.
- **Toyota 1NZ** (Yaris), **1ZZ, dan 2ZZ** (Corolla). Fungsi pin: lihat wiring
  diagram mobil.

Mobil yang tidak disebut di sini bukan berarti tidak bisa. Cek dengan cara di bawah
ini, karena coil bisa berbeda antar tahun dan varian. Coil pengganti juga belum
tentu sama dengan coil asli.

---

## Smart coil atau dumb coil, bagaimana cara mengetahuinya?

Pakai dua cara ini bersama-sama. Kalau hasilnya tidak cocok, jangan disambung
dulu.

### 1. Lihat wiring diagram mobil

**Dumb coil**, kalau:

- ada kotak **igniter** atau **power transistor** terpisah di antara ECU dan
  coil, atau
- coil hanya punya +12V dan satu kabel ke ECU atau ignitor.

**Smart coil**, kalau:

- coil punya +12V, ground, dan kabel sinyal dari ECU, dengan simbol transistor
  di dalam coil, atau
- coil punya pin **IGT** dan **IGF** (Toyota). IGT adalah sinyal 5V dari ECU.
  IGF adalah sinyal balik untuk ECU bawaan, tidak dipakai firmware Mazduino.

### 2. Ukur dengan multimeter

1. Matikan kunci kontak dan cabut soket coil.
2. Pilih skala ohm terkecil. Tempelkan kedua ujung probe dan catat angkanya,
   lalu kurangkan dari hasil ukur.
3. Ukur antara pin **+12V** dan pin **sinyal** (atau negatif) di coil. Balik
   probe dan ukur sekali lagi.

| Hasil | Artinya |
| :--- | :--- |
| Sangat kecil, kira-kira 0,2 sampai beberapa ohm | Dumb coil: yang terukur langsung lilitan primer |
| Tidak tersambung (OL), atau jauh lebih besar | Kemungkinan smart coil: ada ignitor di antaranya |

Hasil OL juga muncul pada dumb coil yang lilitannya putus. Karena itu tetap
cocokkan dengan wiring diagram.

!!! warning "Jangan mencoba-coba dengan 12V"
    Jangan memberi 12V ke pin yang fungsinya belum diketahui untuk melihat
    apakah coil memercik. Coil dan ignitornya bisa rusak dalam sekejap.

## Coil dengan 3, 4, atau 5 pin pasti smart coil?

**Tidak.** Hanya 2 pin yang memberi jawaban pasti: coil tunggal dengan 2 pin
adalah dumb coil. Lebih dari itu harus dicek.

| Contoh | Pin | Kenapa bukan smart coil |
| :--- | :---: | :--- |
| Sebagian VW 1.8 Turbo, Nissan S13 dan S14 | 3 | Ignitornya terpisah, di luar coil |
| Sebagian coil pack (satu badan, dua coil) | 3 | Dua dumb coil, +12V dipakai bersama |
| Bosch Motorsport C90i-pro | 4 | Pin tambahan: ground dan sinyal ukur ion |

Sebaliknya, coil Honda di daftar sebelumnya juga 3 pin, dan itu smart coil.

---

## Coil saya dumb coil, lalu bagaimana?

1. Pilih drivernya:
    - **LITE varian IGBT**: untuk 2 dumb coil wasted spark. Kabel **Ground
      Coil** wajib dipasang. Lihat
      [Coil dan Channel Ignition](mazduino-lite-v0.3.md#coil-dan-channel-ignition).
    - **4 dumb coil di LITE**: LITE varian **COP only** ditambah modul IGBT,
      memakai sinyal ignition. Lihat
      [Coil dan Channel Ignition](mazduino-lite-v0.3.md#coil-dan-channel-ignition).
    - **Board lain**: pasang [IGBT 4CH](igbt-4ch.md#wiring) atau
      [IGBT 8CH](igbt-8ch.md#wiring) di antara ECU dan coil.
    - **Ignitor bawaan mobil** bisa dipakai kalau pinout, tegangan sinyal, dan
      polaritasnya diketahui. Ada ignitor yang bekerja terbalik: mengisi coil
      saat sinyalnya rendah.
2. Biarkan **Ignition Output Mode** di `default` untuk modul IGBT Mazduino.
3. Jangan pasang dua driver berurutan. Output LITE varian IGBT tidak boleh masuk
   ke modul IGBT lagi.

## Berapa dwell yang benar?

Ikuti data coil. Nilai awal firmware 4 ms di semua RPM dan tegangan, dan itu
**belum tentu aman** untuk coil Anda. Contoh dari dua datasheet Bosch:

| Coil | Arus maksimal | Dwell untuk mencapainya di 12V | Di 14V |
| :--- | :---: | :---: | :---: |
| P65-T (smart coil) | 7 A | 3,94 ms | 3,07 ms |
| C90i-pro (dumb coil) | 16 A | 1,89 ms | 1,52 ms |

Saat mesin hidup tegangan sekitar 14V. Dwell 4 ms melewati batas kedua coil,
dan coil kedua jauh sekali. Angka ini hanya contoh, bukan setelan untuk coil
lain.

- Tegangan aki naik berarti dwell harus turun. Isi juga kurva koreksi tegangan
  di [Dwell](tunerstudio-ignition.md#dwell).
- Tidak ada datanya? Cari dulu data coil itu, atau pakai coil yang datanya ada.
  Coil yang cepat panas berarti dwell terlalu panjang.
- Tombol Spark di [Bench Test](tunerstudio-controller.md#bench-test) memakai
  **On Time** sebagai dwell. Samakan dengan data coil sebelum menekannya,
  terutama kalau sebelumnya dipakai untuk tes injector.

## Sudah disambung, apa berikutnya?

- Isi setelan coil: [Injector, Coil, dan Kipas](start-injector-coil-kipas.md).
- Tes tiap coil dengan mesin mati: [Tes Output](start-tes-output.md).
- Ground dan +12V coil: [Wiring Koil Pengapian](persiapan-sensor-wiring.md#wiring-koil-pengapian-4-silinder-cop).
- Tidak ada percikan: [Troubleshooting Start](start-troubleshooting.md#sinkron-tapi-tidak-ada-percikan).

---

## Sumber dan Bacaan Lanjutan

- [FAQ Ignition di wiki rusEFI](https://wiki.rusefi.com/FAQ-Ignition/):
  pembahasan umum untuk semua ECU berbasis rusEFI (bahasa Inggris).
- Datasheet Bosch Motorsport:
  [C90i-pro](https://www.bosch-motorsport.com/content/downloads/Raceparts/Resources/pdf/Data%20Sheet_68460683_Ignition_Coil_C90i-pro.pdf)
  dan
  [P65-T](https://www.bosch-motorsport.com/content/downloads/Raceparts/Resources/pdf/Data%20Sheet_68257803_Ignition_Coil_P65-T.pdf).
- Data coil dari Haltech:
  [mengenali ignitor di dalam coil](https://support.haltech.com/portal/en/kb/articles/internal-igniter-or-not),
  [Honda L12 sampai L15](https://support.haltech.com/portal/en/kb/articles/l-engine),
  [Honda K20](https://support.haltech.com/portal/en/kb/articles/thomas-te),
  dan [Toyota 1NZ/ZZ](https://support.haltech.com/portal/en/kb/articles/toyota-coil-on-plug-yaris-zz).
- [Sinyal IGT dan IGF Toyota](https://automotivetechinfo.com/wp-content/uploads/2021/07/How-to-Find-Toyota-Ignition-System-Faults-Fast.pdf) (PDF).
