# WORKFLOW — Alur Kerja Novel Creation Framework

Peta perjalanan dari ide mentah menjadi naskah final. Setiap tahap punya
**input**, **output**, dan **syarat lanjut**. Jangan lompat tahap.

## NCF berjalan adaptif

Tahap **tidak** ditentukan oleh urutan waktu atau centangan manual —
tahap ditentukan oleh **kondisi nyata folder**. AI (atau penulis) membaca
apa yang ada, lalu:

- kalau sebuah tahap sudah lengkap → lanjut ke tahap berikutnya
- kalau ditemukan kekurangan di tahap sebelumnya → kembali perbaiki di
  sana, jangan paksa maju

Aturan deteksi lengkap ada di `00_SYSTEM/STATE_DETECTOR.md`. Diagram di
bawah tetap urutan yang benar — deteksi otomatis hanya mengetahui **di
titik mana proses sekarang berada**.

```
IDE
 ↓
DISCOVERY      → 01_DISCOVERY/
 ↓
DESIGN         → 02_DESIGN/
 ↓
BUKU ACUAN     → 03_BUKU_ACUAN/
 ↓
RENCANA CERITA → 04_RENCANA_CERITA/
 ↓
RISET          → 05_RISET/           (opsional, sesuai kebutuhan)
 ↓
NASKAH         → 06_NASKAH/
 ↓
AUDIT          → 07_REVIEW/Audit.md
 ↓
REVISI         → 07_REVIEW/Revisi.md
 ↓
FINAL
```

Update `00_SYSTEM/STATUS.md` setiap kali pindah tahap.

---

## TAHAP 1 — DISCOVERY

**Tujuan:** ubah ide kasar jadi konsep yang bisa dipegang.

**Input:**
- Ide mentah dari penulis (bisa hanya satu kalimat).

**Proses:**
- Jalankan wawancara kreatif di `START.md`.
- Isi berurutan: `Ide_Awal.md` → `Premis.md` → `Genre.md` → `Target_Rasa.md`
  → `Referensi.md`.

**Output:**
- Folder `01_DISCOVERY/` terisi lengkap.
- Penulis bisa menceritakan novelnya dalam 1 paragraf tanpa ragu.

**Syarat lanjut ke DESIGN:**
- Premis sudah punya tokoh, tujuan, hambatan, dan taruhan yang jelas.
- Genre dan tone tidak berubah setiap dibicarakan.

---

## TAHAP 2 — DESIGN

**Tujuan:** temukan **kenapa** cerita ini ada. Tanpa ini, plot berjalan tapi
tidak meninggalkan bekas.

**Input:**
- Seluruh `01_DISCOVERY/`.

**Proses:**
- Isi `Tema_Inti.md` — pertanyaan tema, bukan pernyataan tema.
- Isi `Konflik_Utama.md`, `Pertanyaan_Moral.md`, `Target_Pembaca.md`.
- Isi `Arah_Novel.md` — arah akhir volume pertama (status: IDE).

**Output:**
- Folder `02_DESIGN/` terisi.
- Ada satu kalimat pertanyaan tema yang dipakai sebagai penyaring revisi.

**Syarat lanjut ke BUKU ACUAN:**
- Pertanyaan tema sudah bisa dijawab **berbeda** oleh minimal 3 tokoh utama.
  (Lihat Protokol Novel v5 A0.)
- Arah akhir volume punya "tidak boleh terjadi" yang jelas.

---

## TAHAP 3 — BUKU ACUAN

**Tujuan:** bangun sumber kebenaran tetap. Setelah ini ada, semua fakta cerita
harus konsisten dengannya.

**Input:**
- `01_DISCOVERY/` + `02_DESIGN/`.

**Proses:**
- Isi minimal: `Tokoh.md`, `Dunia.md`, `Timeline.md`, `Hubungan.md`.
- Sesuai kebutuhan cerita: `Faksi.md`, `Lokasi.md`, `Sistem_Dunia.md`.
- Setiap fakta wajib punya status: **TERKUNCI / LENTUR / IDE**.

**Output:**
- Folder `03_BUKU_ACUAN/` yang bisa dipakai sebagai kamus cerita.

**Syarat lanjut ke RENCANA CERITA:**
- Semua tokoh utama sudah punya: jawaban atas tema, tujuan luar, kebutuhan
  dalam, batas moral, dan minimal satu ketakutan.
- Timeline hari (bahkan kosong) sudah disiapkan strukturnya.

---

## TAHAP 4 — RENCANA CERITA

**Tujuan:** dari fakta ke urutan peristiwa.

**Input:**
- Semua tahap sebelumnya.

**Proses:**
- `Struktur_Seri.md` — kalau lebih dari satu volume.
- `Volume.md` — tujuan emosional + tujuan cerita + tidak boleh terjadi.
- `Arc.md` — busur-busur (3–5 bab per busur).
- `Bab.md` — fungsi tiap bab (Tujuan, Konflik, Keputusan, Konsekuensi, Tema).
- `Scene.md` — opsional, untuk bab yang butuh perincian.

**Output:**
- Setiap bab yang akan ditulis punya minimal kolom **Tujuan** yang terisi.

**Syarat lanjut ke NASKAH:**
- Bab yang akan ditulis sudah punya fungsi bab (Protokol B0).
- Kondisi tokoh terbaru sudah tercatat di `03_BUKU_ACUAN/`.

---

## TAHAP 5 — RISET (opsional)

**Tujuan:** kumpulkan fakta dunia nyata yang dipakai cerita, sebelum bab yang
membutuhkannya ditulis.

**Proses:**
- Catat topik, informasi, sumber, dan bab tempat riset itu dipakai
  di `05_RISET/Data_Riset.md`.

**Syarat lanjut:**
- Bab yang butuh riset tidak boleh ditulis sebelum risetnya masuk.

---

## TAHAP 6 — NASKAH

**Tujuan:** menulis prosa yang sesuai Protokol Novel v5 dan Buku Acuan.

**Input sebelum menulis setiap bab (wajib):**
1. `00_SYSTEM/PROTOKOL_NOVEL_v5.md` (baca ulang bagian B — Saat Menulis).
2. `03_BUKU_ACUAN/` (Tokoh, Dunia, Timeline, Hubungan minimal).
3. `04_RENCANA_CERITA/Bab.md` — untuk bab yang bersangkutan.
4. Kondisi terbaru tokoh (luka, batin, keinginan sekarang).
5. Kotak **Bawa kondisi dan kendali informasi** (Protokol B3).

**Output:**
- File naskah bab di `06_NASKAH/` (misal `Bab_01.md`).

**Syarat lanjut ke AUDIT:**
- Bab sudah selesai ditulis penuh.

---

## TAHAP 7 — AUDIT

**Tujuan:** cegah kerusakan menyebar ke bab berikutnya.

**Proses:**
- Isi checklist di `07_REVIEW/Audit.md` untuk bab yang baru selesai.
- Jalankan bagian C Protokol Novel v5 (C1 sampai C8).
- Kalau ada fakta yang berubah, catat di `07_REVIEW/Perubahan_Fakta.md` **dan**
  perbarui `03_BUKU_ACUAN/`.

**Syarat lanjut:**
- Semua item audit "keras" (🔴) lolos, atau tercatat sebagai revisi wajib.

---

## TAHAP 8 — REVISI

**Tujuan:** perbaiki temuan audit sebelum menulis bab berikutnya.

**Proses:**
- Catat setiap revisi di `07_REVIEW/Revisi.md`: apa yang diperbaiki, kenapa,
  di file mana.
- Kalau fakta TERKUNCI berubah → sunting semua bab sebelumnya yang terpengaruh
  (Protokol Prinsip Nol).

**Syarat lanjut ke bab berikutnya:**
- Bab yang baru selesai sudah bersih. **Jangan pernah lanjut ke bab berikutnya
  dengan bab rusak di belakang** (Protokol B4).

---

## TAHAP FINAL

Sebelum naskah dinyatakan selesai, jalankan Bagian F Protokol Novel v5:

- **F1** — baca ulang manual sekali penuh, tanpa alat bantu.
- **F2** — "Kalau pembaca hanya membaca bab ini, terasa seperti novel atau
  seperti dokumen?"
- **F3** — "Kalau tidak boleh menceritakan plotnya, novel ini tentang apa?"

Kalau F3 tidak bisa dijawab → kembali ke `02_DESIGN/Tema_Inti.md`.
