# Pinout Konektor Sensor

Foto menunjukkan **konektor di sisi harness, dilihat dari depan**. Nomor pin
dihitung dari kiri. Samakan dulu posisi pengunci.

!!! warning "Ukur dulu sebelum menyambung"
    Urutan pin dan warna kabel bisa berbeda antar mobil. Ukur 12V, 5V dan GND
    dengan multimeter sebelum disambung ke ECU. Jangan pernah memberi 12V ke
    TPS atau MAP, keduanya memakai 5V.

## Coil Honda K20 / K24

![Konektor coil Honda K20/K24](img/pinout/coil-honda-k20-k24.jpg)

Pengunci di **kanan**.

| Pin | Fungsi | Sambungkan ke |
|---|---|---|
| 1 (kiri) | 12V | 12V dari relay ignition berfuse |
| 2 (tengah) | GND | Ground mesin |
| 3 (kanan) | SIG | Output ignition ECU (bukan LITE varian IGBT) |

Nomor pin dihitung dari kiri foto. Di FAQ Pengapian urutannya terbalik (pin 1 = sinyal, pin 3 = 12V), jadi ikuti posisi di foto.

Coil ini **smart coil**, jadi tidak perlu modul IGBT. Sebelum disambung, cek
[jumper tegangan ignition](faq-pengapian.md#jumper-tegangan-ignition).

## TPS Great Corolla

![Konektor TPS Great Corolla](img/pinout/tps-great-corolla.jpg)

Pengunci di **atas**.

| Pin | Fungsi | Sambungkan ke |
|---|---|---|
| 1 (kiri) | GND | Ground sensor di ECU |
| 2 | TPS | Input TPS di ECU |
| 3 | Tidak dipakai | - |
| 4 (kanan) | 5V | Referensi 5V dari ECU |

Mobil lain bisa memakai konektor yang sama, tetapi pinnya harus diukur dulu.
Setelah tersambung, lakukan [Kalibrasi TPS](kalibrasi-tps.md).

## MAP Toyota

![Konektor MAP Toyota](img/pinout/map-toyota.jpg)

Pengunci di **atas**.

| Pin | Fungsi | Sambungkan ke |
|---|---|---|
| 1 (kiri) | GND | Ground sensor di ECU |
| 2 (tengah) | MAP | Input MAP di ECU |
| 3 (kanan) | 5V | Referensi 5V dari ECU |

Toyota lain biasanya sama, tetapi ukur dulu.

## Idle Great Corolla

![Konektor idle Great Corolla](img/pinout/idle-great-corolla.jpg)

Pengunci di **atas**.

| Pin | Fungsi | Sambungkan ke |
|---|---|---|
| 1 (kiri) | IDLE2 | Output IDLE2 ECU |
| 2 (tengah) | 12V | 12V dari relay berfuse |
| 3 (kanan) | IDLE1 | Output IDLE1 ECU |

!!! warning "Soluna"
    Pada Soluna, pin IDLE2 disambungkan ke **ground**, bukan ke output IDLE2.

## CMP Honda Jazz

![Konektor CMP Honda Jazz](img/pinout/cmp-honda-jazz.jpg)

Pengunci di **atas**.

| Pin | Fungsi | Sambungkan ke |
|---|---|---|
| 1 (kiri) | 12V | 12V |
| 2 (tengah) | GND | Ground sensor di ECU |
| 3 (kanan) | SIG | Input CMP di ECU |

Letak pin di ECU ada di halaman hardware board Anda.
