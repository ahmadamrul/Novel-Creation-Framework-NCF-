# Audit — Checklist Per Bab

**Wajib dijalankan setelah setiap bab selesai ditulis, sebelum bab berikutnya
mulai direncanakan.** Ini pagar Protokol B4 🔴: **jangan pernah lanjut ke
bab berikutnya dengan bab rusak di belakang**.

Duplikasi blok checklist di bawah untuk tiap bab. Simpan hasil audit tiap
bab agar tercatat.

---

## Checklist master

Semua item **🔴 wajib lolos** sebelum lanjut. Item **🟡** boleh gagal
sepanjang tercatat sebagai revisi wajib.

### Kanon & Konsistensi

- [ ] 🔴 **Canon aman** — tidak ada fakta TERKUNCI yang berubah diam-diam.
- [ ] 🔴 **Timeline aman** — hari cerita di bab ini konsisten dengan
      `03_BUKU_ACUAN/Timeline.md`, dan perjalanan konsisten dengan `Lokasi.md`.
- [ ] 🔴 **Kondisi karakter diperbarui** — luka fisik dan batin baru sudah
      masuk ke tabel kondisi di `03_BUKU_ACUAN/Tokoh.md`.
- [ ] 🔴 **Efek luka spesifik** — bukan "bahu terluka" tapi "tangan kiri
      hanya terangkat sebatas dada" (Protokol A1).
- [ ] 🔴 **Peta Hubungan sesuai** — kalau hubungan bergeser, sudah ditimpa
      di `03_BUKU_ACUAN/Hubungan.md`.

### Informasi

- [ ] 🔴 **Tidak ada informasi bocor** — pembaca tidak diberi tahu sesuatu
      yang belum boleh diketahui (kotak B3).
- [ ] 🔴 **Tokoh tidak tahu yang belum dia tahu** — tidak ada tokoh yang
      menyebut fakta yang belum pernah dia dengar.
- [ ] 🔴 **Fakta IDE tidak bocor sebagai kenyataan** — tokoh tidak menyebut
      sesuatu yang statusnya masih IDE.

### Dialog & Bahasa

- [ ] 🔴 **Tidak ada dialog seperti ensiklopedia** (Protokol D2). Tokoh
      tidak membocorkan peristiwa yang belum terjadi.
- [ ] 🔴 **Bahasa konsisten** — narasi dalam bahasa Indonesia; nama boleh
      asing (Protokol A3).
- [ ] 🔴 **Istilah teknis dihapus** — bukan diterjemahkan menjadi rasa
      terjemahan.
- [ ] 🔴 **Tidak ada angka statistik di narasi** (Protokol A3).
- [ ] 🔴 **Tidak ada istilah sistem game** (cooldown, HP, buff, stat).

### Tema & Agency

- [ ] 🔴 **Tema terlihat lewat tindakan** — tidak ada tokoh yang mengucapkan
      tema secara harfiah.
- [ ] 🔴 **Tokoh utama punya agency di busur ini** — kalau bab ini bab tak
      berdaya, sudah ditandai `Agency: ditunda ke Bab __` di `Bab.md` dan
      agency memang muncul di bab yang dijanjikan (Protokol C2).
- [ ] 🔴 **Adegan penting emosional tidak diringkas satu klausa** (Protokol C5).

### Gaya

- [ ] 🔴 **Tidak ada kerusakan gaya** (Protokol B4):
  - [ ] tidak ada miring/asterisk per kata
  - [ ] tidak ada kalimat pecah tiga kata berturut-turut > 5 baris
  - [ ] tidak ada heading `Bagian`, `Ronde`, `Jam ke` di tengah bab
  - [ ] nomor bab tidak disebut di dalam narasi
- [ ] 🔴 **Ctrl+F bersih** (Protokol C7): `Bagian 1`, `Part`, `Ronde`,
      `Jam ke`, `Bab `, `[`, `TODO`, `catatan:`.
- [ ] 🔴 **Baca keras dua paragraf acak** (Protokol C1) — tidak terdengar
      seperti laporan.

### Dunia & Mekanisme

- [ ] 🔴 **Aturan dunia yang baru dibuat tidak dilanggar di bab yang sama**
      (Protokol C3). Kalau ada yang mematahkannya, ada harga mahal atau
      persiapan yang terlihat.
- [ ] 🔴 **Istilah dipakai sebelum dijelaskan?** (Protokol C4) — sistem
      peringkat / hierarki penting tidak muncul sebagai info kunci sebelum
      pernah diterangkan.
- [ ] 🟡 **Istilah baru** — maksimal 3 per bab (kecuali bab pembuka /
      bab yang memperkenalkan dunia baru).

### Konflik Kelompok

- [ ] 🔴 **Konflik dalam kelompok muncul di depan layar** kalau relevan
      (Protokol E4). Setiap anggota punya minimal satu ketidaksetujuan yang
      terlihat.

### Cek Arah (setelah selesai satu busur)

- [ ] 🟡 Buka `02_DESIGN/Arah_Novel.md`. **Bergerak ke arah itu / menjauh /
      berputar di tempat?** Kalau menjauh dan disukai, sudah update Arah_Novel?

---

## Log audit per bab

Copy blok berikut ke bawah untuk tiap bab yang diaudit.

### Audit — Bab __ ([judul])

```
Tanggal audit :
Auditor       : (nama / "AI")

Hasil : [LULUS] / [LULUS DENGAN REVISI] / [DITOLAK — TULIS ULANG]

Temuan yang perlu revisi (kalau ada) :
  1.
  2.

Perubahan fakta yang dipicu bab ini :
  (dicatat juga di Perubahan_Fakta.md)
  -

Kondisi tokoh yang diperbarui :
  -

Peta Hubungan yang diperbarui :
  -

Catatan bebas :
```
