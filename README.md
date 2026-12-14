# Converter File

CLI tool untuk mengonversi file antar format — proyek belajar Ruby.

## Format yang Didukung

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

Tidak ada dependensi eksternal — hanya Ruby stdlib (Ruby ≥ 3.0).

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

### Contoh lengkap

```bash
# Encode ke Base64
ruby bin/converter-file convert examples/sample.json out.b64

# Decode Base64 kembali
ruby bin/converter-file convert out.b64 out.json

# Ubah encoding ke UTF-16LE
ruby bin/converter-file convert examples/sample.json out.txt --to-encoding UTF-16LE

# Normalisasi line ending ke CRLF
ruby bin/converter-file convert examples/sample.md out2.md --to-eol crlf

# Timpa file yang sudah ada
ruby bin/converter-file convert examples/sample.json out.yaml --force
```

## Menjalankan Test

```bash
rake test
# atau
ruby -Ilib -Itest -e "Dir['test/**/test_*.rb'].each { |f| require File.expand_path(f) }"
```

## Struktur Proyek

```
bin/converter-file          # Executable
lib/converter_file.rb       # Entry point
lib/converter_file/
  version.rb                # Versi
  errors.rb                 # Custom error classes
  registry.rb               # Registry pasangan konversi
  runner.rb                 # File runner
  cli.rb                    # CLI (OptionParser)
  converters/
    base.rb                 # Base converter + helpers
    json_yaml.rb            # JSON <-> YAML
    json_csv.rb             # JSON <-> CSV
    csv_yaml.rb             # CSV <-> YAML
    markdown_html.rb        # Markdown -> HTML
    encoding.rb             # Encoding conversion
    line_endings.rb         # Line ending normalization
    text_transform.rb       # Combined text transform
    base64.rb               # Base64 encode/decode
test/                       # Minitest suite (63 tests)
examples/                   # Contoh file fixture
```

## Lisensi

MIT — lihat [LICENSE](LICENSE).

