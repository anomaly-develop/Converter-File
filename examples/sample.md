# Belajar Ruby

Proyek **Converter File** — CLI tool sederhana untuk mengonversi file antar format.

## Fitur

- Konversi **JSON <-> YAML**
- Konversi **JSON <-> CSV**
- Konversi **CSV <-> YAML**
- Render **Markdown -> HTML**
- Ubah **encoding teks** (UTF-8, UTF-16LE, ISO-8859-1, dll)
- Normalisasi **line ending** (LF, CRLF, CR)
- **Base64** encode/decode file

## Contoh

```bash
converter-file convert data.json data.yaml
converter-file convert data.csv data.json
converter-file convert notes.md notes.html
```
