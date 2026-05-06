local GxXit = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local UICorner = Instance.new("UICorner")
local TopBar = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local Subtitle = Instance.new("TextLabel")
local HideBtn = Instance.new("TextButton")
local Content = Instance.new("ScrollingFrame")
local UIList = Instance.new("UIListLayout")

GxXit.Name = "GxXit_Fix"
GxXit.Parent = game:GetService("CoreGui")
GxXit.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

MainFrame.Name = "MainFrame"
MainFrame.Parent = GxXit
MainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
MainFrame.Position = UDim2.new(0.5, -110, 0.5, -125)
MainFrame.Size = UDim2.new(0, 220, 0, 250)
MainFrame.Active = true
MainFrame.Draggable = true

UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = MainFrame

TopBar.Name = "TopBar"
TopBar.Parent = MainFrame
TopBar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
TopBar.Size = UDim2.new(1, 0, 0, 40)

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 8)
TopCorner.Parent = TopBar

Title.Parent = TopBar
Title.Text = "GxXit | Hide and Seek"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 14
Title.Font = Enum.Font.GothamBold
Title.Position = UDim2.new(0, 10, 0, 5)
Title.Size = UDim2.new(0, 150, 0, 20)
Title.TextXAlignment = Enum.TextXAlignment.Left

Subtitle.Parent = TopBar
Subtitle.Text = "Rscript : GxGrafix"
Subtitle.TextColor3 = Color3.fromRGB(180, 180, 180)
Subtitle.TextSize = 10
Subtitle.Font = Enum.Font.Gotham
Subtitle.Position = UDim2.new(0, 10, 0, 22)
Subtitle.Size = UDim2.new(0, 150, 0, 10)
Subtitle.TextXAlignment = Enum.TextXAlignment.Left

HideBtn.Parent = TopBar
HideBtn.Name = "HideButton"
HideBtn.Text = "_"
HideBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
HideBtn.Position = UDim2.new(1, -35, 0, 8)
HideBtn.Size = UDim2.new(0, 25, 0, 25)
HideBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
HideBtn.Font = Enum.Font.GothamBold
HideBtn.ZIndex = 10

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 5)
btnCorner.Parent = HideBtn

Content.Name = "Content"
Content.Parent = MainFrame
Content.BackgroundTransparency = 1
Content.Position = UDim2.new(0, 5, 0, 45)
Content.Size = UDim2.new(1, -10, 1, -55)
Content.CanvasSize = UDim2.new(0, 0, 1.5, 0)
Content.ScrollBarThickness = 3

UIList.Parent = Content
UIList.Padding = UDim.new(0, 5)
UIList.HorizontalAlignment = Enum.HorizontalAlignment.Center

local function AddButton(txt, func)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 200, 0, 35)
    b.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    b.Text = txt
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.Font = Enum.Font.Gotham
    b.TextSize = 13
    b.Parent = Content
    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0, 6)
    bc.Parent = b
    b.MouseButton1Click:Connect(func)
end

HideBtn.MouseButton1Click:Connect(function()
    Content.Visible = not Content.Visible
    if Content.Visible then
        MainFrame:TweenSize(UDim2.new(0, 220, 0, 250), "Out", "Quad", 0.3, true)
    else
        MainFrame:TweenSize(UDim2.new(0, 220, 0, 40), "Out", "Quad", 0.3, true)
    end
end)

local Player = game.Players.LocalPlayer
local Noclip = false
local InfJump = false

AddButton("Invisible", function()
    if Player.Character and Player.Character:FindFirstChild("LowerTorso") then
        Player.Character.LowerTorso.Root:Destroy()
    end
end)

AddButton("Noclip", function()
    Noclip = not Noclip
    game:GetService("RunService").Stepped:Connect(function()
        if Noclip and Player.Character then
            for _, v in pairs(Player.Character:GetDescendants()) do
                if v:IsA("BasePart") then v.CanCollide = false end
            end
        end
    end)
end)

AddButton("Infinity Jump", function()
    InfJump = not InfJump
    game:GetService("UserInputService").JumpRequest:Connect(function()
        if InfJump and Player.Character then
            Player.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
        end
    end)
end)

AddButton("Bypass Seeker", function()
    local old; old = hookmetamethod(game, "__namecall", function(self, ...)
        if getnamecallmethod() == "FireServer" and self.Name == "BecomeSeeker" then return nil end
        return old(self, ...)
    end)
end)

local function MakeESP(target, color)
    if target.Character and not target.Character:FindFirstChild("GxESP") then
        local high = Instance.new("Highlight", target.Character)
        high.Name = "GxESP"
        high.FillColor = color
        high.OutlineColor = Color3.new(1,1,1)
        high.FillTransparency = 0.5
    end
end

AddButton("Eye Seeker (Red)", function()
    spawn(function()
        while wait(1) do
            for _, p in pairs(game.Players:GetPlayers()) do
                if p.Character and p.Character:FindFirstChild("S_Highlight") then
                    MakeESP(p, Color3.fromRGB(255, 0, 0))
                end
            end
        end
    end)
end)

AddButton("Eye All User", function()
    spawn(function()
        while wait(1) do
            for _, p in pairs(game.Players:GetPlayers()) do
                if p ~= Player and p.Character then
                    if p.Character:FindFirstChild("S_Highlight") then
                        MakeESP(p, Color3.fromRGB(255, 0, 0))
                    else
                        MakeESP(p, Color3.fromRGB(0, 150, 255))
                    end
                end
            end
        end
    end)
end)
