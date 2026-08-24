# INIT NOVEL — Mulai Novel Baru

Repo ini adalah **framework**, bukan tempat menulis novel. Novel hidup di
folder terpisah. Dokumen ini menjelaskan cara membuat novel baru dari
framework.

---

## Cara cepat — pakai skrip

**Windows (PowerShell):**
```powershell
.\init_novel.ps1 "Ravenrock" "D:\Novels"
```

**macOS / Linux / Git Bash:**
```bash
./init_novel.sh Ravenrock ~/Novels
```

Skrip akan membuat `Ravenrock/` di direktori target, menyalin `TEMPLATE/`
dan `SYSTEM/` ke dalamnya, lalu menjalankan `git init` di sana.

---

## Cara manual — 3 langkah

Kalau tidak mau pakai skrip.

### 1. Copy TEMPLATE ke lokasi novel

**Windows PowerShell:**
```powershell
Copy-Item -Recurse "D:\path\to\NCF\TEMPLATE" "D:\Novels\Ravenrock"
```

**macOS / Linux:**
```bash
cp -r /path/to/NCF/TEMPLATE ~/Novels/Ravenrock
```

### 2. Salin SYSTEM ke `00_SYSTEM/` di novel

**Windows PowerShell:**
```powershell
Copy-Item -Recurse "D:\path\to\NCF\SYSTEM\*" "D:\Novels\Ravenrock\00_SYSTEM\"
```

**macOS / Linux:**
```bash
cp -r /path/to/NCF/SYSTEM/* ~/Novels/Ravenrock/00_SYSTEM/
```

### 3. Init git di novel

```bash
cd Ravenrock
git init
git add -A
git commit -m "init novel dari NCF v1.0.0"
```

Selesai. Sekarang novel `Ravenrock/` punya git history sendiri, terpisah
dari framework.

---

## Struktur novel setelah init

```
Ravenrock/                       ← repo novel (git init di sini)
├── 00_SYSTEM/                    (copy dari SYSTEM/ + CATATAN_SESI.md)
│   ├── START.md
│   ├── STATE_DETECTOR.md
│   ├── WORKFLOW.md
│   ├── PROTOKOL_NOVEL_v5.md
│   ├── FILOSOFI_NCF.md
│   ├── VERSION.md
│   └── CATATAN_SESI.md
├── 01_DISCOVERY/
├── 02_DESIGN/
├── 03_BUKU_ACUAN/
├── 04_RENCANA_CERITA/
├── 05_RISET/
├── 06_NASKAH/
└── 07_REVIEW/
```

---

## Cara pakai novel setelah init

1. Buka folder novel di Claude Code / editor.
2. Ke AI: **"Baca `00_SYSTEM/START.md` lalu ikuti prosedurnya."**
3. AI scan folder, deteksi tahap = DISCOVERY (kosong), lalu mulai wawancara.

---

## Kalau framework nanti diupdate

Baca `UPDATE_FRAMEWORK.md` di root framework. Singkatnya: salin ulang isi
`SYSTEM/` ke `00_SYSTEM/` di novel. Konten novel (`01–07/`) tidak tersentuh.
