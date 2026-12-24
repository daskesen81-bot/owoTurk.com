local REPO = "https://raw.githubusercontent.com/thealicik/owoturk.com/main/"
local LINK = "https://direct-link.net/11242160/wNdvR8VCRNTX"

-- loader.lua  (istifadəçinin yapışdırdığı skript)
-- DƏYİŞ: USER hissəsini öz GitHub adınla əvəz et
local REPO = "https://raw.githubusercontent.com/USER/mm2-hub/main/"
-- DƏYİŞ: öz Linkvertise linkini yaz
local LINK = "https://linkvertise.com/SENIN_LINKIN"

local Players = game:GetService("Players")
local lp = Players.LocalPlayer

local function noCache()
    return tostring(os.time()) .. "_" .. tostring(math.random(100000, 999999))
end

local function fetch(name)
    local url = REPO .. name .. "?nocache=" .. noCache()
    local ok, result = pcall(game.HttpGet, game, url)
    if ok then
        return result
    end
    return nil
end

local function trim(s)
    return (s:gsub("^%s*(.-)%s*$", "%1"))
end

-- keys.txt-dən key yoxlayır
local function keyValid(userKey)
    local txt = fetch("keys.txt")
    if not txt then
        return false
    end
    for line in txt:gmatch("[^\r\n]+") do
        local k = trim(line)
        if k ~= "" and k == userKey then
            return true
        end
    end
    return false
end

-- Kiçik pəncərə yaradırıq
local gui = Instance.new("ScreenGui")
gui.Name = "MM2HubLoader"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = lp:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 340, 0, 160)
frame.Position = UDim2.new(0.5, -170, 0.5, -80)
frame.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
frame.BorderSizePixel = 0
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 34)
title.BackgroundTransparency = 1
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 20
title.Font = Enum.Font.GothamBold
title.Text = "MM2 Hub — Key"
title.Parent = frame

local box = Instance.new("TextBox")
box.Size = UDim2.new(1, -24, 0, 36)
box.Position = UDim2.new(0, 12, 0, 44)
box.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
box.TextColor3 = Color3.fromRGB(255, 255, 255)
box.PlaceholderText = "Key-i bura yapışdır (link: " .. LINK .. ")"
box.Text = ""
box.Parent = frame

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(1, -24, 0, 36)
btn.Position = UDim2.new(0, 12, 0, 88)
btn.BackgroundColor3 = Color3.fromRGB(70, 120, 255)
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.Font = Enum.Font.GothamBold
btn.TextSize = 16
btn.Text = "YOXLA"
btn.Parent = frame

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -24, 0, 24)
status.Position = UDim2.new(0, 12, 0, 128)
status.BackgroundTransparency = 1
status.TextColor3 = Color3.fromRGB(180, 180, 190)
status.TextSize = 14
status.Text = ""
status.Parent = frame

local function tryKey()
    local key = trim(box.Text)
    if key == "" then
        status.Text = "Key boşdur"
        return
    end
    status.Text = "Yoxlanılır..."
    if keyValid(key) then
        status.Text = "Key doğrudur, yüklənir..."
        local src = fetch("main.lua")
        if not src then
            status.Text = "main.lua yüklənmədi"
            return
        end
        local fn, err = loadstring(src, "MM2HubMain")
        if fn then
            fn()
            gui:Destroy()
        else
            status.Text = "Xəta: " .. tostring(err)
        end
    else
        status.Text = "Key yanlışdır! Link: " .. LINK
    end
end

btn.MouseButton1Click:Connect(tryKey)
box.FocusLost:Connect(function(enter)
    if enter then
        tryKey()
    end
end)

print("[MM2Hub] Loader hazırdır")
