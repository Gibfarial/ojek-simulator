-- MotorConfig.lua
-- ModuleScript - taruh di ReplicatedStorage
-- Isinya data 3 motor dari konsep kita: BeAT, Aerox, NMAX
-- Step 1 ini kita pakai BeAT dulu. Aerox & NMAX sudah disiapkan buat step berikutnya.

local MotorConfig = {}

MotorConfig.Beat = {
	Name = "Beat",
	DisplayName = "Honda BeAT",
	MaxSpeed = 32, -- studs/detik, dari stat Kecepatan 70/100
	Acceleration = 18, -- seberapa cepat naik ke MaxSpeed
	TurnSpeed = 2.4, -- seberapa cepat belok, dari Handling 90/100
	Handling = 90,
	Comfort = 50,
	Fuel = 95,
	Price = 0, -- motor starter, gratis
	LevelRequired = 1,
	ColorBody = Color3.fromRGB(30, 30, 30), -- Hitam Doff
	ColorStripe = Color3.fromRGB(220, 30, 30), -- Merah
	ColorSeat = Color3.fromRGB(20, 20, 20),
}

MotorConfig.Aerox = {
	Name = "Aerox",
	DisplayName = "Yamaha Aerox 155",
	MaxSpeed = 42, -- Kecepatan 88/100, paling kencang
	Acceleration = 28, -- Akselerasi 90/100
	TurnSpeed = 1.9, -- Handling 75/100
	Handling = 75,
	Comfort = 65,
	Fuel = 70,
	Price = 120000,
	LevelRequired = 10,
	ColorBody = Color3.fromRGB(0, 85, 255), -- Racing Blue
	ColorStripe = Color3.fromRGB(255, 255, 255),
	ColorSeat = Color3.fromRGB(20, 20, 20),
}

MotorConfig.NMAX = {
	Name = "NMAX",
	DisplayName = "Yamaha NMAX 155",
	MaxSpeed = 40, -- Kecepatan 85/100
	Acceleration = 22, -- Akselerasi 78/100
	TurnSpeed = 1.7, -- Handling 70/100
	Handling = 70,
	Comfort = 95, -- paling nyaman, tip lebih besar
	Fuel = 75,
	Price = 250000,
	LevelRequired = 20,
	ColorBody = Color3.fromRGB(35, 35, 35), -- Matte Black
	ColorStripe = Color3.fromRGB(80, 80, 80),
	ColorSeat = Color3.fromRGB(20, 20, 20),
}

return MotorConfig
