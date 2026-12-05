# Logic Outputs

Logic output adalah output yang menyala dan mati sendiri dari satu atau dua kondisi pada nilai live ECU, tanpa Lua. Ada 8 logic output. Masing-masing bisa:

- menyalakan **pin output** untuk relay atau lampu, dengan pilihan lampu berkedip;
- menjadi **switch input** bernama **Logic Output 1–8** di semua daftar pin switch, untuk fitur apa pun yang punya pin switch (launch, pit limiter, tabel kedua, fan manual, dan lainnya);
- menjadi **nilai live** yang bisa dibaca logic output lain dan [CAN Output](can-output.md);
- menyalakan [CAN Output](can-output.md) dengan Enable mode **Enabled via Logic output**.

Lokasi menu: **Advanced → Logic outputs → Logic output 1–8** (di bawah Analog multi-switch).

!!! note "Versi firmware"
    Logic output ada di firmware Mazduino FW yang lebih baru dari Nightly 2026-12-05.

---

## Cara Kerja

1. Setiap kondisi membandingkan satu nilai live dengan angka, misalnya *RPM di atas 3000* atau *CLT pada atau di atas 95*.
2. Kondisi 1 dan kondisi 2 digabung sesuai **Use condition 2**.
3. Hasilnya bisa dibalik dengan **Inverted**.
4. **On delay** dan **Off delay** menunggu sebelum output benar-benar menyala atau mati.
5. Logic output dievaluasi 20 kali per detik.

Nilai yang tidak valid, misalnya sensor yang tidak terpasang atau error, membuat kondisinya **salah**.

---

## Pengaturan

| Field | Keterangan |
|---|---|
| **Enabled** | Menyalakan logic output ini. Saat mati, output dan pinnya selalu mati. |
| **Output pin** | Pin yang digerakkan. Biarkan **NONE** kalau logic output hanya dipakai sebagai switch input atau untuk CAN Output. |
| **Output pin mode** | Polaritas pin, sama seperti output lain. |
| **Light** | **Steady**, atau **Flash 1 Hz / 2 Hz / 5 Hz** untuk lampu peringatan. Kedip hanya mengubah pin output; switch input dan live data tetap menyala terus. |
| **Live value** | Nilai yang dibaca kondisi: RPM, CLT, TPS, MAP, kecepatan, gigi, AFR, CAN switch 1–8, posisi Analog multi-switch, logic output lain, dan lainnya. Daftarnya sama dengan daftar nilai di CAN Output. |
| **Is** | Cara membandingkan, lihat tabel di bawah. |
| **Value** | Angka pembanding, dalam satuan nilai live itu. |
| **Hysteresis** | Lihat tabel di bawah. |
| **Use condition 2** | **Condition 1**: hanya kondisi 1. **1 and 2**: keduanya harus benar. **1 or 2**: salah satu cukup. **1 turns on, 2 turns off**: menyala saat kondisi 1 benar, tetap menyala sampai kondisi 2 benar. Kalau keduanya benar, output mati. |
| **Inverted** | Menyala saat hasil kondisi salah, mati saat benar. |
| **On delay** | Kondisi harus benar selama waktu ini sebelum output menyala (0–60000 ms). |
| **Off delay** | Kondisi harus salah selama waktu ini sebelum output mati (0–60000 ms). |
| **Output now** | Status logic output saat ini, 1 = menyala. |

### Pembanding dan Hysteresis

| Is | Benar saat | Hysteresis |
|---|---|---|
| **above** | nilai > Value | Setelah benar, tetap benar sampai nilai turun ke Value − Hysteresis |
| **below** | nilai < Value | Setelah benar, tetap benar sampai nilai naik ke Value + Hysteresis |
| **at or above** | nilai ≥ Value | Seperti above |
| **at or below** | nilai ≤ Value | Seperti below |
| **equal to** | nilai sama dengan Value | Selisih sampai Hysteresis dihitung sama. Isi 0 untuk nilai bulat seperti gigi, posisi switch, atau status 0/1 |
| **not equal to** | nilai tidak sama dengan Value | Kebalikan equal to |

Hysteresis mencegah output berkedip saat nilai berada tepat di batas. Contoh: CLT **above** 95 dengan Hysteresis 5 menyala di atas 95 °C dan baru mati di 90 °C.

---

## Contoh

### Relay kipas tambahan

| Field | Isi |
|---|---|
| Output pin | pin relay kipas |
| Live value / Is / Value | CLT / at or above / 98 |
| Hysteresis | 4 |
| Off delay | 10000 ms |

Kipas menyala di 98 °C, mati di bawah 94 °C, dan tetap berputar 10 detik setelah itu.

### Lampu peringatan oli

| Field | Isi |
|---|---|
| Output pin | pin lampu |
| Light | Flash 2 Hz |
| Kondisi 1 | Oil pressure / below / 100 |
| Use condition 2 | 1 and 2 |
| Kondisi 2 | RPM / above / 1500 |
| On delay | 1000 ms |

Lampu berkedip kalau tekanan oli di bawah 100 kPa saat mesin di atas 1500 RPM selama 1 detik, jadi tidak menyala saat idle atau starter.

### Launch hanya saat mobil diam

Isi logic output 1: kondisi 1 **CAN switch 1 / equal to / 1**, **1 and 2**, kondisi 2 **Vehicle speed / below / 5**. Lalu di **Launch Control**, pilih **Logic Output 1** sebagai pin switch launch dengan mode pin DEFAULT. Tombol CAN hanya mengaktifkan launch selama mobil di bawah 5 km/jam.

### Water spray dengan set dan reset

Kondisi 1 **MAP / above / 180**, **1 turns on, 2 turns off**, kondisi 2 **MAP / below / 120**. Pompa menyala saat boost melewati 180 kPa dan tetap menyala sampai MAP turun di bawah 120 kPa.

---

## Menyimpan

Logic output disimpan di halaman pengaturan tersendiri, terpisah dari tune utama. Tune lama tetap terbaca utuh setelah update firmware, dan semua logic output mulai dalam keadaan mati. Perubahan berlaku langsung; tekan **Burn** untuk menyimpannya ke ECU. Seperti tune utama, penulisan ke flash menunggu mesin mati. Pengaturan logic output ikut tersimpan di file tune (.msq) project TunerStudio.

---

## Lihat Juga

- [CAN Virtual Input](can-virtual-input.md): tombol CAN sebagai switch, termasuk mode Latch
- [Analog Multi-Switch](analog-multi-switch.md): posisi switch putar sebagai pin switch
- [CAN Output](can-output.md): mengirim nilai ke CAN, bisa dinyalakan oleh logic output
