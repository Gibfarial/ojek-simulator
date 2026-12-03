# Ojek Simulator — Roblox

Game ojek ala Indonesia di Roblox. Mulai dari motor BeAT, lanjut ke Aerox dan NMAX.

Dibuat step by step bareng Muse. Step 1 sudah selesai: motor BeAT bisa jalan.

## Motor

| Motor | Harga | Level | MaxSpeed | Peran |
|---|---|---|---|---|
| Honda BeAT | Gratis | 1 | 32 | Starter, paling lincah, paling irit |
| Yamaha Aerox 155 | 120.000 koin | 10 | 42 | Paling kencang, buat orderan ekspres |
| Yamaha NMAX 155 | 250.000 koin | 20 | 40 | Paling nyaman, tip besar, orderan jauh |

Detail konsep dan desain ada di `docs/` dan gambar referensi di `references/`.

## Struktur project

```
.
├── README.md
├── default.project.json   # Rojo project
├── .gitignore
├── src/
│   ├── shared/
│   │   └── MotorConfig.lua        # data 3 motor
│   ├── server/
│   │   └── Langkah1_MotorBeat.server.lua  # Step 1: BeAT bisa jalan
│   └── client/
│       └── .gitkeep
├── scripts/               # versi copy-paste manual ke Studio (tanpa Rojo)
│   ├── MotorConfig.lua
│   └── Langkah1_MotorBeat.server.lua
├── docs/
│   └── panduan-mulai-roblox-studio.md
└── references/
    ├── beat-referensi.webp
    ├── aerox-referensi.webp
    └── nmax-referensi.webp
```

## Cara pakai — 2 pilihan

### A. Tanpa Rojo (paling gampang, buat pemula)

1. Buka Roblox Studio > New > Baseplate.
2. Di `ReplicatedStorage`, buat ModuleScript `MotorConfig`, paste isi `scripts/MotorConfig.lua`.
3. Di `ServerScriptService`, buat Script `Langkah1_MotorBeat`, paste isi `scripts/Langkah1_MotorBeat.server.lua`.
4. Tekan Play, dekati motor, duduk, W maju, S mundur, A/D belok.

Panduan lengkap ada di `docs/panduan-mulai-roblox-studio.md`.

### B. Dengan Rojo + VS Code (buat kerja GitHub)

1. Install [Rojo](https://rojo.space/) dan plugin Rojo di Roblox Studio.
2. Di VS Code, buka folder project ini.
3. Jalankan di terminal:
   ```
   rojo serve
   ```
4. Di Roblox Studio, buka plugin Rojo > Connect.
5. Edit file di `src/`, simpan, otomatis masuk ke Studio.

## Cara push ke GitHub (dari VS Code)

Panduan lengkap ada di `PUSH_GITHUB.md`. Ringkasnya:

```bash
git init
git add .
git commit -m "Step 1: Motor BeAT bisa jalan"
git branch -M main
git remote add origin https://github.com/USERNAME-KAMU/ojek-simulator.git
git push -u origin main
```

Ganti `USERNAME-KAMU` dengan username GitHub kamu, dan buat repo `ojek-simulator` dulu di github.com (kosong, tanpa README).

## Roadmap

- [x] Step 1: BeAT bisa jalan
- [ ] Step 2: Sistem ganti motor (BeAT / Aerox / NMAX)
- [ ] Step 3: Penumpang & orderan
- [ ] Step 4: Uang & bensin
- [ ] Step 5: Map kota Indonesia
