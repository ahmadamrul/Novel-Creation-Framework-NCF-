# Novel Creation Framework (NCF)

Framework produksi novel berbasis file markdown. Bisa dipakai penulis manual,
Claude, ChatGPT, Storycraft, coding agent, atau kombinasi mana pun.

**Repo ini adalah framework (mesin), BUKAN tempat menulis novel.**
Novel hidup di folder terpisah yang dibuat dari framework ini.

| | Framework | Novel |
|---|---|---|
| Analogi | Photoshop | file `.psd` |
| Contoh | repo ini | `~/Novels/Ravenrock/` |
| Isinya | aturan, template, protokol | naskah, tokoh, plot |
| Git repo? | ya, satu (publik) | ya, per-novel (biasanya privat) |
| Kapan berubah | jarang (perbaikan versi) | terus, tiap sesi |

---

# CARA PAKAI

Empat skenario yang mencakup 95% pemakaian.

## Skenario 1 — Mulai novel baru (pertama kali)

### Langkah 1: Clone framework (sekali saja)

```bash
git clone <url-repo-NCF> ~/tools/NCF
```

Atau kalau kamu sudah punya folder framework ini, cukup catat path-nya.
Contoh Windows: `D:\Code\Sys\Novel Creation Framework (NCF)`.

### Langkah 2: Jalankan skrip init

**Windows (PowerShell):**
```powershell
cd "D:\Code\Sys\Novel Creation Framework (NCF)"
.\init_novel.ps1 Ravenrock D:\Novels
```

**macOS / Linux / Git Bash:**
```bash
cd ~/tools/NCF
./init_novel.sh Ravenrock ~/Novels
```

Skrip akan:
- Membuat folder `D:\Novels\Ravenrock` (atau `~/Novels/Ravenrock`)
- Menyalin `TEMPLATE/` dan `SYSTEM/` ke dalamnya
- Menjalankan `git init` + commit awal

Selesai dalam 2 detik.

### Langkah 3: Buka folder novel dan mulai bekerja

```bash
cd D:\Novels\Ravenrock
```

Buka di Claude Code (atau editor + AI pilihanmu), lalu bilang ke AI:

> Baca `00_SYSTEM/START.md` lalu ikuti prosedurnya.

AI akan scan folder, mendeteksi tahap = DISCOVERY (proyek kosong), lalu mulai
wawancara 10 pertanyaan ide awal. Kamu tinggal jawab.

**Selesai** — kamu sudah mulai novel.

---

## Skenario 2 — Lanjutkan sesi berikutnya

Buka folder novel di editor + AI. Bilang saja:

> Lanjut.

AI akan:
1. Baca `00_SYSTEM/CATATAN_SESI.md` (niat kemarin, masalah aktif)
2. Scan folder (deteksi tahap sekarang)
3. Tampilkan laporan `PROJECT STATE` — apa yang sudah selesai, apa yang belum, langkah berikut
4. Tanya kamu mau lanjut ke langkah itu atau ke arah lain

Tidak perlu ingat "kemarin sampai mana". Folder yang menjelaskan.

---

## Skenario 3 — Punya beberapa novel

Boleh. Setiap novel = folder sendiri = repo git sendiri.

```
D:\Novels\
├── Ravenrock\          ← novel fantasi
├── Kereta_Malam\       ← novel roman
└── Kode_Merah\         ← thriller
```

Framework tetap satu di `D:\Code\Sys\Novel Creation Framework (NCF)`.

Untuk mulai novel kedua:

```powershell
cd "D:\Code\Sys\Novel Creation Framework (NCF)"
.\init_novel.ps1 Kereta_Malam D:\Novels
```

---

## Skenario 4 — Update framework (v1.0.0 → v1.1.0)

Kamu memperbaiki framework — misal menambah aturan di
`PROTOKOL_NOVEL_v5.md`. Ingin menyalurkan perbaikan ini ke novel yang sudah
jalan **tanpa merusak isinya**.

### Pull update di framework

```bash
cd "D:\Code\Sys\Novel Creation Framework (NCF)"
git pull
```

### Salin ke novel yang jalan

**Windows PowerShell:**
```powershell
Copy-Item -Recurse -Force "D:\Code\Sys\Novel Creation Framework (NCF)\SYSTEM\*" "D:\Novels\Ravenrock\00_SYSTEM\"
```

**Bash:**
```bash
cp -rf "/path/to/NCF/SYSTEM/"* "/path/to/Ravenrock/00_SYSTEM/"
```

Prinsip: hanya `00_SYSTEM/` di novel yang tersentuh. Folder konten
(`01–07/`) adalah milik novel, tidak pernah diupdate oleh framework.

Detail lengkap (termasuk aturan MAJOR vs MINOR vs PATCH): baca
[UPDATE_FRAMEWORK.md](UPDATE_FRAMEWORK.md).

---

# ALUR KERJA HARIAN DI DALAM NOVEL

Setelah novel di-init, ini ritmenya:

| Momen | Yang dilakukan | Yang menyentuh |
|---|---|---|
| Buka sesi | Bilang "Lanjut" ke AI | AI baca `CATATAN_SESI.md` + scan |
| Diskusi ide | Ngobrol biasa dengan AI | `01_DISCOVERY/`, `02_DESIGN/` |
| Rancang dunia | AI tanya, kamu putuskan | `03_BUKU_ACUAN/` |
| Rencana bab | AI drafting, kamu approve | `04_RENCANA_CERITA/Bab.md` |
| Tulis bab | AI menulis, kamu baca & minta revisi | `06_NASKAH/Bab_XX.md` |
| Selesai bab | Audit wajib | `07_REVIEW/Audit.md` |
| Fakta cerita berubah | Log + sunting bab lama | `07_REVIEW/Perubahan_Fakta.md` |
| Tutup sesi | Bilang "tolong update CATATAN_SESI" | AI tulis niat berikut |

Tiga aturan yang **tidak boleh dilanggar**:

1. **Jangan langsung menulis prosa.** Buku Acuan wajib terisi minimal
   sebelum bab 1.
2. **Jangan lanjut bab kalau audit bab sebelumnya belum lolos.**
3. **Perubahan fakta TERKUNCI = sunting semua bab yang terpengaruh.**

Detail semua aturan: [SYSTEM/PROTOKOL_NOVEL_v5.md](SYSTEM/PROTOKOL_NOVEL_v5.md).

---

# STRUKTUR FRAMEWORK (repo ini)

```
Novel-Creation-Framework/
├── SYSTEM/                     ← "mesin" — aturan framework
│   ├── START.md                    titik masuk (AI baca dulu)
│   ├── STATE_DETECTOR.md           aturan deteksi tahap dari folder
│   ├── WORKFLOW.md                 alur adaptif 8 tahap
│   ├── PROTOKOL_NOVEL_v5.md        aturan kualitas utama
│   ├── FILOSOFI_NCF.md             visi & prinsip
│   └── VERSION.md                  versi framework
│
├── TEMPLATE/                   ← kerangka yang disalin ke tiap novel
│   ├── 00_SYSTEM/
│   │   └── CATATAN_SESI.md
│   ├── 01_DISCOVERY/               ide → konsep
│   ├── 02_DESIGN/                  tema, konflik, arah
│   ├── 03_BUKU_ACUAN/              sumber kebenaran cerita
│   ├── 04_RENCANA_CERITA/          volume, busur, bab, adegan
│   ├── 05_RISET/                   fakta dunia nyata
│   ├── 06_NASKAH/                  prosa bab
│   └── 07_REVIEW/                  audit, revisi
│
├── INIT_NOVEL.md               cara mulai novel baru (detail)
├── UPDATE_FRAMEWORK.md         cara sync framework ke novel jalan
├── init_novel.sh               skrip init (bash / Git Bash)
├── init_novel.ps1              skrip init (PowerShell)
└── README.md                   ← kamu di sini
```

# STRUKTUR NOVEL (hasil init)

```
Ravenrock/                      ← repo novel terpisah
├── 00_SYSTEM/                    (copy dari SYSTEM/ + CATATAN_SESI.md)
├── 01_DISCOVERY/
├── 02_DESIGN/
├── 03_BUKU_ACUAN/
├── 04_RENCANA_CERITA/
├── 05_RISET/
├── 06_NASKAH/
└── 07_REVIEW/
```

---

# PRINSIP UTAMA

1. **Framework tidak menentukan cerita apa.** Ia menjaga kualitas prosesnya.
2. **Satu sumber kebenaran** — fakta cerita hanya di `03_BUKU_ACUAN/`.
3. **Status fakta selalu jelas** — TERKUNCI / LENTUR / IDE.
4. **Audit sebelum lanjut bab berikutnya** — bab rusak tidak dibawa maju.
5. **Tema lewat tindakan, bukan ucapan tokoh.**
6. **Konsistensi mengalahkan keren.**

Filosofi lengkap: [SYSTEM/FILOSOFI_NCF.md](SYSTEM/FILOSOFI_NCF.md).

> Kreativitas menciptakan kemungkinan.
> Struktur menjaga kemungkinan tersebut tetap menjadi cerita.
