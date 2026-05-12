--[[
    ================================================================
    VYE KEY SYSTEM v3.0 - ADVANCED DARK GLASSMORPHISM [MOBILE]
    [FIXED TEXT-WRAP & ESTHETIC RE-DESIGN]
    ================================================================
--]]
local _vye_key = "\83\85\66\50\71\69\77\73\78\73"
local _vye_discord = "\104\116\116\112\115\58\47\47\100\105\115\99\111\114\100\46\103\103\47\72\88\122\86\80\119\113\56\57"

local player = game:GetService("Players").LocalPlayer
while not player do task.wait(0.5) player = game:GetService("Players").LocalPlayer end

local playerGui = player:WaitForChild("PlayerGui", 10)
if not playerGui then return end

if playerGui:FindFirstChild("VyeKeySystemGui") then
    playerGui:FindFirstChild("VyeKeySystemGui"):Destroy()
end

local c = Instance.new("ScreenGui")
c.Name = "VyeKeySystemGui"
c.ResetOnSpawn = false
c.Parent = playerGui

-- MAIN GLASS FRAME
local d = Instance.new("Frame")
d.Parent = c
d.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
d.BackgroundTransparency = 0.05 -- Konting silip/glass effect
d.Position = UDim2.new(0.5,-135,0.5,-115) -- Inayos ang posisyon/laki
d.Size = UDim2.new(0,270,0,230) -- Nilakihan para sa text wrap
d.Active = true
d.Draggable = true
Instance.new("UICorner", d).CornerRadius = UDim.new(0, 10) -- Rounded corners

-- Gradient for Frame
local frameGradient = Instance.new("UIGradient", d)
frameGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 20, 20)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 10, 10))
})

-- UI Stroke (Borderline)
local stroke = Instance.new("UIStroke", d)
stroke.Color = Color3.fromRGB(50, 50, 50)
stroke.Thickness = 1
stroke.Transparency = 0.5

-- TITLE BAR
local e = Instance.new("TextLabel")
e.Parent = d
e.Size = UDim2.new(1,0,0,38)
e.Text = "VYE KEY SYSTEM"
e.TextColor3 = Color3.fromRGB(240, 240, 240)
e.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
e.Font = Enum.Font.SourceSansBold
e.TextSize = 18
e.ZIndex = 2
Instance.new("UICorner", e).CornerRadius = UDim.new(0, 8) -- Top corners rounded

-- WARNING TEXT (FIXED WRAP & LAKI)
local i = Instance.new("TextLabel")
i.Parent = d
i.Size = UDim2.new(0.92,0,0.3,0) -- Mas malaki para sa wrap
i.Position = UDim2.new(0.04,0,0.22,0)
i.Text = "⚠️ REQUIRED: You MUST join our Discord server to get the working key!"
i.TextColor3 = Color3.fromRGB(255, 65, 65) -- Mas matingkad na pula
i.TextWrapped = true
i.TextSize = 14
i.BackgroundTransparency = 1
i.Font = Enum.Font.SourceSans -- Soft font weight

-- TEXT INPUT (Placeholder handled by code)
local f = Instance.new("TextBox")
f.Parent = d
f.Position = UDim2.new(0.1,0,0.55,0)
f.Size = UDim2.new(0.8,0,0.18,0)
f.Text = "" -- Clean start
f.PlaceholderText = "Paste the key here..."
f.TextColor3 = Color3.fromRGB(255, 255, 255)
f.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
f.TextSize = 15
f.Font = Enum.Font.SourceSans
Instance.new("UICorner", f).CornerRadius = UDim.new(0, 6)

-- CHECK KEY BUTTON (Rounded corners & gradient)
local g = Instance.new("TextButton")
g.Parent = d
g.Position = UDim2.new(0.08,0,0.78,0)
g.Size = UDim2.new(0.38,0,0.18,0)
g.Text = "CHECK KEY"
g.BackgroundColor3 = Color3.fromRGB(0, 150, 0) -- Mas deep green
g.TextColor3 = Color3.fromRGB(255, 255, 255)
g.Font = Enum.Font.SourceSansBold
g.TextSize = 15
Instance.new("UICorner", g).CornerRadius = UDim.new(0, 6)

-- GET KEY BUTTON (Rounded corners & gradient)
local h = Instance.new("TextButton")
h.Parent = d
h.Position = UDim2.new(0.54,0,0.78,0)
h.Size = UDim2.new(0.38,0,0.18,0)
h.Text = "🌐 GET KEY"
h.BackgroundColor3 = Color3.fromRGB(66, 133, 244) -- Google blue
h.TextColor3 = Color3.fromRGB(255, 255, 255)
h.Font = Enum.Font.SourceSansBold
h.TextSize = 15
Instance.new("UICorner", h).CornerRadius = UDim.new(0, 6)

-- BUTTON INTERACTIONS (Clean & Functional)
local setclip = setclipboard or toclipboard or set_clipboard or print
h.MouseButton1Click:Connect(function()
    pcall(function() setclip(_vye_discord) end)
    h.Text = "LINK COPIED!"
    i.Text = "✅ Link copied! Open Discord and join to get the key!"
    i.TextColor3 = Color3.fromRGB(85, 255, 85)
    task.wait(3)
    h.Text = "🌐 GET KEY"
end)

g.MouseButton1Click:Connect(function()
    if f.Text == _vye_key then 
        g.Text = "SUCCESS!"
        task.wait(1)
        c:Destroy()
        print("VYE Main Script Activated!")
    else 
        g.Text = "INVALID KEY!"
        i.Text = "❌ Wrong Key! Get the updated key inside our Discord channel."
        i.TextColor3 = Color3.fromRGB(255, 65, 65)
        task.wait(2.5)
        g.Text = "CHECK KEY"
    end 
end)
