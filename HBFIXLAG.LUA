-- Super Lag Reducer GUI with Key System
-- Key: HUYBAONEFIXLAG

local CorrectKey = "HUYBAONEFIXLAG"

-- Key GUI
local KeyGui = Instance.new("ScreenGui")
local KeyFrame = Instance.new("Frame")
local KeyBox = Instance.new("TextBox")
local KeyButton = Instance.new("TextButton")
local UICorner = Instance.new("UICorner")

KeyGui.Parent = game.CoreGui
KeyFrame.Parent = KeyGui
KeyFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
KeyFrame.Position = UDim2.new(0.4, 0, 0.4, 0)
KeyFrame.Size = UDim2.new(0, 200, 0, 120)

UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = KeyFrame

KeyBox.Parent = KeyFrame
KeyBox.Size = UDim2.new(0.8, 0, 0, 40)
KeyBox.Position = UDim2.new(0.1, 0, 0.2, 0)
KeyBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBox.Text = ""
KeyBox.PlaceholderText = "Enter Key"

KeyButton.Parent = KeyFrame
KeyButton.Size = UDim2.new(0.8, 0, 0, 30)
KeyButton.Position = UDim2.new(0.1, 0, 0.65, 0)
KeyButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
KeyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyButton.Text = "Unlock"

local corner2 = Instance.new("UICorner")
corner2.CornerRadius = UDim.new(0, 8)
corner2.Parent = KeyButton

-- Main GUI (ẩn ban đầu)
local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local UICorner2 = Instance.new("UICorner")
local UIListLayout = Instance.new("UIListLayout")

ScreenGui.Parent = game.CoreGui
Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Frame.Position = UDim2.new(0.05, 0, 0.2, 0)
Frame.Size = UDim2.new(0, 150, 0, 220)
ScreenGui.Enabled = false

UICorner2.CornerRadius = UDim.new(0, 12)
UICorner2.Parent = Frame
UIListLayout.Parent = Frame
UIListLayout.Padding = UDim.new(0, 5)

-- Button function
local function createButton(name, func)
    local button = Instance.new("TextButton")
    button.Parent = Frame
    button.Size = UDim2.new(1, -10, 0, 30)
    button.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Font = Enum.Font.SourceSansBold
    button.TextSize = 16
    button.Text = name

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = button

    button.MouseButton1Click:Connect(func)
end

-- Functions
local function removeEffects()
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("ParticleEmitter") or v:IsA("Trail") then
            v.Lifetime = NumberRange.new(0)
        elseif v:IsA("Explosion") then
            v.Visible = false
        end
    end
end

local function smoothParts()
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("Part") or v:IsA("MeshPart") then
            v.Material = Enum.Material.SmoothPlastic
        end
    end
end

local function clearDecals()
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("Decal") or v:IsA("Texture") then
            v:Destroy()
        end
    end
end

local function lightingLow()
    game.Lighting.GlobalShadows = false
    game.Lighting.FogEnd = 9e9
    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
end

local function fps30()
    setfpscap(30)
end

local function fps60()
    setfpscap(60)
end

-- Buttons
createButton("🌀 Xóa hiệu ứng", removeEffects)
createButton("📦 Smooth Plastic", smoothParts)
createButton("🖼️ Clear Decals", clearDecals)
createButton("💡 Lighting Low", lightingLow)
createButton("🎮 FPS 30", fps30)
createButton("⚡ FPS 60", fps60)

-- Key Button Action
KeyButton.MouseButton1Click:Connect(function()
    if KeyBox.Text == CorrectKey then
        KeyGui.Enabled = false
        ScreenGui.Enabled = true
    else
        KeyBox.Text = "Sai Key!"
        KeyBox.TextColor3 = Color3.fromRGB(255, 0, 0)
    end
end)
