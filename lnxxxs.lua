-- ============================================================
-- INTRO ANIMATION - LNXXXS HUB
-- ============================================================
local function playIntroAnimation()
	local _introPlayers = game:GetService("Players")
	local _introTween = game:GetService("TweenService")
	local _introPlayer = _introPlayers.LocalPlayer
	local _introGui = _introPlayer:WaitForChild("PlayerGui")

	local SOUL_LOGO_ASSET_ID = "rbxassetid://115490552666225"
	
	local introGui = Instance.new("ScreenGui")
	introGui.Name = "LnxxxsHubIntro"
	introGui.ResetOnSpawn = false
	introGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	introGui.DisplayOrder = 999
	introGui.IgnoreGuiInset = true
	introGui.Parent = _introGui

	local introFrame = Instance.new("Frame")
	introFrame.Size = UDim2.new(1, 0, 1, 0)
	introFrame.Position = UDim2.new(0, 0, 0, 0)
	introFrame.BackgroundColor3 = Color3.fromRGB(5, 8, 18)
	introFrame.BackgroundTransparency = 0.35
	introFrame.BorderSizePixel = 0
	introFrame.Parent = introGui

	local logoImage = Instance.new("ImageLabel")
	logoImage.Name = "LnxxxsLogo"
	logoImage.Size = UDim2.new(0, 280, 0, 280)
	logoImage.Position = UDim2.new(0.5, 0, 0.5, 0)
	logoImage.AnchorPoint = Vector2.new(0.5, 0.5)
	logoImage.BackgroundTransparency = 1
	logoImage.Image = SOUL_LOGO_ASSET_ID
	logoImage.ImageTransparency = 0
	logoImage.ScaleType = Enum.ScaleType.Fit
	logoImage.ZIndex = 0
	logoImage.Parent = introFrame

	local soulLabel = Instance.new("TextLabel")
	soulLabel.Size = UDim2.new(0, 400, 0, 110)
	soulLabel.Position = UDim2.new(0, -350, 0.5, -95)
	soulLabel.AnchorPoint = Vector2.new(0.5, 0.5)
	soulLabel.BackgroundTransparency = 1
	soulLabel.Text = "LNXXXS"
	soulLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
	soulLabel.TextTransparency = 0
	soulLabel.TextSize = 88
	soulLabel.Font = Enum.Font.GothamBold
	soulLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	soulLabel.TextStrokeTransparency = 1
	soulLabel.ZIndex = 2
	soulLabel.Parent = introFrame

	local hubLabel = Instance.new("TextLabel")
	hubLabel.Size = UDim2.new(0, 400, 0, 110)
	hubLabel.Position = UDim2.new(1, 350, 0.5, 95)
	hubLabel.AnchorPoint = Vector2.new(0.5, 0.5)
	hubLabel.BackgroundTransparency = 1
	hubLabel.Text = "HUB"
	hubLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
	hubLabel.TextTransparency = 0
	hubLabel.TextSize = 88
	hubLabel.Font = Enum.Font.GothamBold
	hubLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	hubLabel.TextStrokeTransparency = 1
	hubLabel.ZIndex = 2
	hubLabel.Parent = introFrame

	local introCompleteEvent = Instance.new("BindableEvent")
	
	task.spawn(function()
		pcall(function()
			local intros = {
				"https://files.catbox.moe/zuid5n.mp3",
				"https://files.catbox.moe/z6eqnt.mp3",
				"https://files.catbox.moe/t0nlhv.mp3",
				"https://files.catbox.moe/mthg31.mp3",
				"https://files.catbox.moe/ddnbup.mp3",
				"https://files.catbox.moe/hg5cr4.mp3",
				"https://files.catbox.moe/nps6gk.mp3",
				"https://files.catbox.moe/iyw1cb.mp3",
				"https://files.catbox.moe/2w0wtv.mp3",
			}
			local RandomIntro = intros[math.random(1, #intros)]
			writefile("LnxxxsHubIntro", game:HttpGet(RandomIntro))
			local flex1 = Instance.new("Sound", gethui())
			flex1.SoundId = getcustomasset("LnxxxsHubIntro")
			flex1.PlaybackSpeed = 1
			flex1.Volume = 1
			flex1:Play()
		end)
		
		pcall(function()
			game:GetService("ContentProvider"):PreloadAsync({SOUL_LOGO_ASSET_ID})
		end)
		
		task.wait(0.3)
		
		local camera = workspace.CurrentCamera
		local blur = Instance.new("BlurEffect")
		blur.Size = 56
		blur.Parent = camera

		local flickering = true
		task.spawn(function()
			while flickering do
				logoImage.ImageTransparency = 1
				soulLabel.TextTransparency = 1
				soulLabel.TextStrokeTransparency = 1
				hubLabel.TextTransparency = 1
				hubLabel.TextStrokeTransparency = 1
				task.wait(0.08)
				
				if not flickering then break end
				
				logoImage.ImageTransparency = 0
				soulLabel.TextTransparency = 0.25
				soulLabel.TextStrokeTransparency = 0.3
				hubLabel.TextTransparency = 0.25
				hubLabel.TextStrokeTransparency = 0.3
				task.wait(0.08)
			end
		end)

		local tweenInfo = TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		local soulTween = _introTween:Create(soulLabel, tweenInfo, {Position = UDim2.new(0.5, 0, 0.5, -95)})
		soulTween:Play()
		
		task.wait(0.55)
		
		local hubTween = _introTween:Create(hubLabel, tweenInfo, {Position = UDim2.new(0.5, 0, 0.5, 95)})
		hubTween:Play()
		
		soulTween.Completed:Wait()
		task.wait(0.5)

		flickering = false
		task.wait(1.2)

		local fadeInfo = TweenInfo.new(0.5, Enum.EasingStyle.Quad)
		_introTween:Create(logoImage, fadeInfo, {ImageTransparency = 1}):Play()
		_introTween:Create(soulLabel, fadeInfo, {TextTransparency = 1, TextStrokeTransparency = 1}):Play()
		_introTween:Create(hubLabel, fadeInfo, {TextTransparency = 1, TextStrokeTransparency = 1}):Play()
		_introTween:Create(introFrame, fadeInfo, {BackgroundTransparency = 1}):Play()
		
		task.wait(0.55)

		pcall(function() blur:Destroy() end)
		introGui:Destroy()
		introCompleteEvent:Fire()
	end)

	introCompleteEvent.Event:Wait()
	introCompleteEvent:Destroy()
end

task.spawn(function()
	task.wait(0.5)
	playIntroAnimation()
end)

-- ============================================================
-- EFECTO DE CLIMA
-- ============================================================
local function applyWeatherEffect()
    pcall(function()
        local Lighting = game:GetService("Lighting")
        local TweenService = game:GetService("TweenService")

        Lighting.ClockTime = 16.5
        Lighting.Brightness = 1.8
        Lighting.FogStart = 50
        Lighting.FogEnd = 250
        Lighting.FogColor = Color3.fromRGB(180, 180, 175)

        local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
        if not atmosphere then
            atmosphere = Instance.new("Atmosphere")
            atmosphere.Parent = Lighting
        end
        atmosphere.Density = 0.45
        atmosphere.Haze = 3
        atmosphere.Glare = 0.15

        local terrain = workspace.Terrain
        if terrain then
            local clouds = terrain:FindFirstChildOfClass("Clouds")
            if clouds then
                clouds.Cover = 0.65
                clouds.Density = 0.5
                clouds.Color = Color3.fromRGB(220, 220, 220)
            end
        end

        local rainSound = workspace:FindFirstChild("RainSound")
        if rainSound and rainSound:IsA("Sound") then
            rainSound.Volume = 0.4
            rainSound.Looped = true
            rainSound:Play()
        end

        TweenService:Create(
            atmosphere,
            TweenInfo.new(5),
            {
                Density = 0.5,
                Haze = 3.5
            }
        ):Play()
    end)
end

applyWeatherEffect()

-- LNXXXS HUB BB SCRIPT
repeat task.wait() until game:IsLoaded()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local HS = game:GetService("HttpService")
local LP = Players.LocalPlayer
local TweenService = game:GetService("TweenService")

-- ============================================================
-- NINO TIME (STUN TIMER) - TOGGLE INDEPENDIENTE
-- ============================================================
local stunTimerEnabled = true
local stunTimerGuiBB = nil
local stunTimerText = nil
local stunActive = false
local stunStartTime = 0
local stunDuration = 3.0
local stunConnection = nil
local stateChangedConnection = nil
local lastDisplayedSecond = nil

local function createStunTimerBillboard()
    if stunTimerGuiBB then 
        pcall(function() stunTimerGuiBB.Enabled = stunTimerEnabled end)
        return 
    end
    local char = LP.Character
    if not char then return end
    local head = char:FindFirstChild("Head")
    if not head then return end

    stunTimerGuiBB = Instance.new("BillboardGui")
    stunTimerGuiBB.Name = "LnxxxsTimeBB"
    stunTimerGuiBB.Adornee = head
    stunTimerGuiBB.Size = UDim2.new(0, 120, 0, 36)
    stunTimerGuiBB.StudsOffset = Vector3.new(0, 3, 0)
    stunTimerGuiBB.AlwaysOnTop = true
    stunTimerGuiBB.Parent = head
    stunTimerGuiBB.Enabled = stunTimerEnabled

    stunTimerText = Instance.new("TextLabel", stunTimerGuiBB)
    stunTimerText.Size = UDim2.new(1, 0, 1, 0)
    stunTimerText.BackgroundTransparency = 1
    stunTimerText.Text = "READY!!"
    stunTimerText.TextColor3 = Color3.fromRGB(0, 255, 100)
    stunTimerText.TextScaled = true
    stunTimerText.Font = Enum.Font.GothamBlack
    stunTimerText.TextStrokeTransparency = 0.3
    stunTimerText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    stunTimerText.TextXAlignment = Enum.TextXAlignment.Center
    stunTimerText.TextYAlignment = Enum.TextYAlignment.Center
end

local function updateStunDisplay()
    if not stunTimerText then 
        createStunTimerBillboard()
        if not stunTimerText then return end
    end

    if not stunActive then
        stunTimerText.Text = "READY!!"
        stunTimerText.TextColor3 = Color3.fromRGB(0, 255, 100)
        stunTimerText.TextScaled = true
        if stunTimerGuiBB then stunTimerGuiBB.Enabled = stunTimerEnabled end
        return
    end

    local remaining = math.max(0, stunDuration - (tick() - stunStartTime))
    if remaining <= 0 then
        stunActive = false
        if stunConnection then stunConnection:Disconnect(); stunConnection = nil end
        stunTimerText.Text = "READY!!"
        stunTimerText.TextColor3 = Color3.fromRGB(0, 255, 100)
        stunTimerText.TextScaled = true
        return
    end

    local second = math.ceil(remaining)
    if second ~= lastDisplayedSecond then
        lastDisplayedSecond = second
        stunTimerText.Text = tostring(second)
        stunTimerText.TextScaled = true
        if second == 3 then
            stunTimerText.TextColor3 = Color3.fromRGB(255, 0, 0)
        elseif second == 2 then
            stunTimerText.TextColor3 = Color3.fromRGB(255, 255, 0)
        elseif second == 1 then
            stunTimerText.TextColor3 = Color3.fromRGB(0, 255, 255)
        end
    end
    if stunTimerGuiBB then stunTimerGuiBB.Enabled = true end
end

local function onStunDetected()
    if not stunTimerEnabled or stunActive then return end
    stunActive = true
    stunStartTime = tick()
    lastDisplayedSecond = nil
    createStunTimerBillboard()
    updateStunDisplay()
    if stunConnection then stunConnection:Disconnect() end
    stunConnection = RunService.Heartbeat:Connect(updateStunDisplay)
end

local function setupStunDetection(char)
    if stateChangedConnection then stateChangedConnection:Disconnect() end
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    stateChangedConnection = hum.StateChanged:Connect(function(_, newState)
        if not stunTimerEnabled then return end
        local isStunned = (newState == Enum.HumanoidStateType.Physics or
                           newState == Enum.HumanoidStateType.Ragdoll or
                           newState == Enum.HumanoidStateType.FallingDown or
                           newState == Enum.HumanoidStateType.GettingUp or
                           newState == Enum.HumanoidStateType.Stunned)
        if isStunned then onStunDetected() end
    end)
end

local function startNinoTime()
    stunTimerEnabled = true
    createStunTimerBillboard()
    local char = LP.Character
    if char then setupStunDetection(char) end
end

local function stopNinoTime()
    stunTimerEnabled = false
    if stunConnection then stunConnection:Disconnect(); stunConnection = nil end
    if stateChangedConnection then stateChangedConnection:Disconnect(); stateChangedConnection = nil end
    stunActive = false
    if stunTimerGuiBB then 
        pcall(function() stunTimerGuiBB.Enabled = false end)
    end
end

LP.CharacterAdded:Connect(function(char)
    if stunTimerGuiBB then 
        pcall(function() stunTimerGuiBB:Destroy() end)
        stunTimerGuiBB = nil
        stunTimerText = nil
    end
    if stunTimerEnabled then
        task.wait(0.2)
        createStunTimerBillboard()
        setupStunDetection(char)
    end
end)

-- ============================================================
-- GALAXY MODE
-- ============================================================

local galaxyOn = false
local defBrightness, defClock, defAmbient = Lighting.Brightness, Lighting.ClockTime, Lighting.OutdoorAmbient

local function updateGalaxy()
    if galaxyOn then
        local sky = Lighting:FindFirstChild("LnxxxsGalaxySky") or Instance.new("Sky")
        sky.Name = "LnxxxsGalaxySky"
        sky.SkyboxBk = "rbxassetid://90008389385236"
        sky.SkyboxDn = "rbxassetid://135894687762727"
        sky.SkyboxFt = "rbxassetid://135894687762727"
        sky.SkyboxLf = "rbxassetid://135894687762727"
        sky.SkyboxRt = "rbxassetid://135894687762727"
        sky.SkyboxUp = "rbxassetid://135894687762727"
        sky.Parent = Lighting
        Lighting.Brightness = 0
        Lighting.ClockTime = 0
        Lighting.ExposureCompensation = -2
        Lighting.OutdoorAmbient = Color3.fromRGB(0, 0, 0)
    else
        if Lighting:FindFirstChild("LnxxxsGalaxySky") then Lighting.LnxxxsGalaxySky:Destroy() end
        Lighting.Brightness = defBrightness
        Lighting.ClockTime = defClock
        Lighting.ExposureCompensation = 0
        Lighting.OutdoorAmbient = defAmbient
    end
end

local function toggleGalaxyMode()
    galaxyOn = not galaxyOn
    updateGalaxy()
end

local removedAccessories = {}

local function removeCharacterAccessories()
    local char = LP.Character
    if not char then return end
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Accessory") or child:IsA("Hat") or (child:IsA("Model") and child:FindFirstChild("Handle")) then
            table.insert(removedAccessories, {parent = child.Parent, acc = child})
            child.Parent = nil
        end
    end
end

local function restoreAccessories()
    for _, item in ipairs(removedAccessories) do
        if item.acc and not item.acc.Parent then
            item.acc.Parent = item.parent
        end
    end
    removedAccessories = {}
end

local function safeWritefile(path, data) if type(writefile) == "function" then pcall(writefile, path, data) end end
local function safeReadfile(path) if type(readfile) == "function" then local ok, data = pcall(readfile, path) return ok and data or nil end return nil end
local function safeIsfile(path) if type(isfile) == "function" then local ok, res = pcall(isfile, path) return ok and res end return false end
local function safeSetfpscap(v) if type(setfpscap) == "function" then pcall(setfpscap, v) end end
local function safeSethiddenproperty(obj, prop, val) if type(sethiddenproperty) == "function" then pcall(sethiddenproperty, obj, prop, val) end end

-- ============================================================
-- SCRIPT PRINCIPAL LNXXXS HUB
-- ============================================================
local S = {
    -- VALORES DE VELOCIDAD
    NS = 60,      -- Velocidad Normal
    CS = 30,      -- Velocidad Carry Mode  
    LS = 10.1,    -- Velocidad Lagger 1
    LS2 = 10,     -- Velocidad Lagger 2
    
    -- ESTADOS
    speedMode = false,    -- Carry Mode activado?
    laggerMode = 0,       -- 0=OFF, 1=Modo1(10.1), 2=Modo2(10)
    
    antiRagdollEnabled = false, 
    medusaCounterEnabled = false,
    medusaDebounce = false, medusaLastUsed = 0, medusaConns = {}, MEDUSA_COOLDOWN = 25,
    unwalkEnabled = false,
    autoLeftEnabled = false, autoRightEnabled = false,
    autoLeftSetVisual = nil, autoRightSetVisual = nil,
    _btnAAL = nil, _bsAAL = nil, _l1AAL = nil, _l2AAL = nil,
    _btnAAR = nil, _bsAAR = nil, _l1AAR = nil, _l2AAR = nil,
    _btnBAT = nil, _bsBAT = nil, _l1BAT = nil, _l2BAT = nil,
    _setPButtonActive = nil, speedCounterLabel = nil,
    batAimbotEnabled = false, batAimbotSetVisual = nil, batAimbotConn = nil,
    batAimbotSpeed = 56.5,
    batCounterEnabled = false, batCounterConn = nil, batCounterDebounce = false,
    setBatCounterVisual = nil,
    fpsBoostEnabled = false,
    lockUIEnabled = false,
    mainMenuFrame = nil, miniToggleButton = nil, floatingPanelFrame = nil, floatingPanelGui = nil,
    bypassToggleFrame = nil,
    _noclipTimer = 0, _fpsCount = 0, _lastFpsTime = tick(), currentFPS = 0,
    alConn = nil, arConn = nil, alPhase = 1, arPhase = 1,
    progressFill = nil, progressPct = nil, progressBarFrame = nil, topBarHUD = nil,
    stealActive = false,
    setLaggerVisual = nil, speedClk = nil, setFpsVisual = nil, setInfJumpVisual = nil,
    setAntiRagVisual = nil, setMedusaVisual = nil,
    setUnwalkVisual = nil, setDarkVisual = nil, setInstaGrab = nil,
    normalBox = nil, carryBox = nil, laggerBox = nil, lagger2Box = nil,
    radInput = nil, setLockUI_Visual = nil, setHideOpiumButtons = nil,
    autoTpDownEnabled = false,
    autoTpDownYTarget = -9,
    autoTpDownHeightLimit = 20,
    autoTpDownTimer = 0,
    autoTpDownConn = nil,
    autoTpDownSetVisual = nil, autoTpDownFloatVisual = nil,
    hudScale = 1,
    stealDurationBox = nil,
    dropBrainrotActive = false,
    infJumpEnabled = false,
    holdJumpEnabled = false,
    setHoldJumpVisual = nil,
    ninoTimeEnabled = true,
    setNinoTimeVisual = nil,
    Steal = {
        AutoStealEnabled = false, StealRadius = 20, StealDuration = 0.9,
        Data = {}, plotCache = {}, plotCacheTime = {}, cachedPrompts = {}, promptCacheTime = 0,
        isStealing = false, stealStartTime = nil, lastStealTick = 0,
    },
    KB = {
        DropBrainrot = {kb = Enum.KeyCode.X, gp = Enum.KeyCode.ButtonR2},
        AutoLeft = {kb = Enum.KeyCode.Z, gp = Enum.KeyCode.DPadLeft},
        AutoRight = {kb = Enum.KeyCode.C, gp = Enum.KeyCode.DPadRight},
        AutoBat = {kb = Enum.KeyCode.E, gp = Enum.KeyCode.ButtonY},
        TPFlor = {kb = Enum.KeyCode.F, gp = Enum.KeyCode.ButtonA},
        GuiHide = {kb = Enum.KeyCode.LeftControl, gp = Enum.KeyCode.ButtonSelect},
        SpeedToggle = {kb = Enum.KeyCode.Q, gp = Enum.KeyCode.DPadUp},
        LaggerToggle = {kb = Enum.KeyCode.R, gp = Enum.KeyCode.DPadDown},
        AutoTPDown = {kb = Enum.KeyCode.T, gp = nil},
    },
    AP = {
        L1 = Vector3.new(-476.48, -6.28, 92.73), L2 = Vector3.new(-482.85, -5.03, 93.13),
        L_FACE = Vector3.new(-482.25, -4.96, 92.09),
        R1 = Vector3.new(-476.16, -6.52, 25.62), R2 = Vector3.new(-483.06, -5.03, 27.51),
        R_FACE = Vector3.new(-482.06, -6.93, 35.47),
    },
    Conns = {antiRag = nil, anchor = {}, progress = nil},
    moveConn = nil, speedEnabled = true, h = nil, hrp = nil,
    lastMoveDir = Vector3.new(0,0,0),
    MOVE_KEYS = {
        [Enum.KeyCode.W] = true, [Enum.KeyCode.A] = true,
        [Enum.KeyCode.S] = true, [Enum.KeyCode.D] = true,
        [Enum.KeyCode.Up] = true, [Enum.KeyCode.Left] = true,
        [Enum.KeyCode.Down] = true, [Enum.KeyCode.Right] = true,
    },
    IS_TOUCH_DEVICE = UIS.TouchEnabled,
    IS_MOBILE = UIS.TouchEnabled and not UIS.KeyboardEnabled,
    CONFIG_FILE = "LnxxxsHubPC.json",
    _floatingButtons = {},
    BAT_HIT_RANGE = 16,
}

-- FUNCIÓN PARA OBTENER VELOCIDAD ACTIVA
function S.getActiveSpeed()
    if S.laggerMode == 1 then 
        return S.LS      -- 10.1
    elseif S.laggerMode == 2 then 
        return S.LS2     -- 10
    elseif S.speedMode then 
        return S.CS      -- 30
    else 
        return S.NS      -- 60
    end
end

local SWING_COOLDOWN = 0.25
local hittingCooldown = false

local BAT_SLAP_LIST = { "Bat", "Slap", "Iron Slap", "Gold Slap", "Diamond Slap", "Emerald Slap", "Ruby Slap", "Dark Matter Slap", "Flame Slap", "Nuclear Slap", "Galaxy Slap", "Glitched Slap" }
local HIT_DIST = 8

local function getBatOriginal()
    local char = LP.Character; if not char then return nil end
    for _, name in ipairs(BAT_SLAP_LIST) do
        local t = char:FindFirstChild(name)
        if t and t:IsA("Tool") then return t end
    end
    local bp = LP:FindFirstChildOfClass("Backpack")
    if bp then
        for _, name in ipairs(BAT_SLAP_LIST) do
            local t = bp:FindFirstChild(name)
            if t and t:IsA("Tool") then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then pcall(function() hum:EquipTool(t) end) end
                return t
            end
        end
    end
    for _, ch in ipairs(char:GetChildren()) do
        if ch:IsA("Tool") and (ch.Name:lower():find("bat") or ch.Name:lower():find("slap")) then return ch end
    end
    if bp then
        for _, ch in ipairs(bp:GetChildren()) do
            if ch:IsA("Tool") and (ch.Name:lower():find("bat") or ch.Name:lower():find("slap")) then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then pcall(function() hum:EquipTool(ch) end) end
                return ch
            end
        end
    end
    return nil
end

local function trySwingOriginal()
    if hittingCooldown then return end
    hittingCooldown = true
    pcall(function()
        local char = LP.Character
        if char then
            local bat = getBatOriginal()
            if bat then
                if bat.Parent ~= char then
                    local hum = char:FindFirstChildOfClass("Humanoid")
                    if hum then pcall(function() hum:EquipTool(bat) end) end
                end
                pcall(function() bat:Activate() end)
            end
        end
    end)
    task.delay(SWING_COOLDOWN, function() hittingCooldown = false end)
end

local function getClosestPlayerOriginal()
    if not S.hrp then return nil, math.huge end
    local cp, cd = nil, math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local tr = p.Character:FindFirstChild("HumanoidRootPart")
            local ph = p.Character:FindFirstChildOfClass("Humanoid")
            if tr and ph and ph.Health > 0 then
                local d = (S.hrp.Position - tr.Position).Magnitude
                if d < cd then cd = d; cp = p end
            end
        end
    end
    return cp, cd
end

S.ui = function(pcVal, mobVal) return S.IS_MOBILE and mobVal or pcVal end

local saveConfig
local updateFloatingButtons

local function updateHudScale()
    if S.topBarHUD then
        local width = 235 * S.hudScale
        local height = 29 * S.hudScale
        S.topBarHUD.Size = UDim2.new(0, width, 0, height)
        S.topBarHUD.Position = UDim2.new(0.5, -width/2, 0, 12)
    end
    if S.progressBarFrame then
        local width = 235 * S.hudScale
        local height = 15 * S.hudScale
        S.progressBarFrame.Size = UDim2.new(0, width, 0, height)
        S.progressBarFrame.Position = UDim2.new(0.5, -width/2, 0, 12 + 29 * S.hudScale + 5)
    end
end

local function updateLaggerButtonVisual()
    local fb = S._floatingButtons
    if not fb.lagger then return end
    local text = ""
    local active = false
    if S.speedMode then
        text = "OFF"
        active = false
    else
        if S.laggerMode == 1 then
            text = "1"
            active = true
        elseif S.laggerMode == 2 then
            text = "2"
            active = true
        else
            text = "OFF"
            active = false
        end
    end
    fb.l2Lagger.Text = text
    S._setPButtonActive(fb.lagger, fb.strokeLagger, fb.l1Lagger, fb.l2Lagger, active)
end

S.setupSpeedBillboard = function(char)
    local head = char:WaitForChild("Head", 5)
    if not head then return end
    local oldBB = head:FindFirstChild("NinoSpeedBB")
    if oldBB then oldBB:Destroy() end
    local bb = Instance.new("BillboardGui", head)
    bb.Name = "NinoSpeedBB"
    bb.Size = UDim2.new(0, 100, 0, 32)
    bb.StudsOffset = Vector3.new(0, 2.5, 0)
    bb.AlwaysOnTop = true
    local speedLbl = Instance.new("TextLabel", bb)
    speedLbl.Name = "SpeedBillLbl"
    speedLbl.Size = UDim2.new(1,0,1,0)
    speedLbl.BackgroundTransparency = 1
    speedLbl.Text = "0"
    speedLbl.TextColor3 = Color3.fromRGB(210,210,210)
    speedLbl.Font = Enum.Font.GothamBlack
    speedLbl.TextScaled = true
    speedLbl.TextStrokeTransparency = 0.1
    speedLbl.TextStrokeColor3 = Color3.new(0,0,0)
    S.speedCounterLabel = speedLbl
end

local _lastSpeedDisplay = -1
RunService.Heartbeat:Connect(function()
    if not (S.h and S.hrp) or not S.speedCounterLabel then return end
    local baseSpeed = S.getActiveSpeed()
    if baseSpeed ~= _lastSpeedDisplay then
        _lastSpeedDisplay = baseSpeed
        S.speedCounterLabel.Text = tostring(baseSpeed)
    end
end)

local DROP_ASCEND_DURATION = 0.2
local DROP_ASCEND_SPEED = 150

local function runDropBrainrot()
    if S.dropBrainrotActive then return end
    local char = LP.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    S.dropBrainrotActive = true
    local startTime = tick()
    local conn
    conn = RunService.Heartbeat:Connect(function()
        local r = char and char:FindFirstChild("HumanoidRootPart")
        if not r then
            conn:Disconnect()
            S.dropBrainrotActive = false
            return
        end
        if tick() - startTime >= DROP_ASCEND_DURATION then
            conn:Disconnect()
            local raycastParams = RaycastParams.new()
            raycastParams.FilterDescendantsInstances = {char}
            raycastParams.FilterType = Enum.RaycastFilterType.Exclude
            local rayResult = workspace:Raycast(r.Position, Vector3.new(0, -2000, 0), raycastParams)
            if rayResult then
                local hum = char:FindFirstChildOfClass("Humanoid")
                local offset = (hum and hum.HipHeight or 2) + (r.Size.Y / 2)
                r.CFrame = CFrame.new(r.Position.X, rayResult.Position.Y + offset, r.Position.Z)
                r.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            end
            S.dropBrainrotActive = false
            return
        end
        r.AssemblyLinearVelocity = Vector3.new(r.AssemblyLinearVelocity.X, DROP_ASCEND_SPEED, r.AssemblyLinearVelocity.Z)
    end)
end

S.startMovement = function()
    if S.moveConn then S.moveConn:Disconnect() end
    S.moveConn = RunService.RenderStepped:Connect(function()
        if not S.speedEnabled then return end
        if not (S.h and S.hrp) then return end
        if S.batAimbotEnabled or S.autoLeftEnabled or S.autoRightEnabled then return end
        local md = S.h.MoveDirection
        local spd = S.getActiveSpeed()
        if md.Magnitude > 0 then
            S.lastMoveDir = md
            S.hrp.Velocity = Vector3.new(md.X * spd, S.hrp.Velocity.Y, md.Z * spd)
        elseif S.antiRagdollEnabled and S.lastMoveDir.Magnitude > 0 then
            local anyHeld = false
            for key in pairs(S.MOVE_KEYS) do
                if UIS:IsKeyDown(key) then anyHeld = true; break end
            end
            if anyHeld then
                S.hrp.Velocity = Vector3.new(S.lastMoveDir.X * spd, S.hrp.Velocity.Y, S.lastMoveDir.Z * spd)
            end
        end
    end)
end

S.stopMovement = function()
    if S.moveConn then S.moveConn:Disconnect(); S.moveConn = nil end
end

S.restartMovement = function() S.stopMovement(); S.startMovement() end
S.speedEnabled = true
S.startMovement()

-- HOLD JUMP
local holdJumpConn = nil
local lastJumpTime = 0
local JUMP_COOLDOWN = 0.1

local function startHoldJump()
    if holdJumpConn then return end
    holdJumpConn = RunService.Heartbeat:Connect(function()
        if not S.holdJumpEnabled then return end
        local char = LP.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local root = char:FindFirstChild("HumanoidRootPart")
        if hum and root and hum.Health > 0 then
            local isJumping = false
            pcall(function()
                isJumping = UIS:IsKeyDown(Enum.KeyCode.Space) or hum.Jump
            end)
            if isJumping and tick() - lastJumpTime > JUMP_COOLDOWN then
                root.Velocity = Vector3.new(root.Velocity.X, 50, root.Velocity.Z)
                lastJumpTime = tick()
            end
        end
    end)
end

local function stopHoldJump()
    if holdJumpConn then
        holdJumpConn:Disconnect()
        holdJumpConn = nil
    end
end

-- INFINITE JUMP TRADICIONAL
local infJumpConn = nil
local infJumpHeartbeat = nil

function startInfiniteJump()
    if infJumpConn then return end
    infJumpConn = UIS.JumpRequest:Connect(function()
        if not S.infJumpEnabled then return end
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then
            hrp.Velocity = Vector3.new(hrp.Velocity.X, 50, hrp.Velocity.Z)
        end
    end)
    infJumpHeartbeat = RunService.Heartbeat:Connect(function()
        if not S.infJumpEnabled then return end
        local char = LP.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        if hrp.Velocity.Y < -70 then
            hrp.Velocity = Vector3.new(hrp.Velocity.X, -70, hrp.Velocity.Z)
        end
    end)
end

function stopInfiniteJump()
    if infJumpConn then infJumpConn:Disconnect(); infJumpConn = nil end
    if infJumpHeartbeat then infJumpHeartbeat:Disconnect(); infJumpHeartbeat = nil end
end

-- AUTO TP DOWN
local function startAutoTpDown()
    if S.autoTpDownConn then S.autoTpDownConn:Disconnect() end
    S.autoTpDownTimer = 0
    S.autoTpDownConn = RunService.Heartbeat:Connect(function(dt)
        S.autoTpDownTimer = S.autoTpDownTimer + dt
        if S.autoTpDownTimer < 0.05 then return end
        S.autoTpDownTimer = 0
        
        if not S.autoTpDownEnabled then return end
        if S.dropBrainrotActive then return end
        
        local char = LP.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        
        if root.Position.Y >= S.autoTpDownHeightLimit then
            local rot = root.CFrame.Rotation
            root.CFrame = CFrame.new(root.Position.X, S.autoTpDownYTarget, root.Position.Z) * rot
            root.AssemblyLinearVelocity = Vector3.new(root.AssemblyLinearVelocity.X, 0, root.AssemblyLinearVelocity.Z)
        end
    end)
end

local function stopAutoTpDown()
    if S.autoTpDownConn then S.autoTpDownConn:Disconnect(); S.autoTpDownConn = nil end
end

-- ============================================================
-- BAT AIMBOT NORMAL
-- ============================================================
local prevAutoRotate = nil
local aimbotConn = nil

local function startBatAimbot()
    if aimbotConn then return end
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        if prevAutoRotate == nil then prevAutoRotate = hum.AutoRotate end
        hum.AutoRotate = false
    end
    aimbotConn = RunService.RenderStepped:Connect(function()
        if not S.batAimbotEnabled then return end
        local char = LP.Character; if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart"); if not root then return end
        local hum = char:FindFirstChildOfClass("Humanoid"); if not hum then return end
        if not char:FindFirstChildOfClass("Tool") then
            local bat = getBatOriginal()
            if bat then pcall(function() hum:EquipTool(bat) end) end
        end
        local targetPlr, targetDist = getClosestPlayerOriginal()
        if not targetPlr or not targetPlr.Character then return end
        local target = targetPlr.Character:FindFirstChild("HumanoidRootPart")
        if not target then return end
        local targetVel = target.AssemblyLinearVelocity
        local myPos = root.Position
        local targetPos = target.Position
        local predictPos = targetPos + targetVel * 0.14 + target.CFrame.LookVector * 0.3
        local direction = predictPos - myPos
        local flatDir = Vector3.new(direction.X, 0, direction.Z)
        if flatDir.Magnitude > 0 then flatDir = flatDir.Unit else flatDir = Vector3.new(0,0,0) end        
        local desiredHeight = targetPos.Y + 3.7
        local yVel = (desiredHeight - myPos.Y) * 19.5 + targetVel.Y * 0.8
        if hum.FloorMaterial ~= Enum.Material.Air then yVel = math.max(yVel, 13) end
        yVel = math.clamp(yVel, -70, 110)
        local desiredVel = Vector3.new(flatDir.X * S.batAimbotSpeed, yVel, flatDir.Z * S.batAimbotSpeed)
        root.AssemblyLinearVelocity = root.AssemblyLinearVelocity:Lerp(desiredVel, 0.8)
        local speed3 = targetVel.Magnitude
        local predictTime = math.clamp(speed3 / 150, 0.05, 0.2)
        local predictedPos = targetPos + targetVel * predictTime
        local toPredict = predictedPos - myPos
        if toPredict.Magnitude > 0.1 then
            local goalCF = CFrame.lookAt(myPos, predictedPos)
            local diffCF = root.CFrame:Inverse() * goalCF
            local rx, ry, rz = diffCF:ToEulerAnglesXYZ()
            rx = math.clamp(rx, -2.5, 2.5); ry = math.clamp(ry, -2.5, 2.5); rz = math.clamp(rz, -2.5, 2.5)
            root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(Vector3.new(rx * 42, ry * 42, rz * 42))
        end
        if targetDist <= HIT_DIST then trySwingOriginal() end
    end)
end

local function stopBatAimbot()
    if aimbotConn then aimbotConn:Disconnect(); aimbotConn = nil end
    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.AutoRotate = (prevAutoRotate == nil) and true or prevAutoRotate
        hum.PlatformStand = false
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
    end
    if root then
        root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y * 0.3, 0)
        root.AssemblyAngularVelocity = Vector3.zero
    end
    prevAutoRotate = nil
end

local function setBatAimbot(state)
    if S.batAimbotEnabled == state then return end
    S.batAimbotEnabled = state
    if state then
        if S.autoLeftEnabled then
            S.autoLeftEnabled = false
            if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end
            if S.alConn then S.alConn:Disconnect(); S.alConn = nil end
        end
        if S.autoRightEnabled then
            S.autoRightEnabled = false
            if S.autoRightSetVisual then S.autoRightSetVisual(false) end
            if S.arConn then S.arConn:Disconnect(); S.arConn = nil end
        end
        startBatAimbot()
    else
        stopBatAimbot()
    end
    if S.batAimbotSetVisual then S.batAimbotSetVisual(state) end
    if S._setPButtonActive and S._btnBAT then
        S._setPButtonActive(S._btnBAT, S._bsBAT, S._l1BAT, S._l2BAT, state)
    end
    S.restartMovement()
    saveConfig()
end

-- ============================================================
-- AIMBOT BYPASS
-- ============================================================
local bypassState = {
    enabled = false,
    hittingCooldown = false,
    batSpeed = 56.5,
}
local bypassH, bypassHrp

local BAT_BYPASS_LIST = {"Bat","Slap","Iron Slap","Gold Slap","Diamond Slap","Emerald Slap","Ruby Slap","Dark Matter Slap","Flame Slap","Nuclear Slap","Galaxy Slap","Glitched Slap"}

local function getBatBypass()
    local char = LP.Character; if not char then return nil end
    local bp2 = LP:FindFirstChildOfClass("Backpack")
    local hum = char:FindFirstChildOfClass("Humanoid")
    for _, name in ipairs(BAT_BYPASS_LIST) do
        local t = char:FindFirstChild(name)
        if t and t:IsA("Tool") then return t end
    end
    if bp2 then
        for _, name in ipairs(BAT_BYPASS_LIST) do
            local t = bp2:FindFirstChild(name)
            if t and t:IsA("Tool") then
                if hum then pcall(function() hum:EquipTool(t) end) end
                return t
            end
        end
    end
    for _, ch in ipairs(char:GetChildren()) do
        if ch:IsA("Tool") and (ch.Name:lower():find("bat") or ch.Name:lower():find("slap")) then return ch end
    end
    if bp2 then
        for _, ch in ipairs(bp2:GetChildren()) do
            if ch:IsA("Tool") and (ch.Name:lower():find("bat") or ch.Name:lower():find("slap")) then
                if hum then pcall(function() hum:EquipTool(ch) end) end
                return ch
            end
        end
    end
    return nil
end

local function tryHitBatBypass()
    if bypassState.hittingCooldown then return end
    bypassState.hittingCooldown = true
    pcall(function()
        local bat = getBatBypass()
        if bat then
            bat:Activate()
            local ev = bat:FindFirstChildWhichIsA("RemoteEvent")
            if ev then ev:FireServer() end
        end
    end)
    task.delay(0.08, function() bypassState.hittingCooldown = false end)
end

local function getClosestPlayerForBypass()
    if not bypassHrp then return nil, math.huge end
    local cp, cd = nil, math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local tr = p.Character:FindFirstChild("HumanoidRootPart")
            if tr then
                local d = (bypassHrp.Position - tr.Position).Magnitude
                if d < cd then cd = d; cp = p end
            end
        end
    end
    return cp, cd
end

local bypassAimbotConn = nil
local function startBypassAimbot()
    if bypassAimbotConn then return end
    bypassAimbotConn = RunService.Heartbeat:Connect(function()
        if not bypassState.enabled then return end
        if not (bypassH and bypassHrp) then return end
        local target, dist = getClosestPlayerForBypass()
        if target and target.Character then
            local tr = target.Character:FindFirstChild("HumanoidRootPart")
            if tr then
                local fp = tr.Position + tr.CFrame.LookVector * 1.5
                local dir = (fp - bypassHrp.Position).Unit
                local spd = bypassState.batSpeed
                bypassHrp.Velocity = Vector3.new(dir.X*spd, dir.Y*spd, dir.Z*spd)
                if dist <= 5 then tryHitBatBypass() end
            end
        end
    end)
end

local function stopBypassAimbot()
    if bypassAimbotConn then bypassAimbotConn:Disconnect(); bypassAimbotConn = nil end
end

local function setBypassEnabled(state)
    bypassState.enabled = state
    if state then
        startBypassAimbot()
    else
        stopBypassAimbot()
    end
end

local function setupBypassChar(char)
    task.wait(0.1)
    bypassH = char:WaitForChild("Humanoid", 5)
    bypassHrp = char:WaitForChild("HumanoidRootPart", 5)
end
LP.CharacterAdded:Connect(setupBypassChar)
if LP.Character then task.spawn(function() setupBypassChar(LP.Character) end) end

-- ============================================================
-- PANEL FLOTANTE DEL AIMBOT BYPASS
-- ============================================================
local bypassPanelGui = Instance.new("ScreenGui")
bypassPanelGui.Name = "NinoBypassToggle"
bypassPanelGui.ResetOnSpawn = false
bypassPanelGui.DisplayOrder = 9
bypassPanelGui.IgnoreGuiInset = true
bypassPanelGui.Parent = LP:WaitForChild("PlayerGui")

local bypassPanelFrame = Instance.new("Frame", bypassPanelGui)
bypassPanelFrame.Name = "BypassToggle"
bypassPanelFrame.Size = UDim2.new(0, 160, 0, 48)
bypassPanelFrame.Position = UDim2.new(1, -175, 0.5, -100)
bypassPanelFrame.BackgroundColor3 = Color3.fromRGB(8,0,0)
bypassPanelFrame.BackgroundTransparency = 0
bypassPanelFrame.BorderSizePixel = 0
bypassPanelFrame.Active = true
Instance.new("UICorner", bypassPanelFrame).CornerRadius = UDim.new(0,10)
local bypassStrokeFrame = Instance.new("UIStroke", bypassPanelFrame)
bypassStrokeFrame.Color = Color3.fromRGB(35,6,6)
bypassStrokeFrame.Thickness = 1
S.bypassToggleFrame = bypassPanelFrame

local bypassDragging = false
local bypassDragStart = nil
local bypassStartPos = nil

bypassPanelFrame.InputBegan:Connect(function(inp)
    if S.lockUIEnabled then return end
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        bypassDragging = true
        bypassDragStart = inp.Position
        bypassStartPos = bypassPanelFrame.Position
    end
end)

UIS.InputChanged:Connect(function(inp)
    if S.lockUIEnabled or not bypassDragging then return end
    if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
        local delta = inp.Position - bypassDragStart
        if delta.Magnitude > 2 then
            local newX = bypassStartPos.X.Offset + delta.X
            local newY = bypassStartPos.Y.Offset + delta.Y
            bypassPanelFrame.Position = UDim2.new(bypassStartPos.X.Scale, newX, bypassStartPos.Y.Scale, newY)
            saveConfig()
        end
    end
end)

UIS.InputEnded:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        bypassDragging = false
    end
end)

local bypassBtn = Instance.new("TextButton", bypassPanelFrame)
bypassBtn.Size = UDim2.new(1, -10, 1, -10)
bypassBtn.Position = UDim2.new(0,5,0,5)
bypassBtn.BackgroundColor3 = Color3.fromRGB(0,0,0)
bypassBtn.BorderSizePixel = 0
bypassBtn.Text = ""
Instance.new("UICorner", bypassBtn).CornerRadius = UDim.new(0,8)
local bypassBtnStroke = Instance.new("UIStroke", bypassBtn)
bypassBtnStroke.Color = Color3.fromRGB(90,0,0)
bypassBtnStroke.Thickness = 1
local bypassBtnLabel = Instance.new("TextLabel", bypassBtn)
bypassBtnLabel.Size = UDim2.new(1,0,1,0)
bypassBtnLabel.BackgroundTransparency = 1
bypassBtnLabel.Text = "AIMBOT\nBYPASS"
bypassBtnLabel.TextColor3 = Color3.fromRGB(255,255,255)
bypassBtnLabel.Font = Enum.Font.GothamBlack
bypassBtnLabel.TextSize = 14
bypassBtnLabel.TextWrapped = true
bypassBtnLabel.TextXAlignment = Enum.TextXAlignment.Center

bypassBtn.InputBegan:Connect(function(inp)
    if S.lockUIEnabled then return end
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        bypassDragging = true
        bypassDragStart = inp.Position
        bypassStartPos = bypassPanelFrame.Position
    end
end)

local function setBypassButtonActive(state)
    if state then
        bypassBtn.BackgroundColor3 = Color3.fromRGB(255,255,255)
        bypassBtnStroke.Color = Color3.fromRGB(150,150,150)
        bypassBtnLabel.TextColor3 = Color3.fromRGB(0,0,0)
    else
        bypassBtn.BackgroundColor3 = Color3.fromRGB(0,0,0)
        bypassBtnStroke.Color = Color3.fromRGB(90,0,0)
        bypassBtnLabel.TextColor3 = Color3.fromRGB(255,255,255)
    end
end

bypassBtn.MouseButton1Click:Connect(function()
    local newState = not bypassState.enabled
    setBypassEnabled(newState)
    setBypassButtonActive(newState)
    saveConfig()
end)

-- ============================================================
-- BAT COUNTER
-- ============================================================
local BAT_COUNTER_SLAP_LIST = {"Bat","Slap","Iron Slap","Gold Slap","Diamond Slap","Emerald Slap","Ruby Slap","Dark Matter Slap","Flame Slap","Nuclear Slap","Galaxy Slap","Glitched Slap"}

local function findBatForCounter()
    local c = LP.Character; if not c then return nil end
    local bp = LP:FindFirstChildOfClass("Backpack")
    for _, name in ipairs(BAT_COUNTER_SLAP_LIST) do
        local t = c:FindFirstChild(name) or (bp and bp:FindFirstChild(name))
        if t then return t end
    end
    for _, ch in ipairs(c:GetChildren()) do if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end end
    if bp then for _, ch in ipairs(bp:GetChildren()) do if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end end end
    return nil
end

local function swingBatForCounter(bat, char)
    local hum2 = char:FindFirstChildOfClass("Humanoid")
    if bat.Parent ~= char then if hum2 then pcall(function() hum2:EquipTool(bat) end) end; task.wait(0.03) end
    local remote = bat:FindFirstChildOfClass("RemoteEvent") or bat:FindFirstChildOfClass("RemoteFunction")
    if remote and remote:IsA("RemoteEvent") then
        pcall(function() remote:FireServer() end); task.wait(0.05); pcall(function() remote:FireServer() end)
    else pcall(function() bat:Activate() end); task.wait(0.05); pcall(function() bat:Activate() end) end
end

local function startBatCounter()
    if S.batCounterConn then S.batCounterConn:Disconnect() end
    S.batCounterConn = RunService.Heartbeat:Connect(function()
        if not S.batCounterEnabled then return end
        if S.batCounterDebounce then return end
        local char = LP.Character; if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid"); if not hum then return end
        local st = hum:GetState()
        local isRagged = st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown
        if isRagged then
            S.batCounterDebounce = true
            task.spawn(function()
                local bat = findBatForCounter()
                if bat then swingBatForCounter(bat, char) end
                task.wait(0.1)
                S.batCounterDebounce = false
            end)
        end
    end)
end

local function stopBatCounter()
    if S.batCounterConn then S.batCounterConn:Disconnect(); S.batCounterConn = nil end
    S.batCounterDebounce = false
end

-- ANTI RAGDOLL
local function startAntiRagdoll()
    if S.Conns.antiRag then return end
    S.Conns.antiRag = RunService.Heartbeat:Connect(function()
        if not S.antiRagdollEnabled then return end
        local char = LP.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local root = char:FindFirstChild("HumanoidRootPart")
        if not (hum and root) then return end

        local st = hum:GetState()
        local ragdolled = (st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown)

        local endTime = LP:GetAttribute("RagdollEndTime")
        if endTime and (endTime - workspace:GetServerTimeNow()) > 0 then
            ragdolled = true
        end

        if ragdolled then
            pcall(function() LP:SetAttribute("RagdollEndTime", workspace:GetServerTimeNow()) end)

            for _, d in ipairs(char:GetDescendants()) do
                if d:IsA("BallSocketConstraint") or (d:IsA("Attachment") and d.Name:find("RagdollAttachment")) then
                    d:Destroy()
                end
            end

            for _, obj in ipairs(char:GetDescendants()) do
                if obj:IsA("Motor6D") and obj.Enabled == false then
                    obj.Enabled = true
                end
            end

            if hum.Health > 0 then
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end

            workspace.CurrentCamera.CameraSubject = hum
            root.Anchored = false
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
        end
    end)
end

local function stopAntiRagdoll()
    if S.Conns.antiRag then S.Conns.antiRag:Disconnect(); S.Conns.antiRag = nil end
end

local function toggleAntiRag(on)
    S.antiRagdollEnabled = on
    if on then startAntiRagdoll() else stopAntiRagdoll() end
end

-- UNWALK
local savedAnimate = nil

local function startUnwalk()
    local c = LP.Character
    if not c then return end
    local hum = c:FindFirstChildOfClass("Humanoid")
    if hum then
        for _, t in ipairs(hum:GetPlayingAnimationTracks()) do
            t:Stop()
        end
    end
    local anim = c:FindFirstChild("Animate")
    if anim then
        if not savedAnimate then
            savedAnimate = anim:Clone()
        end
        anim:Destroy()
    end
    S.unwalkEnabled = true
end

local function stopUnwalk()
    if not S.unwalkEnabled then return end
    S.unwalkEnabled = false
    local c = LP.Character
    if c and savedAnimate then
        local existing = c:FindFirstChild("Animate")
        if existing and existing ~= savedAnimate then existing:Destroy() end
        savedAnimate.Parent = c
        savedAnimate.Disabled = false
        savedAnimate = nil
    end
end

-- AUTO LEFT / RIGHT
local POS = S.AP

function startAutoLeft()
    if S.alConn then S.alConn:Disconnect() end
    S.alPhase = 1
    S.alConn = RunService.Heartbeat:Connect(function()
        if not S.autoLeftEnabled then return end
        local c = LP.Character; if not c then return end
        local root = c:FindFirstChild("HumanoidRootPart")
        local hum = c:FindFirstChildOfClass("Humanoid")
        if not root or not hum then return end
        local spd = S.NS
        if S.alPhase == 1 then
            local tgt = Vector3.new(POS.L1.X, root.Position.Y, POS.L1.Z)
            if (tgt - root.Position).Magnitude < 1 then
                S.alPhase = 2
                return
            end
            local d = (POS.L1 - root.Position)
            local mv = Vector3.new(d.X, 0, d.Z).Unit
            hum:Move(mv, false)
            root.AssemblyLinearVelocity = Vector3.new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
        elseif S.alPhase == 2 then
            local tgt = Vector3.new(POS.L2.X, root.Position.Y, POS.L2.Z)
            if (tgt - root.Position).Magnitude < 1 then
                hum:Move(Vector3.zero, false)
                root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
                S.autoLeftEnabled = false
                if S.alConn then S.alConn:Disconnect(); S.alConn = nil end
                S.alPhase = 1
                if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end
                if S._setPButtonActive and S._btnAAL then
                    S._setPButtonActive(S._btnAAL, S._bsAAL, S._l1AAL, S._l2AAL, false)
                end
                task.defer(S.startMovement)
                return
            end
            local d = (POS.L2 - root.Position)
            local mv = Vector3.new(d.X, 0, d.Z).Unit
            hum:Move(mv, false)
            root.AssemblyLinearVelocity = Vector3.new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
        end
    end)
end

function stopAutoLeft()
    if S.alConn then S.alConn:Disconnect(); S.alConn = nil end
    S.alPhase = 1
    local c = LP.Character
    if c then
        local hum = c:FindFirstChildOfClass("Humanoid")
        if hum then hum:Move(Vector3.zero, false) end
        local root = c:FindFirstChild("HumanoidRootPart")
        if root then root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0) end
    end
    S.autoLeftEnabled = false
    if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end
end

function startAutoRight()
    if S.arConn then S.arConn:Disconnect() end
    S.arPhase = 1
    S.arConn = RunService.Heartbeat:Connect(function()
        if not S.autoRightEnabled then return end
        local c = LP.Character; if not c then return end
        local root = c:FindFirstChild("HumanoidRootPart")
        local hum = c:FindFirstChildOfClass("Humanoid")
        if not root or not hum then return end
        local spd = S.NS
        if S.arPhase == 1 then
            local tgt = Vector3.new(POS.R1.X, root.Position.Y, POS.R1.Z)
            if (tgt - root.Position).Magnitude < 1 then
                S.arPhase = 2
                return
            end
            local d = (POS.R1 - root.Position)
            local mv = Vector3.new(d.X, 0, d.Z).Unit
            hum:Move(mv, false)
            root.AssemblyLinearVelocity = Vector3.new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
        elseif S.arPhase == 2 then
            local tgt = Vector3.new(POS.R2.X, root.Position.Y, POS.R2.Z)
            if (tgt - root.Position).Magnitude < 1 then
                hum:Move(Vector3.zero, false)
                root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
                S.autoRightEnabled = false
                if S.arConn then S.arConn:Disconnect(); S.arConn = nil end
                S.arPhase = 1
                if S.autoRightSetVisual then S.autoRightSetVisual(false) end
                if S._setPButtonActive and S._btnAAR then
                    S._setPButtonActive(S._btnAAR, S._bsAAR, S._l1AAR, S._l2AAR, false)
                end
                task.defer(S.startMovement)
                return
            end
            local d = (POS.R2 - root.Position)
            local mv = Vector3.new(d.X, 0, d.Z).Unit
            hum:Move(mv, false)
            root.AssemblyLinearVelocity = Vector3.new(mv.X * spd, root.AssemblyLinearVelocity.Y, mv.Z * spd)
        end
    end)
end

function stopAutoRight()
    if S.arConn then S.arConn:Disconnect(); S.arConn = nil end
    S.arPhase = 1
    local c = LP.Character
    if c then
        local hum = c:FindFirstChildOfClass("Humanoid")
        if hum then hum:Move(Vector3.zero, false) end
        local root = c:FindFirstChild("HumanoidRootPart")
        if root then root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0) end
    end
    S.autoRightEnabled = false
    if S.autoRightSetVisual then S.autoRightSetVisual(false) end
end

-- MEDUSA COUNTER
local function findMedusa()
    local char = LP.Character
    if not char then return nil end
    for _, tool in ipairs(char:GetChildren()) do
        if tool:IsA("Tool") then
            local name = tool.Name:lower()
            if name:find("medusa") or name:find("head") or name:find("stone") then
                return tool
            end
        end
    end
    local bp = LP:FindFirstChild("Backpack")
    if bp then
        for _, tool in ipairs(bp:GetChildren()) do
            if tool:IsA("Tool") then
                local name = tool.Name:lower()
                if name:find("medusa") or name:find("head") or name:find("stone") then
                    return tool
                end
            end
        end
    end
    return nil
end

local function useMedusaCounter()
    if S.medusaDebounce then return end
    if tick() - S.medusaLastUsed < S.MEDUSA_COOLDOWN then return end
    local char = LP.Character
    if not char then return end
    S.medusaDebounce = true
    local med = findMedusa()
    if not med then
        S.medusaDebounce = false
        return
    end
    if med.Parent ~= char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum:EquipTool(med) end
    end
    pcall(function() med:Activate() end)
    S.medusaLastUsed = tick()
    S.medusaDebounce = false
end

local function onAnchorChanged(part)
    return part:GetPropertyChangedSignal("Anchored"):Connect(function()
        if part.Anchored and part.Transparency == 1 and S.medusaCounterEnabled then
            useMedusaCounter()
        end
    end)
end

local function setupMedusaCounter(char)
    for _, c in pairs(S.medusaConns) do pcall(function() c:Disconnect() end) end
    S.medusaConns = {}
    if not char then return end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            table.insert(S.medusaConns, onAnchorChanged(part))
        end
    end
    table.insert(S.medusaConns, char.DescendantAdded:Connect(function(part)
        if part:IsA("BasePart") then
            table.insert(S.medusaConns, onAnchorChanged(part))
        end
    end))
end

local function stopMedusaCounter()
    for _, c in pairs(S.medusaConns) do pcall(function() c:Disconnect() end) end
    S.medusaConns = {}
end

-- FPS BOOST
local function applyFPSBoost()
    safeSetfpscap(999999999)
    removeCharacterAccessories()
    local function pO(v)
        pcall(function()
            if v:IsA("Model") then
                v.LevelOfDetail = Enum.ModelLevelOfDetail.Disabled
                v.ModelStreamingMode = Enum.ModelStreamingMode.Nonatomic
            elseif v:IsA("MeshPart") then
                v.CastShadow = false; v.DoubleSided = false
                v.RenderFidelity = Enum.RenderFidelity.Performance
            elseif v:IsA("BasePart") then
                v.CastShadow = false; v.Material = Enum.Material.Plastic; v.Reflectance = 0
            elseif v:IsA("Decal") or v:IsA("Texture") then
                v.Transparency = 1
            elseif v:IsA("SpecialMesh") then
                v.TextureId = ""
            elseif v:IsA("Fire") or v:IsA("SpotLight") or v:IsA("Smoke")
                or v:IsA("Sparkles") or v:IsA("ParticleEmitter")
                or v:IsA("Trail") or v:IsA("Beam") then
                v.Enabled = false
            elseif v:IsA("SurfaceAppearance") or v:IsA("MaterialVariant") then
                v:Destroy()
            elseif v:IsA("Attachment") then
                v.Visible = false
            end
        end)
    end
    for _, v in pairs(workspace:GetDescendants()) do pO(v) end
    pcall(function()
        local L = Lighting
        for _, v in pairs(L:GetDescendants()) do
            pcall(function()
                if v:IsA("Sky") or v:IsA("Atmosphere") or v:IsA("BloomEffect")
                    or v:IsA("BlurEffect") or v:IsA("SunRaysEffect")
                    or v:IsA("DepthOfFieldEffect") or v:IsA("Clouds")
                    or v:IsA("PostEffect") or v:IsA("ColorCorrectionEffect") then
                    v:Destroy()
                end
            end)
        end
        safeSethiddenproperty(L, "Technology", Enum.Technology.Legacy)
        L.GlobalShadows = false; L.FogEnd = 9e9; L.Brightness = 0
        local ter = workspace:FindFirstChildOfClass("Terrain")
        if ter then
            safeSethiddenproperty(ter, "Decoration", false)
            ter.WaterReflectance = 0; ter.WaterTransparency = 0.7
            ter.WaterWaveSize = 0; ter.WaterWaveSpeed = 0
        end
    end)
    workspace.DescendantAdded:Connect(function(v)
        if S.fpsBoostEnabled then task.spawn(pO, v) end
    end)
end

local function stopFPSBoost()
    S.fpsBoostEnabled = false
    restoreAccessories()
end

-- TP FLOOR
local function runTPFloor()
    pcall(function()
        local char = LP.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local rp = RaycastParams.new()
        rp.FilterDescendantsInstances = {char}
        rp.FilterType = Enum.RaycastFilterType.Exclude
        local res = workspace:Raycast(hrp.Position, Vector3.new(0, -500, 0), rp)
        if res then
            hrp.CFrame = CFrame.new(hrp.Position.X, res.Position.Y + hrp.Size.Y/2 + 0.5, hrp.Position.Z)
            hrp.Velocity = Vector3.zero
            pcall(function() hrp.AssemblyLinearVelocity = Vector3.zero end)
            pcall(function() hrp.AssemblyAngularVelocity = Vector3.zero end)
        end
    end)
end

-- AUTO STEAL
local getconnections = getconnections or get_signal_cons or getconnects or (syn and syn.get_signal_cons)

local function isMyPlotByName(pn)
    local ct = tick()
    if S.Steal.plotCache[pn] and (ct - (S.Steal.plotCacheTime[pn] or 0)) < 2 then return S.Steal.plotCache[pn] end
    local plots = workspace:FindFirstChild("Plots"); if not plots then S.Steal.plotCache[pn]=false; S.Steal.plotCacheTime[pn]=ct; return false end
    local plot = plots:FindFirstChild(pn); if not plot then S.Steal.plotCache[pn]=false; S.Steal.plotCacheTime[pn]=ct; return false end
    local sign = plot:FindFirstChild("PlotSign")
    if sign then local yb = sign:FindFirstChild("YourBase"); if yb and yb:IsA("BillboardGui") then local r = yb.Enabled==true; S.Steal.plotCache[pn]=r; S.Steal.plotCacheTime[pn]=ct; return r end end
    S.Steal.plotCache[pn]=false; S.Steal.plotCacheTime[pn]=ct; return false
end

local function findNearestPrompt()
    local c = LP.Character; if not c then return nil end
    local root = c:FindFirstChild("HumanoidRootPart"); if not root then return nil end
    local ct = tick()
    if ct - S.Steal.promptCacheTime < 0.08 and #S.Steal.cachedPrompts > 0 then
        local np, nd = nil, math.huge
        for _, data in ipairs(S.Steal.cachedPrompts) do
            if data.spawn then local dist = (data.spawn.Position - root.Position).Magnitude; if dist <= S.Steal.StealRadius and dist < nd then np = data.prompt; nd = dist end end
        end
        if np then return np end
    end
    S.Steal.cachedPrompts = {}; S.Steal.promptCacheTime = ct
    local plots = workspace:FindFirstChild("Plots"); if not plots then return nil end
    local np, nd = nil, math.huge
    for _, plot in ipairs(plots:GetChildren()) do
        if isMyPlotByName(plot.Name) then continue end
        local pods = plot:FindFirstChild("AnimalPodiums"); if not pods then continue end
        for _, pod in ipairs(pods:GetChildren()) do
            pcall(function()
                local base = pod:FindFirstChild("Base"); local sp = base and base:FindFirstChild("Spawn")
                if sp then local att = sp:FindFirstChild("PromptAttachment"); if att then
                    for _, child in ipairs(att:GetChildren()) do
                        if child:IsA("ProximityPrompt") then
                            local dist = (sp.Position - root.Position).Magnitude
                            table.insert(S.Steal.cachedPrompts, {prompt=child, spawn=sp})
                            if dist <= S.Steal.StealRadius and dist < nd then np=child; nd=dist end
                            break
                        end
                    end
                end end
            end)
        end
    end
    return np
end

local function executeSteal(prompt)
    local ct = tick()
    if S.Steal.isStealing then return end
    if not S.Steal.Data[prompt] then
        S.Steal.Data[prompt] = {hold={}, trigger={}, ready=true}
        pcall(function()
            if getconnections then
                for _, c2 in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do if c2.Function then table.insert(S.Steal.Data[prompt].hold, c2.Function) end end
                for _, c2 in ipairs(getconnections(prompt.Triggered)) do if c2.Function then table.insert(S.Steal.Data[prompt].trigger, c2.Function) end end
            else S.Steal.Data[prompt].useFallback = true end
        end)
        if #S.Steal.Data[prompt].hold == 0 and #S.Steal.Data[prompt].trigger == 0 then S.Steal.Data[prompt].useFallback = true end
    end
    local data = S.Steal.Data[prompt]; if not data.ready then return end
    data.ready = false; S.Steal.isStealing = true; S.Steal.stealStartTime = ct
    if S.Conns.progress then S.Conns.progress:Disconnect() end
    S.Conns.progress = RunService.Heartbeat:Connect(function()
        if not S.Steal.isStealing then S.Conns.progress:Disconnect(); return end
        local prog = math.clamp((tick() - S.Steal.stealStartTime) / S.Steal.StealDuration, 0, 1)
        if S.progressFill then S.progressFill.Size = UDim2.new(prog, 0, 1, 0) end
        if S.progressPct then S.progressPct.Text = math.floor(prog * 100) .. "%" end
    end)
    task.spawn(function()
        local ok = false
        pcall(function() if not data.useFallback then for _, fn in ipairs(data.hold) do task.spawn(fn) end; task.wait(S.Steal.StealDuration); for _, fn in ipairs(data.trigger) do task.spawn(fn) end; ok=true end end)
        if not ok and fireproximityprompt then pcall(function() fireproximityprompt(prompt); ok=true end) end
        if not ok then pcall(function() prompt:InputHoldBegin(); task.wait(S.Steal.StealDuration); prompt:InputHoldEnd() end) end
        if S.Conns.progress then S.Conns.progress:Disconnect() end
        if S.progressPct then S.progressPct.Text = "0%" end
        if S.progressFill then S.progressFill.Size = UDim2.new(0,0,1,0) end
        data.ready = true
        S.Steal.isStealing = false
    end)
end

local function startAutoSteal()
    if S.stealConn then S.stealConn:Disconnect() end
    local _stealTimer = 0
    S.stealConn = RunService.Heartbeat:Connect(function(dt)
        if not S.stealActive or S.Steal.isStealing then return end
        _stealTimer = _stealTimer + dt
        if _stealTimer < 0.02 then return end
        _stealTimer = 0
        local p = findNearestPrompt(); if p then executeSteal(p) end
    end)
end

local function stopAutoSteal()
    if S.stealConn then S.stealConn:Disconnect(); S.stealConn = nil end
    S.Steal.isStealing = false
    S.Steal.plotCache = {}; S.Steal.plotCacheTime = {}; S.Steal.cachedPrompts = {}
    if S.progressPct then S.progressPct.Text = "0%" end
    if S.progressFill then S.progressFill.Size = UDim2.new(0,0,1,0) end
end

-- NOCLIP
local _noclipCache = {}
RunService.Stepped:Connect(function(_, dt)
    S._noclipTimer = S._noclipTimer + dt
    if S._noclipTimer < 0.15 then return end
    S._noclipTimer = 0
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local cached = _noclipCache[p]
            if not cached or cached.char ~= p.Character then
                local parts = {}
                for _, obj in ipairs(p.Character:GetDescendants()) do
                    if obj:IsA("BasePart") then table.insert(parts, obj) end
                end
                _noclipCache[p] = {char = p.Character, parts = parts}
                cached = _noclipCache[p]
            end
            for _, part in ipairs(cached.parts) do
                if part and part.Parent then part.CanCollide = false end
            end
        else
            _noclipCache[p] = nil
        end
    end
end)

-- FPS COUNTER
RunService.RenderStepped:Connect(function()
    S._fpsCount = S._fpsCount + 1
    local now = tick()
    if now - S._lastFpsTime >= 1 then
        S.currentFPS = math.floor(S._fpsCount/(now - S._lastFpsTime))
        S._fpsCount = 0
        S._lastFpsTime = now
    end
end)

-- SAVE CONFIG
saveConfig = function()
    pcall(function()
        local function ks(e)
            return {kb = e.kb and e.kb.Name or nil, gp = e.gp and e.gp.Name or nil}
        end
        local cfg = {
            normalSpeed = S.NS, carrySpeed = S.CS, laggerSpeed = S.LS, laggerSpeed2 = S.LS2,
            laggerMode = S.speedMode and 0 or S.laggerMode,
            dropBrainrotKey = ks(S.KB.DropBrainrot), autoLeftKey = ks(S.KB.AutoLeft),
            autoRightKey = ks(S.KB.AutoRight), autoBatKey = ks(S.KB.AutoBat),
            tpFloorKey = ks(S.KB.TPFlor), guiHideKey = ks(S.KB.GuiHide),
            speedToggleKey = ks(S.KB.SpeedToggle), laggerToggleKey = ks(S.KB.LaggerToggle),
            grabRadius = S.Steal.StealRadius, antiRagdoll = S.antiRagdollEnabled,
            autoStealEnabled = S.stealActive, infiniteJump = S.infJumpEnabled,
            medusaCounter = S.medusaCounterEnabled, carryMode = S.speedMode,
            batAimbot = S.batAimbotEnabled,
            batAimbotSpeed = S.batAimbotSpeed,
            unwalkEnabled = S.unwalkEnabled,
            lockUI = S.lockUIEnabled, fpsBoost = S.fpsBoostEnabled,
            hideOpiumButtons = S.hideOpiumButtonsEnabled or false,
            holdJumpEnabled = S.holdJumpEnabled,
            autoTpDownEnabled = S.autoTpDownEnabled, 
            autoTpDownYTarget = S.autoTpDownYTarget,
            autoTpDownHeightLimit = S.autoTpDownHeightLimit,
            autoTPDownKey = ks(S.KB.AutoTPDown),
            batCounter = S.batCounterEnabled,
            stealDuration = S.Steal.StealDuration,
            galaxyMode = galaxyOn,
            hudScale = S.hudScale,
            bypassTogglePos = {X = bypassPanelFrame.Position.X.Offset, Y = bypassPanelFrame.Position.Y.Offset},
            floatingPanelPos = S.floatingPanelFrame and {X = S.floatingPanelFrame.Position.X.Offset, Y = S.floatingPanelFrame.Position.Y.Offset} or nil,
            bypassAimbotEnabled = bypassState.enabled,
            ninoTimeEnabled = S.ninoTimeEnabled,
        }
        local ok, data = pcall(function() return HS:JSONEncode(cfg) end)
        if ok and data then safeWritefile(S.CONFIG_FILE, data) end
    end)
end

local function resetFloatingPanel()
    if S.floatingPanelFrame then
        S.floatingPanelFrame.Position = UDim2.new(1, -163, 0.5, -200)
        saveConfig()
    end
end

updateFloatingButtons = function()
    if not S._setPButtonActive then return end
    local fb = S._floatingButtons
    if fb.lagger then updateLaggerButtonVisual() end
    if fb.carry then S._setPButtonActive(fb.carry, fb.strokeCarry, fb.l1Carry, fb.l2Carry, S.speedMode) end
    if fb.autoLeft then S._setPButtonActive(fb.autoLeft, fb.strokeAutoLeft, fb.l1AutoLeft, fb.l2AutoLeft, S.autoLeftEnabled) end
    if fb.autoRight then S._setPButtonActive(fb.autoRight, fb.strokeAutoRight, fb.l1AutoRight, fb.l2AutoRight, S.autoRightEnabled) end
    if fb.bat then S._setPButtonActive(fb.bat, fb.strokeBat, fb.l1Bat, fb.l2Bat, S.batAimbotEnabled) end
    if fb.autoTPDown then S._setPButtonActive(fb.autoTPDown, fb.strokeAutoTPDown, fb.l1AutoTPDown, fb.l2AutoTPDown, S.autoTpDownEnabled) end
end

local function setUILock(enabled)
    S.lockUIEnabled = enabled
    if S.mainMenuFrame then S.mainMenuFrame.Active = not enabled end
    if S.miniToggleButton then S.miniToggleButton.Active = not enabled end
    if S.floatingPanelFrame then S.floatingPanelFrame.Active = not enabled end
    if bypassPanelFrame then bypassPanelFrame.Active = not enabled end
end

local function makeDraggable(frame, isFloatingPanel)
    local dragging, dragStart, startPos = false, nil, nil
    frame.InputBegan:Connect(function(inp)
        if S.lockUIEnabled then return end
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = inp.Position
            startPos = frame.Position
            inp.Changed:Connect(function()
                if inp.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    UIS.InputChanged:Connect(function(inp)
        if S.lockUIEnabled or not dragging then return end
        if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
            local delta = inp.Position - dragStart
            if delta.Magnitude > 2 then
                local newX = startPos.X.Offset + delta.X
                local newY = startPos.Y.Offset + delta.Y
                frame.Position = UDim2.new(startPos.X.Scale, newX, startPos.Y.Scale, newY)
                if isFloatingPanel then saveConfig() end
            end
        end
    end)
end

-- ============================================================
-- INTERFAZ PRINCIPAL (NEGRO Y PÚRPURA)
-- ============================================================
local function buildGui_createScrollingPages(rightPanel)
    local pages = {}
    for _, n in ipairs({"Speed", "Main", "Move", "Config", "Nublina"}) do
        local sf = Instance.new("ScrollingFrame", rightPanel)
        sf.Size = UDim2.new(1,0,1,0)
        sf.BackgroundTransparency = 1
        sf.BorderSizePixel = 0
        sf.ScrollBarThickness = 6
        sf.ScrollingEnabled = true
        sf.Visible = false
        sf.AutomaticCanvasSize = Enum.AutomaticSize.Y

        local ll = Instance.new("UIListLayout", sf)
        ll.SortOrder = Enum.SortOrder.LayoutOrder
        ll.Padding = UDim.new(0, 4)
        ll.FillDirection = Enum.FillDirection.Vertical

        local pp = Instance.new("UIPadding", sf)
        pp.PaddingLeft = UDim.new(0, 12)
        pp.PaddingRight = UDim.new(0, 12)
        pp.PaddingTop = UDim.new(0, 12)
        pp.PaddingBottom = UDim.new(0, 40)

        pages[n] = sf
    end
    return pages
end

local rowCounts = {Speed = 0, Main = 0, Move = 0, Config = 0, Nublina = 0}

local function mkCard(pg, pages, h)
    local C_CARD = Color3.fromRGB(18,4,4)
    rowCounts[pg] = rowCounts[pg] + 1
    local f = Instance.new("Frame", pages[pg])
    f.Size = UDim2.new(1,0,0,h or 38)
    f.BackgroundColor3 = C_CARD
    f.BorderSizePixel = 0
    f.LayoutOrder = rowCounts[pg]
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 8)
    local stroke = Instance.new("UIStroke", f)
    stroke.Color = Color3.fromRGB(100,0,0)
    stroke.Thickness = 0.5
    return f
end

local function mkToggle(pg, pages, label, defKey, defOn, onToggle, onKeyChanged)
    local C_ON = Color3.fromRGB(200,0,0)
    local C_OFF = Color3.fromRGB(100,0,0)
    local C_WHITE = Color3.fromRGB(255,255,255)
    local card = mkCard(pg, pages, 38)
    local lbl = Instance.new("TextLabel", card)
    lbl.Size = UDim2.new(0,140,1,0)
    lbl.Position = UDim2.new(0,12,0,0)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.TextColor3 = C_WHITE
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    
    local keyBtn = nil
    if defKey then
        local keyName = (defKey or Enum.KeyCode.Unknown).Name
        keyBtn = Instance.new("TextButton", card)
        keyBtn.Size = UDim2.new(0,60,0,24)
        keyBtn.Position = UDim2.new(1,-110,0.5,-12)
        keyBtn.BackgroundColor3 = Color3.fromRGB(35,6,6)
        keyBtn.BorderSizePixel = 0
        keyBtn.Text = keyName
        keyBtn.TextColor3 = C_WHITE
        keyBtn.Font = Enum.Font.GothamBold
        keyBtn.TextSize = 10
        Instance.new("UICorner", keyBtn).CornerRadius = UDim.new(0, 5)
        local listening = false
        keyBtn.MouseButton1Click:Connect(function()
            if listening then return end
            listening = true
            local prev = keyBtn.Text
            keyBtn.Text = "..."
            local conn
            conn = UIS.InputBegan:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.Keyboard or inp.UserInputType == Enum.UserInputType.Gamepad1 then
                    if inp.KeyCode ~= Enum.KeyCode.Escape then
                        keyBtn.Text = inp.KeyCode.Name
                        if onKeyChanged then onKeyChanged(inp.KeyCode, inp.UserInputType == Enum.UserInputType.Gamepad1) end
                    else
                        keyBtn.Text = prev
                    end
                    listening = false
                    conn:Disconnect()
                end
            end)
        end)
    end
    
    local pillBg = Instance.new("Frame", card)
    pillBg.Size = UDim2.new(0,28,0,16)
    pillBg.Position = UDim2.new(1,-36,0.5,-8)
    pillBg.BackgroundColor3 = defOn and C_ON or C_OFF
    pillBg.BorderSizePixel = 0
    Instance.new("UICorner", pillBg).CornerRadius = UDim.new(1,0)
    local dot = Instance.new("Frame", pillBg)
    dot.Size = UDim2.new(0,12,0,12)
    dot.Position = defOn and UDim2.new(1,-14,0.5,-6) or UDim2.new(0,2,0.5,-6)
    dot.BackgroundColor3 = defOn and Color3.fromRGB(18,4,4) or C_WHITE
    dot.BorderSizePixel = 0
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1,0)
    local isOn = defOn or false
    local function setV(on)
        isOn = on
        pillBg.BackgroundColor3 = on and C_ON or C_OFF
        dot.Position = on and UDim2.new(1,-14,0.5,-6) or UDim2.new(0,2,0.5,-6)
        dot.BackgroundColor3 = on and Color3.fromRGB(18,4,4) or C_WHITE
    end
    local clickArea = Instance.new("TextButton", card)
    clickArea.Size = UDim2.new(1,0,1,0)
    clickArea.BackgroundTransparency = 1
    clickArea.Text = ""
    clickArea.ZIndex = 3
    clickArea.MouseButton1Click:Connect(function()
        isOn = not isOn
        setV(isOn)
        if onToggle then onToggle(isOn) end
    end)
    if defOn then setV(true) end
    return setV, keyBtn
end

local function mkSlider(pg, pages, label, minVal, maxVal, default, onChange)
    local C_WHITE = Color3.fromRGB(255,255,255)
    local card = mkCard(pg, pages, 55)
    local lbl = Instance.new("TextLabel", card)
    lbl.Size = UDim2.new(1,0,0,20)
    lbl.Position = UDim2.new(0,12,0,8)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.TextColor3 = C_WHITE
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    
    local valueLabel = Instance.new("TextLabel", card)
    valueLabel.Size = UDim2.new(0,40,0,20)
    valueLabel.Position = UDim2.new(1,-52,0,8)
    valueLabel.BackgroundTransparency = 1
    valueLabel.Text = tostring(default)
    valueLabel.TextColor3 = C_WHITE
    valueLabel.Font = Enum.Font.GothamBold
    valueLabel.TextSize = 11
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right
    
    local sliderBg = Instance.new("Frame", card)
    sliderBg.Size = UDim2.new(1,-24,0,4)
    sliderBg.Position = UDim2.new(0,12,0,40)
    sliderBg.BackgroundColor3 = Color3.fromRGB(35,6,6)
    sliderBg.BorderSizePixel = 0
    Instance.new("UICorner", sliderBg).CornerRadius = UDim.new(1,0)
    
    local sliderFill = Instance.new("Frame", sliderBg)
    sliderFill.Size = UDim2.new((default - minVal) / (maxVal - minVal), 0, 1, 0)
    sliderFill.BackgroundColor3 = Color3.fromRGB(200,0,0)
    sliderFill.BorderSizePixel = 0
    Instance.new("UICorner", sliderFill).CornerRadius = UDim.new(1,0)
    
    local knob = Instance.new("Frame", card)
    knob.Size = UDim2.new(0,12,0,12)
    knob.Position = UDim2.new((default - minVal) / (maxVal - minVal), 0, 0, 34)
    knob.BackgroundColor3 = Color3.fromRGB(200,0,0)
    knob.BorderSizePixel = 0
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1,0)
    
    local dragging = false
    knob.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end)
    
    UIS.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    
    local function updateSlider(posX)
        local relX = math.clamp((posX - sliderBg.AbsolutePosition.X) / sliderBg.AbsoluteSize.X, 0, 1)
        local val = minVal + (maxVal - minVal) * relX
        val = math.floor(val * 10) / 10
        knob.Position = UDim2.new(relX, -6, 0, 34)
        sliderFill.Size = UDim2.new(relX, 0, 1, 0)
        valueLabel.Text = tostring(val)
        onChange(val)
    end
    
    UIS.InputChanged:Connect(function(inp)
        if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
            updateSlider(inp.Position.X)
        end
    end)
    
    sliderBg.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            updateSlider(inp.Position.X)
        end
    end)
end

local function mkInput(pg, pages, label, default, onChange)
    local C_WHITE = Color3.fromRGB(255,255,255)
    local card = mkCard(pg, pages, 38)
    local lbl = Instance.new("TextLabel", card)
    lbl.Size = UDim2.new(0.5,-10,1,0)
    lbl.Position = UDim2.new(0,12,0,0)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.TextColor3 = C_WHITE
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left

    local box = Instance.new("TextBox", card)
    box.Size = UDim2.new(0,80,0,28)
    box.Position = UDim2.new(1,-88,0.5,-14)
    box.BackgroundColor3 = Color3.fromRGB(35,6,6)
    box.BorderSizePixel = 0
    box.Text = tostring(default)
    box.TextColor3 = C_WHITE
    box.Font = Enum.Font.GothamBlack
    box.TextSize = 11
    box.ClearTextOnFocus = false
    pcall(function() box.ReturnKeyType = Enum.ReturnKeyType.Done end)
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 6)

    local lastVal = tostring(default)
    local isFocused = false

    local function applyValue()
        if not isFocused then return end
        isFocused = false
        local n = tonumber(box.Text)
        if n then
            lastVal = tostring(n)
            box.Text = lastVal
            onChange(n)
        else
            box.Text = lastVal
        end
        pcall(function() box:ReleaseFocus(false) end)
    end

    box.Focused:Connect(function()
        isFocused = true
    end)

    box.FocusLost:Connect(function()
        if isFocused then
            isFocused = false
            local n = tonumber(box.Text)
            if n then
                lastVal = tostring(n)
                box.Text = lastVal
                onChange(n)
            else
                box.Text = lastVal
            end
        end
    end)

    pcall(function()
        box.ReturnPressedFromOnScreenKeyboard:Connect(function()
            applyValue()
        end)
    end)

    UIS.TouchTap:Connect(function(positions)
        if not isFocused then return end
        pcall(function()
            local abs = box.AbsolutePosition
            local sz = box.AbsoluteSize
            local tp = positions[1]
            if tp then
                local inside = tp.X >= abs.X and tp.X <= abs.X + sz.X and tp.Y >= abs.Y and tp.Y <= abs.Y + sz.Y
                if not inside then applyValue() end
            end
        end)
    end)

    return box
end

local function buildGui_createMiniToggle(gui, showGuiFn)
    local C_WHITE = Color3.fromRGB(255,255,255)
    local miniToggleBtn = Instance.new("TextButton", gui)
    miniToggleBtn.Name = "MiniToggle"
    miniToggleBtn.Size = UDim2.new(0,160,0,36)
    miniToggleBtn.Position = UDim2.new(0,38,0,60)
    miniToggleBtn.BackgroundColor3 = Color3.fromRGB(10,2,2)
    miniToggleBtn.BorderSizePixel = 0
    miniToggleBtn.Text = ""
    miniToggleBtn.ZIndex = 20
    miniToggleBtn.Visible = false
    Instance.new("UICorner", miniToggleBtn).CornerRadius = UDim.new(0,8)
    local miniStroke = Instance.new("UIStroke", miniToggleBtn)
    miniStroke.Color = C_WHITE
    miniStroke.Thickness = 1
    miniStroke.Transparency = 0.92
    local miniMainText = Instance.new("TextLabel", miniToggleBtn)
    miniMainText.Size = UDim2.new(1,-38,1,0)
    miniMainText.Position = UDim2.new(0,32,0,0)
    miniMainText.BackgroundTransparency = 1
    miniMainText.Text = "LNXXXS HUB"
    miniMainText.TextColor3 = C_WHITE
    miniMainText.Font = Enum.Font.GothamBlack
    miniMainText.TextSize = 14
    miniMainText.TextXAlignment = Enum.TextXAlignment.Left
    miniMainText.ZIndex = 21
    makeDraggable(miniToggleBtn, false)
    miniToggleBtn.MouseButton1Click:Connect(showGuiFn)
    return miniToggleBtn
end

-- ============================================================
-- TABS DE CONFIGURACIÓN
-- ============================================================
local function buildNublinaTab(pages)
    local Lighting = game:GetService("Lighting")
    local TweenService = game:GetService("TweenService")

    local fogEnabled = false
    local rainEnabled = false

    local fogStartVal = 50
    local fogEndVal = 250
    local hazeVal = 3.5
    local densityVal = 0.5
    local clockVal = 16.5
    local brightnessVal = 1.8

    local savedFogStart = Lighting.FogStart
    local savedFogEnd = Lighting.FogEnd
    local savedBrightness = Lighting.Brightness
    local savedClock = Lighting.ClockTime

    local function applyFog()
        if not fogEnabled then return end
        Lighting.FogStart = fogStartVal
        Lighting.FogEnd = fogEndVal
        Lighting.Brightness = brightnessVal
        Lighting.ClockTime = clockVal
        local atm = Lighting:FindFirstChildOfClass("Atmosphere")
        if not atm then atm = Instance.new("Atmosphere"); atm.Parent = Lighting end
        TweenService:Create(atm, TweenInfo.new(1), {Density = densityVal, Haze = hazeVal}):Play()
        local terrain = workspace.Terrain
        if terrain then
            local clouds = terrain:FindFirstChildOfClass("Clouds")
            if clouds then
                clouds.Cover = 0.65
                clouds.Density = 0.5
                clouds.Color = Color3.fromRGB(210, 210, 210)
            end
        end
    end

    local function removeFog()
        Lighting.FogStart = savedFogStart
        Lighting.FogEnd = savedFogEnd
        Lighting.Brightness = savedBrightness
        Lighting.ClockTime = savedClock
        local atm = Lighting:FindFirstChildOfClass("Atmosphere")
        if atm then
            TweenService:Create(atm, TweenInfo.new(1), {Density = 0, Haze = 0}):Play()
        end
    end

    mkToggle("Nublina", pages, "Niebla", nil, false, function(on)
        fogEnabled = on
        if on then
            savedFogStart = Lighting.FogStart
            savedFogEnd = Lighting.FogEnd
            savedBrightness = Lighting.Brightness
            savedClock = Lighting.ClockTime
            applyFog()
        else
            removeFog()
        end
    end)

    mkSlider("Nublina", pages, "Fog Start", 0, 500, fogStartVal, function(v)
        fogStartVal = v
        if fogEnabled then Lighting.FogStart = v end
    end)

    mkSlider("Nublina", pages, "Fog End", 50, 2000, fogEndVal, function(v)
        fogEndVal = v
        if fogEnabled then Lighting.FogEnd = v end
    end)

    mkSlider("Nublina", pages, "Haze", 0, 10, hazeVal, function(v)
        hazeVal = v
        if fogEnabled then
            local atm = Lighting:FindFirstChildOfClass("Atmosphere")
            if atm then atm.Haze = v end
        end
    end)

    mkSlider("Nublina", pages, "Densidad", 0, 1, densityVal, function(v)
        densityVal = v
        if fogEnabled then
            local atm = Lighting:FindFirstChildOfClass("Atmosphere")
            if atm then atm.Density = v end
        end
    end)

    mkSlider("Nublina", pages, "Hora del dia", 0, 24, clockVal, function(v)
        clockVal = v
        if fogEnabled then Lighting.ClockTime = v end
    end)

    mkSlider("Nublina", pages, "Brillo", 0, 5, brightnessVal, function(v)
        brightnessVal = v
        if fogEnabled then Lighting.Brightness = v end
    end)

    mkToggle("Nublina", pages, "Lluvia", nil, false, function(on)
        rainEnabled = on
        local rainSound = workspace:FindFirstChild("RainSound")
        if rainSound and rainSound:IsA("Sound") then
            if on then
                rainSound.Volume = 0.4
                rainSound.Looped = true
                rainSound:Play()
            else
                rainSound:Stop()
            end
        end
    end)

    -- Boton preset: Noche de tormenta
    local card1 = mkCard("Nublina", pages, 38)
    local lbl1 = Instance.new("TextButton", card1)
    lbl1.Size = UDim2.new(1,-24,1,0)
    lbl1.Position = UDim2.new(0,12,0,0)
    lbl1.BackgroundColor3 = Color3.fromRGB(40,10,10)
    lbl1.BorderSizePixel = 0
    lbl1.Text = "Preset: Tormenta Nocturna"
    lbl1.TextColor3 = Color3.fromRGB(255,255,255)
    lbl1.Font = Enum.Font.GothamBold
    lbl1.TextSize = 11
    Instance.new("UICorner", lbl1).CornerRadius = UDim.new(0, 6)
    lbl1.MouseButton1Click:Connect(function()
        fogStartVal = 10
        fogEndVal = 100
        hazeVal = 5
        densityVal = 0.7
        clockVal = 2
        brightnessVal = 0.3
        fogEnabled = true
        applyFog()
    end)

    -- Boton preset: Amanecer neblinoso
    local card2 = mkCard("Nublina", pages, 38)
    local lbl2 = Instance.new("TextButton", card2)
    lbl2.Size = UDim2.new(1,-24,1,0)
    lbl2.Position = UDim2.new(0,12,0,0)
    lbl2.BackgroundColor3 = Color3.fromRGB(40,10,10)
    lbl2.BorderSizePixel = 0
    lbl2.Text = "Preset: Amanecer Neblinoso"
    lbl2.TextColor3 = Color3.fromRGB(255,255,255)
    lbl2.Font = Enum.Font.GothamBold
    lbl2.TextSize = 11
    Instance.new("UICorner", lbl2).CornerRadius = UDim.new(0, 6)
    lbl2.MouseButton1Click:Connect(function()
        fogStartVal = 30
        fogEndVal = 180
        hazeVal = 3
        densityVal = 0.4
        clockVal = 6.5
        brightnessVal = 1.2
        fogEnabled = true
        applyFog()
    end)

    -- Boton preset: Dia soleado (reset)
    local card3 = mkCard("Nublina", pages, 38)
    local lbl3 = Instance.new("TextButton", card3)
    lbl3.Size = UDim2.new(1,-24,1,0)
    lbl3.Position = UDim2.new(0,12,0,0)
    lbl3.BackgroundColor3 = Color3.fromRGB(40,10,10)
    lbl3.BorderSizePixel = 0
    lbl3.Text = "Preset: Dia Soleado (Reset)"
    lbl3.TextColor3 = Color3.fromRGB(255,255,255)
    lbl3.Font = Enum.Font.GothamBold
    lbl3.TextSize = 11
    Instance.new("UICorner", lbl3).CornerRadius = UDim.new(0, 6)
    lbl3.MouseButton1Click:Connect(function()
        fogEnabled = false
        removeFog()
        -- Limpiar agujero negro si existe
        pcall(function()
            if workspace:FindFirstChild("LnxxxsBlackHole") then workspace.LnxxxsBlackHole:Destroy() end
            if workspace:FindFirstChild("LnxxxsBlackHoleRing") then workspace.LnxxxsBlackHoleRing:Destroy() end
            if Lighting:FindFirstChild("LnxxxsBlackHoleSky") then Lighting.LnxxxsBlackHoleSky:Destroy() end
            Lighting.ExposureCompensation = 0
        end)
    end)

    -- Preset: Neblina Roja
    local cardR = mkCard("Nublina", pages, 38)
    local lblR = Instance.new("TextButton", cardR)
    lblR.Size = UDim2.new(1,-24,1,0)
    lblR.Position = UDim2.new(0,12,0,0)
    lblR.BackgroundColor3 = Color3.fromRGB(60,5,5)
    lblR.BorderSizePixel = 0
    lblR.Text = "🔴 Neblina Roja"
    lblR.TextColor3 = Color3.fromRGB(255,80,80)
    lblR.Font = Enum.Font.GothamBold
    lblR.TextSize = 11
    Instance.new("UICorner", lblR).CornerRadius = UDim.new(0, 6)
    lblR.MouseButton1Click:Connect(function()
        fogStartVal = 5
        fogEndVal = 120
        hazeVal = 4
        densityVal = 0.6
        clockVal = 14
        brightnessVal = 1.0
        fogEnabled = true
        Lighting.FogColor = Color3.fromRGB(180, 0, 0)
        applyFog()
        local atm = Lighting:FindFirstChildOfClass("Atmosphere")
        if atm then atm.Color = Color3.fromRGB(120, 0, 0) end
    end)

    -- Preset: Neblina Azul
    local cardB = mkCard("Nublina", pages, 38)
    local lblB = Instance.new("TextButton", cardB)
    lblB.Size = UDim2.new(1,-24,1,0)
    lblB.Position = UDim2.new(0,12,0,0)
    lblB.BackgroundColor3 = Color3.fromRGB(5,10,60)
    lblB.BorderSizePixel = 0
    lblB.Text = "🔵 Neblina Azul"
    lblB.TextColor3 = Color3.fromRGB(80,160,255)
    lblB.Font = Enum.Font.GothamBold
    lblB.TextSize = 11
    Instance.new("UICorner", lblB).CornerRadius = UDim.new(0, 6)
    lblB.MouseButton1Click:Connect(function()
        fogStartVal = 5
        fogEndVal = 150
        hazeVal = 3.5
        densityVal = 0.55
        clockVal = 4
        brightnessVal = 0.6
        fogEnabled = true
        Lighting.FogColor = Color3.fromRGB(0, 40, 180)
        applyFog()
        local atm = Lighting:FindFirstChildOfClass("Atmosphere")
        if atm then atm.Color = Color3.fromRGB(0, 30, 130) end
    end)

    -- Preset: Neblina Morada
    local cardP = mkCard("Nublina", pages, 38)
    local lblP = Instance.new("TextButton", cardP)
    lblP.Size = UDim2.new(1,-24,1,0)
    lblP.Position = UDim2.new(0,12,0,0)
    lblP.BackgroundColor3 = Color3.fromRGB(30,5,55)
    lblP.BorderSizePixel = 0
    lblP.Text = "🟣 Neblina Morada"
    lblP.TextColor3 = Color3.fromRGB(180,80,255)
    lblP.Font = Enum.Font.GothamBold
    lblP.TextSize = 11
    Instance.new("UICorner", lblP).CornerRadius = UDim.new(0, 6)
    lblP.MouseButton1Click:Connect(function()
        fogStartVal = 5
        fogEndVal = 130
        hazeVal = 4.5
        densityVal = 0.65
        clockVal = 3
        brightnessVal = 0.4
        fogEnabled = true
        Lighting.FogColor = Color3.fromRGB(90, 0, 160)
        applyFog()
        local atm = Lighting:FindFirstChildOfClass("Atmosphere")
        if atm then atm.Color = Color3.fromRGB(60, 0, 110) end
    end)

    -- Preset: Tormenta
    local cardT = mkCard("Nublina", pages, 38)
    local lblT = Instance.new("TextButton", cardT)
    lblT.Size = UDim2.new(1,-24,1,0)
    lblT.Position = UDim2.new(0,12,0,0)
    lblT.BackgroundColor3 = Color3.fromRGB(15,15,15)
    lblT.BorderSizePixel = 0
    lblT.Text = "⛈ Tormenta"
    lblT.TextColor3 = Color3.fromRGB(200,200,200)
    lblT.Font = Enum.Font.GothamBold
    lblT.TextSize = 11
    Instance.new("UICorner", lblT).CornerRadius = UDim.new(0, 6)
    lblT.MouseButton1Click:Connect(function()
        fogStartVal = 0
        fogEndVal = 80
        hazeVal = 6
        densityVal = 0.85
        clockVal = 13
        brightnessVal = 0.2
        fogEnabled = true
        Lighting.FogColor = Color3.fromRGB(40, 40, 50)
        applyFog()
        local atm = Lighting:FindFirstChildOfClass("Atmosphere")
        if atm then
            atm.Color = Color3.fromRGB(30, 30, 40)
            atm.Glare = 0
        end
        local terrain = workspace.Terrain
        if terrain then
            local clouds = terrain:FindFirstChildOfClass("Clouds")
            if clouds then
                clouds.Cover = 1
                clouds.Density = 1
                clouds.Color = Color3.fromRGB(50, 50, 60)
            end
        end
        local rainSound = workspace:FindFirstChild("RainSound")
        if rainSound and rainSound:IsA("Sound") then
            rainSound.Volume = 0.9
            rainSound.Looped = true
            rainSound:Play()
        end
    end)

    -- Preset: Agujero Negro
    local cardBH = mkCard("Nublina", pages, 38)
    local lblBH = Instance.new("TextButton", cardBH)
    lblBH.Size = UDim2.new(1,-24,1,0)
    lblBH.Position = UDim2.new(0,12,0,0)
    lblBH.BackgroundColor3 = Color3.fromRGB(2,2,2)
    lblBH.BorderSizePixel = 0
    lblBH.Text = "🌑 Agujero Negro"
    lblBH.TextColor3 = Color3.fromRGB(100,0,200)
    lblBH.Font = Enum.Font.GothamBold
    lblBH.TextSize = 11
    Instance.new("UICorner", lblBH).CornerRadius = UDim.new(0, 6)
    lblBH.MouseButton1Click:Connect(function()
        -- Atmosfera
        fogStartVal = 0
        fogEndVal = 300
        hazeVal = 2
        densityVal = 0.3
        clockVal = 0
        brightnessVal = 0
        fogEnabled = true
        Lighting.FogColor = Color3.fromRGB(0, 0, 0)
        Lighting.OutdoorAmbient = Color3.fromRGB(0, 0, 0)
        Lighting.ExposureCompensation = -3
        applyFog()
        -- Sky negro con estrellas (galaxy)
        local sky = Lighting:FindFirstChild("LnxxxsBlackHoleSky") or Instance.new("Sky")
        sky.Name = "LnxxxsBlackHoleSky"
        sky.SkyboxBk = "rbxassetid://90008389385236"
        sky.SkyboxDn = "rbxassetid://90008389385236"
        sky.SkyboxFt = "rbxassetid://90008389385236"
        sky.SkyboxLf = "rbxassetid://90008389385236"
        sky.SkyboxRt = "rbxassetid://90008389385236"
        sky.SkyboxUp = "rbxassetid://90008389385236"
        sky.Parent = Lighting
        -- Crear esfera negra gigante (agujero negro visual)
        pcall(function()
            -- Limpiar anterior
            if workspace:FindFirstChild("LnxxxsBlackHole") then workspace.LnxxxsBlackHole:Destroy() end
            if workspace:FindFirstChild("LnxxxsBlackHoleRing") then workspace.LnxxxsBlackHoleRing:Destroy() end
            if workspace:FindFirstChild("LnxxxsBlackHoleGlow") then workspace.LnxxxsBlackHoleGlow:Destroy() end

            local char = game:GetService("Players").LocalPlayer.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local playerPos = root and root.Position or Vector3.new(0, 0, 0)

            -- Posicion en el cielo: mismo X/Z que el jugador, muy arriba
            local bhPos = Vector3.new(playerPos.X, 900, playerPos.Z - 200)

            -- Nucleo negro (el agujero negro en si)
            local bh = Instance.new("Part")
            bh.Name = "LnxxxsBlackHole"
            bh.Shape = Enum.PartType.Ball
            bh.Size = Vector3.new(600, 600, 600)
            bh.CFrame = CFrame.new(bhPos)
            bh.Anchored = true
            bh.CanCollide = false
            bh.CastShadow = false
            bh.Color = Color3.fromRGB(0, 0, 0)
            bh.Material = Enum.Material.SmoothPlastic
            bh.Transparency = 0
            bh.Parent = workspace

            -- Halo exterior (glow morado/azul)
            local glow = Instance.new("Part")
            glow.Name = "LnxxxsBlackHoleGlow"
            glow.Shape = Enum.PartType.Ball
            glow.Size = Vector3.new(680, 680, 680)
            glow.CFrame = CFrame.new(bhPos)
            glow.Anchored = true
            glow.CanCollide = false
            glow.CastShadow = false
            glow.Color = Color3.fromRGB(80, 0, 180)
            glow.Material = Enum.Material.Neon
            glow.Transparency = 0.7
            glow.Parent = workspace

            -- Anillo de acrecion que rota
            local ring = Instance.new("Part")
            ring.Name = "LnxxxsBlackHoleRing"
            ring.Shape = Enum.PartType.Cylinder
            ring.Size = Vector3.new(18, 900, 900)
            ring.CFrame = CFrame.new(bhPos) * CFrame.Angles(math.rad(75), 0, math.rad(30))
            ring.Anchored = true
            ring.CanCollide = false
            ring.CastShadow = false
            ring.Color = Color3.fromRGB(100, 0, 255)
            ring.Material = Enum.Material.Neon
            ring.Transparency = 0.3
            ring.Parent = workspace

            -- Segundo anillo en angulo diferente
            local ring2 = Instance.new("Part")
            ring2.Name = "LnxxxsBlackHoleRing2"
            ring2.Shape = Enum.PartType.Cylinder
            ring2.Size = Vector3.new(12, 820, 820)
            ring2.CFrame = CFrame.new(bhPos) * CFrame.Angles(math.rad(60), math.rad(45), 0)
            ring2.Anchored = true
            ring2.CanCollide = false
            ring2.CastShadow = false
            ring2.Color = Color3.fromRGB(0, 100, 255)
            ring2.Material = Enum.Material.Neon
            ring2.Transparency = 0.5
            ring2.Parent = workspace

            -- Spin loop de los anillos
            local spinning = true
            task.spawn(function()
                local t = 0
                while spinning and ring and ring.Parent do
                    t = t + 0.015
                    ring.CFrame = CFrame.new(bhPos) * CFrame.Angles(math.rad(75), t, math.rad(30))
                    ring2.CFrame = CFrame.new(bhPos) * CFrame.Angles(math.rad(60), math.rad(45), -t * 0.7)
                    glow.Transparency = 0.65 + math.sin(t * 2) * 0.08
                    task.wait(0.03)
                end
            end)
        end)
    end)

end

local function buildSpeedTab(pages)
    S.normalBox = mkInput("Speed", pages, "Normal Speed", S.NS, function(v)
        if v>0 and v<=500 then S.NS = v; S.restartMovement(); saveConfig() end
    end)
    S.carryBox = mkInput("Speed", pages, "Carry Speed", S.CS, function(v)
        if v>0 and v<=500 then S.CS = v; S.restartMovement(); saveConfig() end
    end)
    S.laggerBox = mkInput("Speed", pages, "Lagger Speed 1", S.LS, function(v)
        if v>0 and v<=500 then S.LS = v; S.restartMovement(); saveConfig() end
    end)
    S.lagger2Box = mkInput("Speed", pages, "Lagger Speed 2", S.LS2, function(v)
        if v>0 and v<=500 then S.LS2 = v; S.restartMovement(); saveConfig() end
    end)

    S.speedClk, _ = mkToggle("Speed", pages, "Carry Mode", S.KB.SpeedToggle.kb, false, function(on)
        if on and S.laggerMode ~= 0 then
            S.laggerMode = 0
            if S.setLaggerVisual then S.setLaggerVisual(false) end
            updateLaggerButtonVisual()
        end
        S.speedMode = on
        S.restartMovement()
        updateFloatingButtons()
        saveConfig()
    end, function(k, isGp)
        if isGp then S.KB.SpeedToggle.gp = k; S.KB.SpeedToggle.kb = nil
        else S.KB.SpeedToggle.kb = k; S.KB.SpeedToggle.gp = nil end
        saveConfig()
    end)

    S.setLaggerVisual, _ = mkToggle("Speed", pages, "Lagger Mode", S.KB.LaggerToggle.kb, false, function(on)
        if on then
            if S.speedMode then
                S.speedMode = false
                if S.speedClk then S.speedClk(false) end
            end
            if S.laggerMode == 0 then S.laggerMode = 1
            elseif S.laggerMode == 1 then S.laggerMode = 2
            else S.laggerMode = 0 end
        else S.laggerMode = 0 end
        updateLaggerButtonVisual()
        S.restartMovement()
        updateFloatingButtons()
        saveConfig()
    end, function(k, isGp)
        if isGp then S.KB.LaggerToggle.gp = k; S.KB.LaggerToggle.kb = nil
        else S.KB.LaggerToggle.kb = k; S.KB.LaggerToggle.gp = nil end
        saveConfig()
    end)
    
    mkInput("Speed", pages, "Bat Aimbot Speed", S.batAimbotSpeed, function(v)
        if v>0 and v<=500 then S.batAimbotSpeed = v; saveConfig() end
    end)
end

local function buildMainTab(pages)
    S.setDarkVisual, _ = mkToggle("Main", pages, "Galaxy Mode", nil, false, function(on)
        toggleGalaxyMode()
        saveConfig()
    end, nil)

    S.setFpsVisual, _ = mkToggle("Main", pages, "FPS Boost", nil, false, function(on)
        S.fpsBoostEnabled = on
        if on then applyFPSBoost() else stopFPSBoost() end
        saveConfig()
    end, nil)

    S.setInfJumpVisual, _ = mkToggle("Main", pages, "Infinite Jump", nil, false, function(on)
        if on and S.holdJumpEnabled then
            S.holdJumpEnabled = false
            stopHoldJump()
            if S.setHoldJumpVisual then S.setHoldJumpVisual(false) end
        end
        S.infJumpEnabled = on
        if on then startInfiniteJump() else stopInfiniteJump() end
        saveConfig()
    end, nil)

    S.setHoldJumpVisual, _ = mkToggle("Main", pages, "Hold Jump", nil, false, function(on)
        if on and S.infJumpEnabled then
            S.infJumpEnabled = false
            stopInfiniteJump()
            if S.setInfJumpVisual then S.setInfJumpVisual(false) end
        end
        S.holdJumpEnabled = on
        if on then startHoldJump() else stopHoldJump() end
        saveConfig()
    end, nil)

    -- NINO TIME TOGGLE - ACTIVAR/DESACTIVAR MANUALMENTE
    S.setNinoTimeVisual, _ = mkToggle("Main", pages, "Nino Time", nil, true, function(on)
        S.ninoTimeEnabled = on
        if on then
            startNinoTime()
        else
            stopNinoTime()
        end
        saveConfig()
    end, nil)
end

local function buildMoveTab(pages)
    local batToggleVisual, _ = mkToggle("Move", pages, "Bat Aimbot", S.KB.AutoBat.kb, false, function(on)
        if on then
            if S.autoLeftEnabled then
                S.autoLeftEnabled = false
                if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end
                stopAutoLeft()
            end
            if S.autoRightEnabled then
                S.autoRightEnabled = false
                if S.autoRightSetVisual then S.autoRightSetVisual(false) end
                stopAutoRight()
            end
        end
        setBatAimbot(on)
        updateFloatingButtons()
    end, function(k, isGp)
        if isGp then S.KB.AutoBat.gp = k; S.KB.AutoBat.kb = nil
        else S.KB.AutoBat.kb = k; S.KB.AutoBat.gp = nil end
        saveConfig()
    end)
    S.batAimbotSetVisual = batToggleVisual

    S.setBatCounterVisual, _ = mkToggle("Move", pages, "Bat Counter", nil, false, function(on)
        S.batCounterEnabled = on
        if on then startBatCounter() else stopBatCounter() end
        saveConfig()
    end, nil)

    local setALVis, _ = mkToggle("Move", pages, "Auto Left", S.KB.AutoLeft.kb, false, function(on)
        S.autoLeftEnabled = on
        if on then
            if S.autoRightEnabled then
                S.autoRightEnabled = false; stopAutoRight()
                if S.autoRightSetVisual then S.autoRightSetVisual(false) end
            end
            if S.batAimbotEnabled then setBatAimbot(false) end
            startAutoLeft()
        else
            stopAutoLeft()
        end
        if S.autoLeftSetVisual then S.autoLeftSetVisual(on) end
        S.restartMovement(); updateFloatingButtons(); saveConfig()
    end, function(k, isGp)
        if isGp then S.KB.AutoLeft.gp = k; S.KB.AutoLeft.kb = nil
        else S.KB.AutoLeft.kb = k; S.KB.AutoLeft.gp = nil end
        saveConfig()
    end)
    S.autoLeftSetVisual = setALVis

    local setARVis, _ = mkToggle("Move", pages, "Auto Right", S.KB.AutoRight.kb, false, function(on)
        S.autoRightEnabled = on
        if on then
            if S.autoLeftEnabled then
                S.autoLeftEnabled = false; stopAutoLeft()
                if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end
            end
            if S.batAimbotEnabled then setBatAimbot(false) end
            startAutoRight()
        else
            stopAutoRight()
        end
        if S.autoRightSetVisual then S.autoRightSetVisual(on) end
        S.restartMovement(); updateFloatingButtons(); saveConfig()
    end, function(k, isGp)
        if isGp then S.KB.AutoRight.gp = k; S.KB.AutoRight.kb = nil
        else S.KB.AutoRight.kb = k; S.KB.AutoRight.gp = nil end
        saveConfig()
    end)
    S.autoRightSetVisual = setARVis

    S.autoTpDownSetVisual, _ = mkToggle("Move", pages, "Auto TP Down", S.KB.AutoTPDown.kb, false, function(on)
        S.autoTpDownEnabled = on
        if on then startAutoTpDown() else stopAutoTpDown() end
        if S.autoTpDownFloatVisual then S.autoTpDownFloatVisual(on) end
        saveConfig()
    end, function(k, isGp)
        if isGp then S.KB.AutoTPDown.gp = k; S.KB.AutoTPDown.kb = nil
        else S.KB.AutoTPDown.kb = k; S.KB.AutoTPDown.gp = nil end
        saveConfig()
    end)

    S.setUnwalkVisual, _ = mkToggle("Move", pages, "Unwalk", nil, false, function(on)
        if on then startUnwalk() else stopUnwalk() end
        saveConfig()
    end, nil)

    S.setAntiRagVisual, _ = mkToggle("Move", pages, "Anti Ragdoll", nil, false, function(on)
        toggleAntiRag(on); saveConfig()
    end, nil)

    S.setMedusaVisual, _ = mkToggle("Move", pages, "Medusa Counter", nil, false, function(on)
        S.medusaCounterEnabled = on
        if on then setupMedusaCounter(LP.Character) else stopMedusaCounter() end
        saveConfig()
    end, nil)

    local function actionRow(pg, lbl, keyEntry)
        local card = mkCard(pg, pages, 38)
        local lblObj = Instance.new("TextLabel", card)
        lblObj.Size = UDim2.new(0,120,1,0); lblObj.Position = UDim2.new(0,12,0,0)
        lblObj.BackgroundTransparency = 1; lblObj.Text = lbl
        lblObj.TextColor3 = Color3.fromRGB(255,255,255); lblObj.Font = Enum.Font.GothamBold; lblObj.TextSize = 11
        lblObj.TextXAlignment = Enum.TextXAlignment.Left
        local keyBtn = Instance.new("TextButton", card)
        keyBtn.Size = UDim2.new(0,60,0,24); keyBtn.Position = UDim2.new(1,-70,0.5,-12)
        keyBtn.BackgroundColor3 = Color3.fromRGB(35,6,6); keyBtn.BorderSizePixel = 0
        keyBtn.Text = (keyEntry.kb or keyEntry.gp or Enum.KeyCode.Unknown).Name
        keyBtn.TextColor3 = Color3.fromRGB(255,255,255); keyBtn.Font = Enum.Font.GothamBold; keyBtn.TextSize = 10
        Instance.new("UICorner", keyBtn).CornerRadius = UDim.new(0,5)
        local listening = false
        keyBtn.MouseButton1Click:Connect(function()
            if listening then return end
            listening = true
            local prev = keyBtn.Text; keyBtn.Text = "..."
            local conn
            conn = UIS.InputBegan:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.Keyboard or inp.UserInputType == Enum.UserInputType.Gamepad1 then
                    if inp.KeyCode ~= Enum.KeyCode.Escape then
                        keyBtn.Text = inp.KeyCode.Name
                        if inp.UserInputType == Enum.UserInputType.Gamepad1 then
                            keyEntry.gp = inp.KeyCode; keyEntry.kb = nil
                        else
                            keyEntry.kb = inp.KeyCode; keyEntry.gp = nil
                        end
                        saveConfig()
                    else
                        keyBtn.Text = prev
                    end
                    conn:Disconnect(); listening = false
                end
            end)
        end)
    end
    actionRow("Move", "Drop Brainrot", S.KB.DropBrainrot)
    actionRow("Move", "TP Down", S.KB.TPFlor)
end

local function buildConfigTab(pages)
    local C_ON = Color3.fromRGB(200,0,0)
    local C_OFF = Color3.fromRGB(100,0,0)
    local C_WHITE = Color3.fromRGB(255,255,255)

    do
        local card = mkCard("Config", pages, 38)
        local lbl = Instance.new("TextLabel", card)
        lbl.Size = UDim2.new(0,120,1,0); lbl.Position = UDim2.new(0,12,0,0)
        lbl.BackgroundTransparency = 1; lbl.Text = "Auto Steal"; lbl.TextColor3 = C_WHITE
        lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 11
        local pill = Instance.new("Frame", card)
        pill.Size = UDim2.new(0,28,0,16); pill.Position = UDim2.new(1,-36,0.5,-8)
        pill.BackgroundColor3 = C_OFF; pill.BorderSizePixel = 0
        Instance.new("UICorner", pill).CornerRadius = UDim.new(1,0)
        local dot = Instance.new("Frame", pill)
        dot.Size = UDim2.new(0,12,0,12); dot.Position = UDim2.new(0,2,0.5,-6)
        dot.BackgroundColor3 = C_WHITE; dot.BorderSizePixel = 0
        Instance.new("UICorner", dot).CornerRadius = UDim.new(1,0)
        local stealOn = false
        local function setStealVis(on)
            stealOn = on
            pill.BackgroundColor3 = on and C_ON or C_OFF
            dot.Position = on and UDim2.new(1,-14,0.5,-6) or UDim2.new(0,2,0.5,-6)
            dot.BackgroundColor3 = on and Color3.fromRGB(18,4,4) or C_WHITE
        end
        S.setInstaGrab = setStealVis
        local click = Instance.new("TextButton", card)
        click.Size = UDim2.new(1,0,1,0); click.BackgroundTransparency = 1; click.Text = ""; click.ZIndex = 3
        click.MouseButton1Click:Connect(function()
            stealOn = not stealOn; setStealVis(stealOn); S.stealActive = stealOn
            if stealOn then startAutoSteal() else stopAutoSteal() end
            saveConfig()
        end)
    end

    S.radInput = mkInput("Config", pages, "Steal Radius", S.Steal.StealRadius, function(v)
        if v>=1 and v<=300 then S.Steal.StealRadius = math.floor(v) end; saveConfig()
    end)

    S.stealDurationBox = mkInput("Config", pages, "Steal Duration", S.Steal.StealDuration, function(v)
        if v >= 0.05 and v <= 2 then S.Steal.StealDuration = v; saveConfig() end
    end)

    mkSlider("Config", pages, "HUD Size", 0.5, 2, S.hudScale, function(v)
        S.hudScale = v
        updateHudScale()
        saveConfig()
    end)

    mkInput("Config", pages, "TP Y Target", S.autoTpDownYTarget, function(v)
        local n = tonumber(v); if n and n >= -500 and n <= 500 then S.autoTpDownYTarget = n; saveConfig() end
    end)
    
    mkInput("Config", pages, "TP Height Limit", S.autoTpDownHeightLimit, function(v)
        local n = tonumber(v); if n and n >= 1 and n <= 1000 then S.autoTpDownHeightLimit = n; saveConfig() end
    end)

    do
        local card = mkCard("Config", pages, 38)
        local lbl = Instance.new("TextLabel", card)
        lbl.Size = UDim2.new(0,100,1,0); lbl.Position = UDim2.new(0,12,0,0)
        lbl.BackgroundTransparency = 1; lbl.Text = "Hide GUI"; lbl.TextColor3 = C_WHITE
        lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 11
        local keyBtn = Instance.new("TextButton", card)
        keyBtn.Size = UDim2.new(0,60,0,24); keyBtn.Position = UDim2.new(1,-70,0.5,-12)
        keyBtn.BackgroundColor3 = Color3.fromRGB(35,6,6); keyBtn.BorderSizePixel = 0
        keyBtn.Text = (S.KB.GuiHide.kb or S.KB.GuiHide.gp or Enum.KeyCode.Unknown).Name
        keyBtn.TextColor3 = C_WHITE; keyBtn.Font = Enum.Font.GothamBold; keyBtn.TextSize = 10
        Instance.new("UICorner", keyBtn).CornerRadius = UDim.new(0,5)
        local listening = false
        keyBtn.MouseButton1Click:Connect(function()
            if listening then return end
            listening = true
            local prev = keyBtn.Text; keyBtn.Text = "..."
            local conn
            conn = UIS.InputBegan:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.Keyboard or inp.UserInputType == Enum.UserInputType.Gamepad1 then
                    if inp.KeyCode ~= Enum.KeyCode.Escape then
                        keyBtn.Text = inp.KeyCode.Name
                        if inp.UserInputType == Enum.UserInputType.Gamepad1 then
                            S.KB.GuiHide.gp = inp.KeyCode; S.KB.GuiHide.kb = nil
                        else
                            S.KB.GuiHide.kb = inp.KeyCode; S.KB.GuiHide.gp = nil
                        end
                        saveConfig()
                    else
                        keyBtn.Text = prev
                    end
                    conn:Disconnect(); listening = false
                end
            end)
        end)
    end

    do
        local card = mkCard("Config", pages, 38)
        local lbl = Instance.new("TextLabel", card)
        lbl.Size = UDim2.new(0,100,1,0); lbl.Position = UDim2.new(0,12,0,0)
        lbl.BackgroundTransparency = 1; lbl.Text = "Lock UI"; lbl.TextColor3 = C_WHITE
        lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 11
        local pill = Instance.new("Frame", card)
        pill.Size = UDim2.new(0,28,0,16); pill.Position = UDim2.new(1,-36,0.5,-8)
        pill.BackgroundColor3 = C_OFF; pill.BorderSizePixel = 0
        Instance.new("UICorner", pill).CornerRadius = UDim.new(1,0)
        local dot = Instance.new("Frame", pill)
        dot.Size = UDim2.new(0,12,0,12); dot.Position = UDim2.new(0,2,0.5,-6)
        dot.BackgroundColor3 = C_WHITE; dot.BorderSizePixel = 0
        Instance.new("UICorner", dot).CornerRadius = UDim.new(1,0)
        local lockOn = false
        local function setLockVis(on)
            lockOn = on
            pill.BackgroundColor3 = on and C_ON or C_OFF
            dot.Position = on and UDim2.new(1,-14,0.5,-6) or UDim2.new(0,2,0.5,-6)
            dot.BackgroundColor3 = on and Color3.fromRGB(18,4,4) or C_WHITE
        end
        S.setLockUI_Visual = setLockVis
        local click = Instance.new("TextButton", card)
        click.Size = UDim2.new(1,0,1,0); click.BackgroundTransparency = 1; click.Text = ""; click.ZIndex = 3
        click.MouseButton1Click:Connect(function()
            lockOn = not lockOn; setLockVis(lockOn); setUILock(lockOn); saveConfig()
        end)
    end

    do
        local card = mkCard("Config", pages, 38)
        local lbl = Instance.new("TextLabel", card)
        lbl.Size = UDim2.new(0,140,1,0); lbl.Position = UDim2.new(0,12,0,0)
        lbl.BackgroundTransparency = 1; lbl.Text = "Hide Buttons"; lbl.TextColor3 = C_WHITE
        lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 11
        local pill = Instance.new("Frame", card)
        pill.Size = UDim2.new(0,28,0,16); pill.Position = UDim2.new(1,-36,0.5,-8)
        pill.BackgroundColor3 = C_OFF; pill.BorderSizePixel = 0
        Instance.new("UICorner", pill).CornerRadius = UDim.new(1,0)
        local dot = Instance.new("Frame", pill)
        dot.Size = UDim2.new(0,12,0,12); dot.Position = UDim2.new(0,2,0.5,-6)
        dot.BackgroundColor3 = C_WHITE; dot.BorderSizePixel = 0
        Instance.new("UICorner", dot).CornerRadius = UDim.new(1,0)
        local hideButtonsOn = false
        local function setHideButtonsVis(on)
            hideButtonsOn = on
            pill.BackgroundColor3 = on and C_ON or C_OFF
            dot.Position = on and UDim2.new(1,-14,0.5,-6) or UDim2.new(0,2,0.5,-6)
            dot.BackgroundColor3 = on and Color3.fromRGB(18,4,4) or C_WHITE
        end
        S.setHideOpiumButtons = setHideButtonsVis
        local click2 = Instance.new("TextButton", card)
        click2.Size = UDim2.new(1,0,1,0); click2.BackgroundTransparency = 1; click2.Text = ""; click2.ZIndex = 3
        click2.MouseButton1Click:Connect(function()
            hideButtonsOn = not hideButtonsOn
            setHideButtonsVis(hideButtonsOn)
            if S.floatingPanelGui then S.floatingPanelGui.Enabled = not hideButtonsOn end
            pcall(function()
                local pg = LP:FindFirstChild("PlayerGui")
                if pg then
                    local opiumGui = pg:FindFirstChild("OpiumGGV5_2")
                    if opiumGui then opiumGui.Enabled = not hideButtonsOn end
                end
            end)
            S.hideOpiumButtonsEnabled = hideButtonsOn
            saveConfig()
        end)
    end

    do
        local card = mkCard("Config", pages, 38)
        local lbl = Instance.new("TextLabel", card)
        lbl.Size = UDim2.new(0,140,1,0); lbl.Position = UDim2.new(0,12,0,0)
        lbl.BackgroundTransparency = 1; lbl.Text = "Reset Panel"; lbl.TextColor3 = C_WHITE
        lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 11
        local resetBtn = Instance.new("TextButton", card)
        resetBtn.Size = UDim2.new(0,80,0,28)
        resetBtn.Position = UDim2.new(1,-90,0.5,-14)
        resetBtn.BackgroundColor3 = Color3.fromRGB(35,6,6)
        resetBtn.BorderSizePixel = 0
        resetBtn.Text = "Reset"
        resetBtn.TextColor3 = C_WHITE
        resetBtn.Font = Enum.Font.GothamBold
        resetBtn.TextSize = 11
        Instance.new("UICorner", resetBtn).CornerRadius = UDim.new(0,6)
        resetBtn.MouseButton1Click:Connect(function()
            local originalText = resetBtn.Text
            resetBtn.Text = "..."
            task.spawn(function()
                resetFloatingPanel()
                task.wait(0.2)
                resetBtn.Text = originalText
            end)
        end)
    end
end



-- ============================================================
-- BUILD GUI PRINCIPAL
-- ============================================================
local function buildGui()
    local C_BG_OUTER  = Color3.fromRGB(6,0,0)
    local C_BG_INNER  = Color3.fromRGB(10,2,2)
    local C_WHITE     = Color3.fromRGB(255,255,255)
    local C_DIM       = Color3.fromRGB(180,100,100)
    local C_ACCENT    = Color3.fromRGB(200,0,0)
    local C_BORDER    = Color3.fromRGB(140,0,0)
    local C_CARD_BG   = Color3.fromRGB(18,4,4)
    local C_ACTIVE_BG = Color3.fromRGB(40,8,8)

    local TOTAL_W  = 480
    local TOTAL_H  = 482
    local SIDEBAR_W = 155

    local old = game:GetService("CoreGui"):FindFirstChild("Ninohub")
    if old then old:Destroy() end

    local gui = Instance.new("ScreenGui")
    gui.Name = "Ninohub"
    gui.ResetOnSpawn = false
    gui.DisplayOrder = 100
    gui.IgnoreGuiInset = true
    pcall(function() gui.Parent = game:GetService("CoreGui") end)
    if not gui.Parent then gui.Parent = LP:WaitForChild("PlayerGui") end

    local main = Instance.new("Frame", gui)
    main.Name = "Main"
    main.Size = UDim2.new(0, TOTAL_W, 0, TOTAL_H)
    main.Position = UDim2.new(0, 40, 0, 0)
    main.BackgroundColor3 = C_BG_OUTER
    main.BorderSizePixel = 0
    main.ClipsDescendants = true
    main.Visible = true
    Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)
    local mainStroke = Instance.new("UIStroke", main)
    mainStroke.Color = C_BORDER
    mainStroke.Thickness = 1
    S.mainMenuFrame = main
    makeDraggable(main, false)

    local sidebar = Instance.new("Frame", main)
    sidebar.Size = UDim2.new(0, SIDEBAR_W, 1, 0)
    sidebar.Position = UDim2.new(0,0,0,0)
    sidebar.BackgroundColor3 = C_BG_OUTER
    sidebar.BorderSizePixel = 0
    sidebar.ClipsDescendants = true
    Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 12)

    local divider = Instance.new("Frame", main)
    divider.Size = UDim2.new(0,1,1,-24)
    divider.Position = UDim2.new(0,SIDEBAR_W,0,12)
    divider.BackgroundColor3 = C_BORDER
    divider.BorderSizePixel = 0

    local headerFrame = Instance.new("Frame", sidebar)
    headerFrame.Size = UDim2.new(1,0,0,200)
    headerFrame.Position = UDim2.new(0,0,0,0)
    headerFrame.BackgroundTransparency = 1

    local logoContainer = Instance.new("Frame", headerFrame)
    logoContainer.Size = UDim2.new(1,0,1,0)
    logoContainer.BackgroundTransparency = 1

    local logoImage = Instance.new("ImageLabel", logoContainer)
    logoImage.Size = UDim2.new(1,0,1,0)
    logoImage.BackgroundTransparency = 1
    logoImage.Image = "rbxassetid://135894687762727"
    logoImage.ScaleType = Enum.ScaleType.Crop
    logoImage.ImageColor3 = Color3.fromRGB(200,0,0)
    logoImage.ImageTransparency = 0.45

    local fadeGradient = Instance.new("UIGradient", logoImage)
    fadeGradient.Rotation = 90
    fadeGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.2),
        NumberSequenceKeypoint.new(0.55, 0.3),
        NumberSequenceKeypoint.new(1, 1)
    })

    local overlay = Instance.new("Frame", headerFrame)
    overlay.Size = UDim2.new(1,0,1,0)
    overlay.BackgroundColor3 = Color3.fromRGB(6,0,0)
    overlay.BackgroundTransparency = 0.35
    overlay.BorderSizePixel = 0

    local overlayGrad = Instance.new("UIGradient", overlay)
    overlayGrad.Rotation = 90
    overlayGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.8),
        NumberSequenceKeypoint.new(0.6, 0.2),
        NumberSequenceKeypoint.new(1, 0)
    })

    local titleLabel = Instance.new("TextLabel", headerFrame)
    titleLabel.Size = UDim2.new(1,-16,0,32)
    titleLabel.Position = UDim2.new(0,8,0,10)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = "LNXXXS HUB"
    titleLabel.TextColor3 = Color3.fromRGB(255,255,255)
    titleLabel.Font = Enum.Font.GothamBlack
    titleLabel.TextSize = 22
    titleLabel.TextXAlignment = Enum.TextXAlignment.Center

    local logoBadge = Instance.new("TextLabel", headerFrame)
    logoBadge.Size = UDim2.new(0,120,0,120)
    logoBadge.Position = UDim2.new(0.5,-60,0,30)
    logoBadge.BackgroundColor3 = Color3.fromRGB(0,0,0)
    logoBadge.BackgroundTransparency = 0.2
    logoBadge.BorderSizePixel = 0
    logoBadge.Text = "N"
    logoBadge.TextColor3 = Color3.fromRGB(255,255,255)
    logoBadge.Font = Enum.Font.GothamBlack
    logoBadge.TextSize = 80
    logoBadge.TextXAlignment = Enum.TextXAlignment.Center
    logoBadge.TextYAlignment = Enum.TextYAlignment.Center
    Instance.new("UICorner", logoBadge).CornerRadius = UDim.new(0, 20)

    local subLabel = Instance.new("TextLabel", headerFrame)
    subLabel.Size = UDim2.new(1,-16,0,16)
    subLabel.Position = UDim2.new(0,8,0,42)
    subLabel.BackgroundTransparency = 1
    subLabel.Text = "LNXXXS HUB"
    subLabel.TextColor3 = Color3.fromRGB(180,180,180)
    subLabel.Font = Enum.Font.Gotham
    subLabel.TextSize = 10
    subLabel.TextXAlignment = Enum.TextXAlignment.Center

    local accentLine = Instance.new("Frame", headerFrame)
    accentLine.Size = UDim2.new(0,40,0,2)
    accentLine.Position = UDim2.new(0.5,-20,0,62)
    accentLine.BackgroundColor3 = Color3.fromRGB(200,0,0)
    accentLine.BackgroundTransparency = 0.6
    accentLine.BorderSizePixel = 0
    Instance.new("UICorner", accentLine).CornerRadius = UDim.new(1,0)

    local logoDiv = Instance.new("Frame", sidebar)
    logoDiv.Size = UDim2.new(1,-20,0,1)
    logoDiv.Position = UDim2.new(0,10,0,200)
    logoDiv.BackgroundColor3 = C_BORDER
    logoDiv.BorderSizePixel = 0

    local TAB_NAMES = {"Speed", "Main", "Move", "Config", "Nublina"}
    local tabBtns = {}

    local tabListFrame = Instance.new("Frame", sidebar)
    tabListFrame.Size = UDim2.new(1,0,1,-210)
    tabListFrame.Position = UDim2.new(0,0,0,205)
    tabListFrame.BackgroundTransparency = 1

    local tabLL = Instance.new("UIListLayout", tabListFrame)
    tabLL.SortOrder = Enum.SortOrder.LayoutOrder
    tabLL.Padding = UDim.new(0, 8)
    local tabPad = Instance.new("UIPadding", tabListFrame)
    tabPad.PaddingLeft = UDim.new(0, 12)
    tabPad.PaddingRight = UDim.new(0, 12)
    tabPad.PaddingTop = UDim.new(0, 8)

    local function switchTab(name) end

    for i, name in ipairs(TAB_NAMES) do
        local btn = Instance.new("TextButton", tabListFrame)
        btn.Size = UDim2.new(1,0,0,36)
        btn.BackgroundColor3 = C_CARD_BG
        btn.BorderSizePixel = 0
        btn.Text = ""
        btn.LayoutOrder = i
        btn.AutoButtonColor = false

        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
        local stroke = Instance.new("UIStroke", btn)
        stroke.Color = C_BORDER
        stroke.Thickness = 2
        stroke.Transparency = 0

        local lbl = Instance.new("TextLabel", btn)
        lbl.Size = UDim2.new(1,0,1,0)
        lbl.BackgroundTransparency = 1
        lbl.Text = name
        lbl.TextColor3 = C_DIM
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 13
        lbl.TextXAlignment = Enum.TextXAlignment.Center

        local activeIndicator = Instance.new("Frame", btn)
        activeIndicator.Size = UDim2.new(0.8,0,0,2)
        activeIndicator.Position = UDim2.new(0.1,0,1,-2)
        activeIndicator.BackgroundColor3 = C_ACCENT
        activeIndicator.BorderSizePixel = 0
        activeIndicator.Visible = (name == "Speed")
        Instance.new("UICorner", activeIndicator).CornerRadius = UDim.new(1,0)

        tabBtns[name] = {bg = btn, lbl = lbl, ind = activeIndicator, stroke = stroke}
        btn.MouseButton1Click:Connect(function()
            switchTab(name)
        end)
    end

    local rightPanel = Instance.new("Frame", main)
    rightPanel.Size = UDim2.new(0, TOTAL_W - SIDEBAR_W - 1, 1, 0)
    rightPanel.Position = UDim2.new(0, SIDEBAR_W+1, 0, 0)
    rightPanel.BackgroundColor3 = C_BG_INNER
    rightPanel.BorderSizePixel = 0
    rightPanel.ClipsDescendants = true
    Instance.new("UICorner", rightPanel).CornerRadius = UDim.new(0, 12)

    local topBar = Instance.new("Frame", rightPanel)
    topBar.Size = UDim2.new(1,0,0,44)
    topBar.BackgroundColor3 = C_BG_INNER
    topBar.BorderSizePixel = 0
    local topBarDiv = Instance.new("Frame", rightPanel)
    topBarDiv.Size = UDim2.new(1,-20,0,1)
    topBarDiv.Position = UDim2.new(10,0,0,44)
    topBarDiv.BackgroundColor3 = C_BORDER
    topBarDiv.BorderSizePixel = 0

    local panelTitle = Instance.new("TextLabel", topBar)
    panelTitle.Size = UDim2.new(1,-50,1,0)
    panelTitle.Position = UDim2.new(0,16,0,0)
    panelTitle.BackgroundTransparency = 1
    panelTitle.Text = "Speed"
    panelTitle.TextColor3 = C_WHITE
    panelTitle.Font = Enum.Font.GothamBlack
    panelTitle.TextSize = 16
    panelTitle.TextXAlignment = Enum.TextXAlignment.Left

    local closeBtn = Instance.new("TextButton", topBar)
    closeBtn.Size = UDim2.new(0,28,0,28)
    closeBtn.Position = UDim2.new(1,-34,0.5,-14)
    closeBtn.BackgroundColor3 = Color3.fromRGB(22,4,4)
    closeBtn.BorderSizePixel = 0
    closeBtn.Text = "–"
    closeBtn.TextColor3 = C_WHITE
    closeBtn.Font = Enum.Font.GothamBlack
    closeBtn.TextSize = 20
    closeBtn.AutoButtonColor = false
    Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(1,0)

    closeBtn.MouseButton1Click:Connect(function()
        main.Visible = false
        if S.miniToggleButton then S.miniToggleButton.Visible = true end
    end)

    local contentArea = Instance.new("Frame", rightPanel)
    contentArea.Size = UDim2.new(1,0,1,-45)
    contentArea.Position = UDim2.new(0,0,0,45)
    contentArea.BackgroundTransparency = 1

    local pages = buildGui_createScrollingPages(contentArea)
    local activePage = pages["Speed"]
    activePage.Visible = true

    switchTab = function(name)
        if activePage then activePage.Visible = false end
        activePage = pages[name]
        activePage.Visible = true
        panelTitle.Text = name
        for tName, tData in pairs(tabBtns) do
            local isActive = (tName == name)
            tData.lbl.TextColor3 = isActive and C_WHITE or C_DIM
            tData.ind.Visible = isActive
            tData.bg.BackgroundColor3 = isActive and C_ACTIVE_BG or C_CARD_BG
            tData.stroke.Transparency = isActive and 0 or 0.4
        end
    end

    buildSpeedTab(pages)
    buildMainTab(pages)
    buildMoveTab(pages)
    buildConfigTab(pages)
    buildNublinaTab(pages)

    local function showGui()
        main.Visible = true
        if S.miniToggleButton then S.miniToggleButton.Visible = false end
    end
    S.miniToggleButton = buildGui_createMiniToggle(gui, showGui)

    UIS.InputBegan:Connect(function(input, gpe)
        if input.UserInputType ~= Enum.UserInputType.Keyboard and input.UserInputType ~= Enum.UserInputType.Gamepad1 then return end
        local kc = input.KeyCode
        local function match(entry)
            return kc == entry.kb or (entry.gp and kc == entry.gp)
        end
        if gpe then
            if match(S.KB.GuiHide) then
                if main.Visible then
                    main.Visible = false
                    if S.miniToggleButton then S.miniToggleButton.Visible = true end
                else
                    showGui()
                end
            end
            return
        end
        if match(S.KB.DropBrainrot) then
            task.spawn(runDropBrainrot)
        elseif match(S.KB.TPFlor) then
            runTPFloor()
        elseif match(S.KB.AutoLeft) then
            S.autoLeftEnabled = not S.autoLeftEnabled
            if S.autoLeftEnabled then
                if S.autoRightEnabled then S.autoRightEnabled = false; stopAutoRight(); if S.autoRightSetVisual then S.autoRightSetVisual(false) end end
                if S.batAimbotEnabled then setBatAimbot(false) end
                startAutoLeft()
            else stopAutoLeft() end
            if S.autoLeftSetVisual then S.autoLeftSetVisual(S.autoLeftEnabled) end
            S.restartMovement(); updateFloatingButtons(); saveConfig()
        elseif match(S.KB.AutoRight) then
            S.autoRightEnabled = not S.autoRightEnabled
            if S.autoRightEnabled then
                if S.autoLeftEnabled then S.autoLeftEnabled = false; stopAutoLeft(); if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end end
                if S.batAimbotEnabled then setBatAimbot(false) end
                startAutoRight()
            else stopAutoRight() end
            if S.autoRightSetVisual then S.autoRightSetVisual(S.autoRightEnabled) end
            S.restartMovement(); updateFloatingButtons(); saveConfig()
        elseif match(S.KB.AutoBat) then
            local newState = not S.batAimbotEnabled
            if newState then
                if S.autoLeftEnabled then
                    S.autoLeftEnabled = false
                    if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end
                    stopAutoLeft()
                end
                if S.autoRightEnabled then
                    S.autoRightEnabled = false
                    if S.autoRightSetVisual then S.autoRightSetVisual(false) end
                    stopAutoRight()
                end
            end
            setBatAimbot(newState)
        elseif match(S.KB.GuiHide) then
            if main.Visible then
                main.Visible = false
                if S.miniToggleButton then S.miniToggleButton.Visible = true end
            else
                showGui()
            end
        elseif match(S.KB.SpeedToggle) then
            if S.laggerMode ~= 0 then
                S.laggerMode = 0
                if S.setLaggerVisual then S.setLaggerVisual(false) end
                updateLaggerButtonVisual()
            end
            S.speedMode = not S.speedMode
            if S.speedClk then S.speedClk(S.speedMode) end
            S.restartMovement(); updateFloatingButtons(); saveConfig()
        elseif match(S.KB.LaggerToggle) then
            if S.speedMode then
                S.speedMode = false
                if S.speedClk then S.speedClk(false) end
            end
            S.laggerMode = (S.laggerMode == 1) and 2 or 1
            updateLaggerButtonVisual()
            if S.setLaggerVisual then S.setLaggerVisual(true) end
            S.restartMovement(); updateFloatingButtons(); saveConfig()
        elseif match(S.KB.AutoTPDown) then
            S.autoTpDownEnabled = not S.autoTpDownEnabled
            if S.autoTpDownEnabled then startAutoTpDown() else stopAutoTpDown() end
            if S.autoTpDownSetVisual then S.autoTpDownSetVisual(S.autoTpDownEnabled) end
            if S.autoTpDownFloatVisual then S.autoTpDownFloatVisual(S.autoTpDownEnabled) end
            saveConfig()
        end
    end)

    showGui()
end

-- ============================================================
-- PANEL FLOTANTE PRINCIPAL
-- ============================================================
local function createFloatingButtonPanel()
    local panelGui = Instance.new("ScreenGui")
    panelGui.Name = "Ninohub_FloatingPanel"; panelGui.ResetOnSpawn = false
    panelGui.IgnoreGuiInset = true; panelGui.DisplayOrder = 8
    if not pcall(function() panelGui.Parent = game:GetService("CoreGui") end) then
        panelGui.Parent = LP:WaitForChild("PlayerGui")
    end
    S.floatingPanelGui = panelGui
    local panelFrame = Instance.new("Frame", panelGui)
    panelFrame.Size = UDim2.new(0, 155, 0, 0)
    panelFrame.Position = UDim2.new(1, -163, 0.5, -200)
    panelFrame.BackgroundColor3 = Color3.fromRGB(8,0,0)
    panelFrame.BackgroundTransparency = 1
    panelFrame.BorderSizePixel = 0
    panelFrame.Active = true
    panelFrame.AutomaticSize = Enum.AutomaticSize.Y
    Instance.new("UICorner", panelFrame).CornerRadius = UDim.new(0,14)
    S.floatingPanelFrame = panelFrame
    makeDraggable(panelFrame, true)
    
    local btnGrid = Instance.new("Frame", panelFrame)
    btnGrid.Size = UDim2.new(1,-8,0,0)
    btnGrid.Position = UDim2.new(0,4,0,20)
    btnGrid.BackgroundTransparency = 1
    btnGrid.AutomaticSize = Enum.AutomaticSize.Y
    
    local gridLayout = Instance.new("UIGridLayout", btnGrid)
    gridLayout.CellSize = UDim2.new(0.5,-4,0,65)
    gridLayout.CellPadding = UDim2.new(0,8,0,10)
    gridLayout.SortOrder = Enum.SortOrder.LayoutOrder
    gridLayout.FillDirectionMaxCells = 2
    
    local pad = Instance.new("UIPadding", btnGrid)
    pad.PaddingLeft = UDim.new(0,2)
    pad.PaddingRight = UDim.new(0,2)
    pad.PaddingTop = UDim.new(0,2)
    pad.PaddingBottom = UDim.new(0,2)
    
    local BLACK_OFF = Color3.fromRGB(0,0,0)
    local WHITE_ON = Color3.fromRGB(255,255,255)
    local STROKE_OFF = Color3.fromRGB(140,0,0)
    local STROKE_ON = Color3.fromRGB(150,150,150)
    
    local function makePButton(label1, label2, order)
        local btn = Instance.new("TextButton", btnGrid)
        btn.LayoutOrder = order
        btn.BackgroundColor3 = BLACK_OFF
        btn.BorderSizePixel = 0
        btn.Text = ""
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0,10)
        local stroke = Instance.new("UIStroke", btn)
        stroke.Color = Color3.fromRGB(100,100,100)
        stroke.Thickness = 2
        local t1 = Instance.new("TextLabel", btn)
        t1.Size = UDim2.new(1,0,0.55,0)
        t1.Position = UDim2.new(0,0,0.06,0)
        t1.BackgroundTransparency = 1
        t1.Text = label1
        t1.TextColor3 = WHITE_ON
        t1.Font = Enum.Font.GothamBlack
        t1.TextSize = 12
        t1.TextXAlignment = Enum.TextXAlignment.Center
        local t2 = Instance.new("TextLabel", btn)
        t2.Size = UDim2.new(1,0,0.4,0)
        t2.Position = UDim2.new(0,0,0.55,0)
        t2.BackgroundTransparency = 1
        t2.Text = label2
        t2.TextColor3 = WHITE_ON
        t2.Font = Enum.Font.GothamBlack
        t2.TextSize = 10
        t2.TextXAlignment = Enum.TextXAlignment.Center
        if label1 == "DROP" then
            t2.Visible = false
            t1.Size = UDim2.new(1,0,1,0)
            t1.Position = UDim2.new(0,0,0,0)
            t1.TextSize = 13
        end
        return btn, stroke, t1, t2
    end
    
    local function setButtonActive(btn, stroke, label1, label2, active)
        btn.BackgroundColor3 = active and WHITE_ON or BLACK_OFF
        stroke.Color = active and STROKE_ON or STROKE_OFF
        local textColor = active and Color3.fromRGB(0,0,0) or WHITE_ON
        if label1 then label1.TextColor3 = textColor end
        if label2 then label2.TextColor3 = textColor end
    end
    S._setPButtonActive = setButtonActive

    local btnDROP, bsDROP, l1DROP, l2DROP = makePButton("DROP", "BRAINROT", 1)
    local btnAL, bsAL, l1AL, l2AL = makePButton("AUTO", "LEFT", 2)
    local btnBAT, bsBAT, l1BAT, l2BAT = makePButton("BAT", "AIMBOT", 3)
    local btnAR, bsAR, l1AR, l2AR = makePButton("AUTO", "RIGHT", 4)
    local btnTP, bsTP, l1TP, l2TP = makePButton("TP", "DOWN", 5)
    local btnCS, bsCS, l1CS, l2CS = makePButton("CARRY", "SPD", 6)
    local btnLAG, bsLAG, l1LAG, l2LAG = makePButton("LAGGER", "MODE", 7)
    local btnATD, bsATD, l1ATD, l2ATD = makePButton("AUTO TP", "DOWN", 8)

    S._btnAAL = btnAL; S._bsAAL = bsAL; S._l1AAL = l1AL; S._l2AAL = l2AL
    S._btnAAR = btnAR; S._bsAAR = bsAR; S._l1AAR = l1AR; S._l2AAR = l2AR
    S._btnBAT = btnBAT; S._bsBAT = bsBAT; S._l1BAT = l1BAT; S._l2BAT = l2BAT

    S._floatingButtons = {
        lagger = btnLAG, strokeLagger = bsLAG, l1Lagger = l1LAG, l2Lagger = l2LAG,
        carry = btnCS, strokeCarry = bsCS, l1Carry = l1CS, l2Carry = l2CS,
        autoLeft = btnAL, strokeAutoLeft = bsAL, l1AutoLeft = l1AL, l2AutoLeft = l2AL,
        autoRight = btnAR, strokeAutoRight = bsAR, l1AutoRight = l1AR, l2AutoRight = l2AR,
        bat = btnBAT, strokeBat = bsBAT, l1Bat = l1BAT, l2Bat = l2BAT,
        autoTPDown = btnATD, strokeAutoTPDown = bsATD, l1AutoTPDown = l1ATD, l2AutoTPDown = l2ATD,
    }

    l1LAG.Text = "LAGGER"
    l2LAG.Text = (S.laggerMode == 1 and "1") or "2"
    setButtonActive(btnLAG, bsLAG, l1LAG, l2LAG, true)
    setButtonActive(btnCS, bsCS, l1CS, l2CS, S.speedMode)
    setButtonActive(btnAL, bsAL, l1AL, l2AL, S.autoLeftEnabled)
    setButtonActive(btnAR, bsAR, l1AR, l2AR, S.autoRightEnabled)
    setButtonActive(btnBAT, bsBAT, l1BAT, l2BAT, S.batAimbotEnabled)
    setButtonActive(btnATD, bsATD, l1ATD, l2ATD, S.autoTpDownEnabled)

    S.autoTpDownFloatVisual = function(state)
        setButtonActive(btnATD, bsATD, l1ATD, l2ATD, state)
    end

    btnDROP.MouseButton1Click:Connect(function()
        setButtonActive(btnDROP, bsDROP, l1DROP, l2DROP, true)
        task.delay(0.5, function() setButtonActive(btnDROP, bsDROP, l1DROP, l2DROP, false) end)
        task.spawn(runDropBrainrot)
    end)
    btnTP.MouseButton1Click:Connect(function()
        setButtonActive(btnTP, bsTP, l1TP, l2TP, true)
        task.delay(0.35, function() setButtonActive(btnTP, bsTP, l1TP, l2TP, false) end)
        runTPFloor()
    end)
    btnBAT.MouseButton1Click:Connect(function()
        local newState = not S.batAimbotEnabled
        if newState then
            if S.autoLeftEnabled then
                S.autoLeftEnabled = false; stopAutoLeft()
                if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end
                setButtonActive(btnAL, bsAL, l1AL, l2AL, false)
            end
            if S.autoRightEnabled then
                S.autoRightEnabled = false; stopAutoRight()
                if S.autoRightSetVisual then S.autoRightSetVisual(false) end
                setButtonActive(btnAR, bsAR, l1AR, l2AR, false)
            end
        end
        setBatAimbot(newState)
    end)
    btnAL.MouseButton1Click:Connect(function()
        local newState = not S.autoLeftEnabled
        if newState then
            if S.autoRightEnabled then
                S.autoRightEnabled = false; stopAutoRight()
                if S.autoRightSetVisual then S.autoRightSetVisual(false) end
                setButtonActive(btnAR, bsAR, l1AR, l2AR, false)
            end
            if S.batAimbotEnabled then setBatAimbot(false); setButtonActive(btnBAT, bsBAT, l1BAT, l2BAT, false) end
            S.autoLeftEnabled = true; startAutoLeft()
        else
            S.autoLeftEnabled = false; stopAutoLeft()
        end
        if S.autoLeftSetVisual then S.autoLeftSetVisual(newState) end
        setButtonActive(btnAL, bsAL, l1AL, l2AL, newState)
        S.restartMovement(); updateFloatingButtons(); saveConfig()
    end)
    btnAR.MouseButton1Click:Connect(function()
        local newState = not S.autoRightEnabled
        if newState then
            if S.autoLeftEnabled then
                S.autoLeftEnabled = false; stopAutoLeft()
                if S.autoLeftSetVisual then S.autoLeftSetVisual(false) end
                setButtonActive(btnAL, bsAL, l1AL, l2AL, false)
            end
            if S.batAimbotEnabled then setBatAimbot(false); setButtonActive(btnBAT, bsBAT, l1BAT, l2BAT, false) end
            S.autoRightEnabled = true; startAutoRight()
        else
            S.autoRightEnabled = false; stopAutoRight()
        end
        if S.autoRightSetVisual then S.autoRightSetVisual(newState) end
        setButtonActive(btnAR, bsAR, l1AR, l2AR, newState)
        S.restartMovement(); updateFloatingButtons(); saveConfig()
    end)
    btnLAG.MouseButton1Click:Connect(function()
        if S.laggerMode == 1 then S.laggerMode = 2
        else S.laggerMode = 1 end
        if S.speedMode then
            S.speedMode = false
            if S.speedClk then S.speedClk(false) end
            setButtonActive(btnCS, bsCS, l1CS, l2CS, false)
        end
        updateLaggerButtonVisual()
        if S.setLaggerVisual then S.setLaggerVisual(true) end
        S.restartMovement()
        updateFloatingButtons()
        saveConfig()
    end)
    btnCS.MouseButton1Click:Connect(function()
        local newState = not S.speedMode
        if newState and S.laggerMode ~= 0 then
            S.laggerMode = 0
            if S.setLaggerVisual then S.setLaggerVisual(false) end
            updateLaggerButtonVisual()
        end
        S.speedMode = newState
        if S.speedClk then S.speedClk(newState) end
        setButtonActive(btnCS, bsCS, l1CS, l2CS, newState)
        S.restartMovement(); updateFloatingButtons(); saveConfig()
    end)
    btnATD.MouseButton1Click:Connect(function()
        local newState = not S.autoTpDownEnabled
        S.autoTpDownEnabled = newState
        if newState then startAutoTpDown() else stopAutoTpDown() end
        if S.autoTpDownSetVisual then S.autoTpDownSetVisual(newState) end
        if S.autoTpDownFloatVisual then S.autoTpDownFloatVisual(newState) end
        saveConfig()
    end)
end

-- ============================================================
-- HUD PRINCIPAL
-- ============================================================
local function createHUD()
    local HudGui = Instance.new("ScreenGui")
    HudGui.Name = "Ninohub_PhazeHUD"; HudGui.ResetOnSpawn = false
    HudGui.IgnoreGuiInset = true; HudGui.DisplayOrder = 15
    if not pcall(function() HudGui.Parent = game:GetService("CoreGui") end) then
        HudGui.Parent = LP:WaitForChild("PlayerGui")
    end
    
    S.topBarHUD = Instance.new("Frame")
    S.topBarHUD.Size = UDim2.new(0,235 * S.hudScale, 0,29 * S.hudScale)
    S.topBarHUD.Position = UDim2.new(0.5, -235 * S.hudScale / 2, 0, 12)
    S.topBarHUD.BackgroundColor3 = Color3.fromRGB(255,255,255)
    S.topBarHUD.BackgroundTransparency = 0.1
    S.topBarHUD.BorderSizePixel = 0
    S.topBarHUD.Visible = true
    S.topBarHUD.Parent = HudGui
    Instance.new("UICorner", S.topBarHUD).CornerRadius = UDim.new(0,9)
    local topStroke = Instance.new("UIStroke", S.topBarHUD)
    topStroke.Thickness = 1.3
    topStroke.Color = Color3.fromRGB(200,0,0)
    topStroke.Transparency = 0.88
    
    local topLabel = Instance.new("TextLabel", S.topBarHUD)
    topLabel.Size = UDim2.new(1,-10,1,0)
    topLabel.Position = UDim2.new(0,5,0,0)
    topLabel.BackgroundTransparency = 1
    topLabel.Text = "LNXXXS HUB | FPS: 0 PING: 0ms"
    topLabel.TextColor3 = Color3.fromRGB(0,0,0)
    topLabel.Font = Enum.Font.GothamBold
    topLabel.TextSize = 12.5
    topLabel.TextStrokeTransparency = 0.6
    topLabel.TextStrokeColor3 = Color3.fromRGB(200,0,0)
    topLabel.ClipsDescendants = true
    
    S.progressBarFrame = Instance.new("Frame")
    S.progressBarFrame.Size = UDim2.new(0,235 * S.hudScale, 0,15 * S.hudScale)
    S.progressBarFrame.Position = UDim2.new(0.5, -235 * S.hudScale / 2, 0, 12 + 29 * S.hudScale + 5)
    S.progressBarFrame.BackgroundColor3 = Color3.fromRGB(22,4,4)
    S.progressBarFrame.BackgroundTransparency = 0.35
    S.progressBarFrame.BorderSizePixel = 0
    S.progressBarFrame.Visible = true
    S.progressBarFrame.Parent = HudGui
    S.progressBarFrame.ClipsDescendants = true
    Instance.new("UICorner", S.progressBarFrame).CornerRadius = UDim.new(0,6)
    local progStroke = Instance.new("UIStroke", S.progressBarFrame)
    progStroke.Thickness = 1.1
    progStroke.Color = Color3.fromRGB(200,0,0)
    progStroke.Transparency = 0.88
    
    S.progressFill = Instance.new("Frame", S.progressBarFrame)
    S.progressFill.Size = UDim2.new(0,0,1,0)
    S.progressFill.Position = UDim2.new(0,0,0,0)
    S.progressFill.BackgroundColor3 = Color3.fromRGB(200,0,0)
    S.progressFill.BorderSizePixel = 0
    Instance.new("UICorner", S.progressFill).CornerRadius = UDim.new(0,4)
    
    S.progressPct = Instance.new("TextLabel", S.progressBarFrame)
    S.progressPct.Size = UDim2.new(1,0,1,0)
    S.progressPct.BackgroundTransparency = 1
    S.progressPct.Text = "0%"
    S.progressPct.TextColor3 = Color3.fromRGB(0,0,0)
    S.progressPct.Font = Enum.Font.GothamBold
    S.progressPct.TextSize = 10.5
    S.progressPct.TextStrokeTransparency = 0.7
    
    local _hudTimer = 0
    RunService.Heartbeat:Connect(function(dt)
        _hudTimer = _hudTimer + dt
        if _hudTimer >= 0.5 then
            _hudTimer = 0
            local ping = 0
            pcall(function() ping = math.floor(LP:GetNetworkPing()*1000) end)
            topLabel.Text = "LNXXXS HUB | FPS: "..S.currentFPS.." PING: "..ping.."ms"
        end
    end)
end


-- ============================================================
-- INICIALIZACIÓN
-- ============================================================
buildGui()
createFloatingButtonPanel()
createHUD()

local function loadConfig()
    if not safeIsfile(S.CONFIG_FILE) then return end
    local data = safeReadfile(S.CONFIG_FILE)
    if not data then return end
    local ok, cfg = pcall(function() return HS:JSONDecode(data) end)
    if not ok or type(cfg) ~= "table" then return end

    if cfg.normalSpeed then S.NS = cfg.normalSpeed; if S.normalBox then S.normalBox.Text = tostring(S.NS) end end
    if cfg.carrySpeed then S.CS = cfg.carrySpeed; if S.carryBox then S.carryBox.Text = tostring(S.CS) end end
    if cfg.laggerSpeed then S.LS = cfg.laggerSpeed; if S.laggerBox then S.laggerBox.Text = tostring(S.LS) end end
    if cfg.laggerSpeed2 then S.LS2 = cfg.laggerSpeed2; if S.lagger2Box then S.lagger2Box.Text = tostring(S.LS2) end end
    if cfg.laggerMode then S.laggerMode = cfg.laggerMode end
    if cfg.hudScale then S.hudScale = cfg.hudScale; updateHudScale() end
    if cfg.batAimbotSpeed then S.batAimbotSpeed = cfg.batAimbotSpeed end

    if S.laggerMode == 0 then S.laggerMode = 1 end

    local function tryLoadKey(entry, kbName, gpName)
        if kbName and Enum.KeyCode[kbName] then
            entry.kb = Enum.KeyCode[kbName]; entry.gp = nil
        elseif gpName and Enum.KeyCode[gpName] then
            entry.gp = Enum.KeyCode[gpName]; entry.kb = nil
        end
    end
    if cfg.dropBrainrotKey then tryLoadKey(S.KB.DropBrainrot, cfg.dropBrainrotKey.kb, cfg.dropBrainrotKey.gp) end
    if cfg.autoLeftKey then tryLoadKey(S.KB.AutoLeft, cfg.autoLeftKey.kb, cfg.autoLeftKey.gp) end
    if cfg.autoRightKey then tryLoadKey(S.KB.AutoRight, cfg.autoRightKey.kb, cfg.autoRightKey.gp) end
    if cfg.autoBatKey then tryLoadKey(S.KB.AutoBat, cfg.autoBatKey.kb, cfg.autoBatKey.gp) end
    if cfg.tpFloorKey then tryLoadKey(S.KB.TPFlor, cfg.tpFloorKey.kb, cfg.tpFloorKey.gp) end
    if cfg.guiHideKey then tryLoadKey(S.KB.GuiHide, cfg.guiHideKey.kb, cfg.guiHideKey.gp) end
    if cfg.speedToggleKey then tryLoadKey(S.KB.SpeedToggle, cfg.speedToggleKey.kb, cfg.speedToggleKey.gp) end
    if cfg.laggerToggleKey then tryLoadKey(S.KB.LaggerToggle, cfg.laggerToggleKey.kb, cfg.laggerToggleKey.gp) end
    if cfg.autoTPDownKey then tryLoadKey(S.KB.AutoTPDown, cfg.autoTPDownKey.kb, cfg.autoTPDownKey.gp) end

    if cfg.grabRadius then S.Steal.StealRadius = cfg.grabRadius; if S.radInput then S.radInput.Text = tostring(cfg.grabRadius) end end
    if cfg.stealDuration then S.Steal.StealDuration = cfg.stealDuration; if S.stealDurationBox then S.stealDurationBox.Text = tostring(cfg.stealDuration) end end

    if cfg.autoTpDownYTarget then S.autoTpDownYTarget = cfg.autoTpDownYTarget end
    if cfg.autoTpDownHeightLimit then S.autoTpDownHeightLimit = cfg.autoTpDownHeightLimit end

    if cfg.antiRagdoll then toggleAntiRag(true); if S.setAntiRagVisual then S.setAntiRagVisual(true) end end
    if cfg.autoStealEnabled then S.stealActive = true; if S.setInstaGrab then S.setInstaGrab(true) end; startAutoSteal() end
    if cfg.infiniteJump and not cfg.holdJumpEnabled then S.infJumpEnabled = true; startInfiniteJump(); if S.setInfJumpVisual then S.setInfJumpVisual(true) end end
    if cfg.holdJumpEnabled then S.infJumpEnabled = false; if S.setInfJumpVisual then S.setInfJumpVisual(false) end; S.holdJumpEnabled = true; startHoldJump(); if S.setHoldJumpVisual then S.setHoldJumpVisual(true) end end
    if cfg.medusaCounter then S.medusaCounterEnabled = true; setupMedusaCounter(LP.Character); if S.setMedusaVisual then S.setMedusaVisual(true) end end
    if cfg.carryMode then S.speedMode = true; S.laggerMode = 0; if S.speedClk then S.speedClk(true) end end
    if cfg.laggerMode and cfg.laggerMode > 0 and not cfg.carryMode then S.laggerMode = cfg.laggerMode; if S.setLaggerVisual then S.setLaggerVisual(true) end end
    if cfg.batAimbot then setBatAimbot(true) end
    if cfg.batCounter then S.batCounterEnabled = true; startBatCounter(); if S.setBatCounterVisual then S.setBatCounterVisual(true) end end
    if cfg.unwalkEnabled then S.unwalkEnabled = true; startUnwalk(); if S.setUnwalkVisual then S.setUnwalkVisual(true) end end
    if cfg.lockUI then S.lockUIEnabled = true; setUILock(true); if S.setLockUI_Visual then S.setLockUI_Visual(true) end end
    if cfg.hideOpiumButtons then S.hideOpiumButtonsEnabled = true; if S.setHideOpiumButtons then S.setHideOpiumButtons(true) end; if S.floatingPanelGui then S.floatingPanelGui.Enabled = false end end
    if cfg.fpsBoost then S.fpsBoostEnabled = true; applyFPSBoost(); if S.setFpsVisual then S.setFpsVisual(true) end end
    if cfg.galaxyMode then galaxyOn = true; updateGalaxy(); if S.setDarkVisual then S.setDarkVisual(true) end end
    if cfg.autoTpDownEnabled then S.autoTpDownEnabled = true; startAutoTpDown(); if S.autoTpDownSetVisual then S.autoTpDownSetVisual(true) end end
    if cfg.bypassAimbotEnabled then 
        setBypassEnabled(true)
        setBypassButtonActive(true)
    end
    if cfg.ninoTimeEnabled ~= nil then
        S.ninoTimeEnabled = cfg.ninoTimeEnabled
        if S.ninoTimeEnabled then
            startNinoTime()
        else
            stopNinoTime()
        end
        if S.setNinoTimeVisual then S.setNinoTimeVisual(S.ninoTimeEnabled) end
    else
        startNinoTime()
        if S.setNinoTimeVisual then S.setNinoTimeVisual(true) end
    end

    if cfg.floatingPanelPos and S.floatingPanelFrame then
        local x = cfg.floatingPanelPos.X or -163
        local y = cfg.floatingPanelPos.Y or -200
        S.floatingPanelFrame.Position = UDim2.new(1, x, 0.5, y)
    end
    
    if cfg.bypassTogglePos and bypassPanelFrame then
        local x = cfg.bypassTogglePos.X or -175
        local y = cfg.bypassTogglePos.Y or -100
        bypassPanelFrame.Position = UDim2.new(1, x, 0.5, y)
    end

    local fb = S._floatingButtons
    if fb.lagger then updateLaggerButtonVisual() end

    S.restartMovement()
    updateFloatingButtons()
end

task.wait(0.5); loadConfig()

task.spawn(function()
    task.wait(0.2)
    if S.antiRagdollEnabled then startAntiRagdoll() end
    if S.unwalkEnabled then startUnwalk() end
    if S.medusaCounterEnabled and LP.Character then setupMedusaCounter(LP.Character) end
    if S.batAimbotEnabled then startBatAimbot() end
    if S.batCounterEnabled then startBatCounter() end
    if S.infJumpEnabled then startInfiniteJump() end
    if S.holdJumpEnabled then startHoldJump() end
    if S.autoTpDownEnabled then startAutoTpDown() end
    if S.stealActive then startAutoSteal() end
    if S.fpsBoostEnabled then applyFPSBoost() end
    if galaxyOn then updateGalaxy() end
    if bypassState.enabled then startBypassAimbot() end
    if S.ninoTimeEnabled then startNinoTime() end
end)

if LP.Character then task.wait(0.3); S.setupSpeedBillboard(LP.Character) end

LP.CharacterAdded:Connect(function(char)
    if S.autoLeftEnabled then stopAutoLeft() end
    if S.autoRightEnabled then stopAutoRight() end
    if S.batAimbotEnabled then stopBatAimbot() end
    if S.batCounterEnabled then stopBatCounter() end

    if S.antiRagdollEnabled then task.wait(0.1); startAntiRagdoll() end
    if S.unwalkEnabled then task.wait(0.5); startUnwalk() end
    if S.medusaCounterEnabled then setupMedusaCounter(char) end
    task.wait(0.3)
    S.h = char:WaitForChild("Humanoid", 5)
    S.hrp = char:WaitForChild("HumanoidRootPart", 5)
    if S.h and S.hrp then S.setupSpeedBillboard(char) end
    if S.autoLeftEnabled then startAutoLeft() end
    if S.autoRightEnabled then startAutoRight() end
    if S.batAimbotEnabled then startBatAimbot() end
    if S.batCounterEnabled then startBatCounter() end
    S.restartMovement()
    if S.infJumpEnabled then startInfiniteJump() end
    if S.holdJumpEnabled then startHoldJump() end
    if S.autoTpDownEnabled then startAutoTpDown() end
    if S.stealActive then startAutoSteal() end
    if S.fpsBoostEnabled then
        task.wait(0.5); applyFPSBoost()
        if galaxyOn then task.wait(0.3); updateGalaxy() end
    else
        if galaxyOn then updateGalaxy() end
    end
    if bypassState.enabled then setupBypassChar(char); startBypassAimbot() end
    if S.ninoTimeEnabled then 
        setupStunDetection(char)
        createStunTimerBillboard()
    end
end)

if LP.Character then
    task.spawn(function()
        local char = LP.Character
        if S.antiRagdollEnabled then startAntiRagdoll() end
        if S.unwalkEnabled then startUnwalk() end
        if S.medusaCounterEnabled then setupMedusaCounter(char) end
        S.h = char:FindFirstChildOfClass("Humanoid")
        S.hrp = char:FindFirstChild("HumanoidRootPart")
        if S.h and S.hrp then S.setupSpeedBillboard(char) end
        if S.autoLeftEnabled then startAutoLeft() end
        if S.autoRightEnabled then startAutoRight() end
        S.restartMovement()
        if S.infJumpEnabled then startInfiniteJump() end
        if S.holdJumpEnabled then startHoldJump() end
        if S.batAimbotEnabled then startBatAimbot() end
        if S.batCounterEnabled then startBatCounter() end
        if S.autoTpDownEnabled then startAutoTpDown() end
        if S.stealActive then startAutoSteal() end
        if S.fpsBoostEnabled then
            applyFPSBoost()
            if galaxyOn then task.wait(0.3); updateGalaxy() end
        else
            if galaxyOn then updateGalaxy() end
        end
        if bypassState.enabled then setupBypassChar(char); startBypassAimbot() end
        if S.ninoTimeEnabled then 
            setupStunDetection(char)
            createStunTimerBillboard()
        end
    end)
end