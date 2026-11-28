-- ==========================================
-- НАСТРОЙКИ ТВОЕГО КЛЮЧА И DISCORD (МЕНЯЙ ТУТ)
-- ==========================================
local VALID_KEY = "mogity" -- <-- Твой актуальный ключ из Discord
local DISCORD_LINK = "https://discord.gg/qSpmYRUHeR" -- <-- Ссылка на твой Discord-сервер
-- ==========================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local VirtualUser = game:GetService("VirtualUser")

local plr = Players.LocalPlayer
local mouse = plr:GetMouse()
local cam = workspace.CurrentCamera

local parentGui = (gethui and gethui()) or game:GetService("CoreGui") or plr:WaitForChild("PlayerGui")
if parentGui:FindFirstChild("ShadowCoreHub") then
	parentGui.ShadowCoreHub:Destroy()
end
if parentGui:FindFirstChild("ShadowCoreKeyUI") then
	parentGui.ShadowCoreKeyUI:Destroy()
end

local function launchShadowCoreHub()
	local gui = Instance.new("ScreenGui", parentGui)
	gui.Name = "ShadowCoreHub"
	gui.ResetOnSpawn = false

	local main = Instance.new("Frame", gui)
	main.Size = UDim2.new(0, 440, 0, 300)
	main.Position = UDim2.new(0.5, -220, 0.5, -150)
	main.BackgroundColor3 = Color3.fromRGB(16, 17, 22)
	main.Active = true
	main.Draggable = true
	Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)

	local stroke = Instance.new("UIStroke", main)
	stroke.Color = Color3.fromRGB(0, 170, 255)
	stroke.Thickness = 1.5

	local topBar = Instance.new("Frame", main)
	topBar.Size = UDim2.new(1, 0, 0, 36)
	topBar.BackgroundColor3 = Color3.fromRGB(22, 24, 32)
	Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 10)

	local title = Instance.new("TextLabel", topBar)
	title.Size = UDim2.new(1, -80, 1, 0)
	title.Position = UDim2.new(0, 14, 0, 0)
	title.BackgroundTransparency = 1
	title.Text = "❖ [shadow hub] // v3.0 ULTIMATE"
	title.TextColor3 = Color3.fromRGB(0, 195, 255)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 14
	title.TextXAlignment = Enum.TextXAlignment.Left

	local closeBtn = Instance.new("TextButton", topBar)
	closeBtn.Size = UDim2.new(0, 26, 0, 26)
	closeBtn.Position = UDim2.new(1, -32, 0, 5)
	closeBtn.BackgroundColor3 = Color3.fromRGB(180, 45, 55)
	closeBtn.Text = "X"
	closeBtn.TextColor3 = Color3.new(1, 1, 1)
	closeBtn.Font = Enum.Font.GothamBold
	closeBtn.TextSize = 12
	Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)
	closeBtn.MouseButton1Click:Connect(function()
		gui:Destroy()
	end)

	local tabBar = Instance.new("Frame", main)
	tabBar.Size = UDim2.new(0, 115, 1, -44)
	tabBar.Position = UDim2.new(0, 8, 0, 40)
	tabBar.BackgroundColor3 = Color3.fromRGB(20, 22, 29)
	Instance.new("UICorner", tabBar).CornerRadius = UDim.new(0, 8)

	local tabLayout = Instance.new("UIListLayout", tabBar)
	tabLayout.Padding = UDim.new(0, 5)
	tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

	local tabPad = Instance.new("UIPadding", tabBar)
	tabPad.PaddingTop = UDim.new(0, 8)

	local pageHolder = Instance.new("Frame", main)
	pageHolder.Size = UDim2.new(1, -137, 1, -44)
	pageHolder.Position = UDim2.new(0, 129, 0, 40)
	pageHolder.BackgroundTransparency = 1

	local pages = {}
	local tabButtons = {}

	local function createTab(name)
		local btn = Instance.new("TextButton", tabBar)
		btn.Size = UDim2.new(1, -12, 0, 30)
		btn.BackgroundColor3 = Color3.fromRGB(30, 33, 44)
		btn.Text = name
		btn.TextColor3 = Color3.fromRGB(190, 195, 210)
		btn.Font = Enum.Font.GothamSemibold
		btn.TextSize = 11
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

		local page = Instance.new("ScrollingFrame", pageHolder)
		page.Size = UDim2.new(1, 0, 1, 0)
		page.BackgroundTransparency = 1
		page.ScrollBarThickness = 3
		page.Visible = false
		page.AutomaticCanvasSize = Enum.AutomaticSize.Y
		page.CanvasSize = UDim2.new(0, 0, 0, 0)

		local layout = Instance.new("UIListLayout", page)
		layout.Padding = UDim.new(0, 6)

		btn.MouseButton1Click:Connect(function()
			for _, p in pairs(pages) do p.Visible = false end
			for _, b in pairs(tabButtons) do
				b.BackgroundColor3 = Color3.fromRGB(30, 33, 44)
				b.TextColor3 = Color3.fromRGB(190, 195, 210)
			end
			page.Visible = true
			btn.BackgroundColor3 = Color3.fromRGB(0, 140, 210)
			btn.TextColor3 = Color3.new(1, 1, 1)
		end)

		table.insert(pages, page)
		table.insert(tabButtons, btn)
		return page, btn
	end

	local function addAction(parent, text, callback, customColor)
		local btn = Instance.new("TextButton", parent)
		btn.Size = UDim2.new(1, -6, 0, 31)
		btn.BackgroundColor3 = customColor or Color3.fromRGB(28, 31, 42)
		btn.Text = text
		btn.TextColor3 = Color3.new(1, 1, 1)
		btn.Font = Enum.Font.GothamSemibold
		btn.TextSize = 12
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
		btn.MouseButton1Click:Connect(function()
			callback(btn)
		end)
		return btn
	end

	local tabMain, firstTabBtn = createTab("Движение")
	local tabCombat = createTab("Игроки / Бой")
	local tabVisual = createTab("Визуал / FPS")
	local tabTroll = createTab("Фан / Сервер")
	local tabAccs = createTab("Аксессуары / Хабы")

	tabMain.Visible = true
	firstTabBtn.BackgroundColor3 = Color3.fromRGB(0, 140, 210)
	firstTabBtn.TextColor3 = Color3.new(1, 1, 1)

	plr.Idled:Connect(function()
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
	end)

	-- ==========================================
	-- ВКЛАДКА 1: ДВИЖЕНИЕ
	-- ==========================================
	local cfSpeed = false
	addAction(tabMain, "CFrame Speed (Анти-кик): OFF", function(btn)
		cfSpeed = not cfSpeed
		btn.Text = cfSpeed and "CFrame Speed (Анти-кик): ON" or "CFrame Speed (Анти-кик): OFF"
	end)
	RunService.Heartbeat:Connect(function(dt)
		if cfSpeed and plr.Character then
			local hum = plr.Character:FindFirstChildOfClass("Humanoid")
			local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
			if hum and hrp and hum.MoveDirection.Magnitude > 0 then
				hrp.CFrame = hrp.CFrame + (hum.MoveDirection * 48 * dt)
			end
		end
	end)

	local airWalk = false
	local airPart = nil
	addAction(tabMain, "Air Walk (Платформа): OFF", function(btn)
		airWalk = not airWalk
		btn.Text = airWalk and "Air Walk (Платформа): ON" or "Air Walk (Платформа): OFF"
		if not airWalk and airPart then
			airPart:Destroy()
			airPart = nil
		end
	end)
	RunService.RenderStepped:Connect(function()
		if airWalk and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
			if not airPart then
				airPart = Instance.new("Part", workspace)
				airPart.Size = Vector3.new(8, 0.5, 8)
				airPart.Anchored = true
				airPart.Transparency = 0.7
				airPart.Color = Color3.fromRGB(0, 170, 255)
				airPart.Material = Enum.Material.Neon
			end
			local hrp = plr.Character.HumanoidRootPart
			airPart.CFrame = CFrame.new(hrp.Position.X, hrp.Position.Y - 3.2, hrp.Position.Z)
		end
	end)

	local noclip = false
	addAction(tabMain, "Noclip (Сквозь стены): OFF", function(btn)
		noclip = not noclip
		btn.Text = noclip and "Noclip (Сквозь стены): ON" or "Noclip (Сквозь стены): OFF"
	end)
	RunService.Stepped:Connect(function()
		if noclip and plr.Character then
			for _, v in ipairs(plr.Character:GetDescendants()) do
				if v:IsA("BasePart") then v.CanCollide = false end
			end
		end
	end)

	local infJump = false
	addAction(tabMain, "Infinite Jump: OFF", function(btn)
		infJump = not infJump
		btn.Text = infJump and "Infinite Jump: ON" or "Infinite Jump: OFF"
	end)
	UIS.JumpRequest:Connect(function()
		if infJump and plr.Character then
			local hum = plr.Character:FindFirstChildOfClass("Humanoid")
			if hum then hum:ChangeState("Jumping") end
		end
	end)

	-- ==========================================
	-- ВКЛАДКА 2: ИГРОКИ / БОЙ (КИЛЛЕР-ФИЧИ)
	-- ==========================================

	-- 1. Aimbot по зажатию ПКМ (наводит камеру на ближайшего к прицелу игрока)
	local aimbotOn = false
	addAction(tabCombat, "Aimbot (Зажми ПКМ): OFF", function(btn)
		aimbotOn = not aimbotOn
		btn.Text = aimbotOn and "Aimbot (Зажми ПКМ): ON" or "Aimbot (Зажми ПКМ): OFF"
	end, Color3.fromRGB(115, 40, 55))

	local function getClosestPlayerToCursor()
		local closest, shortest = nil, 250
		local mPos = UIS:GetMouseLocation()
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= plr and p.Character and p.Character:FindFirstChild("Head") then
				local hum = p.Character:FindFirstChildOfClass("Humanoid")
				if hum and hum.Health > 0 then
					local pos, onScreen = cam:WorldToViewportPoint(p.Character.Head.Position)
					if onScreen then
						local dist = (Vector2.new(pos.X, pos.Y) - mPos).Magnitude
						if dist < shortest then
							shortest = dist
							closest = p.Character.Head
						end
					end
				end
			end
		end
		return closest
	end

	RunService.RenderStepped:Connect(function()
		if aimbotOn and UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
			local targetHead = getClosestPlayerToCursor()
			if targetHead then
				cam.CFrame = CFrame.new(cam.CFrame.Position, targetHead.Position)
			end
		end
	end)

	-- 2. Поиск игрока по нику (для Телепорта и Наблюдения)
	local targetBox = Instance.new("TextBox", tabCombat)
	targetBox.Size = UDim2.new(1, -6, 0, 30)
	targetBox.BackgroundColor3 = Color3.fromRGB(24, 26, 35)
	targetBox.TextColor3 = Color3.new(1, 1, 1)
	targetBox.PlaceholderText = "Введи первые буквы ника игрока..."
	targetBox.Text = ""
	targetBox.Font = Enum.Font.Gotham
	targetBox.TextSize = 12
	Instance.new("UICorner", targetBox).CornerRadius = UDim.new(0, 6)

	local function findTargetPlayer()
		local query = targetBox.Text:lower():gsub("%s+", "")
		if query == "" then return nil end
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= plr and (p.Name:lower():sub(1, #query) == query or p.DisplayName:lower():sub(1, #query) == query) then
				return p
			end
end
return nil
end
addAction(tabCombat, "Телепорт к игроку (по нику)", function(btn)
local target = findTargetPlayer()
if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") and plr.Character then
plr.Character:MoveTo(target.Character.HumanoidRootPart.Position + Vector3.new(0, 3, 0))
btn.Text = "ТП к " .. target.Name .. "!"
else
btn.Text = "Игрок не найден!"
end
task.wait(1.2)
btn.Text = "Телепорт к игроку (по нику)"
end)
local spectating = false
addAction(tabCombat, "Наблюдать за игроком: OFF", function(btn)
if spectating then
spectating = false
btn.Text = "Наблюдать за игроком: OFF"
if plr.Character and plr.Character:FindFirstChildOfClass("Humanoid") then
cam.CameraSubject = plr.Character:FindFirstChildOfClass("Humanoid")
end
return
end
local target = findTargetPlayer()
if target and target.Character and target.Character:FindFirstChildOfClass("Humanoid") then
spectating = true
cam.CameraSubject = target.Character:FindFirstChildOfClass("Humanoid")
btn.Text = "Смотрим: " .. target.Name
else
btn.Text = "Игрок не найден!"
task.wait(1.2)
btn.Text = "Наблюдать за игроком: OFF"
end
end)
-- 3. Подсветка всех игроков (Highlight ESP)
local espOn = false
addAction(tabCombat, "Player ESP (Сквозь стены): OFF", function(btn)
espOn = not espOn
btn.Text = espOn and "Player ESP (Сквозь стены): ON" or "Player ESP (Сквозь стены): OFF"
for _, p in ipairs(Players:GetPlayers()) do
if p ~= plr and p.Character then
local hl = p.Character:FindFirstChild("ShadowESP")
if espOn and not hl then
hl = Instance.new("Highlight", p.Character)
hl.Name = "ShadowESP"
hl.FillColor = Color3.fromRGB(0, 195, 255)
hl.OutlineColor = Color3.new(1, 1, 1)
elseif not espOn and hl then
hl:Destroy()
end
end
end
end)
-- ==========================================
-- ВКЛАДКА 3: ВИЗУАЛ И FPS BOOSTER
-- ==========================================
-- 1. FPS Booster (Оптимизация для слабых ПК/телефонов)
addAction(tabVisual, "🚀 FPS Booster (Убрать лаги)", function(btn)
Lighting.GlobalShadows = false
Lighting.FogEnd = 9e9
for _, v in ipairs(workspace:GetDescendants()) do
if v:IsA("BasePart") then
v.Material = Enum.Material.SmoothPlastic
v.Reflectance = 0
elseif v:IsA("Decal") or v:IsA("Texture") then
v.Transparency = 1
elseif v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") then
v.Enabled = false
end
end
btn.Text = "FPS Booster активирован!"
task.wait(1.5)
btn.Text = "🚀 FPS Booster (Убрать лаги)"
end, Color3.fromRGB(35, 115, 75))
local fullbright = false
addAction(tabVisual, "Fullbright (Ночное зрение)", function(btn)
fullbright = true
Lighting.Brightness = 2
Lighting.ClockTime = 14
Lighting.FogEnd = 100000
Lighting.GlobalShadows = false
btn.Text = "Fullbright включён!"
end)
local xray = false
addAction(tabVisual, "X-Ray (Прозрачные стены): OFF", function(btn)
xray = not xray
btn.Text = xray and "X-Ray (Прозрачные стены): ON" or "X-Ray (Прозрачные стены): OFF"
for _, v in ipairs(workspace:GetDescendants()) do
if v:IsA("BasePart") and not v:IsDescendantOf(plr.Character) and v.Size.Magnitude > 6 then
v.LocalTransparencyModifier = xray and 0.65 or 0
end
end
end)
local wideFov = false
addAction(tabVisual, "Широкий FOV (115): OFF", function(btn)
wideFov = not wideFov
btn.Text = wideFov and "Широкий FOV (115): ON" or "Широкий FOV (115): OFF"
cam.FieldOfView = wideFov and 115 or 70
end)
-- ==========================================
-- ВКЛАДКА 4: ФАН И СЕРВЕР
-- ==========================================
local spinOn = false
addAction(tabTroll, "Spinbot / Fling Aura: OFF", function(btn)
spinOn = not spinOn
btn.Text = spinOn and "Spinbot / Fling Aura: ON" or "Spinbot / Fling Aura: OFF"
local hrp = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
if spinOn and hrp then
local bav = Instance.new("BodyAngularVelocity", hrp)
bav.Name = "ShadowFling"
bav.AngularVelocity = Vector3.new(0, 99999, 0)
bav.MaxTorque = Vector3.new(0, math.huge, 0)
elseif hrp and hrp:FindFirstChild("ShadowFling") then
hrp.ShadowFling:Destroy()
end
end)
addAction(tabTroll, "Визуальный Headless + Korblox", function(btn)
local char = plr.Character
if not char then return end
local head = char:FindFirstChild("Head")
if head then
head.Transparency = 1
if head:FindFirstChild("face") then head.face.Transparency = 1 end
end
local rLeg = char:FindFirstChild("Right Leg") or char:FindFirstChild("RightLowerLeg")
if rLeg then rLeg.Transparency = 1 end
btn.Text = "Headless + Korblox надет!"
task.wait(1.5)
btn.Text = "Визуальный Headless + Korblox"
end)
addAction(tabTroll, "Server Hop (Прыгнуть на др. сервер)", function()
local url = "roblox.com"..game.PlaceId.."/servers/Public?sortOrder=Asc&limit=100"
local data = HttpService:JSONDecode(game:HttpGet(url))
for _, s in pairs(data.data) do
if s.playing < s.maxPlayers and s.id ~= game.JobId then
TeleportService:TeleportToPlaceInstance(game.PlaceId, s.id, plr)
break
end
end
end)
addAction(tabTroll, "Rejoin (Перезайти на сервер)", function()
TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, plr)
end)
-- ==========================================
-- ВКЛАДКА 5: АКСЕССУАРЫ, ХАБЫ И МИНИ-ЭКЗЕКУТОР
-- ==========================================
local defaultGh = "-gh 12850710708 95290698984301 108186273151388 139904067056008 72292903231768 84451219120140 15686815578 14262349877 85821415795636 100367802180683"
local ghFile = "ShadowCore_SavedGH.txt"
if isfile and readfile and isfile(ghFile) then
local ok, data = pcall(function() return readfile(ghFile) end)
if ok and type(data) == "string" and #data > 5 then
defaultGh = data
end
end
local ghInput = Instance.new("TextBox", tabAccs)
ghInput.Size = UDim2.new(1, -6, 0, 34)
ghInput.BackgroundColor3 = Color3.fromRGB(24, 26, 35)
ghInput.TextColor3 = Color3.new(1, 1, 1)
ghInput.ClearTextOnFocus = false
ghInput.TextWrapped = true
ghInput.Text = defaultGh
ghInput.Font = Enum.Font.Gotham
ghInput.TextSize = 11
Instance.new("UICorner", ghInput).CornerRadius = UDim.new(0, 6)
ghInput.FocusLost:Connect(function()
if writefile then pcall(function() writefile(ghFile, ghInput.Text) end) end
end)
addAction(tabAccs, "Accessory Giver: Выдать из строки", function(btn)
local text = ghInput.Text
if writefile then pcall(function() writefile(ghFile, text) end) end
local char = plr.Character
if not char then return end
local ids = {}
for num in text:gmatch("%d+") do
if #num >= 5 then table.insert(ids, num) end
end
local count = 0
for _, id in ipairs(ids) do
local url = "rbxassetid://" .. id
local acc = nil
local ok1, r1 = pcall(function() return game:GetObjects(url) end)
if ok1 and type(r1) == "table" and r1 then
acc = r1
else
local ok2, r2 = pcall(function() return game:GetService("InsertService"):LoadLocalAsset(url) end)
if ok2 and r2 then acc = r2 end
end
if acc and (acc:IsA("Accessory") or acc:IsA("Hat")) then
local h = acc:FindFirstChild("Handle")
if h then
h.CanCollide = false
h.Massless = true
local att = h:FindFirstChildOfClass("Attachment")
local welded = false
if att then
for _, p in ipairs(char:GetChildren()) do
if p:IsA("BasePart") and p:FindFirstChild(att.Name) then
local w = Instance.new("Weld", h)
w.Part0 = p
w.Part1 = h
w.C0 = p:FindFirstChild(att.Name).CFrame
w.C1 = att.CFrame
welded = true
break
end
end
end
if not welded and char:FindFirstChild("Head") then
local w = Instance.new("Weld", h)
w.Part0 = char.Head
w.Part1 = h
end
end
acc.Parent = char
count += 1
end
task.wait(0.05)
end
btn.Text = "Выдано: " .. count .. " / " .. #ids
task.wait(1.5)
btn.Text = "Accessory Giver: Выдать из строки"
end, Color3.fromRGB(35, 115, 75))
addAction(tabAccs, "Запустить Infinite Yield", function(btn)
btn.Text = "Подключение к IY..."
local mirrors = {
"githubusercontent.com",
"githubusercontent.com",
"github.io"
}
local success = false
for _, url in ipairs(mirrors) do
local ok, code = pcall(function() return game:HttpGet(url) end)
if ok and type(code) == "string" and #code > 100 then
local fn = loadstring(code)
if fn then
task.spawn(fn)
success = true
break
end
end
end
btn.Text = success and "Infinite Yield Запущен!" or "Ошибка сети (F9)"
task.wait(1.5)
btn.Text = "Запустить Infinite Yield"
end, Color3.fromRGB(70, 50, 115))
addAction(tabAccs, "Запустить Uhhhhhh Reanimate", function(btn)
btn.Text = "Загрузка Uhhhhhh..."
local ok, code = pcall(function()
return game:HttpGet("githubusercontent.com")
end)
if ok and type(code) == "string" then
local fn = loadstring(code)
if fn then task.spawn(fn) end
btn.Text = "Uhhhhhh Запущен!"
else
btn.Text = "Ошибка сети (F9)"
end
task.wait(1.5)
btn.Text = "Запустить Uhhhhhh Reanimate"
end, Color3.fromRGB(120, 45, 55))
-- Мини-экзекутор внутри хаба (чтобы запускать любые другие скрипты не выходя из Shadow Hub)
local customScriptBox = Instance.new("TextBox", tabAccs)
customScriptBox.Size = UDim2.new(1, -6, 0, 32)
customScriptBox.BackgroundColor3 = Color3.fromRGB(24, 26, 35)
customScriptBox.TextColor3 = Color3.new(1, 1, 1)
customScriptBox.PlaceholderText = "Вставь свой Lua-скрипт / loadstring..."
customScriptBox.Text = ""
customScriptBox.ClearTextOnFocus = false
customScriptBox.Font = Enum.Font.Gotham
customScriptBox.TextSize = 11
Instance.new("UICorner", customScriptBox).CornerRadius = UDim.new(0, 6)
addAction(tabAccs, "▶ Выполнить свой скрипт", function(btn)
local fn, err = loadstring(customScriptBox.Text)
if fn then
task.spawn(fn)
btn.Text = "Выполнено!"
else
warn("[ShadowHub Executor]", err)
btn.Text = "Ошибка кода (см. F9)"
end
task.wait(1.2)
btn.Text = "▶ Выполнить свой скрипт"
end)
UIS.InputBegan:Connect(function(input, gpe)
if not gpe and input.KeyCode == Enum.KeyCode.RightShift then
main.Visible = not main.Visible
end
end)
end
-- ==========================================
-- ПРОВЕРКА КЛЮЧА ПРИ ЗАПУСКЕ
-- ==========================================
local keyFile = "ShadowCore_SavedKey.txt"
if isfile and readfile and isfile(keyFile) then
local ok, savedKey = pcall(function() return readfile(keyFile) end)
if ok and savedKey == VALID_KEY then
launchShadowCoreHub()
return
end
end
local keyGui = Instance.new("ScreenGui", parentGui)
keyGui.Name = "ShadowCoreKeyUI"
keyGui.ResetOnSpawn = false
local kFrame = Instance.new("Frame", keyGui)
kFrame.Size = UDim2.new(0, 320, 0, 195)
kFrame.Position = UDim2.new(0.5, -160, 0.5, -97)
kFrame.BackgroundColor3 = Color3.fromRGB(16, 17, 22)
kFrame.Active = true
kFrame.Draggable = true
Instance.new("UICorner", kFrame).CornerRadius = UDim.new(0, 10)
local kStroke = Instance.new("UIStroke", kFrame)
kStroke.Color = Color3.fromRGB(0, 170, 255)
kStroke.Thickness = 1.5
local kTitle = Instance.new("TextLabel", kFrame)
kTitle.Size = UDim2.new(1, 0, 0, 36)
kTitle.BackgroundTransparency = 1
kTitle.Text = "❖ 𝐒𝐇𝐀𝐃𝐎𝐖 𝐇𝐔𝐁 // KEY SYSTEM"
kTitle.TextColor3 = Color3.fromRGB(0, 195, 255)
kTitle.Font = Enum.Font.GothamBold
kTitle.TextSize = 14
local kSub = Instance.new("TextLabel", kFrame)
kSub.Size = UDim2.new(1, -24, 0, 26)
kSub.Position = UDim2.new(0, 12, 0, 34)
kSub.BackgroundTransparency = 1
kSub.Text = "Бесплатный ключ доступен в нашем Discord!"
kSub.TextColor3 = Color3.fromRGB(185, 190, 205)
kSub.Font = Enum.Font.Gotham
kSub.TextSize = 12
local keyBox = Instance.new("TextBox", kFrame)
keyBox.Size = UDim2.new(1, -24, 0, 34)
keyBox.Position = UDim2.new(0, 12, 0, 66)
keyBox.BackgroundColor3 = Color3.fromRGB(25, 27, 36)
keyBox.TextColor3 = Color3.new(1, 1, 1)
keyBox.PlaceholderText = "Вставь ключ из Discord..."
keyBox.Text = ""
keyBox.ClearTextOnFocus = false
keyBox.Font = Enum.Font.GothamSemibold
keyBox.TextSize = 13
Instance.new("UICorner", keyBox).CornerRadius = UDim.new(0, 6)
local checkBtn = Instance.new("TextButton", kFrame)
checkBtn.Size = UDim2.new(0.48, -14, 0, 34)
checkBtn.Position = UDim2.new(0, 12, 0, 112)
checkBtn.BackgroundColor3 = Color3.fromRGB(35, 130, 80)
checkBtn.Text = "Проверить ключ"
checkBtn.TextColor3 = Color3.new(1, 1, 1)
checkBtn.Font = Enum.Font.GothamBold
checkBtn.TextSize = 12
Instance.new("UICorner", checkBtn).CornerRadius = UDim.new(0, 6)
local discordBtn = Instance.new("TextButton", kFrame)
discordBtn.Size = UDim2.new(0.48, -14, 0, 34)
discordBtn.Position = UDim2.new(0.52, 2, 0, 112)
discordBtn.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
discordBtn.Text = "Скопировать Discord"
discordBtn.TextColor3 = Color3.new(1, 1, 1)
discordBtn.Font = Enum.Font.GothamBold
discordBtn.TextSize = 12
Instance.new("UICorner", discordBtn).CornerRadius = UDim.new(0, 6)
local closeKeyBtn = Instance.new("TextButton", kFrame)
closeKeyBtn.Size = UDim2.new(1, -24, 0, 26)
closeKeyBtn.Position = UDim2.new(0, 12, 0, 156)
closeKeyBtn.BackgroundColor3 = Color3.fromRGB(35, 37, 48)
closeKeyBtn.Text = "Закрыть окно"
closeKeyBtn.TextColor3 = Color3.fromRGB(170, 175, 190)
closeKeyBtn.Font = Enum.Font.Gotham
closeKeyBtn.TextSize = 11
Instance.new("UICorner", closeKeyBtn).CornerRadius = UDim.new(0, 6)
closeKeyBtn.MouseButton1Click:Connect(function()
keyGui:Destroy()
end)
discordBtn.MouseButton1Click:Connect(function()
if setclipboard then
pcall(function() setclipboard(DISCORD_LINK) end)
discordBtn.Text = "Ссылка скопирована!"
else
discordBtn.Text = "См. консоль F9"
print("[ShadowHub] Ссылка на Discord:", DISCORD_LINK)
end
task.wait(1.5)
discordBtn.Text = "Скопировать Discord"
end)
checkBtn.MouseButton1Click:Connect(function()
local entered = keyBox.Text:gsub("%s+", "")
if entered == VALID_KEY then
checkBtn.Text = "Ключ верный!"
checkBtn.BackgroundColor3 = Color3.fromRGB(40, 160, 95)
if writefile then
pcall(function() writefile(keyFile, entered) end)
end
task.wait(0.6)
keyGui:Destroy()
launchShadowCoreHub()
else
checkBtn.Text = "Неверный ключ!"
checkBtn.BackgroundColor3 = Color3.fromRGB(180, 45, 55)
task.wait(1.2)
checkBtn.Text = "Проверить ключ"
checkBtn.BackgroundColor3 = Color3.fromRGB(35, 130, 80)
end
end)
