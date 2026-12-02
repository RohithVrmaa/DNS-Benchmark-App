# DNS SpeedBench v2.0

![DNS SpeedBench v2.0 Preview](./preview.png)

A lightweight, cross-platform DNS benchmarking utility to measure Anycast latency, jitter, reliability, and DNSSEC across public and custom resolvers — designed by [Rohith Varma](https://rohithvarma.in).

## Quick Start

### PowerShell (Zero-Install)
Run a quick DNS benchmark directly in Windows PowerShell:
```powershell
irm https://raw.githubusercontent.com/RohithVrmaa/DNS-Benchmark-App/main/scripts/dns-bench.ps1 | iex
```

### Windows & Android Releases
Pre-built portable binaries are automatically built and attached to each [GitHub Release](https://github.com/RohithVrmaa/DNS-Benchmark-App/releases):
- **Windows (x64 Portable `.exe`)**: ~1.5 MB standalone native WebView2 app, no installer required.
- **Android (Universal `.apk`)**: ~1.5 MB universal APK (`arm64-v8a`, `armeabi-v7a`, `x86_64`, `x86`).

## Features
- **50+ Pre-Configured Resolvers**: Cloudflare, Google, Quad9, OpenDNS, AdGuard, NextDNS, Control D, Mullvad, and custom LAN/router gateways.
- **Cached vs. Uncached Latency**: Measure both edge cache hits and cold recursive lookups.
- **Live Probe & Visualizations**: Real-time charts, detailed metrics table, session history, and side-by-side resolver comparison.
- **1-Click Export**: Export results to CSV or generate Windows `netsh` / PowerShell DNS configuration scripts.

## Development
```bash
npm install --legacy-peer-deps
npm run dev
```

## License
Apache-2.0 — [rohithvarma.in](https://rohithvarma.in)
