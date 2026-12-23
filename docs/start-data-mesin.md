# Data Mesin dan Trigger

![Vehicle Information](img/tunerstudio/setup-vehicle-information.jpg)

Buka **Setup → Vehicle Information** dan isi:

- **Number of cylinders** dan **Displacement**.
- **Firing order** sesuai mesin.
- **Fuel strategy**: pilih mode di bawah.

## Speed Density (MAP) atau Alpha-N

| | Speed Density | Alpha-N |
| :-- | :-- | :-- |
| Beban mesin dibaca dari | Sensor MAP (kPa) | Bukaan throttle, TPS (%) |
| Sumbu beban tabel VE | MAP | TPS |
| Cocok untuk | Mesin dengan satu throttle body, NA maupun turbo | Individual throttle body (ITB), atau mesin tanpa sinyal MAP yang stabil |
| Sensor yang paling penting | MAP dan IAT | TPS |

Punya sensor MAP dan sinyalnya stabil? Pilih **Speed Density**. Pada Alpha-N,
kalibrasi TPS menentukan semua perhitungan bensin.

## Trigger

Buka **Setup → Trigger**:

1. Pilih **Trigger type** sesuai roda trigger di mesin, misalnya 60-2 atau
   36-1.
2. **Trigger Angle Advance** adalah sudut dari titik sinkron trigger ke TDC
   silinder 1. Untuk trigger khusus mesin tertentu, mulai dari **0**. Angka
   pastinya dicari dengan timing light di [langkah 7](start-trigger-timing.md)
   dan [langkah 10](start-setelah-hidup.md).

Trigger Angle Advance yang salah membuat timing meleset di semua putaran,
walaupun tabel timing sudah benar.

Penjelasan tiap kolom ada di [Menu Setup → Trigger](tunerstudio-setup.md#trigger).
