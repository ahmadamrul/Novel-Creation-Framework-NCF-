# NCF Version

```
NCF   : v1.0.0
Rilis : 2026-08-24
```

## Semantik versi

- **MAJOR** (x.0.0) — perubahan yang **tidak kompatibel mundur**. Novel yang
  memakai versi lama tidak bisa langsung diupdate tanpa migrasi manual.
  Contoh: struktur folder utama berubah, format Buku Acuan berubah.
- **MINOR** (1.x.0) — tambahan fitur atau template baru, **kompatibel mundur**.
  Aman disalin ke novel yang sudah jalan. Contoh: template baru di `TEMPLATE/`,
  aturan tambahan di `PROTOKOL_NOVEL_v5.md`.
- **PATCH** (1.0.x) — perbaikan kecil, klarifikasi, perbaikan ketik. Selalu
  aman disalin. Tidak mengubah cara kerja.

## Untuk novel

Setiap novel menyimpan salinan `VERSION.md` di `00_SYSTEM/`. Bandingkan dengan
`SYSTEM/VERSION.md` di repo framework untuk tahu kapan perlu update.

Cara update: lihat `UPDATE_FRAMEWORK.md` di root framework.

## Catatan rilis

### v1.0.0 — 2026-08-24
- Struktur awal NCF: SYSTEM + TEMPLATE.
- Protokol Novel v5 sebagai aturan kualitas utama.
- Deteksi tahap otomatis via `STATE_DETECTOR.md`.
- Skrip init novel (`.sh` + `.ps1`).
