# UPDATE FRAMEWORK — Sync Framework ke Novel yang Sudah Jalan

Framework diperbarui (misal v1.0.0 → v1.1.0). Novelmu masih pakai versi
lama. Cara sync tanpa merusak isi novel.

**Prinsip utama:** hanya `00_SYSTEM/` di novel yang boleh disentuh saat
sync. Folder `01–07/` adalah **milik novel**, tidak pernah tersentuh update
framework.

---

## Cek versi dulu

Bandingkan:
- `NCF/SYSTEM/VERSION.md` — versi framework terbaru
- `Novelmu/00_SYSTEM/VERSION.md` — versi yang novel pakai sekarang

Kalau sama → tidak perlu update. Kalau beda → lanjut.

---

## Cek tingkat update

Buka bagian **Catatan rilis** di `SYSTEM/VERSION.md`. Lihat aturan versi:

- **PATCH** (1.0.x → 1.0.y) — selalu aman. Langsung sync.
- **MINOR** (1.x.0 → 1.y.0) — kompatibel mundur. Aman disync.
- **MAJOR** (x.0.0 → y.0.0) — **tidak kompatibel mundur**. Baca catatan
  rilis dan lakukan migrasi manual. **Jangan sync mentah-mentah.**

---

## Sync (untuk PATCH / MINOR)

### 1. Pull framework terbaru

```bash
cd /path/to/NCF
git pull
```

### 2. Backup dulu (jaga-jaga)

```bash
cd /path/to/Novelmu
cp -r 00_SYSTEM 00_SYSTEM.backup
```

### 3. Salin SYSTEM ke novel

**Windows PowerShell:**
```powershell
Copy-Item -Recurse -Force "D:\path\to\NCF\SYSTEM\*" "D:\path\to\Novelmu\00_SYSTEM\"
```

**macOS / Linux:**
```bash
cp -rf /path/to/NCF/SYSTEM/* /path/to/Novelmu/00_SYSTEM/
```

**Penting:** `CATATAN_SESI.md` di `00_SYSTEM/` **tidak** tertimpa karena
tidak ada di `SYSTEM/` framework (dia hanya di `TEMPLATE/`). Aman.

### 4. Cek di novel

```bash
cd /path/to/Novelmu
git status
git diff 00_SYSTEM/
```

Konfirmasi hanya file `00_SYSTEM/` yang berubah. Kalau ada perubahan di
luar itu — sesuatu salah, restore dari `00_SYSTEM.backup`.

### 5. Commit di novel

```bash
git add 00_SYSTEM/
git commit -m "sync framework ke v1.1.0"
rm -rf 00_SYSTEM.backup
```

Selesai.

---

## Sync (untuk MAJOR)

Jangan otomatis. Baca catatan rilis di `SYSTEM/VERSION.md` untuk mengetahui:
- Struktur folder yang berubah
- Format file yang berubah (misal Buku Acuan)
- Field baru yang wajib

Lalu migrasi manual sesuai instruksi rilis. Kalau tidak ada instruksi eksplisit
tapi versinya major, tanya AI:

> Novel ini pakai NCF v1.5.0. Framework sekarang di v2.0.0. Baca
> `SYSTEM/VERSION.md` di framework dan bantu aku migrasi tanpa merusak
> naskah dan Buku Acuan.

---

## Kalau tidak yakin

**Jangan sync.** Novel yang jalan lebih penting daripada framework terbaru.
Sync boleh ditunda sampai kamu selesai satu volume.
