-- Painel estilo exploit (somente interface, sem cheats)

local CoreGui = game:GetService("CoreGui")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PainelX"
ScreenGui.Parent = CoreGui  -- painel no canto da tela

-- JANELA
local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 260, 0, 220)
Frame.Position = UDim2.new(0.1, 0, 0.1, 0)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui

-- TÍTULO
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 30)
Title.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
Title.Text = "Painel"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Parent = Frame

-- FUNÇÃO PARA CRIAR TOGGLE
local function createToggle(text, order, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -20, 0, 30)
    Button.Position = UDim2.new(0, 10, 0, 40 + (order * 35))
    Button.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.Text = text .. ": OFF"
    Button.Parent = Frame

    local state = false

    Button.MouseButton1Click:Connect(function()
        state = not state
        Button.Text = text .. ": " .. (state and "ON" or "OFF")
        callback(state)
    end)
end

-- FUNÇÃO PARA SLIDER FAKE
local function createSlider(text, order, callback)
    local Slider = Instance.new("TextButton")
    Slider.Size = UDim2.new(1, -20, 0, 30)
    Slider.Position = UDim2.new(0, 10, 0, 40 + (order * 35))
    Slider.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    Slider.TextColor3 = Color3.fromRGB(255, 255, 255)
    Slider.Text = text .. ": 1.0"
    Slider.Parent = Frame

    local value = 1

    Slider.MouseButton1Click:Connect(function()
        value = value + 1
        if value > 10 then value = 1 end
        Slider.Text = text .. ": " .. value
        callback(value)
    end)
end

-- ===========================
-- PAINEL COM AS FUNÇÕES
-- ===========================

createToggle("Aimbot", 0, function(state)
    print("Aimbot ativado:", state)
    -- coloque sua lógica AQUI
end)

createSlider("Aimbot Smooth", 1, function(v)
    print("Smooth novo:", v)
end)

createSlider("Aimbot FOV", 2, function(v)
    print("FOV novo:", v)
end)

createToggle("ESP", 3, function(state)
    print("ESP ativado:", state)
end)

createSlider("Tamanho ESP", 4, function(v)
    print("Tamanho ESP:", v)
end)

createToggle("No Recoil", 5, function(state)
    print("NoRecoil ativado:", state)
end)
