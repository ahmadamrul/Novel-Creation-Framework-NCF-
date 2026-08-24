# STATE DETECTOR — Aturan Deteksi Tahap Proyek

Dokumen ini adalah **spesifikasi cara AI menentukan tahap proyek** hanya
dengan membaca folder. Ditulis eksplisit supaya perilaku konsisten antara
Claude, GPT, atau AI lain — dan supaya penulis manusia juga bisa mengeceknya
sendiri.

**Prinsipnya:** tidak ada "status manual". Tahap ditentukan dari **kondisi
nyata file**, bukan dari centangan yang harus diperbarui manusia.

---

## Definisi "field terisi"

Sebuah field dianggap **TERISI** kalau semua ini benar:

1. Setelah tanda `:` (atau di dalam blok kode), ada teks **non-kosong**.
2. Teks itu **bukan** `<BELUM DIISI>`.
3. Teks itu bukan sekadar tanda strip (`-`, `—`, `...`).
4. Teks itu bukan salinan dari kolom **Contoh** di file itu.

Kalau salah satu tidak terpenuhi → field **KOSONG**.

Sebuah file dianggap **CUKUP TERISI** kalau **field kritisnya** (lihat tabel
per tahap di bawah) semua TERISI.

---

## Prosedur deteksi (jalankan tiap sesi mulai)

Urut, jangan lompat. Berhenti di tahap pertama yang belum lolos.

```
1. Baca CATATAN_SESI.md  → tahu masalah aktif & niat penulis sebelumnya
2. Periksa 01_DISCOVERY  → lolos? lanjut. tidak? tahap = DISCOVERY.
3. Periksa 02_DESIGN     → lolos? lanjut. tidak? tahap = DESIGN.
4. Periksa 03_BUKU_ACUAN → lolos? lanjut. tidak? tahap = BUKU_ACUAN.
5. Periksa 04_RENCANA    → lolos? lanjut. tidak? tahap = PERENCANAAN.
6. Periksa 06_NASKAH     → ada bab? tahap = PENULISAN (di bab X).
                            tidak? tahap = SIAP MENULIS BAB 1.
7. Kalau ada bab tanpa audit di 07_REVIEW → tahap = AUDIT bab __.
8. Kalau semua bab audit lolos → tahap = LANJUT BAB BERIKUTNYA.
```

---

## Field kritis per tahap

Hanya field ini yang dicek. Sisanya boleh kosong tanpa memblokir tahap
berikutnya.

### DISCOVERY — lolos kalau semua ini TERISI

| File | Field kritis |
|---|---|
| `01_DISCOVERY/Ide_Awal.md` | Ide utama |
| `01_DISCOVERY/Premis.md` | keempat baris blok premis (Seorang / harus / tetapi / sebelum) |
| `01_DISCOVERY/Genre.md` | Genre utama, minimal 1 janji genre |
| `01_DISCOVERY/Target_Rasa.md` | Rasa akhir dominan, "satu sensasi yang tertinggal" |
| `01_DISCOVERY/Referensi.md` | minimal 1 referensi lengkap (judul + yang diambil) |

### DESIGN — lolos kalau semua ini TERISI

| File | Field kritis |
|---|---|
| `02_DESIGN/Tema_Inti.md` | Pertanyaan tema (bentuk pertanyaan) |
| `02_DESIGN/Konflik_Utama.md` | Konflik LUAR (siapa vs apa), Konflik DALAM (dua nilai) |
| `02_DESIGN/Pertanyaan_Moral.md` | Pertanyaan moral utama, Jawaban A, Jawaban B |
| `02_DESIGN/Target_Pembaca.md` | Pembaca ideal (minimal usia + "yang menahan") |
| `02_DESIGN/Arah_Novel.md` | Tujuan emosional, minimal 1 "tidak boleh terjadi" |

### BUKU_ACUAN — lolos kalau semua ini TERISI

| File | Field kritis |
|---|---|
| `03_BUKU_ACUAN/Tokoh.md` | minimal 1 tokoh utama dengan blok lengkap (Jawaban atas tema wajib) |
| `03_BUKU_ACUAN/Dunia.md` | Kesan pertama, minimal Geografi + Aturan Dunia |
| `03_BUKU_ACUAN/Timeline.md` | minimal baris untuk Bab 1 |
| `03_BUKU_ACUAN/Hubungan.md` | minimal 1 pasangan dengan kolom Ganjalan terisi |

`Faksi.md`, `Lokasi.md`, `Sistem_Dunia.md` **opsional** — hanya diperiksa
kalau file itu bukan template default (ada isian di dalamnya).

### PERENCANAAN — lolos kalau

- `04_RENCANA_CERITA/Volume.md` — minimal 1 volume dengan Tujuan emosional
  dan Titik balik penutup terisi
- `04_RENCANA_CERITA/Bab.md` — bab yang akan ditulis berikutnya sudah punya
  minimal kolom **Tujuan** terisi

`Struktur_Seri.md` **opsional** (hanya untuk seri).
`Arc.md`, `Scene.md` opsional — tidak memblokir penulisan bab pertama.

### PENULISAN — cara mendeteksi bab yang sedang jalan

- Cari file di `06_NASKAH/` yang cocok pola `Bab_*.md`.
- Bab tertinggi (nomor terbesar) = bab terakhir ditulis.
- Cek `07_REVIEW/Audit.md`: apakah ada blok audit untuk bab itu?
  - Tidak ada → tahap = **AUDIT BAB __**.
  - Ada tapi hasilnya bukan "LULUS" → tahap = **REVISI BAB __**.
  - Ada dan LULUS → tahap = **SIAP MENULIS BAB (__+1)**.

---

## Format laporan yang wajib AI tampilkan

Setelah deteksi, AI **wajib** menampilkan blok ini di layar (bukan menyimpan
sebagai file). Persis format ini, supaya penulis langsung tahu posisinya.

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
📖 PROJECT STATE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Novel        : <judul dari Ide_Awal.md, atau "belum diberi judul">
Tahap        : <hasil deteksi>
Progres      : Discovery [x] Design [x] Buku Acuan [ ] Rencana [ ]
               Penulisan [ ]  (bab __ dari __)
Selesai      : <ringkasan 1 baris apa yang sudah beres>
Belum        : <ringkasan 1 baris apa yang kurang>
Masalah aktif: <dari CATATAN_SESI.md — atau "tidak ada">
Langkah      : <apa yang akan dilakukan berikutnya>
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

Setelah blok itu, **tanyakan** apakah penulis mau melanjutkan ke langkah
tersebut, atau ingin memberi arahan lain.

---

## Aturan keras untuk AI 🔴

1. **Jangan mengarang isi file.** Kalau field kosong, tanya penulis.
   Jangan pernah "mengisi sendiri" karena kelihatan wajar.

2. **Jangan bikin data palsu untuk mengejar progres.** Kalau tokoh belum
   ditentukan latar belakangnya → tanya, jangan asumsi.

3. **Jangan mengulang tahap yang sudah selesai.** Kalau Discovery lolos,
   jangan tanya ulang ide utama.

4. **Jangan menulis prosa sebelum semua tahap sebelum PENULISAN lolos.**
   Kalau penulis memaksa, jelaskan dulu apa yang bakal rusak.

5. **Jangan lompat ke bab berikutnya kalau bab sebelumnya belum audit
   LULUS.** Aturan Protokol B4 🔴.

6. **Kalau ragu → tanya.** Deteksi salah lebih murah untuk penulis daripada
   asumsi salah yang dituangkan ke naskah.

---

## Untuk proyek besar (20+ bab): optimasi

Scan folder lengkap tiap sesi mahal secara token. Untuk proyek besar:

1. Baca `CATATAN_SESI.md` dulu — di sana penulis biasanya menuliskan
   "kemarin selesai bab X, besok mulai bab Y".
2. Kalau catatan itu ada dan konsisten dengan `06_NASKAH/`, **percaya**
   catatan itu dan skip scan tahap-tahap awal.
3. Fokuskan scan pada: file naskah terbaru, audit terbaru, dan Buku Acuan
   yang tersentuh perubahan terbaru (`07_REVIEW/Perubahan_Fakta.md`).

Kalau `CATATAN_SESI.md` bertabrakan dengan kondisi folder — **folder yang
menang**, catatan diperbarui.
