-- VIP LOADER 😏🔥

local KEY = "+1SpeedKeyboard-QA132F8C85F943E0"
local LINK_GETKEY = "https://link4m.org/P0pLWb6"
local SCRIPT_LINK = "https://raw.githubusercontent.com/letuandathp1-create/Roblox-loader/refs/heads/main/Loader%20.lua"

-- Anti spam
local clicked = false

-- UI
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Name = "VIP_LOADER"

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 350, 0, 260)
frame.Position = UDim2.new(0.5, -175, 0.5, -130)
frame.BackgroundColor3 = Color3.fromRGB(15, 10, 25)

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

local stroke = Instance.new("UIStroke", frame)
stroke.Color = Color3.fromRGB(0,255,120)
stroke.Thickness = 2

-- Title
local title = Instance.new("TextLabel", frame)
title.Text = "⚡ VIP SPEED KEYBOARD"
title.Size = UDim2.new(1,0,0,50)
title.BackgroundTransparency = 1
title.TextColor3 = Color3.fromRGB(255,255,255)
title.Font = Enum.Font.GothamBlack
title.TextSize = 18

-- Input
local box = Instance.new("TextBox", frame)
box.Size = UDim2.new(0.8,0,0,40)
box.Position = UDim2.new(0.1,0,0.25,0)
box.PlaceholderText = "Nhập key..."
box.Text = ""
box.BackgroundColor3 = Color3.fromRGB(30,20,50)
box.TextColor3 = Color3.new(1,1,1)

Instance.new("UICorner", box)

-- Copy link
local copy = Instance.new("TextButton", frame)
copy.Size = UDim2.new(0.8,0,0,35)
copy.Position = UDim2.new(0.1,0,0.45,0)
copy.Text = "📋 GET KEY"
copy.BackgroundColor3 = Color3.fromRGB(0,255,120)
copy.TextColor3 = Color3.fromRGB(20,20,20)

Instance.new("UICorner", copy)

copy.MouseButton1Click:Connect(function()
    setclipboard(LINK_GETKEY)
    copy.Text = "Đã copy!"
    wait(2)
    copy.Text = "📋 GET KEY"
end)

-- Submit
local btn = Instance.new("TextButton", frame)
btn.Size = UDim2.new(0.8,0,0,45)
btn.Position = UDim2.new(0.1,0,0.65,0)
btn.Text = "🚀 XÁC NHẬN"
btn.BackgroundColor3 = Color3.fromRGB(255,255,255)
btn.TextColor3 = Color3.fromRGB(20,20,20)

Instance.new("UICorner", btn)

btn.MouseButton1Click:Connect(function()
    if clicked then return end
    clicked = true

    if box.Text == KEY then
        btn.Text = "✔ ĐÚNG KEY"
        btn.BackgroundColor3 = Color3.fromRGB(0,200,100)

        wait(1)
        gui:Destroy()

        loadstring(game:HttpGet(SCRIPT_LINK))()
    else
        btn.Text = "❌ SAI KEY"
        btn.BackgroundColor3 = Color3.fromRGB(255,80,80)

        wait(2)
        btn.Text = "🚀 XÁC NHẬN"
        btn.BackgroundColor3 = Color3.fromRGB(255,255,255)
        clicked = false
    end
end)
