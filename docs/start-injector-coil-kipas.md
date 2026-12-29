# Injector, Coil, dan Kipas

**Injector** (**Fuel → Injector Setup**):

- **Injection** = **enabled**.
- **Injector flow units** = **cc/min**, lalu isi **Injector flow** dalam cc/min
  sesuai injector yang dipasang. Pakai angka flow pada tekanan bensin di
  mobil, bukan sekadar angka yang tertulis di injector.
- **Injector flow compensation mode**: **None** kalau regulator tekanan bensin
  memakai selang vakum ke intake. **Fixed rail pressure** untuk sistem
  returnless, lalu isi **Injector reference pressure**.
- **Injector deadtime** dari datasheet injector.

Data injector yang salah membuat bensin meleset di semua putaran, dan angka VE
jadi tidak wajar saat tuning.

**Coil** (**Ignition → Ignition hardware** dan **Ignition → Dwell**):

- **Spark** = **enabled**.
- **Mode**: **Wasted Spark** kalau tidak ada sensor cam, **Individual Coils**
  kalau ada sensor cam dan satu coil per silinder.
- **Dwell**: ikuti data coil. Tanpa data, jangan mulai dengan nilai
  bawaan. Lihat
  [FAQ Pengapian](faq-pengapian.md#berapa-dwell-yang-benar).

Belum yakin coil Anda smart coil atau dumb coil? Cek dulu di
[FAQ Pengapian](faq-pengapian.md).

Pin konektor coil: [Pinout Konektor Sensor](pinout-konektor-sensor.md).

**Kipas radiator** (**Setup → Cooling Fans**):

- **Output** Fan 1 sesuai pin relay kipas. Fan 2 = NONE kalau tidak dipakai.
- **On temperature** dan **Off temperature**: buat Off 3–5 °C di bawah On,
  supaya kipas tidak sering on-off.

Kipas wajib sudah benar sebelum mesin dihidupkan, karena mesin mulai panas
sejak start pertama. Kalau sensor CLT error, kipas menyala terus.

Detail: [Menu Fuel](tunerstudio-fuel-system.md#injector-setup),
[Menu Ignition](tunerstudio-ignition.md#ignition-hardware), dan
[Cooling Fans](tunerstudio-setup.md#cooling-fans).
