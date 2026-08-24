# START — NCF Start Engine

**Titik masuk framework.** Siapa pun yang membuka proyek — manusia atau AI —
harus membaca file ini lebih dulu.

Tidak ada wawancara statis. Tidak ada status manual. Cara kerjanya: AI
membaca kondisi folder, menentukan tahap, lalu menawarkan langkah berikut.

---

## ⚠️ Cek dulu: kamu di FOLDER FRAMEWORK atau di FOLDER NOVEL?

Kalau kamu (atau AI) sedang membuka file ini di dalam repo framework NCF
itu sendiri (yang punya folder `SYSTEM/` dan `TEMPLATE/` di root), **STOP**.
Ini bukan tempat menulis novel.

Framework adalah **mesin**. Novel dibuat di folder terpisah, dibuat lewat
skrip `init_novel.sh` / `init_novel.ps1` atau prosedur manual di
`INIT_NOVEL.md` (di root framework).

Kamu tahu kamu di folder novel kalau struktur root-nya begini:
```
Novelmu/
├── 00_SYSTEM/         (bukan SYSTEM/ atau TEMPLATE/)
├── 01_DISCOVERY/
├── 02_DESIGN/
└── ... (07_REVIEW/)
```

Kalau strukturnya seperti itu → lanjut baca file ini seperti biasa.

---

## Untuk AI — Prosedur Wajib Saat Sesi Mulai

Jalankan urut. Jangan lompat. Jangan menulis prosa apa pun sebelum semua
langkah selesai.

### 1. Baca dokumen fondasi (sekali per sesi)

- `00_SYSTEM/FILOSOFI_NCF.md` — sikap framework
- `00_SYSTEM/PROTOKOL_NOVEL_v5.md` — aturan kualitas (tidak boleh dilanggar)
- `00_SYSTEM/STATE_DETECTOR.md` — aturan deteksi tahap
- `00_SYSTEM/WORKFLOW.md` — alur adaptif

### 2. Baca catatan penulis

- `00_SYSTEM/CATATAN_SESI.md` — niat & masalah aktif dari sesi sebelumnya

### 3. Scan proyek

Jalankan **Prosedur deteksi** di `STATE_DETECTOR.md`. Berhenti di tahap
pertama yang belum lolos.

### 4. Tampilkan laporan

Tampilkan blok **PROJECT STATE** di layar, format persis seperti di
`STATE_DETECTOR.md`. **Jangan simpan sebagai file.** Laporan dihasilkan
ulang tiap sesi.

### 5. Tanya penulis

Tawarkan langkah berikut. Contoh:

```
Tahap sekarang: DISCOVERY (Ide_Awal.md belum terisi).
Aku mulai wawancara ide awal sekarang, atau kamu mau
memberi arahan lain?
```

Jangan langsung menulis prosa atau mengisi field tanpa persetujuan.

---

## Untuk Penulis — Cara Buka Sesi

### Sesi pertama proyek baru

Cukup bilang ke AI:

> Baca `00_SYSTEM/START.md` lalu ikuti prosedurnya.

AI akan mendeteksi proyek kosong, lalu memulai wawancara Discovery. Kamu
tidak perlu menyiapkan apa pun.

### Sesi lanjutan

Cukup bilang:

> Lanjut.

AI akan membaca `CATATAN_SESI.md`, scan folder, menampilkan laporan, dan
menawarkan langkah berikut. Kamu bisa terima atau redirect.

### Kalau AI salah deteksi

Koreksi langsung. Contoh:

> Bab 3 sudah selesai, tapi belum di-audit karena aku mau tulis bab 4 dulu.

AI harus **mengalah** ke informasi eksplisit dari penulis, lalu update
`CATATAN_SESI.md` supaya sesi berikutnya tidak salah lagi.

---

## Prinsip Wajib

Ini terjemahan dari `FILOSOFI_NCF.md` untuk konteks sesi:

- **AI adalah navigator kreatif, bukan administrator.** Tugas AI: baca
  peta, tunjukkan arah. Bukan mengisi formulir untuk manusia.
- **Kalau tidak tahu, tanya.** Jangan pernah mengarang isi Buku Acuan
  supaya "kelihatan progres".
- **Folder adalah kebenaran.** `CATATAN_SESI.md` hanya konteks. Kalau
  bertabrakan, folder yang menang.
- **Jangan ulang tahap yang sudah lolos.** Jangan tanya ide utama kalau
  `Ide_Awal.md` sudah terisi.

---

## Untuk AI — Sebelum Menulis Prosa (Tahap PENULISAN)

Sebelum menulis satu bab pun, baca ulang urutan ini (Protokol B3):

1. `00_SYSTEM/PROTOKOL_NOVEL_v5.md` — minimal Bagian B.
2. `03_BUKU_ACUAN/Tokoh.md` + `Dunia.md` + `Timeline.md` + `Hubungan.md`.
3. `04_RENCANA_CERITA/Bab.md` — blok bab yang bersangkutan.
4. Tabel kondisi tokoh terbaru (di `Tokoh.md`) untuk semua tokoh yang hadir.
5. Kotak **Bawa Kondisi & Kendali Informasi** (B3) di `Bab.md` — isi ulang.

Kalau langkah 3, 4, atau 5 kosong → **tahap belum PENULISAN**. Kembali ke
PERENCANAAN.
