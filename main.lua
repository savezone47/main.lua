local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Mickey Hub",
   LoadingTitle = "Mickey Hub",
   LoadingSubtitle = "by savezone47",

   ConfigurationSaving = {
      Enabled = true,
      FolderName = "MickeyHub",
      FileName = "Config"
   },

   KeySystem = true,

   KeySettings = {
      Title = "Mickey Hub",
      Subtitle = "Key System",
      Note = "Key: mickey123",
      FileName = "MickeyKey",
      SaveKey = true,
      GrabKeyFromSite = false,
      Key = {"mickey123"}
   }
})

local MainTab = Window:CreateTab("Main", 4483362458)

MainTab:CreateButton({
   Name = "Test Notification",
   Callback = function()
      Rayfield:Notify({
         Title = "Mickey Hub",
         Content = "Working!",
         Duration = 4,
      })
   end,
})

MainTab:CreateSlider({
   Name = "WalkSpeed",
   Range = {16,200},
   Increment = 1,
   CurrentValue = 16,

   Callback = function(Value)
      game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
   end,
})
