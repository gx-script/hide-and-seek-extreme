local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local UICorner = Instance.new("UICorner")
local TopBar = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local Subtitle = Instance.new("TextLabel")
local CloseBtn = Instance.new("TextButton")
local Content = Instance.new("ScrollingFrame")
local UIListLayout = Instance.new("UIListLayout")

ScreenGui.Name = "GxXit_UI"
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.Position = UDim2.new(0.5, -125, 0.5, -150)
MainFrame.Size = UDim2.new(0, 250, 0, 320)
MainFrame.Active = true
MainFrame.Draggable = true

UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainFrame

TopBar.Name = "TopBar"
TopBar.Parent = MainFrame
TopBar.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
TopBar.Size = UDim2.new(1, 0, 0, 40)

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 10)
TopCorner.Parent = TopBar

Title.Parent = TopBar
Title.Text = "GxXit | Hide and Seek"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 16
Title.Font = Enum.Font.GothamBold
Title.Position = UDim2.new(0, 10, 0, 5)
Title.Size = UDim2.new(0, 150, 0, 20)
Title.TextXAlignment = Enum.TextXAlignment.Left

Subtitle.Parent = TopBar
Subtitle.Text = "Rscript : GxGrafix"
Subtitle.TextColor3 = Color3.fromRGB(150, 150, 150)
Subtitle.TextSize = 10
Subtitle.Font = Enum.Font.Gotham
Subtitle.Position = UDim2.new(0, 10, 0, 22)
Subtitle.Size = UDim2.new(0, 150, 0, 10)
Subtitle.TextXAlignment = Enum.TextXAlignment.Left

CloseBtn.Parent = TopBar
CloseBtn.Text = "X"
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.Position = UDim2.new(1, -30, 0, 10)
CloseBtn.Size = UDim2.new(0, 20, 0, 20)
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Callback = function() ScreenGui:Destroy() end
local CBCorner = Instance.new("UICorner")
CBCorner.CornerRadius = UDim.new(0, 5)
CBCorner.Parent = CloseBtn
CloseBtn.MouseButton1Click:Connect(function() ScreenGui.Enabled = not ScreenGui.Enabled end)

Content.Parent = MainFrame
Content.BackgroundTransparency = 1
Content.Position = UDim2.new(0, 5, 0, 45)
Content.Size = UDim2.new(1, -10, 1, -50)
Content.ScrollBarThickness = 2

UIListLayout.Parent = Content
UIListLayout.Padding = UDim.new(0, 5)

local function CreateButton(txt, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, 0, 0, 35)
    Btn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    Btn.Text = txt
    Btn.TextColor3 = Color3.fromRGB(220, 220, 220)
    Btn.Font = Enum.Font.Gotham
    Btn.TextSize = 14
    Btn.Parent = Content
    local BC = Instance.new("UICorner")
    BC.CornerRadius = UDim.new(0, 6)
    BC.Parent = Btn
    Btn.MouseButton1Click:Connect(callback)
end

local Player = game.Players.LocalPlayer
local InfJump = false
local Noclip = false

CreateButton("Invisible", function()
    if Player.Character then
        Player.Character.LowerTorso.Root:Destroy()
    end
end)

CreateButton("Noclip", function()
    Noclip = not Noclip
    game:GetService("RunService").Stepped:Connect(function()
        if Noclip and Player.Character then
            for _, v in pairs(Player.Character:GetDescendants()) do
                if v:IsA("BasePart") then v.CanCollide = false end
            end
        end
    end)
end)

CreateButton("Infinity Jump", function()
    InfJump = not InfJump
    game:GetService("UserInputService").JumpRequest:Connect(function()
        if InfJump then Player.Character.Humanoid:ChangeState("Jumping") end
    end)
end)

CreateButton("Bypass Seeker", function()
    local old; old = hookmetamethod(game, "__namecall", function(self, ...)
        if getnamecallmethod() == "FireServer" and self.Name == "BecomeSeeker" then return nil end
        return old(self, ...)
    end)
end)

local function AddESP(p, color)
    if p.Character and not p.Character:FindFirstChild("GxESP") then
        local highlight = Instance.new("Highlight", p.Character)
        highlight.Name = "GxESP"
        highlight.FillColor = color
        highlight.OutlineColor = Color3.new(1,1,1)
    end
end

CreateButton("Eye Seeker (Red)", function()
    while task.wait(1) do
        for _, v in pairs(game.Players:GetPlayers()) do
            if v.Character and v.Character:FindFirstChild("S_Highlight") then
                AddESP(v, Color3.new(1, 0, 0))
            end
        end
    end
end)

CreateButton("Eye All User (Blue/Red)", function()
    while task.wait(1) do
        for _, v in pairs(game.Players:GetPlayers()) do
            if v ~= Player and v.Character then
                if v.Character:FindFirstChild("S_Highlight") then
                    AddESP(v, Color3.new(1, 0, 0))
                else
                    AddESP(v, Color3.new(0, 0, 1))
                end
            end
        end
    end
end)
