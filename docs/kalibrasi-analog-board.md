# Setelan Analog Board

Semua sensor analog dibaca lewat setelan ini, jadi cek paling awal.

1. Buka **Sensors → Analog input settings**. Pastikan **Analog divider ratio**
   dan **ADC vRef voltage** sama dengan tabel di bawah.
2. Buka **Sensors → CLT sensor** dan **IAT sensor**. Pastikan **Pullup
   resistor** sama dengan tabel di bawah.
3. Burn, lalu restart ECU. Perubahan di Analog input settings baru berlaku
   setelah ECU di-restart.

## Nilai bawaan per board

| Board | Analog divider ratio | ADC vRef | Pull-up CLT/IAT |
| :-- | :-- | :-- | :-- |
| Mazduino LITE v0.3 dan v0.4 | 1.5165 | 3.2 V * | 2700 Ω |
| Mazduino LITE v0.1 dan v0.2 | 1.5165 | 3.3 V | 2700 Ω |
| Compact 4 Channel v2.5 | 1.56 | 3.2 V * | 2700 Ω |
| Compact 4 Channel revisi sebelumnya | 1.56 | 3.3 V | 2700 Ω |
| Mini 6 Channel v1.4 | 1.5165 | 3.3 V | 2490 Ω ** |
| Mini 6 Channel v1.3E | 1.56 | 3.3 V | 2700 Ω |
| Mini 6 Channel v1.3D dan sebelumnya | 1.5165 | 3.3 V | 2700 Ω |
| Mazduino Core | 1.5165 | 3.3 V | 2700 Ω |
| Mega100 dan Mega100-512 | 1.5165 | 3.3 V | 2700 Ω |

\* Firmware mengisi 3.3 V untuk board ini. Ubah **ADC vRef voltage** ke 3.2 V
sendiri.

\*\* Firmware mengisi 2700 Ω untuk board ini. Ubah **Pullup resistor** CLT dan
IAT ke 2490 Ω sendiri.

Varian BIGFUEL memakai nilai yang sama dengan board dasarnya.

Nilai ini otomatis terisi pada ECU baru atau setelah reset ke bawaan. Tune
lama tidak ditimpa. Jadi kalau Anda memakai tune dari board lain, misalnya
tune Mini 6CH v1.3D di board v1.3E, ubah nilainya sendiri.

## Cek

Tegangan raw setiap sensor analog harus di antara 0 dan 5 V, tidak pernah
lebih.

Kalau Analog divider ratio tidak tepat, tegangan raw bisa terbaca di atas 5 V,
dan ECU menganggap sensornya error. CLT dan IAT paling sering kena, karena
inputnya memakai pull-up yang membuat tegangannya dekat 5 V.
