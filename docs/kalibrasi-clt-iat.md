# Kalibrasi CLT dan IAT

![CLT Sensor](img/tunerstudio/sensors-clt.jpg)

1. Buka **Sensors → CLT sensor**.
2. Kalau sensornya ada di daftar **Common CLT Sensors**, pilih saja. Preset
   langsung mengisi tiga titik kalibrasi.
3. Kalau tidak ada, ukur resistansi sensor dengan multimeter di tiga suhu yang
   berjauhan, misalnya air es, suhu ruang, dan air mendidih. Isi suhu dan
   resistansinya di **Lowest/Middle/Highest temperature** dan
   **Resistance @ LT/MT/HT**.
4. Ulangi untuk **Sensors → IAT sensor**.

**Cek:** setelah mesin diam semalaman, CLT dan IAT harus mendekati suhu udara
luar. Setelah mesin panas, bandingkan CLT dengan termometer di rumah
thermostat.

!!! warning "IAT jangan dibiarkan kosong"
    Kalau **Input channel** IAT = **NONE**, ECU menganggap udara masuk 0 °C dan
    campuran jadi terlalu kaya. Pasang sensornya dan isi pin bawaan board.
