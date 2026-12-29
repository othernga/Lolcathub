-- LOLCAT HUB REMADE v1.3.3 - KEY SYSTEM + BREAK IN TAB + PLAYER + ENTITY + ITEM ESP
-- Install as a LocalScript in StarterPlayer > StarterPlayerScripts
-- Designed for your own Roblox Studio experience. No executor APIs.

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local StarterGui = game:GetService("StarterGui")

local player = Players.LocalPlayer
if not player then return end

-- Supported experience check: LOLCAT HUB only starts in the configured game.
local SUPPORTED_PLACE_ID = 6516141723
local BREAK_IN_PLACE_ID = 3851622790
local DISCORD_INVITE = "https://discord.gg/bWcCtPNCr"
local isBreakIn = game.PlaceId == BREAK_IN_PLACE_ID
local isLolcatGame = game.PlaceId == SUPPORTED_PLACE_ID
if not isLolcatGame and not isBreakIn then
    local notice = Instance.new("BindableFunction")
    notice.OnInvoke = function()
        notice:Destroy()
    end

    local message = "Only the LOLCAT HUB supported game is supported right now, sorry! :)\nDiscord: " .. DISCORD_INVITE
    task.spawn(function()
        for _ = 1, 10 do
            local ok = pcall(function()
                StarterGui:SetCore("SendNotification", {
                    Title = "LOLCAT HUB | Unsupported Game",
                    Text = message,
                    Duration = 10,
                    Button1 = "OK",
                    Callback = notice,
                })
            end)
            if ok then return end
            task.wait(1)
        end
        warn("[LOLCAT HUB] Unsupported game. " .. message)
        notice:Destroy()
    end)
    return
end

local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("LolcatHubRemade")
if old then old:Destroy() end

local themes = {
    Purple = Color3.fromRGB(125, 82, 205), Pink = Color3.fromRGB(225, 92, 160),
    Red = Color3.fromRGB(210, 70, 75), Orange = Color3.fromRGB(225, 135, 55),
    Yellow = Color3.fromRGB(220, 190, 65), Green = Color3.fromRGB(75, 165, 105),
    Mint = Color3.fromRGB(75, 190, 165), Cyan = Color3.fromRGB(65, 175, 205),
    Blue = Color3.fromRGB(65, 120, 215), Navy = Color3.fromRGB(55, 75, 135),
    White = Color3.fromRGB(205, 205, 215), Black = Color3.fromRGB(85, 85, 100),
}
local accent = themes.Purple
local background = Color3.fromRGB(22, 22, 30)
local panelColor = Color3.fromRGB(31, 31, 43)
local textColor = Color3.fromRGB(245, 245, 250)
local mutedColor = Color3.fromRGB(175, 175, 190)

local gui = Instance.new("ScreenGui")
gui.Name = "LolcatHubRemade"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local function corner(object, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 9)
    c.Parent = object
    return c
end

local function stroke(object, color, transparency)
    local s = Instance.new("UIStroke")
    s.Color = color or accent
    s.Transparency = transparency or 0.25
    s.Thickness = 1
    s.Parent = object
    return s
end

local function make(className, props, parent)
    local obj = Instance.new(className)
    for key, value in pairs(props or {}) do obj[key] = value end
    obj.Parent = parent
    return obj
end

local function label(parent, text, size, color, bold)
    return make("TextLabel", {
        BackgroundTransparency = 1, Text = text, TextColor3 = color or textColor,
        Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham,
        TextSize = size or 14, TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center, Size = UDim2.new(1, 0, 0, 24),
    }, parent)
end

local function button(parent, text, callback, height)
    local b = make("TextButton", {
        AutoButtonColor = true, BackgroundColor3 = panelColor, BorderSizePixel = 0,
        Text = text, TextColor3 = textColor, Font = Enum.Font.GothamSemibold,
        TextSize = 13, Size = UDim2.new(1, 0, 0, height or 36),
    }, parent)
    corner(b, 8); stroke(b, accent, 0.55)
    b.Activated:Connect(function()
        if callback then callback(b) end
    end)
    return b
end

local function textBox(parent, placeholder, defaultText)
    local t = make("TextBox", {
        BackgroundColor3 = Color3.fromRGB(39, 39, 53), BorderSizePixel = 0,
        Text = defaultText or "", PlaceholderText = placeholder or "Type here...",
        PlaceholderColor3 = mutedColor, TextColor3 = textColor,
        Font = Enum.Font.Gotham, TextSize = 13, ClearTextOnFocus = false,
        Size = UDim2.new(1, 0, 0, 36), TextXAlignment = Enum.TextXAlignment.Left,
    }, parent)
    corner(t, 8)
    local padding = Instance.new("UIPadding")
    padding.PaddingLeft = UDim.new(0, 10); padding.PaddingRight = UDim.new(0, 10); padding.Parent = t
    return t
end

local main = make("Frame", {
    Name = "Main", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.new(0, 650, 0, 420), BackgroundColor3 = background,
    BorderSizePixel = 0,
}, gui)
main.Size = UDim2.new(0.92, 0, 0.78, 0)
main.ClipsDescendants = true
corner(main, 14); stroke(main, accent, 0.12)

local sizeLimit = Instance.new("UISizeConstraint")
sizeLimit.MinSize = Vector2.new(300, 300)
sizeLimit.MaxSize = Vector2.new(760, 560)
sizeLimit.Parent = main

local top = make("Frame", {BackgroundColor3 = Color3.fromRGB(27, 27, 38), BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 48)}, main)
corner(top, 14)
local title = label(top, "  LOLCAT HUB  |  REMADE v1.3.3", 16, textColor, true)
title.Size = UDim2.new(1, -95, 1, 0)
local close = make("TextButton", {Text = "×", Font = Enum.Font.GothamBold, TextSize = 25, TextColor3 = textColor, BackgroundTransparency = 1, Size = UDim2.new(0, 42, 1, 0), Position = UDim2.new(1, -45, 0, 0)}, top)
local minimize = make("TextButton", {Text = "—", Font = Enum.Font.GothamBold, TextSize = 20, TextColor3 = textColor, BackgroundTransparency = 1, Size = UDim2.new(0, 38, 1, 0), Position = UDim2.new(1, -83, 0, 0)}, top)

local sidebar = make("ScrollingFrame", {BackgroundColor3 = Color3.fromRGB(26, 26, 37), BorderSizePixel = 0, Position = UDim2.new(0, 0, 0, 48), Size = UDim2.new(0, 112, 1, -48), CanvasSize = UDim2.new(), ScrollBarThickness = 3, AutomaticCanvasSize = Enum.AutomaticSize.Y}, main)
local sideLayout = Instance.new("UIListLayout"); sideLayout.Padding = UDim.new(0, 5); sideLayout.SortOrder = Enum.SortOrder.LayoutOrder; sideLayout.Parent = sidebar
local sidePad = Instance.new("UIPadding"); sidePad.PaddingTop = UDim.new(0, 9); sidePad.PaddingLeft = UDim.new(0, 7); sidePad.PaddingRight = UDim.new(0, 7); sidePad.Parent = sidebar

local content = make("Frame", {BackgroundTransparency = 1, Position = UDim2.new(0, 122, 0, 58), Size = UDim2.new(1, -132, 1, -68)}, main)
local pages, tabButtons = {}, {}
local currentPage
local function newPage(name)
    local page = make("ScrollingFrame", {Name = name, BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 4, Visible = false}, content)
    local list = Instance.new("UIListLayout"); list.Padding = UDim.new(0, 8); list.SortOrder = Enum.SortOrder.LayoutOrder; list.Parent = page
    local pad = Instance.new("UIPadding"); pad.PaddingRight = UDim.new(0, 7); pad.PaddingBottom = UDim.new(0, 8); pad.Parent = page
    pages[name] = page
    local tab = make("TextButton", {Text = name, Font = Enum.Font.GothamSemibold, TextSize = 12, TextColor3 = textColor, BackgroundColor3 = panelColor, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 34)}, sidebar)
    corner(tab, 7); tabButtons[name] = tab
    tab.Activated:Connect(function()
        for pageName, p in pairs(pages) do p.Visible = pageName == name end
        for tabName, t in pairs(tabButtons) do t.BackgroundColor3 = tabName == name and accent or panelColor end
        currentPage = name
    end)
    return page
end

local function section(parent, text)
    local l = label(parent, text, 15, accent, true); l.Size = UDim2.new(1, 0, 0, 28); return l
end
local function note(parent, text)
    local l = label(parent, text, 12, mutedColor, false); l.TextWrapped = true; l.AutomaticSize = Enum.AutomaticSize.Y; l.Size = UDim2.new(1, 0, 0, 30); return l
end

local reopenButton
local pageMain = newPage("Main")
section(pageMain, "Welcome back")
note(pageMain, "LOLCAT HUB has been rebuilt with a simpler UI foundation. This version is intended for your own Roblox Studio experience.")
local statusLabel = label(pageMain, "Status: Ready", 13, Color3.fromRGB(120, 220, 150), true)
button(pageMain, "Minimize panel", function() main.Visible = false; reopenButton.Visible = true end)
button(pageMain, "Reset character", function() if player.Character then local h = player.Character:FindFirstChildOfClass("Humanoid"); if h then h.Health = 0 end end end)

local pageGames = newPage("Games")
section(pageGames, "Game selector")
note(pageGames, "Choose a game to browse its info category. This selector does not modify other games.")
local gameInfo = label(pageGames, "Selected: DOORS", 13, textColor, true)
for _, gameName in ipairs({"DOORS", "Pressure", "Grace", "Natural Disaster Survival", "Apeirophobia", "Piggy"}) do
    button(pageGames, gameName, function() gameInfo.Text = "Selected: " .. gameName end)
end

local pageSearch = newPage("Search")
section(pageSearch, "Entity / event search")
note(pageSearch, "Search the built-in sample encyclopedia. Results are informational.")
local searchBox = textBox(pageSearch, "Search entities, aliases, or events...")
local searchResults = make("Frame", {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 10)}, pageSearch)
searchResults.AutomaticSize = Enum.AutomaticSize.Y
local resultLayout = Instance.new("UIListLayout"); resultLayout.Padding = UDim.new(0, 6); resultLayout.Parent = searchResults
local encyclopedia = {
    {name="Rush", game="DOORS", description="A fast-moving threat associated with lights flickering."},
    {name="Ambush", game="DOORS", description="A threat known for passing through an area more than once."},
    {name="Eyes", game="DOORS", description="An entity that players should avoid looking directly at."},
    {name="Stems", game="DOORS", alias="Balls", description="Alias entry: Balls. Notification text: Balls."},
    {name="Screech", game="DOORS", description="A threat associated with dark rooms."},
    {name="Blitz", game="Pressure", description="A hostile entity entry for the Pressure encyclopedia."},
    {name="Searchlights", game="Pressure", description="A major threat entry for the Pressure encyclopedia."},
    {name="Fake Door", game="Grace", description="A Grace encyclopedia entry."},
    {name="Tornado", game="Natural Disaster Survival", description="A natural disaster event."},
    {name="Meteor Shower", game="Natural Disaster Survival", description="A natural disaster event."},
    {name="Flood", game="Natural Disaster Survival", description="A natural disaster event."},
    {name="Figure", game="Piggy", description="A Piggy character encyclopedia entry."},
}
local function refreshSearch()
    for _, child in ipairs(searchResults:GetChildren()) do if child:IsA("GuiObject") then child:Destroy() end end
    local query = string.lower(searchBox.Text)
    local count = 0
    for _, entry in ipairs(encyclopedia) do
        local haystack = string.lower(entry.name .. " " .. (entry.alias or "") .. " " .. entry.game .. " " .. entry.description)
        if query == "" or string.find(haystack, query, 1, true) then
            count += 1
            local card = make("Frame", {BackgroundColor3 = panelColor, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 62)}, searchResults)
            corner(card, 8)
            local name = label(card, entry.name .. (entry.alias and ("  (alias: " .. entry.alias .. ")") or ""), 13, textColor, true)
            name.Position = UDim2.new(0, 9, 0, 3); name.Size = UDim2.new(1, -18, 0, 22)
            local desc = label(card, entry.game .. " • " .. entry.description, 11, mutedColor, false)
            desc.Position = UDim2.new(0, 9, 0, 27); desc.Size = UDim2.new(1, -18, 0, 30); desc.TextWrapped = true
        end
    end
    if count == 0 then note(searchResults, "No matches found.") end
end
searchBox:GetPropertyChangedSignal("Text"):Connect(refreshSearch)
refreshSearch()

local pageMorphs = newPage("Morphs")
section(pageMorphs, "Local appearance")
note(pageMorphs, "These recolors affect only your character locally in this experience. They do not change your saved avatar.")
local originalColors = {}
local function recolorCharacter(color)
    local character = player.Character
    if not character then return end
    for _, obj in ipairs(character:GetDescendants()) do
        if obj:IsA("BasePart") and obj.Name ~= "HumanoidRootPart" then
            if originalColors[obj] == nil then originalColors[obj] = obj.Color end
            obj.Color = color
        end
    end
end
button(pageMorphs, "Purple cat", function() recolorCharacter(Color3.fromRGB(145, 90, 210)) end)
button(pageMorphs, "Orange cat", function() recolorCharacter(Color3.fromRGB(230, 145, 65)) end)
button(pageMorphs, "Cyan cat", function() recolorCharacter(Color3.fromRGB(70, 200, 220)) end)
button(pageMorphs, "Reset colors", function() for part, color in pairs(originalColors) do if part and part.Parent then part.Color = color end end; originalColors = {} end)

local pageAdmin = newPage("Admin")
section(pageAdmin, "Local movement tools")
note(pageAdmin, "For testing your own place in Studio. These controls only affect your own character.")
local speedBox = textBox(pageAdmin, "WalkSpeed (example: 24)", "16")
local function humanoid() local c = player.Character; return c and c:FindFirstChildOfClass("Humanoid") end
button(pageAdmin, "Apply walk speed", function()
    local value = tonumber(speedBox.Text)
    if value and humanoid() then humanoid().WalkSpeed = math.clamp(value, 0, 100); statusLabel.Text = "Status: WalkSpeed set to " .. tostring(math.clamp(value, 0, 100)) else statusLabel.Text = "Status: Enter a valid number" end
end)
button(pageAdmin, "Reset walk speed", function() if humanoid() then humanoid().WalkSpeed = 16 end; speedBox.Text = "16" end)
local noclip = false
local noclipConnection
local savedCollision = {}
local noclipButton
local function setNoclip(enabled)
    noclip = enabled
    if noclipConnection then noclipConnection:Disconnect(); noclipConnection = nil end
    if enabled then
        noclipConnection = RunService.Stepped:Connect(function()
            local c = player.Character
            if c then
                for _, part in ipairs(c:GetDescendants()) do
                    if part:IsA("BasePart") then
                        if savedCollision[part] == nil then savedCollision[part] = part.CanCollide end
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        for part, wasCollidable in pairs(savedCollision) do
            if part and part.Parent then part.CanCollide = wasCollidable end
        end
        savedCollision = {}
    end
    if noclipButton then noclipButton.Text = "Noclip: " .. (enabled and "ON" or "OFF") end
end
noclipButton = button(pageAdmin, "Noclip: OFF", function() setNoclip(not noclip) end)

local flying, flyConnection = false, nil
local flyVelocity, flyGyro
local flyButton
local function stopFly()
    flying = false
    if flyConnection then flyConnection:Disconnect(); flyConnection = nil end
    if flyVelocity then flyVelocity:Destroy(); flyVelocity = nil end
    if flyGyro then flyGyro:Destroy(); flyGyro = nil end
    local h = humanoid(); if h then h.PlatformStand = false end
    if flyButton then flyButton.Text = "Fly: OFF" end
end
local function startFly()
    local c = player.Character; local root = c and c:FindFirstChild("HumanoidRootPart"); local h = humanoid()
    if not root or not h then statusLabel.Text = "Status: Character not ready"; return end
    flying = true; h.PlatformStand = false
    flyVelocity = Instance.new("BodyVelocity"); flyVelocity.MaxForce = Vector3.new(1e5, 1e5, 1e5); flyVelocity.Velocity = Vector3.zero; flyVelocity.Parent = root
    flyGyro = Instance.new("BodyGyro"); flyGyro.MaxTorque = Vector3.new(1e5, 1e5, 1e5); flyGyro.P = 1e4; flyGyro.Parent = root
    flyConnection = RunService.RenderStepped:Connect(function()
        if not flying or not root.Parent then stopFly(); return end
        local camera = workspace.CurrentCamera
        local move = Vector3.zero
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += camera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= camera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= camera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += camera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.yAxis end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then move -= Vector3.yAxis end
        flyVelocity.Velocity = move.Magnitude > 0 and move.Unit * 45 or Vector3.zero
        flyGyro.CFrame = camera.CFrame
    end)
    if flyButton then flyButton.Text = "Fly: ON" end
end
flyButton = button(pageAdmin, "Fly: OFF", function() if flying then stopFly() else startFly() end end)

local pageSpeedrun = newPage("Speedrun")
section(pageSpeedrun, "Speedrun timer")
local timerLabel = label(pageSpeedrun, "00:00.000", 26, textColor, true)
timerLabel.Size = UDim2.new(1, 0, 0, 48)
local timerRunning, timerStart, elapsed = false, 0, 0
local timerConnection
local function formatTime(seconds)
    local minutes = math.floor(seconds / 60)
    local secs = seconds - minutes * 60
    return string.format("%02d:%06.3f", minutes, secs)
end
local timerButton
local function updateTimerButton() if timerButton then timerButton.Text = timerRunning and "Stop timer" or "Start timer" end end
timerButton = button(pageSpeedrun, "Start timer", function()
    if timerRunning then elapsed = os.clock() - timerStart; timerRunning = false; if timerConnection then timerConnection:Disconnect(); timerConnection = nil end
    else timerStart = os.clock() - elapsed; timerRunning = true; timerConnection = RunService.Heartbeat:Connect(function() timerLabel.Text = formatTime(os.clock() - timerStart) end) end
    updateTimerButton()
end)
button(pageSpeedrun, "Split", function() if timerRunning then statusLabel.Text = "Split: " .. formatTime(os.clock() - timerStart) end end)
button(pageSpeedrun, "Reset timer", function() timerRunning = false; elapsed = 0; if timerConnection then timerConnection:Disconnect(); timerConnection = nil end; timerLabel.Text = "00:00.000"; updateTimerButton() end)

local pageThemes = newPage("Themes")
section(pageThemes, "Choose an accent color")
for name, color in pairs(themes) do
    button(pageThemes, name, function()
        accent = color
        for _, obj in ipairs(gui:GetDescendants()) do
            if obj:IsA("UIStroke") then obj.Color = accent end
            if obj:IsA("TextLabel") and obj.TextColor3 == themes.Purple then obj.TextColor3 = accent end
        end
        title.TextColor3 = textColor
        statusLabel.Text = "Status: Theme set to " .. name
    end)
end

local pageIdk = newPage("idk")
section(pageIdk, "Extra information")
note(pageIdk, "A little collection of useful test buttons and notes.")
button(pageIdk, "Show notification", function()
    pcall(function() StarterGui:SetCore("SendNotification", {Title="LOLCAT HUB", Text="meow :3", Duration=3}) end)
end)
button(pageIdk, "Highlight TrainingDummy", function()
    local dummy = workspace:FindFirstChild("TrainingDummy", true)
    if not dummy then statusLabel.Text = "Status: Add a Model named TrainingDummy to Workspace"; return end
    local h = dummy:FindFirstChildOfClass("Highlight") or Instance.new("Highlight")
    h.Name = "LolcatTrainingHighlight"; h.FillColor = accent; h.OutlineColor = Color3.new(1,1,1); h.Parent = dummy
    statusLabel.Text = "Status: TrainingDummy highlighted"
end)

local pageExtra = newPage("Extra")
section(pageExtra, "First-person mode")
note(pageExtra, "Toggle Roblox's built-in first-person camera mode. Press V to toggle it too.")
local firstPerson = false
local oldCameraMode = player.CameraMode
local firstPersonButton
local function setFirstPerson(enabled)
    firstPerson = enabled
    if enabled then
        oldCameraMode = player.CameraMode
        player.CameraMode = Enum.CameraMode.LockFirstPerson
    else
        player.CameraMode = oldCameraMode == Enum.CameraMode.LockFirstPerson and Enum.CameraMode.Classic or oldCameraMode
    end
    if firstPersonButton then firstPersonButton.Text = "First person: " .. (enabled and "ON" or "OFF") end
end
firstPersonButton = button(pageExtra, "First person: OFF", function() setFirstPerson(not firstPerson) end)

local pageSettings = newPage("Settings")
section(pageSettings, "Settings")
local fpsEnabled = true
local fpsLabel = make("TextLabel", {BackgroundColor3 = Color3.fromRGB(20,20,28), BackgroundTransparency = 0.15, BorderSizePixel = 0, Position = UDim2.new(1, -112, 0, 8), Size = UDim2.new(0, 104, 0, 27), Text = "FPS: --", TextColor3 = textColor, Font = Enum.Font.GothamBold, TextSize = 12, ZIndex = 10}, gui)
corner(fpsLabel, 7); stroke(fpsLabel, accent, 0.4)
button(pageSettings, "Toggle FPS counter", function() fpsEnabled = not fpsEnabled; fpsLabel.Visible = fpsEnabled end)
button(pageSettings, "Reset theme to purple", function() accent = themes.Purple; for _, obj in ipairs(gui:GetDescendants()) do if obj:IsA("UIStroke") then obj.Color = accent end end end)
button(pageSettings, "Reset movement", function() stopFly(); setNoclip(false); if humanoid() then humanoid().WalkSpeed = 16 end end)
button(pageSettings, "Reopen panel button", function() statusLabel.Text = "Status: Use the LOLCAT button on the screen to reopen the panel" end)

-- Optional Player ESP module. Protected so it cannot stop the main GUI from loading.
local espSetupOk, espSetupError = pcall(function()
    local pageESP = newPage("Player ESP")
    section(pageESP, "Player name tags")
    note(pageESP, "Developer name tags for players in your own experience. Tags do not show through walls.")

    local espEnabled = false
    local espTags = {}
    local espConnections = {}
    local espButton

    local function removeEsp(targetPlayer)
        local tag = espTags[targetPlayer]
        if tag then
            tag:Destroy()
            espTags[targetPlayer] = nil
        end
    end

    local function addEsp(targetPlayer, character)
        if not espEnabled or targetPlayer == player or not character then return end
        removeEsp(targetPlayer)
        local head = character:FindFirstChild("Head") or character:WaitForChild("Head", 5)
        if not head or not espEnabled or not head.Parent then return end

        local billboard = Instance.new("BillboardGui")
        billboard.Name = "LolcatPlayerTag"
        billboard.Adornee = head
        billboard.Size = UDim2.fromOffset(210, 44)
        billboard.StudsOffset = Vector3.new(0, 2.8, 0)
        billboard.AlwaysOnTop = false
        billboard.MaxDistance = 500
        billboard.Parent = playerGui

        local tagText = Instance.new("TextLabel")
        tagText.Name = "TagText"
        tagText.BackgroundTransparency = 1
        tagText.Size = UDim2.fromScale(1, 1)
        tagText.Font = Enum.Font.GothamBold
        tagText.TextSize = 13
        tagText.TextColor3 = accent
        tagText.TextStrokeColor3 = Color3.new(0, 0, 0)
        tagText.TextStrokeTransparency = 0.25
        tagText.TextWrapped = true
        tagText.Text = targetPlayer.DisplayName .. " (@" .. targetPlayer.Name .. ")"
        tagText.Parent = billboard
        espTags[targetPlayer] = billboard
    end

    local function refreshEsp()
        for targetPlayer in pairs(espTags) do removeEsp(targetPlayer) end
        for _, targetPlayer in ipairs(Players:GetPlayers()) do
            if targetPlayer ~= player and targetPlayer.Character then
                task.spawn(addEsp, targetPlayer, targetPlayer.Character)
            end
        end
    end

    local function setEsp(enabled)
        espEnabled = enabled
        if enabled then
            refreshEsp()
        else
            for targetPlayer in pairs(espTags) do removeEsp(targetPlayer) end
        end
        if espButton then espButton.Text = "Player ESP: " .. (enabled and "ON" or "OFF") end
        statusLabel.Text = "Status: Player ESP " .. (enabled and "enabled" or "disabled")
    end

    espButton = button(pageESP, "Player ESP: OFF", function()
        setEsp(not espEnabled)
    end)
    button(pageESP, "Refresh player tags", refreshEsp)

    local function watchPlayer(targetPlayer)
        if targetPlayer == player or espConnections[targetPlayer] then return end
        espConnections[targetPlayer] = targetPlayer.CharacterAdded:Connect(function(character)
            if espEnabled then task.spawn(addEsp, targetPlayer, character) end
        end)
    end

    for _, targetPlayer in ipairs(Players:GetPlayers()) do watchPlayer(targetPlayer) end
    local addedConnection = Players.PlayerAdded:Connect(watchPlayer)
    local removingConnection = Players.PlayerRemoving:Connect(function(targetPlayer)
        removeEsp(targetPlayer)
        local connection = espConnections[targetPlayer]
        if connection then connection:Disconnect(); espConnections[targetPlayer] = nil end
    end)

    local updateElapsed = 0
    local updateConnection = RunService.Heartbeat:Connect(function(dt)
        if not espEnabled then return end
        updateElapsed += dt
        if updateElapsed < 0.3 then return end
        updateElapsed = 0
        local myRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
        for targetPlayer, billboard in pairs(espTags) do
            local character = targetPlayer.Character
            local targetRoot = character and character:FindFirstChild("HumanoidRootPart")
            local tagText = billboard:FindFirstChild("TagText")
            if not targetRoot or not billboard.Parent then
                removeEsp(targetPlayer)
            elseif myRoot and tagText then
                local distance = (myRoot.Position - targetRoot.Position).Magnitude
                tagText.Text = targetPlayer.DisplayName .. " (@" .. targetPlayer.Name .. ")\n" .. math.floor(distance + 0.5) .. " studs"
                tagText.TextColor3 = accent
            end
        end
    end)

    gui.Destroying:Connect(function()
        addedConnection:Disconnect()
        removingConnection:Disconnect()
        updateConnection:Disconnect()
        for targetPlayer, connection in pairs(espConnections) do
            connection:Disconnect()
            removeEsp(targetPlayer)
        end
    end)
end)

if not espSetupOk then
    warn("[LOLCAT HUB] Player ESP failed to initialize: " .. tostring(espSetupError))
end

-- Entity ESP module for the user's own Roblox Studio experience.
-- Uses the exact entity instance names and icon asset IDs supplied by the user.
local pageEntityESP = newPage("Entity ESP")
section(pageEntityESP, "DOORS entity visualizer")
note(pageEntityESP, "Highlights matching entity instances with a box, name, icon, and distance in studs. Intended for your own Studio experience.")

local entityIcons = {
    RushMoving = "rbxassetid://10716032262",
    AmbushMoving = "rbxassetid://10110576663",
    A60 = "rbxassetid://12571092295",
    A120 = "rbxassetid://12711591665",
    BackdoorRush = "rbxassetid://16602023490",
    Eyes = "rbxassetid://10183704772",
    Lookman = "rbxassetid://10183704772",
    BackdoorLookman = "rbxassetid://16764872677",
    GloombatSwarm = "rbxassetid://79221203116470",
    Halt = "rbxassetid://11331795398",
    JeffTheKiller = "rbxassetid://94479432156278",
    GlitchRush = "rbxassetid://73859273102919",
    GlitchAmbush = "rbxassetid://88369678433359",
    SallyMoving = "rbxassetid://10840888070",
    MonumentEntity = "rbxassetid://88933556873017",
    Groundskeeper = "rbxassetid://114991380115557",
}

local entityEnabled = false
local entityRecords = {}
local entityUpdateElapsed = 0
local entityScanBusy = false
local entityToggleButton
local entityCountLabel

local function entityPart(object)
    if object:IsA("BasePart") then return object end
    if object:IsA("Model") then
        if object.PrimaryPart then return object.PrimaryPart end
        return object:FindFirstChildWhichIsA("BasePart", true)
    end
    return object:FindFirstChildWhichIsA("BasePart", true)
end

local function removeEntityESP(object)
    local record = entityRecords[object]
    if not record then return end
    if record.highlight then record.highlight:Destroy() end
    if record.billboard then record.billboard:Destroy() end
    entityRecords[object] = nil
end

local function addEntityESP(object)
    if not entityEnabled or entityRecords[object] or not entityIcons[object.Name] then return end
    if not object:IsA("Model") and not object:IsA("BasePart") then return end

    local part = entityPart(object)
    if not part then return end

    local highlight = Instance.new("Highlight")
    highlight.Name = "LolcatEntityHighlight"
    highlight.Adornee = object
    highlight.FillColor = accent
    highlight.OutlineColor = Color3.fromRGB(225, 205, 255)
    highlight.FillTransparency = 0.78
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Enabled = true
    highlight.Parent = object

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "LolcatEntityLabel"
    billboard.Adornee = part
    billboard.Size = UDim2.fromOffset(190, 48)
    billboard.StudsOffset = Vector3.new(0, 3.5, 0)
    billboard.AlwaysOnTop = true
    billboard.MaxDistance = 1000
    billboard.Enabled = true
    billboard.Parent = gui

    local icon = Instance.new("ImageLabel")
    icon.Name = "EntityIcon"
    icon.BackgroundTransparency = 1
    icon.Size = UDim2.fromOffset(30, 30)
    icon.Position = UDim2.new(0, 0, 0, 8)
    icon.Image = entityIcons[object.Name]
    icon.Parent = billboard

    local text = Instance.new("TextLabel")
    text.Name = "EntityText"
    text.BackgroundTransparency = 1
    text.Position = UDim2.new(0, 34, 0, 0)
    text.Size = UDim2.new(1, -34, 1, 0)
    text.Font = Enum.Font.GothamBold
    text.TextSize = 13
    text.TextColor3 = accent
    text.TextStrokeColor3 = Color3.new(0, 0, 0)
    text.TextStrokeTransparency = 0.15
    text.TextXAlignment = Enum.TextXAlignment.Left
    text.TextYAlignment = Enum.TextYAlignment.Center
    text.TextWrapped = true
    text.Parent = billboard

    entityRecords[object] = {
        part = part,
        highlight = highlight,
        billboard = billboard,
        text = text,
    }
end

local function refreshEntityESP()
    for object in pairs(entityRecords) do
        removeEntityESP(object)
    end
    if not entityEnabled then
        if entityCountLabel then entityCountLabel.Text = "Tracked entities: 0" end
        return
    end

    for _, object in ipairs(workspace:GetDescendants()) do
        if entityIcons[object.Name] then addEntityESP(object) end
    end

    local count = 0
    for _ in pairs(entityRecords) do count += 1 end
    if entityCountLabel then entityCountLabel.Text = "Tracked entities: " .. count end
end

local function setEntityESP(on)
    entityEnabled = on
    if entityToggleButton then
        entityToggleButton.Text = "Entity ESP: " .. (on and "ON" or "OFF")
    end
    if on then
        refreshEntityESP()
    else
        for object in pairs(entityRecords) do removeEntityESP(object) end
        if entityCountLabel then entityCountLabel.Text = "Tracked entities: 0" end
    end
    statusLabel.Text = "Status: Entity ESP " .. (on and "enabled" or "disabled")
end

entityToggleButton = button(pageEntityESP, "Entity ESP: OFF", function()
    setEntityESP(not entityEnabled)
end)
button(pageEntityESP, "Refresh entity scan", refreshEntityESP)
entityCountLabel = label(pageEntityESP, "Tracked entities: 0", 13, textColor, true)
entityCountLabel.Size = UDim2.new(1, 0, 0, 28)
note(pageEntityESP, "Supported: RushMoving, AmbushMoving, A60, A120, BackdoorRush, Eyes, Lookman, BackdoorLookman, GloombatSwarm, Halt, JeffTheKiller, GlitchRush, GlitchAmbush, SallyMoving, MonumentEntity, Groundskeeper.")

workspace.DescendantAdded:Connect(function(object)
    if not entityEnabled or not entityIcons[object.Name] then return end
    task.defer(function()
        if object.Parent and entityEnabled then
            -- Give a newly spawned model a moment to receive its parts.
            if not entityPart(object) then task.wait(0.15) end
            if object.Parent and entityEnabled then
                addEntityESP(object)
                local count = 0
                for _ in pairs(entityRecords) do count += 1 end
                if entityCountLabel then entityCountLabel.Text = "Tracked entities: " .. count end
            end
        end
    end)
end)

workspace.DescendantRemoving:Connect(function(object)
    if entityRecords[object] then
        removeEntityESP(object)
        local count = 0
        for _ in pairs(entityRecords) do count += 1 end
        if entityCountLabel then entityCountLabel.Text = "Tracked entities: " .. count end
    end
end)

local entityUpdateConnection = RunService.Heartbeat:Connect(function(dt)
    if not entityEnabled then return end
    entityUpdateElapsed += dt
    if entityUpdateElapsed < 0.15 then return end
    entityUpdateElapsed = 0

    local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    if not root then return end

    for object, record in pairs(entityRecords) do
        if not object.Parent or not record.part or not record.part.Parent then
            removeEntityESP(object)
        else
            local distance = (root.Position - record.part.Position).Magnitude
            record.text.Text = object.Name .. "\n" .. math.floor(distance + 0.5) .. " studs"
            record.text.TextColor3 = accent
            record.highlight.FillColor = accent
            record.highlight.Enabled = entityEnabled
            record.billboard.Enabled = entityEnabled
        end
    end
end)

gui.Destroying:Connect(function()
    if entityUpdateConnection then entityUpdateConnection:Disconnect() end
    for object in pairs(entityRecords) do removeEntityESP(object) end
end)


-- Item ESP module for the user's own Roblox Studio experience.
local pageItemESP = newPage("Item ESP")
section(pageItemESP, "DOORS item visualizer")
note(pageItemESP, "Highlights matching item instances with a name and distance in studs. Intended for your own Studio experience.")

local itemNames = {
    AbrahamHat = "Hat",
    LargeScrew = "Screw",
    KeyJewelry = "Jewerly Key",
    Leftovers = "Lunch Box",
    Haybale = "Haybale",
    WizardHat = "Wizard Hat",
    CandyBasket = "Candy Basket",
    BrokenHeadstone = "Broken Headstone",
    GiantGummyworm = "Giant Gummyworm",
    ChocolateCrate = "Crate of Chocolate",
    CandyBucket = "Candy Bucket",
    LargeCandyBag = "Large Candy Bag",
    SmallCauldron = "Small Cauldron",
    ObjectScanner = "Scanner",
    Drive = "Drive",
    DinkyLamp = "Lamp",
    BottleCrate = "18+ Bottles",
    GweenSodaPack = "Gween Soda Pack",
    BrokenMonitor = "Broken Monitor",
    JerryCan = "Jerry Can",
    SallyToyObtain = "Sally Toy",
    HoneyPot = "Honey Pot",
    FihFlakes = "Fih Food",
    SecretCD = "CD Disc",
    Pizza = "Pizza",
    PaperPlanePickup = "Paper Plane",
    Lighter = "Lighter",
    Flashlight = "Flashlight",
    Lockpick = "Lockpicks",
    Vitamins = "Vitamins",
    Bandage = "Bandage",
    StarVial = "Starlight Vial",
    StarBottle = "Starlight Bottle",
    StarJug = "Starlight Barrel",
    Shakelight = "Gummy Flashlight",
    Straplight = "Straplight",
    Bulklight = "Spotlight",
    Battery = "Battery",
    Candle = "Candle",
    Crucifix = "Crucifix",
    CrucifixWall = "Crucifix",
    Glowsticks = "Glowstick",
    SkeletonKey = "Skeleton Key",
    Candy = "Candy",
    ShieldMini = "Mini Shield Potion",
    ShieldBig = "Big Shield Potion",
    BandagePack = "Bandage Pack",
    BatteryPack = "Battery Pack",
    RiftCandle = "Moonlight Candle",
    LaserPointer = "Laser Pointer",
    HolyGrenade = "Holy Hand Grenade",
    Shears = "Shears",
    Smoothie = "Smoothie",
    Cheese = "Cheese",
    Bread = "Bread",
    AlarmClock = "Alarm Clock",
    RiftSmoothie = "Moonlight Smoothie",
    GweenSoda = "Gween Soda",
    GlitchCube = "Glitch Fragment",
    Scanner = "Tablet",
    Bomb = "Bomb",
    Knockbomb = "Knockbomb",
    Nanner = "Nanner",
    BigBomb = "Big Bomb",
    SnakeBox = "Hiding Box",
    GoldGun = "Golden Gun",
    StopSign = "Stop Sign",
    TipJar = "Tip Jar",
    Lantern = "Lantern",
    IronKey = "Iron Key",
    LotusPetal = "Lotus Petal",
    Compass = "Compass",
    LotusPetalPickup = "Lotus Petal",
    LanternLitItem = "Lantern",
    KeyIron = "Iron Key",
    IronKeyForCrypt = "Iron Key",
    LotusHolder = "Lotus Petal",
    Multitool = "Multitool",
    RiftJar = "Rift Jar",
    AloeVera = "Aloe Vera",
    Donut = "Donut",
    Lotus = "Lotus",
    BoxingGloves = "Boxing Gloves",
}

local itemEnabled = false
local itemRecords = {}
local itemUpdateElapsed = 0
local itemToggleButton
local itemCountLabel

local function itemPart(object)
    if object:IsA("BasePart") then return object end
    if object:IsA("Model") then
        if object.PrimaryPart then return object.PrimaryPart end
        return object:FindFirstChildWhichIsA("BasePart", true)
    end
    if object:IsA("Tool") then
        local handle = object:FindFirstChild("Handle")
        if handle and handle:IsA("BasePart") then return handle end
    end
    return object:FindFirstChildWhichIsA("BasePart", true)
end

local function removeItemESP(object)
    local record = itemRecords[object]
    if not record then return end
    if record.highlight then record.highlight:Destroy() end
    if record.billboard then record.billboard:Destroy() end
    itemRecords[object] = nil
end

local function addItemESP(object)
    if not itemEnabled or itemRecords[object] or not itemNames[object.Name] then return end
    if not (object:IsA("Model") or object:IsA("BasePart") or object:IsA("Tool")) then return end

    local part = itemPart(object)
    if not part then return end

    local highlight = Instance.new("Highlight")
    highlight.Name = "LolcatItemHighlight"
    highlight.Adornee = object
    highlight.FillColor = accent
    highlight.OutlineColor = Color3.fromRGB(225, 205, 255)
    highlight.FillTransparency = 0.78
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Parent = object

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "LolcatItemLabel"
    billboard.Adornee = part
    billboard.Size = UDim2.fromOffset(190, 42)
    billboard.StudsOffset = Vector3.new(0, 2.8, 0)
    billboard.AlwaysOnTop = true
    billboard.MaxDistance = 1000
    billboard.Parent = gui

    local text = Instance.new("TextLabel")
    text.Name = "ItemText"
    text.BackgroundTransparency = 1
    text.Size = UDim2.fromScale(1, 1)
    text.Font = Enum.Font.GothamBold
    text.TextSize = 13
    text.TextColor3 = accent
    text.TextStrokeColor3 = Color3.new(0, 0, 0)
    text.TextStrokeTransparency = 0.15
    text.TextXAlignment = Enum.TextXAlignment.Center
    text.TextYAlignment = Enum.TextYAlignment.Center
    text.TextWrapped = true
    text.Parent = billboard

    itemRecords[object] = {part = part, highlight = highlight, billboard = billboard, text = text}
end

local function refreshItemESP()
    for object in pairs(itemRecords) do
        removeItemESP(object)
    end
    if not itemEnabled then
        if itemCountLabel then itemCountLabel.Text = "Tracked items: 0" end
        return
    end

    for _, object in ipairs(workspace:GetDescendants()) do
        if itemNames[object.Name] then addItemESP(object) end
    end

    local count = 0
    for _ in pairs(itemRecords) do count += 1 end
    if itemCountLabel then itemCountLabel.Text = "Tracked items: " .. count end
end

local function setItemESP(on)
    itemEnabled = on
    if itemToggleButton then
        itemToggleButton.Text = "Item ESP: " .. (on and "ON" or "OFF")
    end
    if on then
        refreshItemESP()
    else
        for object in pairs(itemRecords) do removeItemESP(object) end
        if itemCountLabel then itemCountLabel.Text = "Tracked items: 0" end
    end
    statusLabel.Text = "Status: Item ESP " .. (on and "enabled" or "disabled")
end

itemToggleButton = button(pageItemESP, "Item ESP: OFF", function()
    setItemESP(not itemEnabled)
end)
button(pageItemESP, "Refresh item scan", refreshItemESP)
itemCountLabel = label(pageItemESP, "Tracked items: 0", 13, textColor, true)
itemCountLabel.Size = UDim2.new(1, 0, 0, 28)
note(pageItemESP, "Scans workspace descendants for the item instance names you supplied. Duplicate Leftovers entry was combined.")

workspace.DescendantAdded:Connect(function(object)
    if not itemEnabled or not itemNames[object.Name] then return end
    task.defer(function()
        if object.Parent and itemEnabled then
            if not itemPart(object) then task.wait(0.15) end
            if object.Parent and itemEnabled then
                addItemESP(object)
                local count = 0
                for _ in pairs(itemRecords) do count += 1 end
                if itemCountLabel then itemCountLabel.Text = "Tracked items: " .. count end
            end
        end
    end)
end)

workspace.DescendantRemoving:Connect(function(object)
    if itemRecords[object] then
        removeItemESP(object)
        local count = 0
        for _ in pairs(itemRecords) do count += 1 end
        if itemCountLabel then itemCountLabel.Text = "Tracked items: " .. count end
    end
end)

local itemUpdateConnection = RunService.Heartbeat:Connect(function(dt)
    if not itemEnabled then return end
    itemUpdateElapsed += dt
    if itemUpdateElapsed < 0.2 then return end
    itemUpdateElapsed = 0

    local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    if not root then return end

    for object, record in pairs(itemRecords) do
        if not object.Parent or not record.part or not record.part.Parent then
            removeItemESP(object)
        else
            local distance = (root.Position - record.part.Position).Magnitude
            record.text.Text = (itemNames[object.Name] or object.Name) .. "\n" .. math.floor(distance + 0.5) .. " studs"
            record.text.TextColor3 = accent
            record.highlight.FillColor = accent
            record.highlight.Enabled = itemEnabled
            record.billboard.Enabled = itemEnabled
        end
    end
end)

gui.Destroying:Connect(function()
    if itemUpdateConnection then itemUpdateConnection:Disconnect() end
    for object in pairs(itemRecords) do removeItemESP(object) end
end)

-- Break In item tab. It is only created for the Break In place.
if isBreakIn then
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local pageBreakIn = newPage("Break In")
    section(pageBreakIn, "Break In item spawner")
    note(pageBreakIn, "Use the item buttons below. Requests are sent to the game's existing item and weapon remotes.")

    local function requestBreakInTool(toolName)
        local remoteFolder = ReplicatedStorage:FindFirstChild("RemoteEvents")
        local giveTool = remoteFolder and remoteFolder:FindFirstChild("GiveTool")
        if giveTool and giveTool:IsA("RemoteEvent") then
            local ok, err = pcall(function()
                giveTool:FireServer(toolName)
            end)
            statusLabel.Text = ok and ("Status: Requested " .. toolName) or "Status: Item request failed"
            if not ok then warn("[LOLCAT HUB] GiveTool request failed:", err) end
        else
            statusLabel.Text = "Status: GiveTool remote not found"
            warn("[LOLCAT HUB] ReplicatedStorage.RemoteEvents.GiveTool was not found.")
        end
    end

    local itemButtons = {
        {"Get Chips", "Chips"},
        {"Get Cola", "BloxyCola"},
        {"Get Apple", "Apple"},
        {"Get Pizza", "Pizza3"},
        {"Get Cookie", "Cookie"},
        {"Get Medkit", "MedKit"},
        {"Get Cure", "Cure"},
        {"Get Bat (Weapon)", "Bat"},
        {"Get Teddy", "TeddyBloxpin"},
        {"Get Sword", "LinkedSword"},
        {"Get Lollipop", "Lollipop"},
        {"Get Key", "Key"},
        {"Get Planks", "Plank"},
    }

    for _, entry in ipairs(itemButtons) do
        local displayName, itemName = entry[1], entry[2]
        button(pageBreakIn, displayName, function()
            requestBreakInTool(itemName)
        end)
    end

    button(pageBreakIn, "Get Hammer", function()
        local remoteFolder = ReplicatedStorage:FindFirstChild("RemoteEvents")
        local basementWeapon = remoteFolder and remoteFolder:FindFirstChild("BasementWeapon")
        if basementWeapon and basementWeapon:IsA("RemoteEvent") then
            local ok, err = pcall(function()
                basementWeapon:FireServer(true, "Hammer")
            end)
            statusLabel.Text = ok and "Status: Requested Hammer" or "Status: Hammer request failed"
            if not ok then warn("[LOLCAT HUB] BasementWeapon request failed:", err) end
        else
            statusLabel.Text = "Status: BasementWeapon remote not found"
            warn("[LOLCAT HUB] ReplicatedStorage.RemoteEvents.BasementWeapon was not found.")
        end
    end)
end

-- Hide only the two ESP tabs in Break In. They remain available in the LOLCAT game.
if isBreakIn then
    for _, tabName in ipairs({"Entity ESP", "Item ESP"}) do
        if tabButtons[tabName] then
            tabButtons[tabName].Visible = false
        end
        if pages[tabName] then
            pages[tabName].Visible = false
        end
    end
end

-- LOLCAT HUB key gate. The key is checked locally in this LocalScript.
local HUB_KEY = "not_so_good_keysystem"

gui.DisplayOrder = 100

local keyOverlay = make("Frame", {
    Name = "KeyGate",
    BackgroundColor3 = Color3.fromRGB(12, 12, 18),
    BackgroundTransparency = 0.08,
    BorderSizePixel = 0,
    Size = UDim2.fromScale(1, 1),
    ZIndex = 100,
}, gui)

local keyCard = make("Frame", {
    Name = "KeyCard",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.new(0.88, 0, 0, 270),
    BackgroundColor3 = background,
    BorderSizePixel = 0,
    ZIndex = 101,
}, keyOverlay)
corner(keyCard, 14)
stroke(keyCard, accent, 0.12)

local keyCardLimit = Instance.new("UISizeConstraint")
keyCardLimit.MinSize = Vector2.new(280, 250)
keyCardLimit.MaxSize = Vector2.new(430, 290)
keyCardLimit.Parent = keyCard

local keyTitle = make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 18, 0, 16),
    Size = UDim2.new(1, -36, 0, 34),
    Text = "LOLCAT HUB | KEY SYSTEM",
    TextColor3 = textColor,
    Font = Enum.Font.GothamBold,
    TextSize = 18,
    ZIndex = 102,
}, keyCard)

local keySubtitle = make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 18, 0, 54),
    Size = UDim2.new(1, -36, 0, 38),
    Text = "Enter the hub key to unlock the GUI.",
    TextColor3 = mutedColor,
    Font = Enum.Font.Gotham,
    TextSize = 13,
    TextWrapped = true,
    ZIndex = 102,
}, keyCard)

local discordText = make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 18, 0, 91),
    Size = UDim2.new(1, -36, 0, 30),
    Text = "Get the key in the LOLCAT HUB Discord server.",
    TextColor3 = accent,
    Font = Enum.Font.GothamSemibold,
    TextSize = 11,
    TextWrapped = true,
    ZIndex = 102,
}, keyCard)

local keyInput = make("TextBox", {
    Name = "KeyInput",
    BackgroundColor3 = Color3.fromRGB(39, 39, 53),
    BorderSizePixel = 0,
    Position = UDim2.new(0, 18, 0, 128),
    Size = UDim2.new(1, -36, 0, 38),
    Text = "",
    PlaceholderText = "Enter key here...",
    PlaceholderColor3 = mutedColor,
    TextColor3 = textColor,
    Font = Enum.Font.Gotham,
    TextSize = 13,
    ClearTextOnFocus = false,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 102,
}, keyCard)
corner(keyInput, 8)
local keyInputPadding = Instance.new("UIPadding")
keyInputPadding.PaddingLeft = UDim.new(0, 10)
keyInputPadding.PaddingRight = UDim.new(0, 10)
keyInputPadding.Parent = keyInput

local keyStatus = make("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 18, 0, 170),
    Size = UDim2.new(1, -36, 0, 25),
    Text = "Status: Locked",
    TextColor3 = mutedColor,
    Font = Enum.Font.Gotham,
    TextSize = 11,
    TextWrapped = true,
    ZIndex = 102,
}, keyCard)

local getKeyButton = make("TextButton", {
    Name = "GetKeyButton",
    BackgroundColor3 = panelColor,
    BorderSizePixel = 0,
    Position = UDim2.new(0, 18, 1, -55),
    Size = UDim2.new(0.48, -5, 0, 38),
    Text = "Get Key",
    TextColor3 = textColor,
    Font = Enum.Font.GothamSemibold,
    TextSize = 13,
    ZIndex = 102,
}, keyCard)
corner(getKeyButton, 8)
stroke(getKeyButton, accent, 0.45)

local unlockButton = make("TextButton", {
    Name = "UnlockButton",
    BackgroundColor3 = accent,
    BorderSizePixel = 0,
    Position = UDim2.new(0.52, 5, 1, -55),
    Size = UDim2.new(0.48, -23, 0, 38),
    Text = "Unlock",
    TextColor3 = Color3.new(1, 1, 1),
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    ZIndex = 102,
}, keyCard)
corner(unlockButton, 8)

getKeyButton.Activated:Connect(function()
    local ok, err = pcall(function()
        StarterGui:SetCore("PromptOpenBrowserWindow", DISCORD_INVITE)
    end)
    if ok then
        keyStatus.Text = "Status: Opening Discord..."
        keyStatus.TextColor3 = Color3.fromRGB(120, 220, 150)
    else
        keyStatus.Text = "Status: Open the Discord invite shown in the script."
        keyStatus.TextColor3 = Color3.fromRGB(235, 170, 100)
        warn("[LOLCAT HUB] Could not open Discord invite:", err)
    end
end)

unlockButton.Activated:Connect(function()
    if keyInput.Text == HUB_KEY then
        keyStatus.Text = "Status: Key accepted!"
        keyStatus.TextColor3 = Color3.fromRGB(120, 220, 150)
        keyOverlay.Visible = false
        main.Visible = true
        fpsLabel.Visible = fpsEnabled
        reopenButton.Visible = false
    else
        keyStatus.Text = "Status: Incorrect key. Try again."
        keyStatus.TextColor3 = Color3.fromRGB(240, 105, 110)
        keyInput.Text = ""
    end
end)

-- Keep the main hub and FPS counter hidden until the correct key is entered.
main.Visible = false
fpsLabel.Visible = false
reopenButton.Visible = false

-- Navigation default
for name, page in pairs(pages) do page.Visible = name == "Main" end
for name, tab in pairs(tabButtons) do tab.BackgroundColor3 = name == "Main" and accent or panelColor end
currentPage = "Main"

-- Drag window from title bar; touch and mouse supported.
local dragging, dragInput, dragStart, startPosition
 top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true; dragStart = input.Position; startPosition = main.Position
        input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
    end
end)
top.InputChanged:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input == dragInput or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X, startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
    end
end)

reopenButton = make("TextButton", {Name="ReopenButton", Text="LOLCAT", Font=Enum.Font.GothamBold, TextSize=12, TextColor3=textColor, BackgroundColor3=accent, BorderSizePixel=0, Position=UDim2.new(0, 12, 0.5, -20), Size=UDim2.new(0, 76, 0, 38), Visible=false}, gui)
corner(reopenButton, 9)
reopenButton.Activated:Connect(function() main.Visible = true; reopenButton.Visible = false end)
close.Activated:Connect(function() main.Visible = false; reopenButton.Visible = true end)
minimize.Activated:Connect(function() main.Visible = false; reopenButton.Visible = true end)

local fpsFrames, fpsElapsed = 0, 0
local fpsConnection = RunService.RenderStepped:Connect(function(dt)
    fpsFrames += 1; fpsElapsed += dt
    if fpsElapsed >= 0.5 then fpsLabel.Text = "FPS: " .. tostring(math.floor(fpsFrames / fpsElapsed + 0.5)); fpsFrames = 0; fpsElapsed = 0 end
end)

local inputConnection = UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.V then setFirstPerson(not firstPerson) end
end)

player.CharacterAdded:Connect(function()
    if flying then task.wait(0.2); stopFly() end
    if noclip then task.wait(0.2); setNoclip(true) end
end)

gui.Destroying:Connect(function()
    stopFly()
    if noclipConnection then noclipConnection:Disconnect() end
    if fpsConnection then fpsConnection:Disconnect() end
    if inputConnection then inputConnection:Disconnect() end
    if timerConnection then timerConnection:Disconnect() end
end)

statusLabel.Text = "Status: Loaded successfully"
print("[LOLCAT HUB] Remade v1.3.2 loaded for", player.Name)
