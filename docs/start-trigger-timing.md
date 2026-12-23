# Cek Trigger dan Timing

Langkah ini memastikan ECU bisa membaca putaran mesin dan menembakkan busi di
sudut yang benar, sebelum ada bensin yang masuk.

1. Cabut soket injector atau matikan pompa bensin.
2. Starter mesin selama beberapa detik sambil melihat software.
3. Pastikan:
    - **RPM terbaca** dan stabil selama starter.
    - **Trigger sinkron**, dan jumlah trigger error tidak terus bertambah.

![Trigger Logger](img/mazduino-tuner/trigger-logger.png)

Di Mazduino Tuner, [Trigger Logger](mazduino-tuner-diagnostik.md#trigger-logger)
menampilkan pola roda yang terbaca. **Detected wheel** harus sama dengan
**Trigger setting**.

RPM 0 atau tidak sinkron? Lihat [Troubleshooting](start-troubleshooting.md). Jangan
lanjut sebelum trigger benar.

**Cek timing kasar saat starter:**

1. Buka **Ignition → Ignition hardware**, set **Timing Mode** = **fixed** dan
   **Fixed Timing** = 10°. Burn.
2. Pasang timing light di kabel busi silinder 1, starter mesin, dan arahkan ke
   tanda timing di pulley.
3. Kalau tanda tidak di 10° BTDC, ubah **Trigger Angle Advance** sampai pas.
4. Biarkan **Timing Mode** = **fixed** dulu. Timing dicek lagi setelah mesin
   hidup di [Setelah Mesin Hidup](start-setelah-hidup.md).

Fixed Timing berlaku juga saat starter, jadi busi menembak tepat di sudut
yang diisi. Putaran mesin saat starter belum rata, jadi hasilnya baru kasar.
Tujuannya memastikan busi menembak di dekat TDC, supaya mesin bisa hidup.

## Tidak ada tanda timing di pulley?

Buat tanda TDC sendiri:

1. Lepas busi silinder 1.
2. Putar mesin dengan tangan, searah putaran normal, sampai piston silinder 1
   di posisi paling atas (TDC). Cek dengan memasukkan obeng panjang lewat
   lubang busi: saat piston naik, obeng ikut terdorong naik. TDC adalah posisi
   obeng paling tinggi.
3. Beri tanda dengan spidol atau cat, segaris di pulley dan di cover mesin.
   Tanda ini adalah **0°**.
4. Pasang lagi busi, lalu cek timing dengan **Fixed Timing** = **0°**, bukan
   10°. Ubah **Trigger Angle Advance** sampai tanda di pulley segaris dengan
   tanda di cover mesin.
