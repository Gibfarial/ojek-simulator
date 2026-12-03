# Push Project ke GitHub — Langkah Demi Langkah

Buat pemula, pakai VS Code. Jangan pakai command line yang ribet dulu kalau belum perlu.

## Yang perlu disiapkan

1. Akun GitHub (gratis) di https://github.com
2. Git terinstall di laptop. Cek di VS Code: buka Terminal, ketik `git --version`. Kalau muncul angka versi, sudah terinstall. Kalau tidak, download di https://git-scm.com/
3. VS Code terinstall.
4. Folder project ini sudah di laptop kamu (download zip dari Muse, lalu extract).

## Langkah 1 — Buat repo kosong di GitHub

1. Buka https://github.com/new
2. Repository name: `ojek-simulator`
3. Description: `Game Ojek Simulator Roblox — BeAT, Aerox, NMAX`
4. Pilih **Public** (biar gampang, dan bisa dibagikan).
5. **Jangan** centang Add README, .gitignore, atau license. Biarkan kosong.
6. Klik **Create repository**.
7. Catat alamat repo-nya, contoh: `https://github.com/rayan/ojek-simulator.git`

## Langkah 2 — Buka project di VS Code

1. Buka VS Code.
2. **File > Open Folder**, pilih folder `ojek-simulator` hasil extract.
3. Pastikan di kiri kelihatan: `README.md`, `src/`, `default.project.json`, `.gitignore`.

## Langkah 3 — Init Git & push pertama

Buka Terminal di VS Code: **Terminal > New Terminal**, lalu ketik satu-satu:

```bash
git init
git add .
git commit -m "Step 1: Motor BeAT bisa jalan"
git branch -M main
git remote add origin https://github.com/USERNAME-KAMU/ojek-simulator.git
git push -u origin main
```

Ganti `USERNAME-KAMU` dengan username GitHub kamu.

Saat pertama push, VS Code / Git akan minta login GitHub. Login lewat browser yang muncul, izinkan. Setelah itu push selesai.

Kalau muncul error `remote origin already exists`, itu artinya remote sudah ditambahkan sebelumnya. Jalankan:
```bash
git remote remove origin
```
lalu ulangi `git remote add origin ...` di atas.

## Langkah 4 — Cek di GitHub

1. Refresh halaman repo kamu di github.com.
2. Harusnya sudah muncul file `README.md`, `src/shared/MotorConfig.lua`, dan `src/server/Langkah1_MotorBeat.server.lua`.

## Langkah 5 — Cara update berikutnya

Setiap kali ada perubahan baru dari Muse atau dari kamu:

```bash
git add .
git commit -m "Step 2: tambah sistem ganti motor"
git push
```

Tidak perlu `git remote add` lagi, cukup 3 baris itu.

## Cara Muse baca repo ini nanti

1. Kamu kirim link repo ke Muse, contoh: `https://github.com/rayan/ojek-simulator`
2. Atau kalau ada update besar, zip lagi dan upload ke chat.
3. Muse baca file di repo, edit, lalu kirim file baru atau instruksi commit berikutnya.

Jangan kirim username / password GitHub ke chat. Login GitHub cukup lewat browser saat push, tidak lewat Muse.
