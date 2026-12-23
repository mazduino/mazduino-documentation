# AC dan Aksesori

Halaman ini lanjutan dari [Start Pertama](start-pertama.md). Kerjakan setelah
mesin bisa hidup, idle stabil, kipas radiator bekerja, dan timing sudah dicek
dengan timing light.

## AC

![Air Conditioning](img/tunerstudio/setup-air-conditioning.jpg)

ECU menyalakan kompresor AC dan menambah udara idle supaya mesin tidak drop
saat kompresor masuk. Semua pengaturannya ada di **Setup → Air Conditioning**.

### Sinyal AC request

Input **A/C switch** di ECU menerima sinyal **AC request** dari thermostat AC,
bukan langsung dari tombol AC di dashboard. Jadi sinyal ini ON/OFF mengikuti
suhu kabin. Saat kabin sudah dingin, AC request mati, dan kompresor serta
tambahan idle ikut berhenti.

### Langkah

1. **A/C switch** dan **A/C Relay** sudah terisi sesuai board. Cek pin-nya di
   halaman board Anda.
2. Nyalakan AC dengan mesin idle. Kompresor harus masuk. Kalau tidak, lihat
   [AC Tidak Menyala? Cek Ini](tunerstudio-setup.md#ac-tidak-menyala-cek-ini).
3. **A/C Idle adder**: tambahan bukaan katup idle saat AC menyala. Naikkan
   3–5% per percobaan sampai RPM hampir tidak turun saat kompresor masuk.
4. **A/C compressor delay**: 0,3–0,5 detik, supaya udara idle bertambah dulu
   sebelum kompresor masuk.
5. **A/C Idle RPM**: target idle saat AC menyala. Ini target mutlak, bukan
   tambahan, jadi isi lebih tinggi dari target idle biasa.
6. Di **Setup → Cooling Fans**, set **Enable with AC** = **yes**, supaya kipas
   ikut menyala saat AC aktif.

### Mesin Alpha-N

Pada Speed Density, beban AC terbaca sendiri karena MAP ikut naik. Pada
Alpha-N, TPS tidak berubah saat katup idle membuka, jadi ECU tidak tahu ada
udara tambahan dan campuran jadi kurus.

1. **Udara dulu.** Mesin tetap butuh tambahan udara saat AC menyala, dari katup
   idle yang diatur ECU (**A/C Idle adder**) atau dari idle-up. Tanpa tambahan
   udara, RPM tetap turun walaupun bensin ditambah.
2. **Lalu bensin.** Isi **A/C Idle fuel adder** (hanya muncul pada mode
   Alpha-N). Bensin ditambah sebesar nilai ini (%) selama AC request menyala
   saat idle. Mulai dari 5–10%.

Cara lengkapnya, termasuk idle timing dan beban lain seperti kipas, ada di
[Mesin Alpha-N (Tanpa Sensor MAP)](tunerstudio-setup.md#mesin-alpha-n-tanpa-sensor-map).

## Aksesori Lain

| Aksesori | Pengaturan |
| :-- | :-- |
| Tachometer di dashboard | [Tachometer Output](tunerstudio-setup.md#tachometer-output) |
| Speedometer elektronik | [Speedometer Output](tunerstudio-setup.md#speedometer-output) |
| Lampu check engine dan shift light | [Check Engine Light](tunerstudio-setup.md#check-engine-light) |
| Kipas lewat switch | [Kipas manual](tunerstudio-setup.md#kipas-manual) |
| Racedash | [Konfigurasi ECU](setting-ecu-racedash.md) |
