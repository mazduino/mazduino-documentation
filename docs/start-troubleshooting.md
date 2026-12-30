# Troubleshooting Start Pertama

Cari gejalanya, lalu cek penyebab dari atas ke bawah. Penyebab paling umum
ditulis paling atas.

## ECU tidak tersambung ke software

- Kabel USB atau port USB komputer bermasalah. Coba kabel dan port lain.
- Driver USB belum terpasang. Lihat
  [Masalah Driver COM Port](tunerstudio-instalasi.md#masalah-driver-com-port).
- Firmware dan file INI berbeda versi. Lihat
  [Signature Firmware Tidak Cocok](tunerstudio-troubleshooting.md#7-signature-firmware-tidak-cocok-dengan-ini).

## RPM 0 saat starter

- Kabel sensor crank putus atau tertukar.
- Jenis sensor (VR atau Hall) tidak sesuai input board.
- Pin **Crank Sensor** di **Setup → Trigger** salah. Revisi board lama bisa
  memakai pin berbeda.

Masih sama? [Kirim data log](kirim-data-log.md).

## RPM terbaca tapi tidak sinkron, atau trigger error terus bertambah

- **Trigger type** atau jumlah tooth salah.
- **Primary Edge** terbalik. Coba sisi yang lain.
- Sinyal kotor: kabel sensor berdekatan dengan kabel coil, atau ground kurang
  baik. Lihat [Persiapan Sensor dan Wiring](persiapan-sensor-wiring.md#kabel-sensor-trigger-ckpcmp).

Masih sama? [Kirim data log](kirim-data-log.md).

## Sinkron tapi tidak ada percikan

- **Spark** belum **enabled**, atau belum di-Burn.
- **Ignition Cylinder** masih **NONE**.
- Mode **Individual Coils** tanpa sensor cam yang sinkron. Coba **Wasted Spark**
  dulu.
- Jenis coil tidak cocok dengan output ECU, misalnya smart coil di belakang IGBT.
  Lihat [FAQ Pengapian](faq-pengapian.md).

Detail: [Masalah Pengapian? Cek Ini](tunerstudio-ignition.md#masalah-pengapian-cek-ini).

## Sinkron dan ada percikan, tapi tidak hidup

- Busi basah: bensin terlalu banyak. Kurangi Cranking Base Fuel atau priming.
- Busi kering: **Injection** belum **enabled**, pompa tidak menyala, atau
  injector flow terlalu besar.
- Meletup di intake atau knalpot: **Trigger Angle Advance** atau firing order
  salah. Cek dengan timing light.

## Throttle elektronik tidak bergerak

- Salah satu dari empat sensor (dua TPS, dua pedal) belum diisi, atau dua
  sensor terbaca terlalu berbeda. Muncul error *Redundancy*.
- **Auto Calibrate ETB 1** belum dijalankan, atau belum di-Burn.
- **H-Bridge #1 function** masih **None**.

Detail: [Kalibrasi Sensor → Throttle elektronik](kalibrasi-etb.md).

## AFR jauh dari target di semua putaran

- **Injector flow** atau satuannya salah, atau tidak sesuai tekanan bensin.
- **Injector deadtime** tidak sesuai injector.
- Tekanan bensin tidak sesuai. Cek dengan manometer.

Perbaiki data injector dulu sebelum mengubah tabel VE.

## Hidup sebentar lalu mati

- Bensin kurang setelah start. Naikkan
  [After-start enrichment](tunerstudio-cranking.md#after-start-enrichment).
- Udara idle kurang. Cek idle valve dan
  [Cranking Air Amount vs CLT](tunerstudio-cranking.md#cranking-air-amount-vs-clt).
- **Cranking RPM limit** di atas RPM idle.

## Kipas tidak menyala, mesin makin panas

Matikan mesin dulu, lalu cek:

- **Output** Fan 1 di **Setup → Cooling Fans** belum diisi atau salah pin.
  Tes dengan **Test Fan 1**.
- **On temperature** terlalu tinggi.
- CLT terbaca lebih rendah dari suhu sebenarnya. Cek kalibrasi
  [CLT](kalibrasi-clt-iat.md).
- Lihat kolom **Status** di dialog Cooling Fans, yang menunjukkan alasan kipas
  mati atau menyala.

## Idle naik-turun

Lihat [Idle Tidak Stabil? Cek Ini](tunerstudio-idle.md#idle-tidak-stabil-cek-ini).

## Angka sensor salah atau sensor error

- Tegangan raw di atas 5 V: **Analog divider ratio** belum sesuai board. CLT
  dan IAT paling sering kena.
- Lainnya: lihat [Angka Sensor Salah?](kalibrasi-sensor.md#angka-sensor-salah).

## Masih belum ketemu

Lihat kode error dan pemeriksaan tune di
[Error Codes](mazduino-tuner-diagnostik.md#error-codes). Kalau tetap buntu,
hubungi support@mazduino.com dengan menyebut model ECU, versi firmware, file
tune, dan log saat starter.
