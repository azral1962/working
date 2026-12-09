# working

Workspace Quarto dengan auto-render otomatis lewat GitHub Actions saat `git push` ke branch `main`, sekaligus dipublikasikan ke GitHub Pages:
`https://azral1962.github.io/working/`

## Cara Pakai

1. Buat atau edit file `.qmd` di mana saja dalam repo (kecuali folder `docs/`).
2. Tentukan format yang diinginkan di header YAML file `.qmd` (`html`, `pdf`, `docx`, `revealjs`, `pptx`).
3. Commit dan push ke `main`:
   ```bash
   git add .
   git commit -m "update dokumen"
   git push
   ```
4. GitHub Actions akan otomatis merender semua `.qmd` ke folder `docs/` (termasuk `.nojekyll`) serta menyimpan cache komputasi di `_freeze/` (`execute: freeze: auto`), sehingga pada push berikutnya hanya `.qmd` yang berubah yang dieksekusi ulang.
5. Jika ingin memaksa eksekusi ulang semua dokumen (misal setelah update data/package), jalankan workflow secara manual dengan opsi `force_recompute: true` (`gh workflow run render-quarto.yml -f force_recompute=true`).
6. Ambil hasil render ke Termux:
   ```bash
   git pull
   ```

## Menambah Package Python / R

- **Python**: tambahkan nama library di `requirements.txt`.
- **R**: tambahkan nama package di `packages.R`.

## Struktur File

- `_quarto.yml` — Konfigurasi proyek Quarto (`output-dir: docs`, `freeze: auto`).
- `.github/workflows/render-quarto.yml` — Workflow GitHub Actions (Quarto + TinyTeX + Python/Jupyter + R/knitr).
- `requirements.txt` — Dependensi Python (`jupyter`, `matplotlib`, `plotly`, dll.).
- `packages.R` — Dependensi R.
- `index.qmd` — Halaman utama GitHub Pages.
- `examples/` — Contoh dokumen (`laporan.qmd`) dan presentasi (`presentasi.qmd`).
- `_freeze/` — Cache hasil eksekusi kode Quarto (otomatis disimpan oleh GitHub Actions).
- `docs/` — Hasil render otomatis (di-generate oleh GitHub Actions & disajikan via GitHub Pages).
