# START — Titik Awal Novel Creation Framework (NCF)

Dokumen ini adalah pintu masuk. Siapa pun — manusia, Claude, ChatGPT, agen coding —
yang baru pertama kali membuka framework ini **harus membaca START.md lebih dulu**,
sebelum menyentuh file lain.

---

## ATURAN NOMOR SATU

**Jangan langsung menulis novel.**

Framework ini bukan tempat untuk mengetik bab pertama. Framework ini adalah
alur kerja yang mengubah ide mentah menjadi novel lengkap melalui tahap-tahap
yang tidak boleh dilewati.

Kalau kamu (atau AI) tergoda langsung menulis prosa — berhenti. Kembali ke
dokumen ini.

---

## SEBELUM APA PUN

Baca dua dokumen ini, dengan urutan ini:

1. `00_SYSTEM/PROTOKOL_NOVEL_v5.md` — aturan kualitas utama. Tidak boleh diubah.
   Semua penulisan dan audit tunduk pada dokumen ini.
2. `00_SYSTEM/WORKFLOW.md` — peta alur kerja: dari ide sampai naskah final.

Setelah itu, cek `00_SYSTEM/STATUS.md` untuk tahu posisi proyek sekarang.

---

## KALAU PROYEK MASIH KOSONG — MULAI DARI DISCOVERY

Kalau `01_DISCOVERY/Ide_Awal.md` belum terisi, jalankan **wawancara kreatif**
berikut. Tanyakan satu-satu, jangan sekaligus. Tunggu jawaban sebelum lanjut.

### Pertanyaan Discovery

1. **Ide utama** — satu-dua kalimat tentang cerita apa yang ingin ditulis.
2. **Genre utama** — fantasi, roman, thriller, fiksi ilmiah, sastra, dll.
3. **Subgenre** — misalnya dark fantasy, cozy mystery, romance kontemporer.
4. **Latar dunia** — nyata, alternatif, sepenuhnya fiktif?
5. **Era waktu** — masa lalu, sekarang, masa depan, dunia tanpa waktu jelas?
6. **Tone cerita** — kelam, hangat, satir, melankolis, penuh harapan?
7. **Target rasa pembaca** — apa yang harus dirasakan pembaca ketika selesai?
8. **Referensi karya** — novel, film, atau game yang menjadi inspirasi.
9. **Hal yang wajib ada** — elemen non-negosiasi yang harus muncul.
10. **Hal yang tidak boleh ada** — larangan mutlak dari penulis.

### Setelah jawaban terkumpul

Isi `01_DISCOVERY/Ide_Awal.md`. Baru setelah file itu terisi, lanjut ke
`01_DISCOVERY/Premis.md`, dan seterusnya sesuai urutan di `WORKFLOW.md`.

Perbarui `00_SYSTEM/STATUS.md` setiap kali menyelesaikan satu tahap.

---

## KALAU PROYEK SUDAH BERJALAN

1. Buka `00_SYSTEM/STATUS.md` — cek tahap sekarang dan file terakhir.
2. Buka file terakhir yang disebutkan di sana.
3. Lanjutkan dari titik itu, mengikuti `WORKFLOW.md`.
4. Sebelum menyentuh naskah (folder `06_NASKAH/`), wajib baca ulang:
   - `00_SYSTEM/PROTOKOL_NOVEL_v5.md`
   - Semua isi `03_BUKU_ACUAN/`
   - `04_RENCANA_CERITA/Bab.md` untuk bab yang akan ditulis
   - Kondisi terbaru tokoh (di dalam `03_BUKU_ACUAN/Tokoh.md` dan riwayat kondisi)

---

## PRINSIP KERJA

- **Satu sumber kebenaran.** Fakta cerita hanya ada di `03_BUKU_ACUAN/`.
  Kalau ada dua versi, salah satunya salah.
- **Status fakta selalu jelas.** Setiap fakta berlabel TERKUNCI, LENTUR, atau
  IDE (lihat Protokol Novel v5, bagian A1).
- **Catat perubahan segera.** Menambah tokoh, kemampuan, lokasi, atau aturan
  dunia baru → lewat prosedur dua menit di Protokol Novel v5.
- **Audit sebelum lanjut bab berikutnya.** Bab rusak tidak boleh dibawa maju
  (lihat `07_REVIEW/Audit.md`).

---

## APA YANG BUKAN URUSAN FRAMEWORK INI

- Menulis kode atau aplikasi.
- Membangun UI.
- Menyimpan naskah di format selain markdown.
- Memutuskan estetika visual buku.

Framework ini hanya menjaga: **struktur, konsistensi, kualitas, dan proses**.
