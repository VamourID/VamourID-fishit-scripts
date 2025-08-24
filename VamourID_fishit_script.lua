local Rayfield = loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Rayfield/main/source"))()

local Window = Rayfield:CreateWindow({
    Name = "Fish It Ultimate",
    LoadingTitle = "Fish It Hub",
    LoadingSubtitle = "by Lynx",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "FishItHub",
        FileName = "Config"
    },
    KeySystem = false
})

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local HumanoidRootPart = LocalPlayer.Character:WaitForChild("HumanoidRootPart")

local Fishing = Window:CreateTab("🎣 Fishing")
Fishing:CreateToggle({Name="Auto Catch + Auto Fishing", CurrentValue=false, Callback=function(v) end})
Fishing:CreateToggle({Name="Auto Perfect", CurrentValue=false, Callback=function(v) end})
Fishing:CreateToggle({Name="Auto Amazing", CurrentValue=false, Callback=function(v) end})

local AutoSell = Window:CreateTab("💰 Auto Sell")
AutoSell:CreateToggle({Name="Auto Sell", CurrentValue=false, Callback=function(v) end})
AutoSell:CreateSlider({Name="Auto Sell Threshold", Range={1,100}, Increment=1, CurrentValue=50, Callback=function(v) end})

local PlayerSet = Window:CreateTab("⚙️ Player Set")
PlayerSet:CreateToggle({Name="Float on Water", CurrentValue=false, Callback=function(v) end})
PlayerSet:CreateToggle({Name="Trade No Delay", CurrentValue=false, Callback=function(v) end})
PlayerSet:CreateToggle({Name="Infinity Jump", CurrentValue=false, Callback=function(v) end})
PlayerSet:CreateToggle({Name="Unlimited Jump", CurrentValue=false, Callback=function(v) end})
PlayerSet:CreateSlider({Name="WalkSpeed", Range={16,200}, Increment=1, CurrentValue=16, Callback=function(v) LocalPlayer.Character.Humanoid.WalkSpeed=v end})

local PlayerTab = Window:CreateTab("👤 Player")
local selectedPlayer=nil
local dropdown=PlayerTab:CreateDropdown({Name="Select Player", Options={}, CurrentOption="", Callback=function(v) selectedPlayer=v end})
PlayerTab:CreateButton({Name="Refresh Player List", Callback=function()
    local names={}
    for _,p in ipairs(Players:GetPlayers()) do table.insert(names,p.Name) end
    dropdown:Set({Options=names, CurrentOption=names[1]})
end})
PlayerTab:CreateButton({Name="Teleport to Selected Player", Callback=function()
    if selectedPlayer then
        local target=Players:FindFirstChild(selectedPlayer)
        if target and target.Character then
            HumanoidRootPart.CFrame=target.Character.HumanoidRootPart.CFrame+Vector3.new(0,3,0)
        end
    end
end})

local Weather = Window:CreateTab("🌦️ Buy Weather")
Weather:CreateButton({Name="Cloud Spawn", Callback=function() end})
Weather:CreateButton({Name="Storm Spawn", Callback=function() end})
Weather:CreateButton({Name="Wind Spawn", Callback=function() end})
Weather:CreateButton({Name="Radiant Spawn", Callback=function() end})
Weather:CreateButton({Name="Snow Spawn", Callback=function() end})
Weather:CreateButton({Name="Shark Hunt Spawn", Callback=function() end})
Weather:CreateToggle({Name="Auto Buy Weather (No Shark Hunt)", CurrentValue=false, Callback=function(v) end})

local Teleport = Window:CreateTab("🗺️ Teleport")
local locations = {
    ["Coral Reefs"]=Vector3.new(-2945,66,2248),
    ["Kohana"]=Vector3.new(-645,16,606),
    ["Weather Machine"]=Vector3.new(-1535,2,1917),
    ["Lost Isle [Sisypuhus]"]=Vector3.new(-3703,-136,-1019),
    ["Winter Fest"]=Vector3.new(1616,4,3280),
    ["Esoteric Depths"]=Vector3.new(3214,-1303,1411),
    ["Tropical Grove"]=Vector3.new(-2047,6,3662),
    ["Stingray Shores"]=Vector3.new(2,4,2839),
    ["Lost Isle [Treasure Room]"]=Vector3.new(-3594,-285,-1635),
    ["Lost Isle [Lost Shore]"]=Vector3.new(-3672,70,-912),
    ["Kohana Volcano"]=Vector3.new(-512,24,191),
    ["Crater Island"]=Vector3.new(1019,20,5071),
}
for name,pos in pairs(locations) do
    Teleport:CreateButton({Name=name, Callback=function() HumanoidRootPart.CFrame=CFrame.new(pos) end})
end

local Event = Window:CreateTab("🎉 Event")
Event:CreateToggle({Name="Auto Farm Event", CurrentValue=false, Callback=function(v) end})
Event:CreateButton({Name="Refresh Event List", Callback=function() end})
Event:CreateButton({Name="Teleport to Event", Callback=function() end})

local Settings = Window:CreateTab("⚒️ Settings")
Settings:CreateButton({Name="Server Info", Callback=function() setclipboard(game.JobId) end})
Settings:CreateToggle({Name="Anti Lag/Low Texture", CurrentValue=false, Callback=function(v) end})
Settings:CreateToggle({Name="Anti AFK", CurrentValue=true, Callback=function(v)
    if v then
        LocalPlayer.Idled:Connect(function()
            game.VirtualUser:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
            task.wait(1)
            game.VirtualUser:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
        end)
    end
end})
Settings:CreateButton({Name="Rejoin Server", Callback=function() game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer) end})
Settings:CreateButton({Name="Buy Rod", Callback=function() end})
Settings:CreateButton({Name="Buy Bait", Callback=function() end})
Settings:CreateButton({Name="Spawn Boat", Callback=function() end})
