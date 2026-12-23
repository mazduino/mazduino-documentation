# Kalibrasi Throttle Elektronik (ETB)

Hanya untuk mobil dengan throttle elektronik (drive-by-wire), di board yang
punya H-bridge: Mazduino Core dan Mini 6CH. Throttle kabel: lewati langkah
ini.

1. Buka **Advanced → DC motor actuator(s) function**, set **H-Bridge #1
   function** = **Throttle 1**, lalu Burn.
2. Di **Sensors → TPS**, isi **Primary** dan **Secondary sensor input**. Di
   **Sensors → Accelerator pedal**, isi kedua sensor pedal. Throttle body dan
   pedal elektronik masing-masing punya dua sensor, dan keempatnya wajib diisi.
3. Kalibrasi pedal: lepas pedal, tekan **Grab Idle/Up**. Injak penuh, tekan
   **Grab WOT/Down**. Burn.
4. Buka **Advanced → Electronic Throttle Body actuator**, tekan **Bench Test
   ETB 1 (open 300ms)**. Throttle harus **membuka dulu, lalu menutup**. Kalau
   terbalik, tukar kabel ETB+ dan ETB-.
5. Tekan **Auto Calibrate ETB 1** dengan kunci kontak ON.
6. Tekan **Start ETB PID Autotune**, tunggu 10–15 detik, lalu **Stop ETB PID
   Autotune**. Burn.

**Cek:** throttle mengikuti pedal dengan halus, dan tidak ada error
*Redundancy*. Error ini muncul kalau salah satu dari empat sensor belum diisi,
atau dua sensor terbaca terlalu berbeda.

Detail: [Menu Advanced → Throttle Elektronik](tunerstudio-advanced.md#dc-motor-dan-throttle-elektronik).
