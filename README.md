# working

Workspace Quarto dengan auto-render otomatis lewat GitHub Actions saat `git push` ke branch `main`.

## Cara Pakai

1. Buat atau edit file `.qmd` di mana saja dalam repo (kecuali folder `output/`).
2. Tentukan format yang diinginkan di header YAML file `.qmd` (`html`, `pdf`, `docx`, `revealjs`, `pptx`).
3. Commit dan push ke `main`:
   ```bash
   git add .
   git commit -m "update dokumen"
   git push
   ```
4. GitHub Actions akan otomatis merender semua `.qmd` ke folder `output/` dan meng-commit hasilnya kembali ke branch `main`.
5. Ambil hasil render ke Termux:
   ```bash
   git pull
   ```

## Menambah Package Python / R

- **Python**: tambahkan nama library di `requirements.txt`.
- **R**: tambahkan nama package di `packages.R`.

## Struktur File

- `_quarto.yml` — Konfigurasi proyek Quarto (`output-dir: output`).
- `.github/workflows/render-quarto.yml` — Workflow GitHub Actions (Quarto + TinyTeX + Python/Jupyter + R/knitr).
- `requirements.txt` — Dependensi Python.
- `packages.R` — Dependensi R.
- `examples/` — Contoh dokumen (`laporan.qmd`) dan presentasi (`presentasi.qmd`).
- `output/` — Hasil render otomatis (di-generate oleh GitHub Actions).
