local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "GxXit | Hide and Seek Extreme",
   LoadingTitle = "Rscript : GxGrafix",
   LoadingSubtitle = "by GxGrafix",
   Theme = "DarkBlue", 
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "GxXitConfig",
      FileName = "GxXit_Script"
   },
   KeySystem = false
})

Window:ModifyTheme({
    ["AccentColor"] = Color3.fromRGB(100, 100, 100),
    ["BackgroundColor"] = Color3.fromRGB(30, 30, 30),
    ["TextColor"] = Color3.fromRGB(200, 200, 200),
    ["TopBarColor"] = Color3.fromRGB(45, 45, 45),
    ["SelectedItemColor"] = Color3.fromRGB(60, 60, 60)
})

local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local NoclipEnabled = false
local InfJumpEnabled = false

local function CreateESP(targetPlayer, color)
    if targetPlayer.Character and not targetPlayer.Character:FindFirstChild("GxESP") then
        local Highlight = Instance.new("Highlight")
        Highlight.Name = "GxESP"
        Highlight.Parent = targetPlayer.Character
        Highlight.FillColor = color
        Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        Highlight.FillTransparency = 0.5
    end
end

local function RemoveESP(targetPlayer)
    if targetPlayer.Character and targetPlayer.Character:FindFirstChild("GxESP") then
        targetPlayer.Character.GxESP:Destroy()
    end
end

local MainTab = Window:CreateTab("Movement", 4483362458)

MainTab:CreateToggle({
   Name = "Invisible",
   CurrentValue = false,
   Callback = function(Value)
      if Value then
          Character.LowerTorso.Root:Destroy()
      else
          Rayfield:Notify({Title = "Info", Content = "Reset character to be visible", Duration = 3})
      end
   end,
})

MainTab:CreateToggle({
   Name = "Noclip",
   CurrentValue = false,
   Callback = function(Value)
      NoclipEnabled = Value
      game:GetService("RunService").Stepped:Connect(function()
          if NoclipEnabled and Character then
              for _, v in pairs(Character:GetDescendants()) do
                  if v:IsA("BasePart") then v.CanCollide = false end
              end
          end
      end)
   end,
})

MainTab:CreateToggle({
   Name = "Infinite Jump",
   CurrentValue = false,
   Callback = function(Value)
      InfJumpEnabled = Value
      game:GetService("UserInputService").JumpRequest:Connect(function()
          if InfJumpEnabled then
              Humanoid:ChangeState("Jumping")
          end
      end)
   end,
})

local VisualTab = Window:CreateTab("Eye Visual", 4483362458)

VisualTab:CreateToggle({
   Name = "Eye Seeker (Red)",
   CurrentValue = false,
   Callback = function(Value)
      _G.EyeSeeker = Value
      while _G.EyeSeeker do
          task.wait(1)
          for _, p in pairs(game.Players:GetPlayers()) do
              if p.Character and p.Character:FindFirstChild("S_Highlight") or p.Name == "Seeker" then
                  CreateESP(p, Color3.fromRGB(255, 0, 0))
              end
          end
      end
   end,
})

VisualTab:CreateToggle({
   Name = "Eye All User (Blue/Red)",
   CurrentValue = false,
   Callback = function(Value)
      _G.EyeAll = Value
      if not Value then
          for _, p in pairs(game.Players:GetPlayers()) do RemoveESP(p) end
      end
      while _G.EyeAll do
          task.wait(1)
          for _, p in pairs(game.Players:GetPlayers()) do
              if p ~= Player and p.Character then
                  if p.Character:FindFirstChild("S_Highlight") then
                      CreateESP(p, Color3.fromRGB(255, 0, 0))
                  else
                      CreateESP(p, Color3.fromRGB(0, 0, 255))
                  end
              end
          end
      end
   end,
})

local BypassTab = Window:CreateTab("Bypass", 4483362458)

BypassTab:CreateButton({
   Name = "Bypass Seeker",
   Callback = function()
       Rayfield:Notify({Title = "GxXit", Content = "Bypass Active: Anti-Seeker Mode", Duration = 5})
       local old; old = hookmetamethod(game, "__namecall", function(self, ...)
           local method = getnamecallmethod()
           if method == "FireServer" and self.Name == "BecomeSeeker" then
               return nil
           end
           return old(self, ...)
       end)
   end,
})
