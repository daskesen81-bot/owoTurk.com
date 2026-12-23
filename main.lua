-- main.lua
local Players = game:GetService("Players")
local lp = Players.LocalPlayer

local enabled = true
local COOLDOWN = 0.35

-- Coin adında bu sözlərdən biri olan hissələr toplanır.
-- Əgər skript coin tapmırsa, aşağıdakı DEBUG kodunu işə sal və adı dəqiqləşdir.
local COIN_KEYWORDS = {"coin"}

local function isCoin(obj)
    if not obj:IsA("BasePart") then
        return false
    end
    local n = obj.Name:lower()
    for _, kw in ipairs(COIN_KEYWORDS) do
        if n:find(kw, 1, true) then
            return true
        end
    end
    return false
end

-- Toggle düyməsi
local gui = Instance.new("ScreenGui")
gui.Name = "MM2HubFarm"
gui.ResetOnSpawn = false
gui.Parent = lp:WaitForChild("PlayerGui")

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0, 170, 0, 42)
btn.Position = UDim2.new(0, 12, 0, 12)
btn.BackgroundColor3 = Color3.fromRGB(40, 160, 70)
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.Font = Enum.Font.GothamBold
btn.TextSize = 15
btn.Text = "Coin Farm: ON"
btn.Parent = gui

btn.MouseButton1Click:Connect(function()
    enabled = not enabled
    btn.Text = enabled and "Coin Farm: ON" or "Coin Farm: OFF"
    btn.BackgroundColor3 = enabled
        and Color3.fromRGB(40, 160, 70)
        or Color3.fromRGB(120, 40, 40)
end)

-- Əsas dövr
task.spawn(function()
    while true do
        task.wait(COOLDOWN)
        if enabled then
            local char = lp.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then
                for _, obj in ipairs(workspace:GetDescendants()) do
                    if isCoin(obj) then
                        hrp.CFrame = obj.CFrame + Vector3.new(0, 3, 0)
                        break
                    end
                end
            end
        end
    end
end)

print("[MM2Hub] Coin farm aktivdir")
