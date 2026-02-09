--// ASTA HITBOX UI SMALL + ROUND
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LP = Players.LocalPlayer

local originalSize = {}

-- GUI
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Name = "ASTA_HITBOX"

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,190,0,160) -- 🔽 THU NHỎ
frame.Position = UDim2.new(0,20,0.35,0)
frame.BackgroundColor3 = Color3.fromRGB(22,22,22)
frame.BorderSizePixel = 2
frame.Active = true
frame.Draggable = true

-- BO GÓC MENU
Instance.new("UICorner", frame).CornerRadius = UDim.new(0,12)

-- Viền 7 màu
local h = 0
RunService.RenderStepped:Connect(function()
	h = (h + 1) % 360
	frame.BorderColor3 = Color3.fromHSV(h/360,1,1)
end)

-- Title
local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,0,0,30)
title.BackgroundTransparency = 1
title.Text = "ASTA HITBOX"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 16

-- Toggle Button
local btn = Instance.new("TextButton", frame)
btn.Position = UDim2.new(0,15,0,40)
btn.Size = UDim2.new(0,160,0,28)
btn.Text = "HITBOX : OFF"
btn.BackgroundColor3 = Color3.fromRGB(55,55,55)
btn.TextColor3 = Color3.new(1,1,1)
btn.Font = Enum.Font.GothamBold
btn.TextSize = 13
Instance.new("UICorner", btn).CornerRadius = UDim.new(0,10)

-- Size Box
local box = Instance.new("TextBox", frame)
box.Position = UDim2.new(0,15,0,80)
box.Size = UDim2.new(0,160,0,28)
box.Text = "8"
box.PlaceholderText = "Size hitbox"
box.BackgroundColor3 = Color3.fromRGB(45,45,45)
box.TextColor3 = Color3.new(1,1,1)
box.Font = Enum.Font.Gotham
box.TextSize = 13
Instance.new("UICorner", box).CornerRadius = UDim.new(0,10)

-- Menu Toggle Button
local menu = Instance.new("TextButton", gui)
menu.Size = UDim2.new(0,90,0,28)
menu.Position = UDim2.new(0,20,0,20)
menu.Text = "MENU"
menu.BackgroundColor3 = Color3.fromRGB(0,0,0)
menu.TextColor3 = Color3.new(1,1,1)
menu.Font = Enum.Font.GothamBold
menu.TextSize = 13
menu.BorderSizePixel = 2
Instance.new("UICorner", menu).CornerRadius = UDim.new(0,10)

menu.MouseButton1Click:Connect(function()
	frame.Visible = not frame.Visible
end)

-- Hitbox logic
local ON = false

local function resetHitbox()
	for plr,size in pairs(originalSize) do
		if plr.Character then
			local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
			if hrp then
				hrp.Size = size
				hrp.Transparency = 1
				hrp.Material = Enum.Material.Plastic
			end
		end
	end
end

btn.MouseButton1Click:Connect(function()
	ON = not ON
	btn.Text = ON and "HITBOX : ON" or "HITBOX : OFF"
	if not ON then resetHitbox() end
end)

RunService.RenderStepped:Connect(function()
	if not ON then return end
	local size = tonumber(box.Text)
	if not size then return end

	for _,plr in pairs(Players:GetPlayers()) do
		if plr ~= LP and plr.Character then
			local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
			if hrp then
				if not originalSize[plr] then
					originalSize[plr] = hrp.Size
          endhrp.Size = Vector3.new(size,size,size)
				hrp.Transparency = 0.5
				hrp.Material = Enum.Material.Neon
				hrp.Color = Color3.fromRGB(255,0,0)
				hrp.CanCollide = false
			end
		end
	end
end)
