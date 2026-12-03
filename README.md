# 🌍 iplookup
 
> **Full Threat Intel CLI Tool** — IP Geolocation, AbuseIPDB, Shodan, Reverse DNS & Verdict Engine
 
![Version](https://img.shields.io/badge/version-2.0.0-cyan)
![License](https://img.shields.io/badge/license-MIT-green)
![Platform](https://img.shields.io/badge/platform-Linux-blue)
![Shell](https://img.shields.io/badge/shell-bash-orange)
![Author](https://img.shields.io/badge/author-psechoPATH-magenta)
 
---
 
## ✨ Features
 
| Module | Description |
|--------|-------------|
| 🌍 **GeoIP** | Country, City, Region, Org, Coordinates, Timezone |
| 🚨 **AbuseIPDB** | Abuse score, total reports, last report date |
| 🔍 **Shodan** | Open ports, OS, CVE vulnerabilities, tags |
| 🔁 **Reverse DNS** | Hostname & PTR record lookup |
| ⚖️ **Verdict Engine** | 🔴 MALICIOUS / 🟡 SUSPICIOUS / 🟢 CLEAN |
| 📤 **Export** | JSON & CSV output support |
| 📋 **Bulk** | Multi-IP, file input, stdin pipe support |
| ⚙️ **Setup Wizard** | Interactive API key configuration |
 
---
 
## 📸 Preview
 
```
┌─── Full Threat Intel Report ──────────────────────────┐
│  TARGET: 157.90.129.171
├───────────────────────────────────────────────────────┤
│  [ GEO ]
│  Country     : DE
│  City        : Nuremberg, Bavaria
│  Org / ASN   : AS24940 Hetzner Online GmbH
├───────────────────────────────────────────────────────┤
│  [ DNS ]
│  PTR Record  : static.171.129.90.157.clients.your-server.de
├───────────────────────────────────────────────────────┤
│  [ ABUSEIPDB ]
│  Abuse Score : 87/100 ⚠️  HIGH RISK
│  Reports     : 142
├───────────────────────────────────────────────────────┤
│  [ SHODAN ]
│  Open Ports  : 22, 80, 443
│  Vulns       : CVE-2021-44228
├───────────────────────────────────────────────────────┤
│  [ VERDICT ]
│  🔴 MALICIOUS — Block Recommended
└───────────────────────────────────────────────────────┘
```
 
---
 
## ⚡ Installation
 
### One-liner
```bash
curl -fsSL https://raw.githubusercontent.com/psechoPATH/iplookup/main/install.sh | bash
```
 
### Manual
```bash
git clone https://github.com/psechoPATH/iplookup.git
cd iplookup
sudo cp iplookup /usr/local/bin/iplookup
sudo chmod +x /usr/local/bin/iplookup
```
 
---
 
## ⚙️ Setup API Keys
 
```bash
iplookup --setup
```
 
Get your **free** API keys:
- 🔑 **AbuseIPDB** → https://www.abuseipdb.com/register *(1000 checks/day)*
- 🔑 **Shodan** → https://account.shodan.io/register *(free tier)*
 
> Keys are stored locally in `~/.config/iplookup/config` (chmod 600) — never shared.
 
---
 
## 🚀 Usage
 
```bash
# Full Threat Intel report
iplookup --full 157.90.129.171
 
# GeoIP only (default)
iplookup 8.8.8.8
 
# AbuseIPDB check only
iplookup --abuse 1.1.1.1
 
# Shodan lookup only
iplookup --shodan 8.8.8.8
 
# Reverse DNS / PTR
iplookup --dns 157.90.129.171
 
# Multiple IPs
iplookup --full 8.8.8.8 1.1.1.1 9.9.9.9
 
# From a file
iplookup --full -F ips.txt
 
# Export to JSON
iplookup --full -o report.json 157.90.129.171
 
# Export to CSV
iplookup --full -o report.csv 157.90.129.171
 
# Short table mode
iplookup -S 8.8.8.8 1.1.1.1 9.9.9.9
 
# Pipe from logs
cat access.log | grep -oP '\d+\.\d+\.\d+\.\d+' | sort -u | iplookup --full
 
# With whois
iplookup --full -w 157.90.129.171
```
 
---
 
## 🎛️ Options
 
| Flag | Description |
|------|-------------|
| `-f, --full` | Full Threat Intel (GEO + ABUSE + SHODAN + DNS) |
| `-g, --geo` | GeoIP only (default) |
| `-a, --abuse` | AbuseIPDB reputation check |
| `-s, --shodan` | Shodan ports & vulnerabilities |
| `-d, --dns` | Reverse DNS / PTR lookup |
| `-j, --json` | Raw JSON output |
| `-S, --short` | Short table output |
| `-o, --output FILE` | Export to file (.json or .csv) |
| `-F, --file FILE` | Read IPs from file |
| `-w, --whois` | Include whois lookup |
| `-n, --no-banner` | Suppress banner |
| `--setup` | Configure API keys interactively |
| `-v, --version` | Show version |
| `-h, --help` | Show help |
 
---
 
## 🔒 Integrity Check
 
```bash
sha256sum -c iplookup.sha256
```
 
---
 
## 🗺️ Roadmap
 
- [x] v1.0.0 — GeoIP lookup
- [x] v2.0.0 — Full Threat Intel (AbuseIPDB + Shodan + DNS + Verdict)
- [ ] v2.1.0 — VirusTotal integration
- [ ] v2.2.0 — Tor/VPN/Proxy detection
- [ ] v3.0.0 — Interactive TUI dashboard
 
---
 
## 👨‍💻 Author
 
**Djemouai Mohamed Abdou** aka **psechoPATH**
 
> Cybersecurity Analyst | Red & Blue Teamer | Bug Hunter  
> Bordj Bou Arréridj, Algeria
 
[![GitHub](https://img.shields.io/badge/GitHub-psechoPATH-181717?logo=github)](https://github.com/psechoPATH)
 
---
 
## 📄 License
 
MIT License — see [LICENSE](LICENSE) for details.
 
