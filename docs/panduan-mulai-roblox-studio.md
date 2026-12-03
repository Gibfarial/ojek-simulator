# Ojek Simulator — Mulai dari Nol di Roblox Studio

Game: Ojek Simulator Roblox
Motor awal: BeAT (gratis), Aerox (Level 10), NMAX (Level 20)
Cara kerja: step by step, 1 step = 1 hal yang bisa dites

---

## STEP 0 — Install Roblox Studio

1. Buka https://create.roblox.com/ di browser, login akun Roblox kamu.
2. Klik **Start Creating** / **Create**, lalu download **Roblox Studio**.
3. Install, buka, login dengan akun yang sama.
4. Kalau baru pertama kali, izinkan update. Jangan pakai akun orang lain.

Syarat laptop: Windows 10/11 atau Mac, RAM minimal 4 GB. Touchpad bisa, tapi mouse lebih enak buat geser kamera di Studio.

## STEP 1 — Buat Project Baru

1. Di halaman awal Studio, klik **New**.
2. Pilih template **Baseplate**.
3. Tunggu sampai map kotak hijau muncul. Itu dunia kosong kita.
4. Langsung save dulu: **File > Save to File As**, beri nama `OjekSimulator.rbxl`, simpan di folder yang gampang dicari.
5. Biasakan save tiap selesai 1 step: tekan **Ctrl + S**.

## STEP 2 — Kenalan Sama 3 Panel Penting

Kamu cuma butuh 3 ini dulu, sisanya nanti:

**Explorer (kanan atas)**
Tempat semua benda di game. Isinya: Workspace, ServerScriptService, ReplicatedStorage, StarterPlayer, dll.
Kalau panel ini tidak muncul: klik menu **View > Explorer**.

**Properties (kanan bawah)**
Buat ubah warna, ukuran, posisi benda yang kamu klik.
Kalau tidak muncul: **View > Properties**.

**Viewport (tengah)**
Layar 3D tempat kamu lihat map. Klik kanan + drag buat putar kamera, scroll buat zoom, WASD buat jalan di editor.

## STEP 3 — Siapkan Struktur Folder

Di Explorer, pastikan strukturnya seperti ini. Jangan buat folder lain dulu.

```
Workspace
  Baseplate
  SpawnLocation
  MotorBeat (nanti muncul otomatis dari script)

ServerScriptService
  Langkah1_MotorBeat (Script)

ReplicatedStorage
  MotorConfig (ModuleScript)
```

SpawnLocation sudah ada di Baseplate. Jangan dihapus, itu tempat pemain muncul.

## STEP 4 — Pasang MotorConfig

Ini data 3 motor kita. Tanpa ini, script motor tidak tahu BeAT itu secepat apa.

1. Di Explorer, klik kanan **ReplicatedStorage > Insert Object > ModuleScript**.
2. Ganti namanya jadi `MotorConfig` (tanpa spasi).
3. Hapus semua isi defaultnya, paste isi file ini:
   `scripts/MotorConfig.lua`
4. Isinya harus ada:
   - Beat: MaxSpeed 32, TurnSpeed 2.4, Harga 0
   - Aerox: MaxSpeed 42, TurnSpeed 1.9, Harga 120000
   - NMAX: MaxSpeed 40, TurnSpeed 1.7, Harga 250000

Jangan ubah angka dulu. Test dulu dengan angka bawaan.

## STEP 5 — Pasang Script Motor BeAT (Mulai Coding)

Ini coding pertamanya. Script ini bikin motor BeAT otomatis dari Part, jadi kamu tidak perlu bangun manual.

1. Di Explorer, klik kanan **ServerScriptService > Insert Object > Script**.
2. Ganti namanya jadi `Langkah1_MotorBeat`.
3. Hapus isi default `print("Hello world!")`, paste isi file ini:
   `scripts/Langkah1_MotorBeat.server.lua`
4. Pastikan tidak ada garis merah di bawah kode. Kalau ada, jangan Play dulu, kirim screenshot errornya ke Muse.
5. Tekan **Ctrl + S** untuk save.

Apa yang dilakukan script ini:
- Membuat Model `MotorBeat` di Workspace (Body hitam, strip merah, lampu depan/belakang, 2 roda, VehicleSeat)
- Membaca stat BeAT dari MotorConfig
- Kalau pemain duduk, W/S/A/D langsung jalan pakai ThrottleFloat / SteerFloat dari VehicleSeat

## STEP 6 — Test Play

1. Klik tombol **Play** (ikon segitiga) di atas.
2. Karakter kamu muncul di SpawnLocation.
3. Jalan ke motor hitam strip merah di tengah map.
4. Duduk di joknya (dekati lalu tekan E, atau sentuh jok).
5. Kontrol:
   - **W** = maju
   - **S** = mundur / rem
   - **A** = belok kiri
   - **D** = belok kanan
6. Yang harus terjadi: motor maju dengan kecepatan sedang, beloknya lincah, roda berputar.
7. Tekan **Stop** (ikon kotak merah) untuk berhenti test.

## STEP 7 — Kalau Error / Tidak Jalan

Cek ini berurutan, jangan loncat:

1. **Motor tidak muncul:** cek Output (View > Output). Ada tulisan merah? Kirim ke Muse.
   Penyebab paling sering: nama ModuleScript bukan `MotorConfig`, atau Script di ServerScriptService salah nama.
2. **Motor muncul tapi tidak bisa diduduki:** pastikan VehicleSeat tidak terkubur di dalam Body. Di script kita posisinya sudah di atas Body.
3. **Motor jalan tapi jatuh menembus tanah:** pastikan Baseplate tidak terhapus, dan posisi spawn motor Y = 3.
4. **Karakter tidak bisa jalan ke motor:** pastikan kamu tekan Play, bukan Play Here yang lain.
5. **Script ada garis merah:** biasanya tanda kurung kurang atau paste terpotong. Paste ulang dari file aslinya.

## STEP 8 — Save & Lanjut

Kalau Step 1 sudah jalan:
- Save lagi: **Ctrl + S**
- Jangan langsung publish ke Roblox. Kita test lokal dulu sampai Step 3.
- Ceritakan ke Muse: "BeAT sudah jalan, kecepatannya pas / terlalu pelan / beloknya liar". Dari situ kita tuning angka di MotorConfig.

---

## Roadmap Setelah Ini (Jangan Dikerjakan Sekaligus)

- **Step 2:** Sistem ganti motor — pilih BeAT / Aerox / NMAX, spawn motor yang dipilih
- **Step 3:** Sistem penumpang & orderan — penumpang muncul, naik, antar ke tujuan, dapat koin
- **Step 4:** Sistem uang & bensin — koin tersimpan, bensin berkurang, isi bensin di pom
- **Step 5:** Map kota Indonesia — jalan, gang, lampu merah, pom bensin, warung

Kerjakan 1 step, test, baru lanjut. Itu aturan main kita dari awal.
