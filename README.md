# 🌍 iplookup

> IP Geolocation & Threat Intel CLI Tool for Linux.

## Install (one-liner)
```bash
curl -fsSL https://raw.githubusercontent.com/psechoPATH/iplookup/main/install.sh | bash
```

## Usage
```bash
iplookup 8.8.8.8
iplookup -s 8.8.8.8 1.1.1.1
iplookup -j 1.1.1.1
iplookup -w 8.8.8.8
iplookup -f ips.txt
cat access.log | grep -oP '\d+\.\d+\.\d+\.\d+' | iplookup -s
```

## Options
| Flag | Description |
|------|-------------|
| `-j` | JSON output |
| `-s` | Short/table mode |
| `-w` | Include whois |
| `-f` | Read from file |
| `-n` | No banner |
