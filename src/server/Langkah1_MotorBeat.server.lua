-- Langkah1_MotorBeat.server.lua
-- Script - taruh di ServerScriptService
-- STEP 1: Motor BeAT muncul di spawn dan bisa dikendarai
-- Cara pakai: copy semua isi file ini ke Script baru di ServerScriptService, tekan Play
-- Kontrol: dekati motor lalu duduk (E / sentuh jok), W = maju, S = mundur/rem, A/D = belok

local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Ambil config BeAT. Kalau MotorConfig belum ada di ReplicatedStorage,
-- script tetap jalan pakai data cadangan di bawah.
local MotorConfig
local ok, result = pcall(function()
	return require(ReplicatedStorage:WaitForChild("MotorConfig"))
end)
if ok then
	MotorConfig = result
end

local BEAT = MotorConfig and MotorConfig.Beat or {
	MaxSpeed = 32,
	Acceleration = 18,
	TurnSpeed = 2.4,
	ColorBody = Color3.fromRGB(30, 30, 30),
	ColorStripe = Color3.fromRGB(220, 30, 30),
	ColorSeat = Color3.fromRGB(20, 20, 20),
}

-- ======================
-- 1. BANGUN MODEL MOTOR BEAT
-- ======================
local function buatPart(nama, size, posisi, warna, material)
	local p = Instance.new("Part")
	p.Name = nama
	p.Size = size
	p.Position = posisi
	p.Color = warna
	p.Material = material or Enum.Material.SmoothPlastic
	p.Anchored = false
	p.CanCollide = true
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	return p
end

local function weldKe(part, root)
	local w = Instance.new("WeldConstraint")
	w.Part0 = root
	w.Part1 = part
	w.Parent = part
end

local function bangunMotorBeat()
	-- Hapus motor lama kalau ada, biar tidak dobel pas re-run
	local lama = workspace:FindFirstChild("MotorBeat")
	if lama then lama:Destroy() end

	local model = Instance.new("Model")
	model.Name = "MotorBeat"

	-- Titik spawn: di tengah baseplate, sedikit di atas tanah
	local base = CFrame.new(0, 3, 0)

	-- Body utama - kecil & ramping, sesuai desain BeAT
	local body = buatPart("Body", Vector3.new(1.8, 0.7, 4.2), base.Position + Vector3.new(0, 1.2, 0), BEAT.ColorBody)
	body.CanCollide = true
	model.PrimaryPart = body
	body.Parent = model

	-- Dek kaki rata
	local deck = buatPart("Deck", Vector3.new(1.4, 0.25, 1.4), base.Position + Vector3.new(0, 0.95, 0.3), BEAT.ColorBody)
	deck.Parent = model

	-- Fairing depan - ramping, lampu V
	local fairing = buatPart("FairingDepan", Vector3.new(1.6, 1.1, 0.8), base.Position + Vector3.new(0, 1.6, 2.0), BEAT.ColorBody)
	fairing.Parent = model

	-- Strip merah di samping body (ciri BeAT V1)
	local stripeKiri = buatPart("StripeKiri", Vector3.new(0.05, 0.25, 2.2), base.Position + Vector3.new(-0.92, 1.05, -0.3), BEAT.ColorStripe)
	stripeKiri.Parent = model
	local stripeKanan = buatPart("StripeKanan", Vector3.new(0.05, 0.25, 2.2), base.Position + Vector3.new(0.92, 1.05, -0.3), BEAT.ColorStripe)
	stripeKanan.Parent = model

	-- Lampu depan putih - kecil tajam
	local lampu = buatPart("LampuDepan", Vector3.new(0.9, 0.35, 0.15), base.Position + Vector3.new(0, 1.7, 2.45), Color3.fromRGB(255, 255, 240), Enum.Material.Neon)
	lampu.Parent = model

	-- Lampu belakang merah
	local lampuBelakang = buatPart("LampuBelakang", Vector3.new(0.9, 0.25, 0.15), base.Position + Vector3.new(0, 1.5, -2.15), Color3.fromRGB(255, 0, 0), Enum.Material.Neon)
	lampuBelakang.Parent = model

	-- Spion kiri kanan - kecil, batang pendek
	local spionKiri = buatPart("SpionKiri", Vector3.new(0.3, 0.2, 0.1), base.Position + Vector3.new(-0.9, 2.5, 1.8), Color3.fromRGB(20, 20, 20))
	spionKiri.Parent = model
	local spionKanan = buatPart("SpionKanan", Vector3.new(0.3, 0.2, 0.1), base.Position + Vector3.new(0.9, 2.5, 1.8), Color3.fromRGB(20, 20, 20))
	spionKanan.Parent = model

	-- Roda depan & belakang - Cylinder, sumbu X (kiri-kanan)
	local function buatRoda(nama, posisiZ)
		local roda = Instance.new("Part")
		roda.Name = nama
		roda.Shape = Enum.PartType.Cylinder
		roda.Size = Vector3.new(0.4, 1.3, 1.3) -- X = tebal, Y/Z = diameter
		roda.CFrame = CFrame.new(base.Position + Vector3.new(0, 0.65, posisiZ)) * CFrame.Angles(0, 0, math.rad(90))
		roda.Color = Color3.fromRGB(20, 20, 20)
		roda.Material = Enum.Material.SmoothPlastic
		roda.Anchored = false
		roda.CanCollide = true
		roda.Parent = model
		return roda
	end

	local rodaDepan = buatRoda("RodaDepan", 1.8)
	local rodaBelakang = buatRoda("RodaBelakang", -1.8)

	-- VehicleSeat - ini yang bikin pemain bisa duduk & kontrol W/A/S/D otomatis
	local seat = Instance.new("VehicleSeat")
	seat.Name = "VehicleSeat"
	seat.Size = Vector3.new(1.5, 0.5, 1.6)
	seat.Position = base.Position + Vector3.new(0, 1.85, -0.4)
	seat.Color = BEAT.ColorSeat
	seat.Material = Enum.Material.SmoothPlastic
	seat.Anchored = false
	seat.CanCollide = false
	seat.MaxSpeed = BEAT.MaxSpeed
	seat.TurnSpeed = 10
	seat.Parent = model

	-- Weld semua ke Body biar jadi satu kesatuan
	for _, part in ipairs(model:GetChildren()) do
		if part:IsA("BasePart") and part ~= body then
			weldKe(part, body)
		end
	end

	model.Parent = workspace
	return model, body, seat, rodaDepan, rodaBelakang
end

local motor, body, seat, rodaDepan, rodaBelakang = bangunMotorBeat()

-- ======================
-- 2. SISTEM KENDARA - ARCADE, STEP 1
-- ======================
-- Ini versi sederhana dulu, bukan fisika ban asli.
-- Tujuannya: kamu bisa langsung test feel kecepatan & belok BeAT.
-- Step berikutnya kita ganti ke chassis yang lebih halus.

local kecepatanSaatIni = 0

RunService.Heartbeat:Connect(function(dt)
	if not body or not body.Parent then return end

	local adaPenumpang = seat.Occupant ~= nil

	if adaPenumpang then
		local throttle = seat.ThrottleFloat -- -1 (S) sampai 1 (W)
		local steer = seat.SteerFloat -- -1 (A) sampai 1 (D)

		-- Target kecepatan dari config BeAT
		local target = throttle * BEAT.MaxSpeed

		-- Akselerasi halus, tidak langsung lompat
		local percepatan = BEAT.Acceleration * dt
		if kecepatanSaatIni < target then
			kecepatanSaatIni = math.min(kecepatanSaatIni + percepatan, target)
		elseif kecepatanSaatIni > target then
			kecepatanSaatIni = math.max(kecepatanSaatIni - percepatan * 1.5, target)
		end

		-- Maju sesuai arah hadap motor
		local arah = body.CFrame.LookVector
		local velY = body.AssemblyLinearVelocity.Y
		body.AssemblyLinearVelocity = Vector3.new(arah.X * kecepatanSaatIni, velY, arah.Z * kecepatanSaatIni)

		-- Belok, makin cepat makin terasa, tapi tidak bisa belok saat diam
		local faktorBelok = math.clamp(math.abs(kecepatanSaatIni) / BEAT.MaxSpeed, 0, 1)
		local arahBelok = -steer * BEAT.TurnSpeed * faktorBelok
		if kecepatanSaatIni < 0 then
			arahBelok = -arahBelok -- mundur, belok terbalik
		end
		body.AssemblyAngularVelocity = Vector3.new(0, arahBelok, 0)

		-- Putar roda biar kelihatan jalan
		local putaran = kecepatanSaatIni * dt * 2
		rodaDepan.CFrame = rodaDepan.CFrame * CFrame.Angles(putaran, 0, 0)
		rodaBelakang.CFrame = rodaBelakang.CFrame * CFrame.Angles(putaran, 0, 0)
	else
		-- Tidak ada penumpang, motor pelan-pelan berhenti
		kecepatanSaatIni = 0
		body.AssemblyLinearVelocity = Vector3.new(0, body.AssemblyLinearVelocity.Y, 0)
		body.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
	end
end)

print("[Ojek Simulator] MotorBeat siap! BeAT MaxSpeed:", BEAT.MaxSpeed)
