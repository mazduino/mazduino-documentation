# Kalibrasi Wideband

**Wideband lewat CAN** (misalnya [WBO CAN Controller](wbo-can-controller.md)):

1. Buka **Sensors → CAN O2 sensors**, nyalakan **Enable CAN Wideband**.
2. Di **CAN UEGO 1**, pilih **UEGO type** sesuai controller.

**Cek:** indikator **AFR: Valid** dan **Communication ok** hijau.

**Wideband lewat input analog:**

![Analog O2 sensor](img/tunerstudio/sensors-analog-o2.jpg)

1. Buka **Sensors → Analog O2 sensor**.
2. Pilih controller di **O2 Type**. Kalau tidak ada, isi skala tegangan ke AFR
   dari manual controller.

**Cek:** saat mesin idle, AFR di software sama dengan angka di layar controller
wideband.
