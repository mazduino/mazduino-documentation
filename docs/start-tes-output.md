# Tes Output

![Bench Test](img/tunerstudio/controller-bench-test.jpg)

Tes setiap output dengan mesin mati, untuk memastikan kabelnya tidak tertukar.
Di TunerStudio buka **Controller → Bench test**. Di Mazduino Tuner, halaman tes
output ada di grup **Diagnostics**.

1. **Pompa bensin:** putar kunci kontak OFF lalu ON. Pompa harus berbunyi
   beberapa detik lalu berhenti. Cek tidak ada bensin yang bocor.
2. **Injector:** cabut dulu soket injector atau matikan pompa, supaya bensin
   tidak menyemprot. Tekan **Injector #1** dan pastikan yang berbunyi klik
   memang injector silinder 1. Ulangi untuk setiap silinder.
3. **Coil:** sebelum mulai, cabut semua soket injector, matikan pompa,
   pastikan tidak ada uap bensin, dan isi **On Time** sesuai data coil. Lalu
   lepas busi silinder 1, pasang lagi ke coil, tempelkan ke body mesin. Tekan
   **Spark #1** dan lihat percikannya. Ulangi untuk setiap silinder.
4. **Kipas radiator:** buka **Setup → Cooling Fans**, tekan **Test Fan 1**
   (dan **Test Fan 2** kalau ada). Kipas harus berputar.
5. **Relay lain** (idle valve): tes dari tombolnya masing-masing.

Kalau urutannya tertukar, perbaiki kabelnya atau pin output di menu Setup.
