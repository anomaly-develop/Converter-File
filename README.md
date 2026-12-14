# Converter File

CLI tool untuk mengonversi file antar format — proyek belajar Ruby.

| Dari | Ke |
|------|-----|
| JSON | YAML, CSV, Base64 |
| YAML | JSON, CSV, Base64 |
| CSV | JSON, YAML, Base64 |
| Markdown | HTML, Base64 |
| HTML | Base64 |
| Base64 | JSON, YAML, CSV, Markdown, HTML, teks |
| Teks | Base64, teks |

Selain konversi format, tersedia transformasi teks:

- **Encoding** — UTF-8, UTF-16LE, ISO-8859-1, dan lainnya
- **Line ending** — LF, CRLF, CR

## Instalasi

```bash
git clone https://github.com/anomaly-develop/Converter-File.git
cd Converter-File
```

## Penggunaan

```bash
# Lihat semua pasangan konversi yang didukung
ruby bin/converter-file formats

# JSON -> YAML
ruby bin/converter-file convert examples/sample.json out.yaml

# CSV -> JSON
ruby bin/converter-file convert examples/sample.csv out.json

# Markdown -> HTML
ruby bin/converter-file convert examples/sample.md out.html

# Tampilkan bantuan
ruby bin/converter-file help
```

### Opsi

| Opsi | Keterangan |
|------|------------|
| `--force`, `-f` | Timpa file keluaran yang sudah ada |
| `--to-encoding ENC` | Ubah encoding (mis. `UTF-16LE`, `ISO-8859-1`) |
| `--to-eol EOL` | Normalisasi line ending (`lf`, `crlf`, `cr`) |
| `--version`, `-v` | Tampilkan versi |
| `--help`, `-h` | Tampilkan bantuan |

## Lisensi

MIT — lihat [LICENSE](LICENSE).

