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
| Kiri (sisi bulat) | 12V | 12V dari relay ignition berfuse |
| Tengah | GND | Ground mesin |
| Kanan (sisi pengunci) | SIG | Output ignition ECU, sinyal 5V (bukan LITE varian IGBT) |

Nomor pin berbeda antar sumber, jadi ikuti posisi pengunci di foto.

Coil ini **smart coil**, jadi tidak perlu modul IGBT. Output
ignition ECU Mazduino bawaannya **5V**, jadi aman kecuali
[jumper](faq-pengapian.md#jumper-tegangan-ignition) pernah diubah.

## Coil Suzuki Swift / Ertiga

![Konektor coil Suzuki Swift/Ertiga](img/pinout/coil-suzuki-swift-ertiga.jpg)

Pengunci di **atas**.

| Pin | Fungsi | Sambungkan ke |
|---|---|---|
| Kiri | 12V | 12V dari relay ignition berfuse |
| Tengah | GND | Ground mesin |
| Kanan | SIG | Output ignition ECU, sinyal 5V (bukan LITE varian IGBT) |

Coil ini **smart coil**, jadi tidak perlu modul IGBT. Output
ignition ECU Mazduino bawaannya **5V**, jadi aman kecuali
[jumper](faq-pengapian.md#jumper-tegangan-ignition) pernah diubah.

<a id="tps-great-corolla"></a>

## TPS Great Corolla (4 pin)

![Konektor TPS Great Corolla](img/pinout/tps-great-corolla.jpg)

Pengunci di **atas**.

| Pin | Fungsi | Sambungkan ke |
|---|---|---|
| 1 (kiri) | GND | Ground sensor di ECU |
| 2 | TPS | Input TPS di ECU |
| 3 | Tidak dipakai | - |
| 4 (kanan) | 5V | Referensi 5V dari ECU |

Untuk mesin Toyota 4A-FE dan 5A-FE.

Ada sensor dengan sinyal di pin 3. Setelah tersambung, injak gas pelan-pelan:
TPS harus naik halus. Kalau melompat dari 0 ke 100% atau tidak bergerak, pindahkan kabel sinyal ke
pin 3.

Setelah tersambung, lakukan [Kalibrasi TPS](kalibrasi-tps.md).

## TPS Toyota (3 pin)

![Konektor TPS Toyota 3 pin](img/pinout/tps-toyota-3pin.jpg)

Pengunci di **atas**.

| Pin | Fungsi | Sambungkan ke |
|---|---|---|
| 1 (kiri) | 5V | Referensi 5V dari ECU |
| 2 (tengah) | GND | Ground sensor di ECU |
| 3 (kanan) | SIG | Input TPS di ECU |

Nomor pin tercetak di belakang konektor.

Cocok untuk Corolla 1NZ-FE, 2NZ-FE, 1ZZ-FE dan 3ZZ-FE. Mesin Toyota lain bisa
berbeda, misalnya 2ZZ-GE dan 3RZ-FE, jadi ukur dulu.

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
