-- TinyScript | NEMESIS (Optimized Engine + Built-in Silent Aim + True Aimbot + TinyScript Logo Mobile Dock)
--!nocheck

local Services = {
    Players = game:GetService("Players"),
    UserInputService = game:GetService("UserInputService"),
    TweenService = game:GetService("TweenService"),
    RunService = game:GetService("RunService"),
    Workspace = game:GetService("Workspace"),
    StarterGui = game:GetService("StarterGui"),
    TeleportService = game:GetService("TeleportService"),
    HttpService = game:GetService("HttpService"),
    CoreGui = game:GetService("CoreGui"),
}

if _G.TinyScriptNemesisCleanup then
    pcall(_G.TinyScriptNemesisCleanup)
end

local LocalPlayer = Services.Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local Camera = Services.Workspace.CurrentCamera
local MouseMoveRel = mousemoverel or (Input and Input.MouseMove) or nil

local HasDrawing = pcall(function()
    return Drawing and Drawing.new
end)

local ConfigFileName = "TinyScript_Nemesis_Config.json"
local LogoUrl = "https://raw.githubusercontent.com/maikoljackson/Grapple-Sniper-Arena/main/tinyscript_logo.png"
local LogoFile = "TinyScript_logo.png"

-- ============================================================================
-- THEMES & CONFIG
-- ============================================================================

local Themes = {
    Dark = {
        bg = Color3.fromRGB(15, 15, 20),
        glass = Color3.fromRGB(25, 25, 35),
        surface = Color3.fromRGB(30, 30, 40),
        surfaceLight = Color3.fromRGB(40, 40, 52),
        accent = Color3.fromRGB(255, 255, 255),
        text = Color3.fromRGB(225, 225, 232),
        textDim = Color3.fromRGB(140, 140, 155),
        border = Color3.fromRGB(58, 58, 70),
        success = Color3.fromRGB(34, 197, 94),
        error = Color3.fromRGB(239, 68, 68),
        warning = Color3.fromRGB(251, 146, 60),
    },
    Blue = {
        bg = Color3.fromRGB(10, 15, 30),
        glass = Color3.fromRGB(15, 25, 45),
        surface = Color3.fromRGB(20, 30, 50),
        surfaceLight = Color3.fromRGB(30, 45, 70),
        accent = Color3.fromRGB(100, 150, 255),
        text = Color3.fromRGB(220, 230, 255),
        textDim = Color3.fromRGB(130, 150, 180),
        border = Color3.fromRGB(50, 70, 120),
        success = Color3.fromRGB(34, 197, 94),
        error = Color3.fromRGB(239, 68, 68),
        warning = Color3.fromRGB(251, 146, 60),
    },
    Indigo = {
        bg = Color3.fromRGB(15, 10, 30),
        glass = Color3.fromRGB(25, 20, 45),
        surface = Color3.fromRGB(35, 25, 55),
        surfaceLight = Color3.fromRGB(50, 40, 75),
        accent = Color3.fromRGB(150, 100, 255),
        text = Color3.fromRGB(230, 220, 255),
        textDim = Color3.fromRGB(160, 140, 190),
        border = Color3.fromRGB(70, 55, 110),
        success = Color3.fromRGB(34, 197, 94),
        error = Color3.fromRGB(239, 68, 68),
        warning = Color3.fromRGB(251, 146, 60),
    },
    Orange = {
        bg = Color3.fromRGB(20, 15, 10),
        glass = Color3.fromRGB(35, 25, 20),
        surface = Color3.fromRGB(45, 30, 25),
        surfaceLight = Color3.fromRGB(60, 45, 35),
        accent = Color3.fromRGB(255, 150, 50),
        text = Color3.fromRGB(255, 240, 220),
        textDim = Color3.fromRGB(180, 150, 130),
        border = Color3.fromRGB(90, 65, 50),
        success = Color3.fromRGB(34, 197, 94),
        error = Color3.fromRGB(239, 68, 68),
        warning = Color3.fromRGB(251, 146, 60),
    },
    Slate = {
        bg = Color3.fromRGB(25, 25, 28),
        glass = Color3.fromRGB(40, 40, 45),
        surface = Color3.fromRGB(50, 50, 55),
        surfaceLight = Color3.fromRGB(65, 65, 72),
        accent = Color3.fromRGB(180, 180, 200),
        text = Color3.fromRGB(230, 230, 235),
        textDim = Color3.fromRGB(150, 150, 160),
        border = Color3.fromRGB(80, 80, 90),
        success = Color3.fromRGB(34, 197, 94),
        error = Color3.fromRGB(239, 68, 68),
        warning = Color3.fromRGB(251, 146, 60),
    },
}

local Config = {
    UI = {
        Theme = "Dark",
        ToggleKey = Enum.KeyCode.F4,
        CurrentTab = "Overview",
        Minimized = false,
        Hidden = false,
    },
    Aimbot = {
        Enabled = false,
        Mode = "Mouse (mousemoverel)", -- "Mouse (mousemoverel)", "Camera (CFrame)"
        AimKey = Enum.UserInputType.MouseButton2,
        AlwaysOn = false,
        Smoothness = 4, -- 1 = instant, higher = smoother
        SensitivityScale = 1.0,
        Prediction = true,
        PredictionScale = 0.08,
        BodyPart = "Head",
        CustomBodyPart = "Head",
        Priority = "Crosshair", -- Crosshair, Distance, Health
        FOV = 180,
        ShowFOV = true,
        ShowSnapLine = false,
        FOVColor = Color3.fromRGB(255, 255, 255),
        FOVLockedColor = Color3.fromRGB(34, 197, 94),
        WallCheck = true,
        TeamCheck = true,
        StickyTarget = true,
    },
    Triggerbot = {
        Enabled = false,
        DelayMs = 35,
        TeamCheck = true,
        MaxDistance = 600,
    },
    SilentAim = {
        Enabled = false,
        UseBuiltinHook = true,
        Method = "All (Mouse+Ray+Remote)", -- "All (Mouse+Ray+Remote)", "Mouse + Camera", "Remote Only"
        HitChance = 100,
        BodyPart = "Head",
        CustomBodyPart = "Head",
        Priority = "Crosshair", -- Crosshair, Distance, Health
        Prediction = false,
        PredictionScale = 0.08,
        FOV = 180,
        ShowFOV = false,
        FOVColor = Color3.fromRGB(150, 100, 255),
        WallCheck = true,
        TeamCheck = true,
    },
    ESP = {
        Enabled = false,
        DetectTargets = true,
        TeamCheck = true,
        MaxDistance = 1200,
        Boxes = true,
        BoxStyle = "Cornered", -- "Cornered", "Full"
        VisibleCheckColor = false, -- off by default for max FPS; toggleable
        Names = true,
        RoleTag = true,
        HealthBar = true,
        Distance = true,
        Skeleton = false,
        Chams = true,
        Tracers = false,
        TracerOrigin = "Bottom",
        TracerThickness = 1.5,
        OffscreenArrows = false,
        ArrowRadius = 190,
        PlayerColor = Color3.fromRGB(239, 68, 68),
        BotColor = Color3.fromRGB(56, 189, 248),
        VisibleColor = Color3.fromRGB(34, 197, 94),
        SkeletonColor = Color3.fromRGB(255, 255, 255),
        TracerColor = Color3.fromRGB(255, 255, 255),
    },
}

local State = {
    Unloaded = false,
    ListeningForKey = false,
    Connections = {},
    TrackedModels = {}, -- [Model] = true
    CachedTargets = {}, -- array of pre-resolved target structs, refreshed every 0.25s
    LastCacheRefresh = 0,
    AlivePlayerCount = 0,
    AliveBotCount = 0,
    ESPObjects = {}, -- [Model] = entry
    Highlights = {}, -- [Model] = { hl = Highlight, enabled = bool, color = Color3 }
    VisCache = {}, -- [Model] = { visible = bool, t = number }
    StickyAimModel = nil,
    SilentRandomCache = {}, -- [Model] = partName
    SilentActive = false,
    SilentTarget = nil,
    SilentTargetModel = nil,
    CachedCamPos = Vector3.zero,
    CachedHeadPos = Vector3.zero,
    HooksInstalled = false,
    MouseRemX = 0,
    MouseRemY = 0,
    LastTriggerFire = 0,
    FOVCircleAim = nil,
    FOVCircleSilent = nil,
    SnapLine = nil,
    ThemeBindings = {},
    SyncSetters = {},
    RefreshUIFromConfig = {},
}

local CurrentTheme = Themes[Config.UI.Theme]

-- ============================================================================
-- UTILITIES & HELPERS
-- ============================================================================

local function AddConnection(signal, fn)
    local conn = signal:Connect(fn)
    table.insert(State.Connections, conn)
    return conn
end

local function Notify(title, text, duration)
    pcall(function()
        Services.StarterGui:SetCore("SendNotification", {
            Title = title or "TinyScript",
            Text = text or "",
            Duration = duration or 3,
        })
    end)
end

local function TweenObj(obj, duration, props)
    return Services.TweenService:Create(
        obj,
        TweenInfo.new(duration or 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        props
    )
end

local function FormatBindName(bind)
    if typeof(bind) ~= "EnumItem" then
        return "None"
    end
    if bind == Enum.UserInputType.MouseButton1 then return "MouseButton1 (LMB)"
    elseif bind == Enum.UserInputType.MouseButton2 then return "MouseButton2 (RMB)"
    elseif bind == Enum.UserInputType.MouseButton3 then return "MouseButton3 (MMB)"
    end
    return bind.Name
end

local function GetViewportCenter()
    Camera = Services.Workspace.CurrentCamera
    if not Camera then
        return Vector2.new(0, 0)
    end
    if Services.UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
        local vs = Camera.ViewportSize
        return Vector2.new(vs.X * 0.5, vs.Y * 0.5)
    end
    return Services.UserInputService:GetMouseLocation()
end

-- ============================================================================
-- CACHED TARGET SYSTEM (ZERO-ALLOCATION PER-FRAME READS)
-- ============================================================================

local TargetSystem = {}

local IgnoredNames = {
    viewmodel = true,
    viewmodels = true,
    arms = true,
    firstperson = true,
    fpsarms = true,
    camera = true,
    ragdoll = true,
    ragdolls = true,
    corpse = true,
    corpses = true,
    debris = true,
}

local StandardParts = { "Head", "UpperTorso", "LowerTorso", "Torso", "HumanoidRootPart" }
local RandomPartPool = { "Head", "UpperTorso", "Torso", "HumanoidRootPart", "LowerTorso" }

local R15Bones = {
    { "Head", "UpperTorso" },
    { "UpperTorso", "LowerTorso" },
    { "UpperTorso", "LeftUpperArm" },
    { "LeftUpperArm", "LeftLowerArm" },
    { "LeftLowerArm", "LeftHand" },
    { "UpperTorso", "RightUpperArm" },
    { "RightUpperArm", "RightLowerArm" },
    { "RightLowerArm", "RightHand" },
    { "LowerTorso", "LeftUpperLeg" },
    { "LeftUpperLeg", "LeftLowerLeg" },
    { "LeftLowerLeg", "LeftFoot" },
    { "LowerTorso", "RightUpperLeg" },
    { "RightUpperLeg", "RightLowerLeg" },
    { "RightLowerLeg", "RightFoot" },
}

local R6Bones = {
    { "Head", "Torso" },
    { "Torso", "Left Arm" },
    { "Torso", "Right Arm" },
    { "Torso", "Left Leg" },
    { "Torso", "Right Leg" },
}

function TargetSystem.IsIgnoredAncestor(model)
    if Camera and model:IsDescendantOf(Camera) then
        return true
    end
    local lowerName = string.lower(model.Name)
    if IgnoredNames[lowerName] then
        return true
    end
    if string.find(lowerName, "viewmodel", 1, true) or string.find(lowerName, "ragdoll", 1, true) then
        return true
    end
    local parent = model.Parent
    while parent and parent ~= Services.Workspace do
        local pName = string.lower(parent.Name)
        if IgnoredNames[pName] then
            return true
        end
        parent = parent.Parent
    end
    return false
end

function TargetSystem.IsValidTargetModel(model)
    if not model or not model:IsA("Model") or not model.Parent then
        return false
    end
    if model == LocalPlayer.Character then
        return false
    end
    if TargetSystem.IsIgnoredAncestor(model) then
        return false
    end
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum then
        return false
    end
    local root = model:FindFirstChild("HumanoidRootPart")
        or model:FindFirstChild("Head")
        or model:FindFirstChild("UpperTorso")
        or model:FindFirstChild("Torso")
    return root ~= nil
end

function TargetSystem.RegisterModel(model)
    if TargetSystem.IsValidTargetModel(model) then
        State.TrackedModels[model] = true
    end
end

function TargetSystem.UnregisterModel(model)
    State.TrackedModels[model] = nil
    State.VisCache[model] = nil
end

function TargetSystem.InitScanner()
    for _, desc in ipairs(Services.Workspace:GetDescendants()) do
        if desc:IsA("Humanoid") and desc.Parent and desc.Parent:IsA("Model") then
            TargetSystem.RegisterModel(desc.Parent)
        end
    end

    AddConnection(Services.Workspace.DescendantAdded, function(desc)
        if State.Unloaded then return end
        if desc:IsA("Humanoid") and desc.Parent and desc.Parent:IsA("Model") then
            task.defer(function()
                if not State.Unloaded and desc.Parent then
                    TargetSystem.RegisterModel(desc.Parent)
                end
            end)
        elseif desc:IsA("BasePart") and (desc.Name == "HumanoidRootPart" or desc.Name == "Head") then
            local mdl = desc.Parent
            if mdl and mdl:IsA("Model") then
                task.defer(function()
                    if not State.Unloaded and mdl.Parent then
                        TargetSystem.RegisterModel(mdl)
                    end
                end)
            end
        elseif desc:IsA("Model") then
            task.defer(function()
                if not State.Unloaded and desc.Parent then
                    TargetSystem.RegisterModel(desc)
                end
            end)
        end
    end)

    AddConnection(Services.Workspace.DescendantRemoving, function(desc)
        if desc:IsA("Model") and State.TrackedModels[desc] then
            TargetSystem.UnregisterModel(desc)
        elseif desc:IsA("Humanoid") and desc.Parent and State.TrackedModels[desc.Parent] then
            TargetSystem.UnregisterModel(desc.Parent)
        end
    end)
end

function TargetSystem.ResolvePlayer(model)
    if not model then return nil end
    local plr = Services.Players:GetPlayerFromCharacter(model)
    if plr then
        return plr
    end
    if model:GetAttribute("IsBot") == true or model:GetAttribute("Bot") == true then
        return nil
    end
    local byName = Services.Players:FindFirstChild(model.Name)
    if byName and byName:IsA("Player") then
        return byName
    end
    return nil
end

function TargetSystem.IsAlive(model, hum)
    if not model or not model.Parent then
        return false
    end
    if model == LocalPlayer.Character then
        return false
    end
    hum = hum or model:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then
        return false
    end
    if hum:GetState() == Enum.HumanoidStateType.Dead then
        return false
    end
    if model:GetAttribute("Dead") == true or model:GetAttribute("IsDead") == true or hum:GetAttribute("Dead") == true then
        return false
    end
    return true
end

function TargetSystem.CheckTeammate(model, plr)
    if plr then
        if plr == LocalPlayer then
            return true
        end
        if not plr.Neutral and not LocalPlayer.Neutral then
            if LocalPlayer.Team ~= nil and plr.Team ~= nil and LocalPlayer.Team == plr.Team then
                return true
            end
            if LocalPlayer.TeamColor ~= nil and plr.TeamColor ~= nil and LocalPlayer.TeamColor == plr.TeamColor then
                return true
            end
        end
        local a1 = plr:GetAttribute("Team") or plr:GetAttribute("TeamId") or plr:GetAttribute("Faction")
        local a2 = LocalPlayer:GetAttribute("Team") or LocalPlayer:GetAttribute("TeamId") or LocalPlayer:GetAttribute("Faction")
        if a1 ~= nil and a2 ~= nil and tostring(a1) ~= "" and tostring(a1) == tostring(a2) then
            return true
        end
        return false
    end

    local myTeamName = LocalPlayer.Team and LocalPlayer.Team.Name or nil
    if myTeamName then
        local attrTeam = model:GetAttribute("Team") or model:GetAttribute("TeamName") or model:GetAttribute("Faction")
        if attrTeam ~= nil and tostring(attrTeam) == myTeamName then
            return true
        end
        local strTeam = model:FindFirstChild("Team") or model:FindFirstChild("TeamName")
        if strTeam and strTeam:IsA("StringValue") and strTeam.Value == myTeamName then
            return true
        end
        if strTeam and strTeam:IsA("ObjectValue") and strTeam.Value == LocalPlayer.Team then
            return true
        end
    end
    return false
end

local function BuildTargetStruct(model, plr)
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum then return nil end

    local parts = {}
    for _, pName in ipairs(StandardParts) do
        local p = model:FindFirstChild(pName)
        if p and p:IsA("BasePart") then
            parts[pName] = p
        end
    end

    local root = parts.HumanoidRootPart or parts.UpperTorso or parts.Torso or parts.Head
    if not root then return nil end

    local boneList = (hum.RigType == Enum.HumanoidRigType.R6) and R6Bones or R15Bones
    local boneParts = {}
    for i, pair in ipairs(boneList) do
        local p1 = model:FindFirstChild(pair[1])
        local p2 = model:FindFirstChild(pair[2])
        if p1 and p2 then
            boneParts[i] = { p1, p2 }
        end
    end

    return {
        Model = model,
        Player = plr,
        IsBot = (plr == nil),
        IsTeammate = TargetSystem.CheckTeammate(model, plr),
        Name = plr and ((plr.DisplayName ~= "" and plr.DisplayName) or plr.Name) or model.Name,
        Hum = hum,
        Root = root,
        Head = parts.Head,
        Parts = parts,
        BoneParts = boneParts,
    }
end

-- Refreshes State.CachedTargets at 4 Hz instead of scanning Workspace every frame
function TargetSystem.RefreshCache()
    local newTargets = {}
    local seen = {}
    local pCount, bCount = 0, 0

    for _, plr in ipairs(Services.Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character and not seen[plr.Character] then
            seen[plr.Character] = true
            local st = BuildTargetStruct(plr.Character, plr)
            if st then
                table.insert(newTargets, st)
                if TargetSystem.IsAlive(st.Model, st.Hum) then
                    pCount = pCount + 1
                end
            end
        end
    end

    for model in pairs(State.TrackedModels) do
        if model and model.Parent and model:IsDescendantOf(Services.Workspace) then
            if not seen[model] and model ~= LocalPlayer.Character then
                seen[model] = true
                local resolvedPlr = TargetSystem.ResolvePlayer(model)
                if resolvedPlr ~= LocalPlayer then
                    local st = BuildTargetStruct(model, resolvedPlr)
                    if st then
                        table.insert(newTargets, st)
                        if TargetSystem.IsAlive(st.Model, st.Hum) then
                            if st.IsBot then bCount = bCount + 1 else pCount = pCount + 1 end
                        end
                    end
                end
            end
        else
            State.TrackedModels[model] = nil
        end
    end

    State.CachedTargets = newTargets
    State.AlivePlayerCount = pCount
    State.AliveBotCount = bCount
end

function TargetSystem.ResolveBodyPartFromStruct(st, mode, customName, stickyCacheKey)
    local parts = st.Parts
    local wanted = mode

    if mode == "Custom" then
        wanted = (customName and customName ~= "") and customName or "Head"
    elseif mode == "Random" then
        if stickyCacheKey and State.SilentRandomCache[st.Model] then
            local cached = parts[State.SilentRandomCache[st.Model]]
            if cached and cached.Parent then
                return cached
            end
        end
        local avail = {}
        for _, pName in ipairs(RandomPartPool) do
            if parts[pName] then
                table.insert(avail, parts[pName])
            end
        end
        if #avail > 0 then
            local chosen = avail[math.random(1, #avail)]
            State.SilentRandomCache[st.Model] = chosen.Name
            return chosen
        end
        wanted = "Head"
    end

    local direct = parts[wanted]
    if direct and direct.Parent then
        return direct
    end

    -- Custom non-standard part lookup (only if customName is non-standard)
    if mode == "Custom" and wanted ~= "" then
        local found = st.Model:FindFirstChild(wanted) or st.Model:FindFirstChild(wanted, true)
        if found and found:IsA("BasePart") then
            parts[wanted] = found
            return found
        end
    end

    if wanted == "UpperTorso" or wanted == "LowerTorso" then
        if parts.Torso and parts.Torso.Parent then return parts.Torso end
    elseif wanted == "Torso" then
        if parts.UpperTorso and parts.UpperTorso.Parent then return parts.UpperTorso end
    end

    return parts.Head or parts.UpperTorso or parts.Torso or st.Root
end

function TargetSystem.GetVelocity(part, st)
    if part and part.AssemblyLinearVelocity.Magnitude > 0.05 then
        return part.AssemblyLinearVelocity
    end
    if st and st.Root and st.Root.Parent then
        return st.Root.AssemblyLinearVelocity
    end
    return Vector3.zero
end

function TargetSystem.IsVisible(targetPart, targetModel, useWallCheck)
    if not useWallCheck then
        return true
    end
    Camera = Services.Workspace.CurrentCamera
    if not Camera then return false end

    local origin = Camera.CFrame.Position
    local direction = targetPart.Position - origin
    if direction.Magnitude < 0.05 then
        return true
    end

    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    local filter = { Camera }
    if LocalPlayer.Character then
        table.insert(filter, LocalPlayer.Character)
    end
    params.FilterDescendantsInstances = filter
    params.IgnoreWater = true

    local result = Services.Workspace:Raycast(origin, direction, params)
    if not result then
        return true
    end
    return result.Instance:IsDescendantOf(targetModel)
end

function TargetSystem.IsVisibleCached(targetPart, targetModel)
    local now = os.clock()
    local cached = State.VisCache[targetModel]
    if cached and (now - cached.t) < 0.25 then
        return cached.visible
    end
    local vis = TargetSystem.IsVisible(targetPart, targetModel, true)
    State.VisCache[targetModel] = { visible = vis, t = now }
    return vis
end

function TargetSystem.FindBestTarget(opts)
    Camera = Services.Workspace.CurrentCamera
    if not Camera then return nil, nil, nil end

    local center = GetViewportCenter()
    local camPos = Camera.CFrame.Position
    local bestPart, bestModel, bestStruct = nil, nil, nil
    local bestScore = math.huge

    for _, st in ipairs(State.CachedTargets) do
        local model = st.Model
        if (not opts.TeamCheck or not st.IsTeammate) and TargetSystem.IsAlive(model, st.Hum) then
            local part = TargetSystem.ResolveBodyPartFromStruct(st, opts.BodyPart, opts.CustomBodyPart, opts.CacheRandom)
            if part and part.Parent then
                local aimWorld = part.Position
                if opts.Prediction then
                    aimWorld = aimWorld + TargetSystem.GetVelocity(part, st) * (opts.PredictionScale or 0.08)
                end

                local screenPos, onScreen = Camera:WorldToViewportPoint(aimWorld)
                local screenDist = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
                local withinFOV = (opts.FOV >= 999) or (onScreen and screenPos.Z > 0 and screenDist <= opts.FOV)

                if withinFOV and TargetSystem.IsVisible(part, model, opts.WallCheck) then
                    local score
                    if opts.Priority == "Distance" then
                        score = (aimWorld - camPos).Magnitude
                    elseif opts.Priority == "Health" then
                        score = st.Hum.Health
                    else
                        score = onScreen and screenDist or (screenDist + 5000)
                    end

                    if score < bestScore then
                        bestScore = score
                        bestPart = part
                        bestModel = model
                        bestStruct = st
                    end
                end
            end
        end
    end

    return bestPart, bestModel, bestStruct
end

-- ============================================================================
-- BUILT-IN SILENT AIM HOOKS (ZERO-ALLOCATION METAMETHODS)
-- ============================================================================

local function IsShootRemoteName(name)
    local lower = string.lower(name)
    return string.find(lower, "fire", 1, true)
        or string.find(lower, "shoot", 1, true)
        or string.find(lower, "bullet", 1, true)
        or string.find(lower, "gun", 1, true)
        or string.find(lower, "weapon", 1, true)
        or string.find(lower, "hit", 1, true)
        or string.find(lower, "damage", 1, true)
        or string.find(lower, "ray", 1, true)
        or string.find(lower, "cast", 1, true)
        or string.find(lower, "proj", 1, true)
end

local function IsWeaponRaycast(origin, direction)
    if direction.Magnitude < 12 then
        return false
    end
    if (origin - State.CachedCamPos).Magnitude < 22 then
        return true
    end
    if (origin - State.CachedHeadPos).Magnitude < 18 then
        return true
    end
    return false
end

local function InstallSilentAimHooks()
    if State.HooksInstalled then return end
    if not hookmetamethod or not getnamecallmethod or not newcclosure or not checkcaller then
        return
    end

    State.HooksInstalled = true

    pcall(function()
        local oldIndex
        oldIndex = hookmetamethod(game, "__index", newcclosure(function(self, key)
            if not State.Unloaded and Config.SilentAim.UseBuiltinHook and State.SilentActive
                and rawequal(self, Mouse) and not checkcaller() then
                if key == "Hit" or key == "Target" or key == "UnitRay" then
                    local targetPart = State.SilentTarget
                    if targetPart and targetPart.Parent and Config.SilentAim.Method ~= "Remote Only" then
                        if math.random(1, 100) <= Config.SilentAim.HitChance then
                            if key == "Hit" then
                                return targetPart.CFrame
                            elseif key == "Target" then
                                return targetPart
                            elseif key == "UnitRay" then
                                return Ray.new(State.CachedCamPos, (targetPart.Position - State.CachedCamPos).Unit)
                            end
                        end
                    end
                end
            end
            return oldIndex(self, key)
        end))
    end)

    pcall(function()
        local oldNamecall
        oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
            if State.Unloaded or not Config.SilentAim.UseBuiltinHook or not State.SilentActive or checkcaller() then
                return oldNamecall(self, ...)
            end

            local targetPart = State.SilentTarget
            if not targetPart or not targetPart.Parent then
                return oldNamecall(self, ...)
            end

            local method = getnamecallmethod()

            if (method == "ScreenPointToRay" or method == "ViewportPointToRay") and Config.SilentAim.Method ~= "Remote Only" then
                if rawequal(self, Camera) and math.random(1, 100) <= Config.SilentAim.HitChance then
                    local originalRay = oldNamecall(self, ...)
                    local dir = (targetPart.Position - originalRay.Origin).Unit
                    return Ray.new(originalRay.Origin, dir * 1000)
                end
            elseif method == "Raycast" and Config.SilentAim.Method == "All (Mouse+Ray+Remote)" and rawequal(self, Services.Workspace) then
                local args = { ... }
                if typeof(args[1]) == "Vector3" and typeof(args[2]) == "Vector3" and IsWeaponRaycast(args[1], args[2]) then
                    if math.random(1, 100) <= Config.SilentAim.HitChance then
                        local len = math.max(args[2].Magnitude, (targetPart.Position - args[1]).Magnitude + 5)
                        args[2] = (targetPart.Position - args[1]).Unit * len
                        return oldNamecall(self, table.unpack(args))
                    end
                end
            elseif (method == "FindPartOnRay" or method == "FindPartOnRayWithIgnoreList")
                and Config.SilentAim.Method == "All (Mouse+Ray+Remote)" and rawequal(self, Services.Workspace) then
                local args = { ... }
                if typeof(args[1]) == "Ray" and IsWeaponRaycast(args[1].Origin, args[1].Direction) then
                    if math.random(1, 100) <= Config.SilentAim.HitChance then
                        local len = math.max(args[1].Direction.Magnitude, (targetPart.Position - args[1].Origin).Magnitude + 5)
                        args[1] = Ray.new(args[1].Origin, (targetPart.Position - args[1].Origin).Unit * len)
                        return oldNamecall(self, table.unpack(args))
                    end
                end
            elseif (method == "FireServer" or method == "InvokeServer")
                and (Config.SilentAim.Method == "All (Mouse+Ray+Remote)" or Config.SilentAim.Method == "Remote Only") then
                if IsShootRemoteName(self.Name) and math.random(1, 100) <= Config.SilentAim.HitChance then
                    local args = { ... }
                    local modified = false
                    local camPos = State.CachedCamPos

                    for i, v in ipairs(args) do
                        if typeof(v) == "Vector3" then
                            if v.Magnitude <= 1.05 then
                                args[i] = (targetPart.Position - camPos).Unit
                                modified = true
                            elseif (v - camPos).Magnitude > 8 then
                                args[i] = targetPart.Position
                                modified = true
                            end
                        elseif typeof(v) == "CFrame" then
                            args[i] = targetPart.CFrame
                            modified = true
                        elseif typeof(v) == "Ray" then
                            args[i] = Ray.new(v.Origin, (targetPart.Position - v.Origin).Unit * math.max(v.Direction.Magnitude, 500))
                            modified = true
                        elseif typeof(v) == "Instance" and v.ClassName ~= "Player" then
                            args[i] = targetPart
                            modified = true
                        end
                    end

                    if modified then
                        return oldNamecall(self, table.unpack(args))
                    end
                end
            end

            return oldNamecall(self, ...)
        end))
    end)
end

-- ============================================================================
-- AIMBOT + TRIGGERBOT + SILENT AIM STEP
-- ============================================================================

local UI = {
    TabButtons = {},
    ContentFrames = {},
    ExpandedCategories = {},
    SwitchingTab = false,
}

local function IsMenuBlockingInput()
    if State.ListeningForKey then
        return true
    end
    if Services.UserInputService:GetFocusedTextBox() ~= nil then
        return true
    end
    if UI.Main and UI.Main.Visible
        and Services.UserInputService.MouseIconEnabled
        and Services.UserInputService.MouseBehavior == Enum.MouseBehavior.Default then
        local mLoc = Services.UserInputService:GetMouseLocation()
        local pos = UI.Main.AbsolutePosition
        local size = UI.Main.AbsoluteSize
        if mLoc.X >= pos.X and mLoc.X <= (pos.X + size.X) and mLoc.Y >= pos.Y and mLoc.Y <= (pos.Y + size.Y) then
            return true
        end
    end
    return false
end

local AimSystem = {}

function AimSystem.IsAimKeyPressed()
    if IsMenuBlockingInput() then
        return false
    end
    if Config.Aimbot.AlwaysOn then
        return true
    end
    local key = Config.Aimbot.AimKey
    if typeof(key) ~= "EnumItem" then
        return false
    end
    if key.EnumType == Enum.UserInputType then
        return Services.UserInputService:IsMouseButtonPressed(key)
    elseif key.EnumType == Enum.KeyCode then
        return Services.UserInputService:IsKeyDown(key)
    end
    return false
end

function AimSystem.ApplyAim(targetPart, targetStruct)
    Camera = Services.Workspace.CurrentCamera
    if not Camera or not targetPart then return end

    local aimPos = targetPart.Position
    if Config.Aimbot.Prediction then
        aimPos = aimPos + TargetSystem.GetVelocity(targetPart, targetStruct) * Config.Aimbot.PredictionScale
    end

    local useMouseMode = (Config.Aimbot.Mode == "Mouse (mousemoverel)")
        and (MouseMoveRel ~= nil)
        and (Services.UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter)

    if useMouseMode then
        local screenPos, onScreen = Camera:WorldToViewportPoint(aimPos)
        if not onScreen or screenPos.Z <= 0 then
            return
        end

        local center = GetViewportCenter()
        local rawDx = (screenPos.X - center.X) * Config.Aimbot.SensitivityScale
        local rawDy = (screenPos.Y - center.Y) * Config.Aimbot.SensitivityScale

        local smooth = math.max(1, Config.Aimbot.Smoothness)
        local stepX = (rawDx / smooth) + State.MouseRemX
        local stepY = (rawDy / smooth) + State.MouseRemY

        local moveX = math.modf(stepX)
        local moveY = math.modf(stepY)
        State.MouseRemX = stepX - moveX
        State.MouseRemY = stepY - moveY

        if moveX == 0 and moveY == 0 then
            if math.abs(rawDx) > 1.2 or math.abs(rawDy) > 1.2 then
                moveX = rawDx > 0 and 1 or (rawDx < 0 and -1 or 0)
                moveY = rawDy > 0 and 1 or (rawDy < 0 and -1 or 0)
            else
                return
            end
        end

        local ok = pcall(MouseMoveRel, moveX, moveY)
        if ok then
            return
        end
    end

    local alpha = math.clamp(1 / math.max(Config.Aimbot.Smoothness, 1), 0.04, 1)
    local goalCF = CFrame.lookAt(Camera.CFrame.Position, aimPos)
    Camera.CFrame = Camera.CFrame:Lerp(goalCF, alpha)
end

function AimSystem.InitDrawings()
    if not HasDrawing then return end

    State.FOVCircleAim = Drawing.new("Circle")
    State.FOVCircleAim.Thickness = 1.5
    State.FOVCircleAim.NumSides = 64
    State.FOVCircleAim.Filled = false
    State.FOVCircleAim.Transparency = 0.85
    State.FOVCircleAim.Color = Config.Aimbot.FOVColor
    State.FOVCircleAim.Visible = false

    State.FOVCircleSilent = Drawing.new("Circle")
    State.FOVCircleSilent.Thickness = 1.5
    State.FOVCircleSilent.NumSides = 64
    State.FOVCircleSilent.Filled = false
    State.FOVCircleSilent.Transparency = 0.75
    State.FOVCircleSilent.Color = Config.SilentAim.FOVColor
    State.FOVCircleSilent.Visible = false

    State.SnapLine = Drawing.new("Line")
    State.SnapLine.Thickness = 1.5
    State.SnapLine.Color = Config.Aimbot.FOVLockedColor
    State.SnapLine.Transparency = 0.9
    State.SnapLine.Visible = false
end

function AimSystem.GetSilentTarget()
    if not Config.SilentAim.Enabled then
        return nil, nil
    end
    local part, model = TargetSystem.FindBestTarget({
        TeamCheck = Config.SilentAim.TeamCheck,
        WallCheck = Config.SilentAim.WallCheck,
        BodyPart = Config.SilentAim.BodyPart,
        CustomBodyPart = Config.SilentAim.CustomBodyPart,
        Priority = Config.SilentAim.Priority,
        Prediction = Config.SilentAim.Prediction,
        PredictionScale = Config.SilentAim.PredictionScale,
        FOV = Config.SilentAim.FOV,
        CacheRandom = false,
    })
    return part, model
end

function AimSystem.StepTriggerbot()
    if not Config.Triggerbot.Enabled or IsMenuBlockingInput() then
        return
    end
    local now = os.clock()
    if (now - State.LastTriggerFire) < (Config.Triggerbot.DelayMs / 1000) then
        return
    end
    Camera = Services.Workspace.CurrentCamera
    if not Camera then return end

    local origin = Camera.CFrame.Position
    local dir = Camera.CFrame.LookVector * Config.Triggerbot.MaxDistance
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    local filter = { Camera }
    if LocalPlayer.Character then table.insert(filter, LocalPlayer.Character) end
    params.FilterDescendantsInstances = filter
    params.IgnoreWater = true

    local result = Services.Workspace:Raycast(origin, dir, params)
    if not result or not result.Instance then return end

    local mdl = result.Instance:FindFirstAncestorOfClass("Model")
    while mdl and mdl ~= Services.Workspace do
        if TargetSystem.IsAlive(mdl) then
            local plr = TargetSystem.ResolvePlayer(mdl)
            if not Config.Triggerbot.TeamCheck or not TargetSystem.CheckTeammate(mdl, plr) then
                State.LastTriggerFire = now
                pcall(function()
                    if mouse1click then
                        mouse1click()
                    elseif mouse1press and mouse1release then
                        mouse1press()
                        task.delay(0.02, mouse1release)
                    end
                end)
            end
            return
        end
        mdl = mdl.Parent and mdl.Parent:FindFirstAncestorOfClass("Model") or nil
    end
end

function AimSystem.Step()
    if State.Unloaded then return end
    Camera = Services.Workspace.CurrentCamera
    if not Camera then return end

    State.CachedCamPos = Camera.CFrame.Position
    local myChar = LocalPlayer.Character
    local myHead = myChar and myChar:FindFirstChild("Head")
    State.CachedHeadPos = myHead and myHead.Position or State.CachedCamPos

    local center = GetViewportCenter()

    -- Silent Aim target cache + external export
    if Config.SilentAim.Enabled then
        local sPart, sModel = AimSystem.GetSilentTarget()
        State.SilentTarget = sPart
        State.SilentTargetModel = sModel
        State.SilentActive = (sPart ~= nil)
    else
        State.SilentTarget = nil
        State.SilentTargetModel = nil
        State.SilentActive = false
    end

    if getgenv then
        local env = getgenv()
        env.TinyScript = env.TinyScript or {}
        env.TinyScript.SilentAim = Config.SilentAim
        env.TinyScript.GetSilentTarget = AimSystem.GetSilentTarget
        env.TinyScript.SilentTarget = State.SilentTarget
        env.TinyScript.SilentModel = State.SilentTargetModel
    end

    if State.FOVCircleSilent then
        local showS = Config.SilentAim.Enabled and Config.SilentAim.ShowFOV
        if showS then
            State.FOVCircleSilent.Position = center
            State.FOVCircleSilent.Radius = Config.SilentAim.FOV
            State.FOVCircleSilent.Color = Config.SilentAim.FOVColor
        end
        if State.FOVCircleSilent.Visible ~= showS then
            State.FOVCircleSilent.Visible = showS
        end
    end

    AimSystem.StepTriggerbot()

    -- Mouse / Camera Aimbot
    if Config.Aimbot.Enabled then
        local active = AimSystem.IsAimKeyPressed()
        local targetPart, targetModel, targetStruct = nil, nil, nil

        if active and Config.Aimbot.StickyTarget and State.StickyAimModel then
            for _, st in ipairs(State.CachedTargets) do
                if st.Model == State.StickyAimModel then
                    if (not Config.Aimbot.TeamCheck or not st.IsTeammate) and TargetSystem.IsAlive(st.Model, st.Hum) then
                        local cand = TargetSystem.ResolveBodyPartFromStruct(
                            st,
                            Config.Aimbot.BodyPart,
                            Config.Aimbot.CustomBodyPart,
                            true
                        )
                        if cand and cand.Parent then
                            local sp, onScr = Camera:WorldToViewportPoint(cand.Position)
                            local distPx = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                            if onScr and sp.Z > 0 and distPx <= (Config.Aimbot.FOV * 1.25)
                                and TargetSystem.IsVisible(cand, st.Model, Config.Aimbot.WallCheck) then
                                targetPart = cand
                                targetModel = st.Model
                                targetStruct = st
                            end
                        end
                    end
                    break
                end
            end
        end

        if not targetPart then
            targetPart, targetModel, targetStruct = TargetSystem.FindBestTarget({
                TeamCheck = Config.Aimbot.TeamCheck,
                WallCheck = Config.Aimbot.WallCheck,
                BodyPart = Config.Aimbot.BodyPart,
                CustomBodyPart = Config.Aimbot.CustomBodyPart,
                Priority = Config.Aimbot.Priority,
                Prediction = Config.Aimbot.Prediction,
                PredictionScale = Config.Aimbot.PredictionScale,
                FOV = Config.Aimbot.FOV,
                CacheRandom = true,
            })
            State.StickyAimModel = active and targetModel or nil
        end

        if State.FOVCircleAim then
            if Config.Aimbot.ShowFOV then
                State.FOVCircleAim.Position = center
                State.FOVCircleAim.Radius = Config.Aimbot.FOV
                State.FOVCircleAim.Color = (active and targetPart) and Config.Aimbot.FOVLockedColor or Config.Aimbot.FOVColor
            end
            if State.FOVCircleAim.Visible ~= Config.Aimbot.ShowFOV then
                State.FOVCircleAim.Visible = Config.Aimbot.ShowFOV
            end
        end

        if State.SnapLine then
            if Config.Aimbot.ShowSnapLine and targetPart then
                local sp, onScr = Camera:WorldToViewportPoint(targetPart.Position)
                if onScr and sp.Z > 0 then
                    State.SnapLine.From = center
                    State.SnapLine.To = Vector2.new(sp.X, sp.Y)
                    State.SnapLine.Color = active and Config.Aimbot.FOVLockedColor or Config.Aimbot.FOVColor
                    State.SnapLine.Visible = true
                else
                    State.SnapLine.Visible = false
                end
            elseif State.SnapLine.Visible then
                State.SnapLine.Visible = false
            end
        end

        if active and targetPart then
            AimSystem.ApplyAim(targetPart, targetStruct)
        else
            State.MouseRemX = 0
            State.MouseRemY = 0
        end
    else
        State.StickyAimModel = nil
        State.MouseRemX = 0
        State.MouseRemY = 0
        if State.FOVCircleAim and State.FOVCircleAim.Visible then State.FOVCircleAim.Visible = false end
        if State.SnapLine and State.SnapLine.Visible then State.SnapLine.Visible = false end
    end
end

-- ============================================================================
-- HIGH-PERFORMANCE ESP SYSTEM (DELTA-ONLY DRAWING + CACHED BONES/HIGHLIGHTS)
-- ============================================================================

local ESPSystem = {}

local function NewDrawing(kind, props)
    local obj = Drawing.new(kind)
    for k, v in pairs(props) do
        obj[k] = v
    end
    return obj
end

function ESPSystem.EnsureEntry(model)
    local existing = State.ESPObjects[model]
    if existing then
        return existing
    end
    if not HasDrawing then
        return nil
    end

    local bones = {}
    for i = 1, #R15Bones do
        bones[i] = NewDrawing("Line", {
            Thickness = 1.5,
            Color = Config.ESP.SkeletonColor,
            Transparency = 1,
            Visible = false,
        })
    end

    local cornerLines = {}
    for i = 1, 8 do
        cornerLines[i] = NewDrawing("Line", {
            Thickness = 1.8,
            Color = Config.ESP.PlayerColor,
            Transparency = 1,
            Visible = false,
        })
    end

    local entry = {
        BoxOutline = NewDrawing("Square", { Thickness = 3, Color = Color3.new(0, 0, 0), Filled = false, Visible = false }),
        Box = NewDrawing("Square", { Thickness = 1.5, Color = Config.ESP.PlayerColor, Filled = false, Visible = false }),
        CornerLines = cornerLines,
        HealthBg = NewDrawing("Line", { Thickness = 4, Color = Color3.fromRGB(15, 15, 15), Visible = false }),
        HealthBar = NewDrawing("Line", { Thickness = 2, Color = Color3.fromRGB(60, 235, 110), Visible = false }),
        NameText = NewDrawing("Text", { Size = 13, Center = true, Outline = true, OutlineColor = Color3.new(0, 0, 0), Color = Color3.new(1, 1, 1), Visible = false }),
        DistText = NewDrawing("Text", { Size = 12, Center = true, Outline = true, OutlineColor = Color3.new(0, 0, 0), Color = Color3.fromRGB(205, 205, 215), Visible = false }),
        Tracer = NewDrawing("Line", { Thickness = Config.ESP.TracerThickness, Color = Config.ESP.TracerColor, Transparency = 1, Visible = false }),
        Arrow = NewDrawing("Triangle", { Filled = true, Thickness = 1, Transparency = 0.85, Color = Config.ESP.PlayerColor, Visible = false }),
        Bones = bones,
        AnyVisible = false,
        ArrowVisible = false,
    }

    State.ESPObjects[model] = entry
    return entry
end

function ESPSystem.HideEntry(entry, keepArrow)
    if not entry then return end
    if entry.AnyVisible then
        entry.Box.Visible = false
        entry.BoxOutline.Visible = false
        for i = 1, 8 do
            entry.CornerLines[i].Visible = false
        end
        entry.HealthBg.Visible = false
        entry.HealthBar.Visible = false
        entry.NameText.Visible = false
        entry.DistText.Visible = false
        entry.Tracer.Visible = false
        for i = 1, #entry.Bones do
            entry.Bones[i].Visible = false
        end
        entry.AnyVisible = false
    end
    if not keepArrow and entry.ArrowVisible then
        entry.Arrow.Visible = false
        entry.ArrowVisible = false
    end
end

function ESPSystem.RemoveEntry(model)
    local entry = State.ESPObjects[model]
    if entry then
        pcall(function() entry.Box:Remove() end)
        pcall(function() entry.BoxOutline:Remove() end)
        for i = 1, #entry.CornerLines do
            pcall(function() entry.CornerLines[i]:Remove() end)
        end
        pcall(function() entry.HealthBg:Remove() end)
        pcall(function() entry.HealthBar:Remove() end)
        pcall(function() entry.NameText:Remove() end)
        pcall(function() entry.DistText:Remove() end)
        pcall(function() entry.Tracer:Remove() end)
        pcall(function() entry.Arrow:Remove() end)
        for i = 1, #entry.Bones do
            pcall(function() entry.Bones[i]:Remove() end)
        end
        State.ESPObjects[model] = nil
    end

    local hlData = State.Highlights[model]
    if hlData then
        if hlData.hl then pcall(function() hlData.hl:Destroy() end) end
        State.Highlights[model] = nil
    end
end

function ESPSystem.ClearAll()
    for model in pairs(State.ESPObjects) do
        ESPSystem.RemoveEntry(model)
    end
    for model, hlData in pairs(State.Highlights) do
        if hlData.hl then pcall(function() hlData.hl:Destroy() end) end
        State.Highlights[model] = nil
    end
end

function ESPSystem.UpdateHighlight(model, active, color)
    local hlData = State.Highlights[model]
    if not active then
        if hlData and hlData.enabled then
            hlData.hl.Enabled = false
            hlData.enabled = false
        end
        return
    end

    if not hlData or not hlData.hl or hlData.hl.Parent ~= model then
        if hlData and hlData.hl then pcall(function() hlData.hl:Destroy() end) end
        local hl = Instance.new("Highlight")
        hl.Name = "TinyScriptESP"
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        hl.FillTransparency = 0.72
        hl.OutlineTransparency = 0.05
        hl.Adornee = model
        hl.FillColor = color
        hl.OutlineColor = color
        hl.Enabled = true
        hl.Parent = model
        State.Highlights[model] = { hl = hl, enabled = true, color = color }
        return
    end

    if hlData.color ~= color then
        hlData.hl.FillColor = color
        hlData.hl.OutlineColor = color
        hlData.color = color
    end
    if not hlData.enabled then
        hlData.hl.Enabled = true
        hlData.enabled = true
    end
end

local function DrawCornerBox(lines, x, y, w, h, color)
    local lw = math.max(4, w * 0.28)
    local lh = math.max(4, h * 0.25)

    lines[1].From = Vector2.new(x, y); lines[1].To = Vector2.new(x + lw, y)
    lines[2].From = Vector2.new(x, y); lines[2].To = Vector2.new(x, y + lh)
    lines[3].From = Vector2.new(x + w, y); lines[3].To = Vector2.new(x + w - lw, y)
    lines[4].From = Vector2.new(x + w, y); lines[4].To = Vector2.new(x + w, y + lh)
    lines[5].From = Vector2.new(x, y + h); lines[5].To = Vector2.new(x + lw, y + h)
    lines[6].From = Vector2.new(x, y + h); lines[6].To = Vector2.new(x, y + h - lh)
    lines[7].From = Vector2.new(x + w, y + h); lines[7].To = Vector2.new(x + w - lw, y + h)
    lines[8].From = Vector2.new(x + w, y + h); lines[8].To = Vector2.new(x + w, y + h - lh)

    for i = 1, 8 do
        lines[i].Color = color
        lines[i].Visible = true
    end
end

function ESPSystem.Step()
    if State.Unloaded then return end
    Camera = Services.Workspace.CurrentCamera
    if not Camera then return end

    if not Config.ESP.Enabled or not Config.ESP.DetectTargets then
        for _, entry in pairs(State.ESPObjects) do
            ESPSystem.HideEntry(entry, false)
        end
        for _, hlData in pairs(State.Highlights) do
            if hlData.enabled then
                hlData.hl.Enabled = false
                hlData.enabled = false
            end
        end
        return
    end

    local activeModels = {}
    local camPos = Camera.CFrame.Position
    local viewportSize = Camera.ViewportSize
    local screenCenter = Vector2.new(viewportSize.X * 0.5, viewportSize.Y * 0.5)

    for _, st in ipairs(State.CachedTargets) do
        local model = st.Model
        if (not Config.ESP.TeamCheck or not st.IsTeammate) and TargetSystem.IsAlive(model, st.Hum) then
            local root = st.Root
            if root and root.Parent then
                local dist = (root.Position - camPos).Magnitude
                if dist <= Config.ESP.MaxDistance then
                    activeModels[model] = true
                    local head = st.Head
                    local baseColor = st.IsBot and Config.ESP.BotColor or Config.ESP.PlayerColor
                    local drawColor = baseColor
                    if Config.ESP.VisibleCheckColor and TargetSystem.IsVisibleCached(head or root, model) then
                        drawColor = Config.ESP.VisibleColor
                    end

                    ESPSystem.UpdateHighlight(model, Config.ESP.Chams, drawColor)

                    local entry = ESPSystem.EnsureEntry(model)
                    if entry then
                        local topWorld = (head and head.Parent) and (head.Position + Vector3.new(0, head.Size.Y * 0.65, 0)) or (root.Position + Vector3.new(0, 2.5, 0))
                        local bottomWorld = root.Position - Vector3.new(0, 3.0, 0)

                        local topPos, topOnScreen = Camera:WorldToViewportPoint(topWorld)
                        local botPos, botOnScreen = Camera:WorldToViewportPoint(bottomWorld)
                        local rootPos, rootOnScreen = Camera:WorldToViewportPoint(root.Position)

                        if rootPos.Z > 0 and (topOnScreen or botOnScreen or rootOnScreen) then
                            entry.AnyVisible = true
                            if entry.ArrowVisible then
                                entry.Arrow.Visible = false
                                entry.ArrowVisible = false
                            end

                            local boxHeight = math.max(14, math.abs(botPos.Y - topPos.Y))
                            local boxWidth = boxHeight * 0.58
                            local boxX = rootPos.X - boxWidth * 0.5
                            local boxY = topPos.Y

                            if Config.ESP.Boxes then
                                if Config.ESP.BoxStyle == "Cornered" then
                                    if entry.Box.Visible then
                                        entry.BoxOutline.Visible = false
                                        entry.Box.Visible = false
                                    end
                                    DrawCornerBox(entry.CornerLines, boxX, boxY, boxWidth, boxHeight, drawColor)
                                else
                                    if entry.CornerLines[1].Visible then
                                        for i = 1, 8 do entry.CornerLines[i].Visible = false end
                                    end
                                    entry.BoxOutline.Position = Vector2.new(boxX, boxY)
                                    entry.BoxOutline.Size = Vector2.new(boxWidth, boxHeight)
                                    entry.BoxOutline.Visible = true
                                    entry.Box.Position = Vector2.new(boxX, boxY)
                                    entry.Box.Size = Vector2.new(boxWidth, boxHeight)
                                    entry.Box.Color = drawColor
                                    entry.Box.Visible = true
                                end
                            else
                                if entry.Box.Visible then
                                    entry.BoxOutline.Visible = false
                                    entry.Box.Visible = false
                                end
                                if entry.CornerLines[1].Visible then
                                    for i = 1, 8 do entry.CornerLines[i].Visible = false end
                                end
                            end

                            if Config.ESP.HealthBar then
                                local maxHp = math.max(st.Hum.MaxHealth, 1)
                                local ratio = math.clamp(st.Hum.Health / maxHp, 0, 1)
                                local barX = boxX - 6
                                local barTop = boxY
                                local barBot = boxY + boxHeight
                                local fillTop = barBot - (boxHeight * ratio)

                                entry.HealthBg.From = Vector2.new(barX, barTop - 1)
                                entry.HealthBg.To = Vector2.new(barX, barBot + 1)
                                entry.HealthBg.Visible = true

                                entry.HealthBar.From = Vector2.new(barX, barBot)
                                entry.HealthBar.To = Vector2.new(barX, fillTop)
                                entry.HealthBar.Color = Color3.fromRGB(math.floor(255 * (1 - ratio)), math.floor(235 * ratio), 70)
                                entry.HealthBar.Visible = true
                            elseif entry.HealthBg.Visible then
                                entry.HealthBg.Visible = false
                                entry.HealthBar.Visible = false
                            end

                            if Config.ESP.Names then
                                entry.NameText.Text = (Config.ESP.RoleTag and (st.IsBot and "[BOT] " or "[PLAYER] ") or "") .. st.Name
                                entry.NameText.Color = baseColor
                                entry.NameText.Position = Vector2.new(rootPos.X, boxY - 16)
                                entry.NameText.Visible = true
                            elseif entry.NameText.Visible then
                                entry.NameText.Visible = false
                            end

                            if Config.ESP.Distance then
                                entry.DistText.Text = string.format("%d studs | %d HP", math.floor(dist), math.floor(st.Hum.Health))
                                entry.DistText.Position = Vector2.new(rootPos.X, boxY + boxHeight + 3)
                                entry.DistText.Visible = true
                            elseif entry.DistText.Visible then
                                entry.DistText.Visible = false
                            end

                            if Config.ESP.Tracers then
                                local originY = (Config.ESP.TracerOrigin == "Center") and (viewportSize.Y * 0.5) or viewportSize.Y
                                entry.Tracer.From = Vector2.new(viewportSize.X * 0.5, originY)
                                entry.Tracer.To = Vector2.new(rootPos.X, boxY + boxHeight)
                                entry.Tracer.Thickness = Config.ESP.TracerThickness
                                entry.Tracer.Color = st.IsBot and Config.ESP.BotColor or Config.ESP.TracerColor
                                entry.Tracer.Visible = true
                            elseif entry.Tracer.Visible then
                                entry.Tracer.Visible = false
                            end

                            if Config.ESP.Skeleton then
                                local bParts = st.BoneParts
                                for i = 1, #entry.Bones do
                                    local pair = bParts[i]
                                    local line = entry.Bones[i]
                                    if pair and pair[1].Parent and pair[2].Parent then
                                        local v1, o1 = Camera:WorldToViewportPoint(pair[1].Position)
                                        local v2, o2 = Camera:WorldToViewportPoint(pair[2].Position)
                                        if o1 and o2 and v1.Z > 0 and v2.Z > 0 then
                                            line.From = Vector2.new(v1.X, v1.Y)
                                            line.To = Vector2.new(v2.X, v2.Y)
                                            line.Color = Config.ESP.SkeletonColor
                                            line.Visible = true
                                        else
                                            line.Visible = false
                                        end
                                    else
                                        line.Visible = false
                                    end
                                end
                            elseif entry.Bones[1].Visible then
                                for i = 1, #entry.Bones do
                                    entry.Bones[i].Visible = false
                                end
                            end
                        else
                            ESPSystem.HideEntry(entry, Config.ESP.OffscreenArrows)
                            if Config.ESP.OffscreenArrows then
                                local dir = Vector2.new(rootPos.X, rootPos.Y) - screenCenter
                                if rootPos.Z < 0 then dir = -dir end
                                if dir.Magnitude > 1 then
                                    local unit = dir.Unit
                                    local perp = Vector2.new(-unit.Y, unit.X)
                                    local r = Config.ESP.ArrowRadius
                                    entry.Arrow.PointA = screenCenter + unit * (r + 12)
                                    entry.Arrow.PointB = screenCenter + unit * r - perp * 7
                                    entry.Arrow.PointC = screenCenter + unit * r + perp * 7
                                    entry.Arrow.Color = baseColor
                                    entry.Arrow.Visible = true
                                    entry.ArrowVisible = true
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    for model, entry in pairs(State.ESPObjects) do
        if not activeModels[model] then
            if not model or not model.Parent or not TargetSystem.IsAlive(model) then
                ESPSystem.RemoveEntry(model)
            else
                ESPSystem.HideEntry(entry, false)
                ESPSystem.UpdateHighlight(model, false, Color3.new(1, 1, 1))
            end
        end
    end
end

-- ============================================================================
-- CONFIG SAVE / LOAD (JSON)
-- ============================================================================

local ConfigManager = {}

local function SerializeVal(v)
    if typeof(v) == "Color3" then
        return { __type = "Color3", r = v.R, g = v.G, b = v.B }
    elseif typeof(v) == "EnumItem" then
        local enumName = tostring(v.EnumType):gsub("^Enum%.", "")
        return { __type = "EnumItem", enum = enumName, name = v.Name }
    elseif type(v) == "table" then
        local out = {}
        for k, val in pairs(v) do
            out[k] = SerializeVal(val)
        end
        return out
    end
    return v
end

local function DeserializeVal(v)
    if type(v) == "table" then
        if v.__type == "Color3" then
            return Color3.new(v.r or 1, v.g or 1, v.b or 1)
        elseif v.__type == "EnumItem" then
            local enumName = tostring(v.enum):gsub("^Enum%.", "")
            local ok, res = pcall(function()
                return Enum[enumName][v.name]
            end)
            if ok and res then return res end
            return nil
        end
        local out = {}
        for k, val in pairs(v) do
            out[k] = DeserializeVal(val)
        end
        return out
    end
    return v
end

function ConfigManager.Save()
    if not writefile then
        Notify("TinyScript", "writefile not supported on this executor", 3)
        return
    end
    local ok, err = pcall(function()
        writefile(ConfigFileName, Services.HttpService:JSONEncode(SerializeVal(Config)))
    end)
    if ok then
        Notify("TinyScript", "Config saved to " .. ConfigFileName, 3)
    else
        Notify("TinyScript", "Save failed: " .. tostring(err), 3)
    end
end

function ConfigManager.Load(silent)
    if not readfile or not isfile or not isfile(ConfigFileName) then
        if not silent then Notify("TinyScript", "No saved config found", 3) end
        return false
    end
    local ok, decoded = pcall(function()
        return Services.HttpService:JSONDecode(readfile(ConfigFileName))
    end)
    if not ok or type(decoded) ~= "table" then
        if not silent then Notify("TinyScript", "Failed to read config JSON", 3) end
        return false
    end

    local parsed = DeserializeVal(decoded)
    for section, tbl in pairs(parsed) do
        if type(Config[section]) == "table" and type(tbl) == "table" then
            for k, val in pairs(tbl) do
                if Config[section][k] ~= nil and k ~= "CurrentTab" and k ~= "Minimized" and k ~= "Hidden" then
                    Config[section][k] = val
                end
            end
        end
    end

    for _, fn in ipairs(State.RefreshUIFromConfig) do
        pcall(fn)
    end
    if not silent then Notify("TinyScript", "Config loaded!", 3) end
    return true
end

-- ============================================================================
-- MODERN-CLASSIC GLASS UI + TINYSCRIPT LOGO MOBILE RESTORE DOCK
-- ============================================================================

local function GetGuiParent()
    local ok, hui = pcall(function()
        return gethui and gethui()
    end)
    if ok and hui then return hui end
    return Services.CoreGui or LocalPlayer:WaitForChild("PlayerGui")
end

UI.Screen = Instance.new("ScreenGui")
UI.Screen.Name = "TinyScriptNemesisUI"
UI.Screen.ResetOnSpawn = false
UI.Screen.IgnoreGuiInset = true
UI.Screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
UI.Screen.DisplayOrder = 999999
UI.Screen.Parent = GetGuiParent()

local baseW = math.min(820, (Camera and Camera.ViewportSize.X or 1280) * 0.92)
local baseH = math.min(520, (Camera and Camera.ViewportSize.Y or 720) * 0.82)

UI.Main = Instance.new("Frame")
UI.Main.Name = "MainContainer"
UI.Main.Parent = UI.Screen
UI.Main.BackgroundColor3 = CurrentTheme.glass
UI.Main.BackgroundTransparency = 0.14
UI.Main.BorderSizePixel = 0
UI.Main.AnchorPoint = Vector2.new(0.5, 0.5)
UI.Main.Position = UDim2.new(0.5, 0, 0.5, 0)
UI.Main.Size = UDim2.new(0, 0, 0, 0)
UI.Main.Active = true
UI.Main.ZIndex = 1

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = UI.Main

UI.MainStroke = Instance.new("UIStroke")
UI.MainStroke.Color = CurrentTheme.border
UI.MainStroke.Transparency = 0.45
UI.MainStroke.Parent = UI.Main

UI.GlassOverlay = Instance.new("Frame")
UI.GlassOverlay.Name = "GlassOverlay"
UI.GlassOverlay.Parent = UI.Main
UI.GlassOverlay.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
UI.GlassOverlay.BackgroundTransparency = 0.95
UI.GlassOverlay.BorderSizePixel = 0
UI.GlassOverlay.Size = UDim2.new(1, 0, 1, 0)
UI.GlassOverlay.ZIndex = 0

local glassCorner = Instance.new("UICorner")
glassCorner.CornerRadius = UDim.new(0, 12)
glassCorner.Parent = UI.GlassOverlay

-- Left-Side Floating Square with TinyScript Logo (for Mobile / Minimize)
UI.MobileRestoreBtn = Instance.new("TextButton")
UI.MobileRestoreBtn.Name = "TinyScriptLogoDock"
UI.MobileRestoreBtn.Parent = UI.Screen
UI.MobileRestoreBtn.BackgroundColor3 = CurrentTheme.surface
UI.MobileRestoreBtn.BackgroundTransparency = 0.12
UI.MobileRestoreBtn.BorderSizePixel = 0
UI.MobileRestoreBtn.Position = UDim2.new(0, 12, 0.5, -26)
UI.MobileRestoreBtn.Size = UDim2.new(0, 52, 0, 52)
UI.MobileRestoreBtn.Text = ""
UI.MobileRestoreBtn.AutoButtonColor = false
UI.MobileRestoreBtn.Visible = false
UI.MobileRestoreBtn.Active = true
UI.MobileRestoreBtn.ZIndex = 20

local mrCorner = Instance.new("UICorner")
mrCorner.CornerRadius = UDim.new(0, 12)
mrCorner.Parent = UI.MobileRestoreBtn

UI.MobileRestoreStroke = Instance.new("UIStroke")
UI.MobileRestoreStroke.Color = CurrentTheme.accent
UI.MobileRestoreStroke.Thickness = 1.6
UI.MobileRestoreStroke.Transparency = 0.25
UI.MobileRestoreStroke.Parent = UI.MobileRestoreBtn

UI.MobileLogoImg = Instance.new("ImageLabel")
UI.MobileLogoImg.Parent = UI.MobileRestoreBtn
UI.MobileLogoImg.BackgroundTransparency = 1
UI.MobileLogoImg.Position = UDim2.new(0.1, 0, 0.1, 0)
UI.MobileLogoImg.Size = UDim2.new(0.8, 0, 0.8, 0)
UI.MobileLogoImg.ScaleType = Enum.ScaleType.Fit
UI.MobileLogoImg.Image = ""
UI.MobileLogoImg.ZIndex = 21

UI.MobileFallbackIcon = Instance.new("TextLabel")
UI.MobileFallbackIcon.Parent = UI.MobileRestoreBtn
UI.MobileFallbackIcon.BackgroundTransparency = 1
UI.MobileFallbackIcon.Size = UDim2.new(1, 0, 1, 0)
UI.MobileFallbackIcon.Font = Enum.Font.GothamBlack
UI.MobileFallbackIcon.Text = "⚡"
UI.MobileFallbackIcon.TextColor3 = CurrentTheme.accent
UI.MobileFallbackIcon.TextSize = 22
UI.MobileFallbackIcon.ZIndex = 21

-- Async-load official TinyScript logo onto the mobile square
task.spawn(function()
    local assetFn = getcustomasset or getsynasset
    if not assetFn then return end

    if isfile and not isfile(LogoFile) and writefile then
        pcall(function()
            local data = game:HttpGet(LogoUrl)
            if data and #data > 100 then
                writefile(LogoFile, data)
            end
        end)
    end

    if isfile and isfile(LogoFile) then
        local ok, customAsset = pcall(function()
            return assetFn(LogoFile)
        end)
        if ok and customAsset and UI.MobileLogoImg and UI.MobileLogoImg.Parent then
            UI.MobileLogoImg.Image = customAsset
            UI.MobileFallbackIcon.Visible = false
            if UI.TabButtons.TinyScript and UI.TabButtons.TinyScript.icon then
                UI.TabButtons.TinyScript.icon.Image = customAsset
            end
        end
    end
end)

-- Drag + tap to open on the left-side square (multi-touch safe)
do
    local activeInput = nil
    local moved = false
    local dragStart, startPos = nil, nil

    UI.MobileRestoreBtn.InputBegan:Connect(function(input)
        if activeInput ~= nil then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            activeInput = input
            moved = false
            dragStart = input.Position
            startPos = UI.MobileRestoreBtn.Position
        end
    end)

    AddConnection(Services.UserInputService.InputChanged, function(input)
        if activeInput == nil then return end
        if (input == activeInput or input.UserInputType == Enum.UserInputType.MouseMovement)
            and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            if delta.Magnitude > 8 then
                moved = true
                UI.MobileRestoreBtn.Position = UDim2.new(
                    startPos.X.Scale,
                    startPos.X.Offset + delta.X,
                    startPos.Y.Scale,
                    startPos.Y.Offset + delta.Y
                )
            end
        end
    end)

    AddConnection(Services.UserInputService.InputEnded, function(input)
        if input == activeInput then
            activeInput = nil
            if not moved then
                Config.UI.Minimized = false
                Config.UI.Hidden = false
                UI.MobileRestoreBtn.Visible = false
                UI.Main.Visible = true
                UI.Main.Size = UDim2.new(0, baseW, 0, baseH)
            end
        end
    end)
end

-- TopBar
UI.TopBar = Instance.new("Frame")
UI.TopBar.Name = "TopBar"
UI.TopBar.Parent = UI.Main
UI.TopBar.BackgroundColor3 = CurrentTheme.surface
UI.TopBar.BackgroundTransparency = 0
UI.TopBar.BorderSizePixel = 0
UI.TopBar.Size = UDim2.new(1, 0, 0, 50)
UI.TopBar.ZIndex = 2

local topBarCorner = Instance.new("UICorner")
topBarCorner.CornerRadius = UDim.new(0, 12)
topBarCorner.Parent = UI.TopBar

UI.TopBarMask = Instance.new("Frame")
UI.TopBarMask.Parent = UI.TopBar
UI.TopBarMask.BackgroundColor3 = CurrentTheme.surface
UI.TopBarMask.BackgroundTransparency = 0.25
UI.TopBarMask.BorderSizePixel = 0
UI.TopBarMask.Position = UDim2.new(0, 0, 1, -12)
UI.TopBarMask.Size = UDim2.new(1, 0, 0, 12)
UI.TopBarMask.ZIndex = 2

UI.TitleText = Instance.new("TextLabel")
UI.TitleText.Parent = UI.TopBar
UI.TitleText.BackgroundTransparency = 1
UI.TitleText.Position = UDim2.new(0, 20, 0, 0)
UI.TitleText.Size = UDim2.new(0, 120, 1, 0)
UI.TitleText.Font = Enum.Font.GothamBold
UI.TitleText.Text = "TinyScript"
UI.TitleText.TextColor3 = CurrentTheme.text
UI.TitleText.TextSize = 16
UI.TitleText.TextXAlignment = Enum.TextXAlignment.Left
UI.TitleText.ZIndex = 3

UI.SubtitleText = Instance.new("TextLabel")
UI.SubtitleText.Parent = UI.TopBar
UI.SubtitleText.BackgroundTransparency = 1
UI.SubtitleText.Position = UDim2.new(0, 112, 0, 1)
UI.SubtitleText.Size = UDim2.new(0, 220, 1, 0)
UI.SubtitleText.Font = Enum.Font.GothamMedium
UI.SubtitleText.Text = "|  NEMESIS FPS"
UI.SubtitleText.TextColor3 = CurrentTheme.textDim
UI.SubtitleText.TextSize = 12
UI.SubtitleText.TextXAlignment = Enum.TextXAlignment.Left
UI.SubtitleText.ZIndex = 3

-- Dragging from TopBar (multi-touch safe)
do
    local activeInput = nil
    local dragStart, startPos = nil, nil

    UI.TopBar.InputBegan:Connect(function(input)
        if activeInput ~= nil then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            activeInput = input
            dragStart = input.Position
            startPos = UI.Main.Position
        end
    end)

    AddConnection(Services.UserInputService.InputChanged, function(input)
        if activeInput == nil then return end
        if (input == activeInput or input.UserInputType == Enum.UserInputType.MouseMovement)
            and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            local newPos = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
            TweenObj(UI.Main, 0.12, { Position = newPos }):Play()
        end
    end)

    AddConnection(Services.UserInputService.InputEnded, function(input)
        if input == activeInput then
            activeInput = nil
        end
    end)
end

local function CreateControlBtn(text, pos)
    local btn = Instance.new("TextButton")
    btn.Parent = UI.TopBar
    btn.BackgroundColor3 = CurrentTheme.surfaceLight
    btn.BackgroundTransparency = 0.25
    btn.Position = pos
    btn.Size = UDim2.new(0, 30, 0, 30)
    btn.Font = Enum.Font.GothamBold
    btn.Text = text
    btn.TextColor3 = CurrentTheme.text
    btn.TextSize = 16
    btn.AutoButtonColor = false
    btn.ZIndex = 3

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 6)
    c.Parent = btn

    local s = Instance.new("UIStroke")
    s.Color = CurrentTheme.border
    s.Transparency = 0.65
    s.Parent = btn

    btn.MouseEnter:Connect(function()
        TweenObj(btn, 0.15, { BackgroundTransparency = 0 }):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenObj(btn, 0.15, { BackgroundTransparency = 0.25 }):Play()
    end)

    table.insert(State.ThemeBindings, function()
        btn.BackgroundColor3 = CurrentTheme.surfaceLight
        btn.TextColor3 = CurrentTheme.text
        s.Color = CurrentTheme.border
    end)

    return btn
end

UI.MinimizeBtn = CreateControlBtn("-", UDim2.new(1, -84, 0.5, -15))
UI.CloseBtn = CreateControlBtn("×", UDim2.new(1, -46, 0.5, -15))

-- Sidebar
local sidebarW = math.min(196, math.floor(baseW * 0.28))

UI.Sidebar = Instance.new("Frame")
UI.Sidebar.Name = "Sidebar"
UI.Sidebar.Parent = UI.Main
UI.Sidebar.BackgroundColor3 = CurrentTheme.surface
UI.Sidebar.BackgroundTransparency = 0.35
UI.Sidebar.BorderSizePixel = 0
UI.Sidebar.Position = UDim2.new(0, 0, 0, 50)
UI.Sidebar.Size = UDim2.new(0, sidebarW, 1, -50)
UI.Sidebar.ZIndex = 2

local sidebarStroke = Instance.new("UIStroke")
sidebarStroke.Color = CurrentTheme.border
sidebarStroke.Transparency = 0.7
sidebarStroke.Parent = UI.Sidebar

local sidebarLayout = Instance.new("UIListLayout")
sidebarLayout.Parent = UI.Sidebar
sidebarLayout.SortOrder = Enum.SortOrder.LayoutOrder
sidebarLayout.Padding = UDim.new(0, 2)

local sidebarPad = Instance.new("UIPadding")
sidebarPad.PaddingTop = UDim.new(0, 10)
sidebarPad.Parent = UI.Sidebar

-- Content Area
UI.Content = Instance.new("Frame")
UI.Content.Name = "ContentArea"
UI.Content.Parent = UI.Main
UI.Content.BackgroundTransparency = 1
UI.Content.Position = UDim2.new(0, sidebarW, 0, 50)
UI.Content.Size = UDim2.new(1, -sidebarW, 1, -50)
UI.Content.ZIndex = 2
UI.Content.ClipsDescendants = true

local Tabs = {
    { name = "Overview", iconId = "rbxassetid://120749810782714", category = nil },
    { name = "Combat", iconId = "rbxassetid://98186551294424", category = true, subcategories = { "Aimbot", "Silent Aim" } },
    { name = "Visuals", iconId = "rbxassetid://80175980744052", category = true, subcategories = { "ESP", "Tracers & FOV" } },
    { name = "Utility", iconId = "rbxassetid://128329248371751", category = nil },
    { name = "TinyScript", iconId = "rbxassetid://139603486234259", category = nil },
}

local function CreateNavButton(parent, text, iconId, layoutOrder, isCategory)
    local btn = Instance.new("TextButton")
    btn.Parent = parent
    btn.BackgroundColor3 = CurrentTheme.surface
    btn.BackgroundTransparency = 0.4
    btn.BorderSizePixel = 0
    btn.Size = UDim2.new(1, 0, 0, 40)
    btn.Text = ""
    btn.AutoButtonColor = false
    btn.LayoutOrder = layoutOrder
    btn.ZIndex = 3

    local stroke = Instance.new("UIStroke")
    stroke.Color = CurrentTheme.border
    stroke.Transparency = 0.88
    stroke.Parent = btn

    local icon = Instance.new("ImageLabel")
    icon.Name = "Icon"
    icon.Parent = btn
    icon.BackgroundTransparency = 1
    icon.Position = UDim2.new(0, 14, 0.5, -10)
    icon.Size = UDim2.new(0, 20, 0, 20)
    icon.Image = iconId
    icon.ImageColor3 = CurrentTheme.textDim
    icon.ScaleType = Enum.ScaleType.Fit
    icon.ZIndex = 4

    local label = Instance.new("TextLabel")
    label.Parent = btn
    label.BackgroundTransparency = 1
    label.Position = UDim2.new(0, 42, 0, 0)
    label.Size = UDim2.new(1, -66, 1, 0)
    label.Font = Enum.Font.GothamMedium
    label.Text = text
    label.TextColor3 = CurrentTheme.textDim
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 3

    if isCategory then
        local arrow = Instance.new("TextLabel")
        arrow.Name = "Arrow"
        arrow.Parent = btn
        arrow.BackgroundTransparency = 1
        arrow.Position = UDim2.new(1, -24, 0, 0)
        arrow.Size = UDim2.new(0, 20, 1, 0)
        arrow.Font = Enum.Font.Gotham
        arrow.Text = "▼"
        arrow.TextColor3 = CurrentTheme.textDim
        arrow.TextSize = 10
        arrow.Rotation = -90
        arrow.ZIndex = 3
    end

    local indicator = Instance.new("Frame")
    indicator.Name = "Indicator"
    indicator.Parent = btn
    indicator.BackgroundColor3 = CurrentTheme.accent
    indicator.BorderSizePixel = 0
    indicator.Size = UDim2.new(0, 0, 1, 0)
    indicator.ZIndex = 3

    btn.MouseEnter:Connect(function()
        if Config.UI.CurrentTab ~= text then
            TweenObj(btn, 0.15, { BackgroundTransparency = 0.2 }):Play()
        end
    end)
    btn.MouseLeave:Connect(function()
        if Config.UI.CurrentTab ~= text then
            TweenObj(btn, 0.15, { BackgroundTransparency = 0.4 }):Play()
        end
    end)

    return btn, label, icon
end

local function SwitchTab(tabName)
    if Config.UI.CurrentTab == tabName or UI.SwitchingTab then return end
    if not UI.ContentFrames[tabName] then return end
    UI.SwitchingTab = true

    for name, data in pairs(UI.TabButtons) do
        local indicator = data.button:FindFirstChild("Indicator")
        if name == tabName then
            TweenObj(data.button, 0.2, { BackgroundTransparency = 0.1 }):Play()
            if data.textLabel then TweenObj(data.textLabel, 0.2, { TextColor3 = CurrentTheme.text }):Play() end
            if data.icon then TweenObj(data.icon, 0.2, { ImageColor3 = CurrentTheme.accent }):Play() end
            if indicator then TweenObj(indicator, 0.2, { Size = UDim2.new(0, 3, 1, 0) }):Play() end
        else
            TweenObj(data.button, 0.2, { BackgroundTransparency = 0.4 }):Play()
            if data.textLabel then TweenObj(data.textLabel, 0.2, { TextColor3 = CurrentTheme.textDim }):Play() end
            if data.icon then TweenObj(data.icon, 0.2, { ImageColor3 = CurrentTheme.textDim }):Play() end
            if indicator then TweenObj(indicator, 0.2, { Size = UDim2.new(0, 0, 1, 0) }):Play() end
        end
    end

    local currentFrame = UI.ContentFrames[Config.UI.CurrentTab]
    local newFrame = UI.ContentFrames[tabName]
    if currentFrame and newFrame then
        TweenObj(currentFrame, 0.2, { Position = UDim2.new(0, 0, 1, 0) }):Play()
        newFrame.Position = UDim2.new(0, 0, -1, 0)
        newFrame.Visible = true
        task.wait(0.07)
        TweenObj(newFrame, 0.22, { Position = UDim2.new(0, 0, 0, 0) }):Play()
        task.wait(0.22)
        currentFrame.Visible = false
        Config.UI.CurrentTab = tabName
    end

    UI.SwitchingTab = false
end

for i, tab in ipairs(Tabs) do
    local btn, textLabel, icon = CreateNavButton(UI.Sidebar, tab.name, tab.iconId, i * 10, tab.category)
    UI.TabButtons[tab.name] = { button = btn, textLabel = textLabel, icon = icon }

    if tab.category and tab.subcategories then
        local subContainer = Instance.new("Frame")
        subContainer.Name = tab.name .. "SubContainer"
        subContainer.Parent = UI.Sidebar
        subContainer.BackgroundTransparency = 1
        subContainer.Size = UDim2.new(1, 0, 0, 0)
        subContainer.Visible = false
        subContainer.LayoutOrder = i * 10 + 1
        subContainer.ClipsDescendants = true
        subContainer.ZIndex = 2

        local subLayout = Instance.new("UIListLayout")
        subLayout.Parent = subContainer
        subLayout.SortOrder = Enum.SortOrder.LayoutOrder
        subLayout.Padding = UDim.new(0, 2)

        for j, subcat in ipairs(tab.subcategories) do
            local subBtn = Instance.new("TextButton")
            subBtn.Parent = subContainer
            subBtn.BackgroundColor3 = CurrentTheme.bg
            subBtn.BackgroundTransparency = 0.3
            subBtn.BorderSizePixel = 0
            subBtn.Size = UDim2.new(1, 0, 0, 34)
            subBtn.Text = ""
            subBtn.AutoButtonColor = false
            subBtn.LayoutOrder = j
            subBtn.ZIndex = 3

            local subText = Instance.new("TextLabel")
            subText.Parent = subBtn
            subText.BackgroundTransparency = 1
            subText.Position = UDim2.new(0, 44, 0, 0)
            subText.Size = UDim2.new(1, -50, 1, 0)
            subText.Font = Enum.Font.Gotham
            subText.Text = subcat
            subText.TextColor3 = CurrentTheme.textDim
            subText.TextSize = 11
            subText.TextXAlignment = Enum.TextXAlignment.Left
            subText.ZIndex = 3

            local subIndicator = Instance.new("Frame")
            subIndicator.Name = "Indicator"
            subIndicator.Parent = subBtn
            subIndicator.BackgroundColor3 = CurrentTheme.accent
            subIndicator.BorderSizePixel = 0
            subIndicator.Size = UDim2.new(0, 0, 1, 0)
            subIndicator.ZIndex = 3

            subBtn.MouseEnter:Connect(function()
                TweenObj(subBtn, 0.15, { BackgroundTransparency = 0.1 }):Play()
            end)
            subBtn.MouseLeave:Connect(function()
                TweenObj(subBtn, 0.15, { BackgroundTransparency = 0.3 }):Play()
            end)
            subBtn.MouseButton1Click:Connect(function()
                SwitchTab(subcat)
            end)

            UI.TabButtons[subcat] = { button = subBtn, textLabel = subText }
        end

        btn.MouseButton1Click:Connect(function()
            UI.ExpandedCategories[tab.name] = not UI.ExpandedCategories[tab.name]
            local arrow = btn:FindFirstChild("Arrow")
            if UI.ExpandedCategories[tab.name] then
                if arrow then TweenObj(arrow, 0.2, { Rotation = 0 }):Play() end
                subContainer.Visible = true
                TweenObj(subContainer, 0.2, { Size = UDim2.new(1, 0, 0, #tab.subcategories * 36) }):Play()
                SwitchTab(tab.subcategories[1])
            else
                if arrow then TweenObj(arrow, 0.2, { Rotation = -90 }):Play() end
                TweenObj(subContainer, 0.2, { Size = UDim2.new(1, 0, 0, 0) }):Play()
                task.delay(0.2, function()
                    if not UI.ExpandedCategories[tab.name] then
                        subContainer.Visible = false
                    end
                end)
            end
        end)
    else
        btn.MouseButton1Click:Connect(function()
            SwitchTab(tab.name)
        end)
    end
end

local AllTabNames = {}
for _, tab in ipairs(Tabs) do
    if tab.subcategories then
        for _, subcat in ipairs(tab.subcategories) do
            table.insert(AllTabNames, subcat)
        end
    else
        table.insert(AllTabNames, tab.name)
    end
end

for _, tabName in ipairs(AllTabNames) do
    local frame = Instance.new("ScrollingFrame")
    frame.Name = tabName .. "Content"
    frame.Parent = UI.Content
    frame.BackgroundTransparency = 1
    frame.Size = UDim2.new(1, 0, 1, 0)
    frame.Position = (tabName == "Overview") and UDim2.new(0, 0, 0, 0) or UDim2.new(0, 0, -1, 0)
    frame.Visible = (tabName == "Overview")
    frame.CanvasSize = UDim2.new(0, 0, 0, 0)
    frame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    frame.ScrollBarThickness = 4
    frame.ScrollBarImageColor3 = CurrentTheme.accent
    frame.ScrollBarImageTransparency = 0.5
    frame.BorderSizePixel = 0
    frame.ZIndex = 2

    local pad = Instance.new("UIPadding")
    pad.PaddingLeft = UDim.new(0, 18)
    pad.PaddingRight = UDim.new(0, 18)
    pad.PaddingTop = UDim.new(0, 16)
    pad.PaddingBottom = UDim.new(0, 20)
    pad.Parent = frame

    local layout = Instance.new("UIListLayout")
    layout.Parent = frame
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Padding = UDim.new(0, 10)

    UI.ContentFrames[tabName] = frame
end

-- ============================================================================
-- UI COMPONENT BUILDERS
-- ============================================================================

local function CreateCard(parent, layoutOrder, height)
    local card = Instance.new("Frame")
    card.Name = "Card"
    card.Parent = parent
    card.BackgroundColor3 = CurrentTheme.surface
    card.BackgroundTransparency = 0.28
    card.BorderSizePixel = 0
    card.Size = UDim2.new(1, 0, 0, height or 68)
    card.LayoutOrder = layoutOrder or 1
    card.ZIndex = 2

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = card

    local stroke = Instance.new("UIStroke")
    stroke.Color = CurrentTheme.border
    stroke.Transparency = 0.68
    stroke.Parent = card

    local pad = Instance.new("UIPadding")
    pad.PaddingLeft = UDim.new(0, 16)
    pad.PaddingRight = UDim.new(0, 16)
    pad.PaddingTop = UDim.new(0, 10)
    pad.PaddingBottom = UDim.new(0, 10)
    pad.Parent = card

    table.insert(State.ThemeBindings, function()
        card.BackgroundColor3 = CurrentTheme.surface
        stroke.Color = CurrentTheme.border
    end)

    return card
end

local function CreateSectionHeader(parent, titleText, layoutOrder)
    local lbl = Instance.new("TextLabel")
    lbl.Parent = parent
    lbl.BackgroundTransparency = 1
    lbl.Size = UDim2.new(1, 0, 0, 22)
    lbl.Font = Enum.Font.GothamBold
    lbl.Text = string.upper(titleText)
    lbl.TextColor3 = CurrentTheme.textDim
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.LayoutOrder = layoutOrder or 1
    lbl.ZIndex = 3

    table.insert(State.ThemeBindings, function()
        lbl.TextColor3 = CurrentTheme.textDim
    end)
    return lbl
end

local function CreateToggle(parent, labelText, descText, getter, setter, layoutOrder)
    local initialState = getter()
    local card = CreateCard(parent, layoutOrder, descText and 64 or 52)

    local label = Instance.new("TextLabel")
    label.Parent = card
    label.BackgroundTransparency = 1
    label.Size = UDim2.new(0.75, 0, 0, 20)
    label.Font = Enum.Font.GothamMedium
    label.Text = labelText
    label.TextColor3 = CurrentTheme.text
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 3

    local desc = nil
    if descText then
        desc = Instance.new("TextLabel")
        desc.Parent = card
        desc.BackgroundTransparency = 1
        desc.Position = UDim2.new(0, 0, 0, 21)
        desc.Size = UDim2.new(0.75, 0, 0, 22)
        desc.Font = Enum.Font.Gotham
        desc.Text = descText
        desc.TextColor3 = CurrentTheme.textDim
        desc.TextSize = 11
        desc.TextXAlignment = Enum.TextXAlignment.Left
        desc.TextWrapped = true
        desc.ZIndex = 3
    end

    local toggle = Instance.new("Frame")
    toggle.Parent = card
    toggle.BackgroundColor3 = initialState and CurrentTheme.accent or CurrentTheme.border
    toggle.BackgroundTransparency = initialState and 0 or 0.2
    toggle.BorderSizePixel = 0
    toggle.Position = UDim2.new(1, -48, 0.5, -12)
    toggle.Size = UDim2.new(0, 48, 0, 24)
    toggle.ZIndex = 3

    local tc = Instance.new("UICorner")
    tc.CornerRadius = UDim.new(1, 0)
    tc.Parent = toggle

    local ts = Instance.new("UIStroke")
    ts.Color = CurrentTheme.border
    ts.Transparency = 0.5
    ts.Parent = toggle

    local knob = Instance.new("Frame")
    knob.Parent = toggle
    knob.BackgroundColor3 = initialState and CurrentTheme.bg or CurrentTheme.textDim
    knob.BorderSizePixel = 0
    knob.Position = initialState and UDim2.new(1, -22, 0.5, -10) or UDim2.new(0, 2, 0.5, -10)
    knob.Size = UDim2.new(0, 20, 0, 20)
    knob.ZIndex = 4

    local kc = Instance.new("UICorner")
    kc.CornerRadius = UDim.new(1, 0)
    kc.Parent = knob

    local function syncVisual()
        local s = getter() == true
        if s then
            TweenObj(toggle, 0.18, { BackgroundColor3 = CurrentTheme.accent, BackgroundTransparency = 0 }):Play()
            TweenObj(knob, 0.18, { Position = UDim2.new(1, -22, 0.5, -10), BackgroundColor3 = CurrentTheme.bg }):Play()
        else
            TweenObj(toggle, 0.18, { BackgroundColor3 = CurrentTheme.border, BackgroundTransparency = 0.2 }):Play()
            TweenObj(knob, 0.18, { Position = UDim2.new(0, 2, 0.5, -10), BackgroundColor3 = CurrentTheme.textDim }):Play()
        end
    end

    local btn = Instance.new("TextButton")
    btn.Parent = card
    btn.BackgroundTransparency = 1
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.Text = ""
    btn.ZIndex = 5

    btn.MouseButton1Click:Connect(function()
        setter(not getter())
        syncVisual()
    end)

    table.insert(State.ThemeBindings, function()
        label.TextColor3 = CurrentTheme.text
        if desc then desc.TextColor3 = CurrentTheme.textDim end
        ts.Color = CurrentTheme.border
        syncVisual()
    end)
    table.insert(State.RefreshUIFromConfig, syncVisual)

    return syncVisual
end

local function CreateSlider(parent, labelText, descText, minVal, maxVal, getter, stepDecimals, setter, layoutOrder)
    local currentVal = getter()
    local card = CreateCard(parent, layoutOrder, 82)

    local label = Instance.new("TextLabel")
    label.Parent = card
    label.BackgroundTransparency = 1
    label.Size = UDim2.new(0.65, 0, 0, 20)
    label.Font = Enum.Font.GothamMedium
    label.Text = labelText
    label.TextColor3 = CurrentTheme.text
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 3

    local desc = Instance.new("TextLabel")
    desc.Parent = card
    desc.BackgroundTransparency = 1
    desc.Position = UDim2.new(0, 0, 0, 21)
    desc.Size = UDim2.new(1, -80, 0, 16)
    desc.Font = Enum.Font.Gotham
    desc.Text = descText
    desc.TextColor3 = CurrentTheme.textDim
    desc.TextSize = 11
    desc.TextXAlignment = Enum.TextXAlignment.Left
    desc.ZIndex = 3

    local mult = 10 ^ (stepDecimals or 0)
    local function fmt(v)
        return math.round(v * mult) / mult
    end

    local valueBox = Instance.new("TextBox")
    valueBox.Parent = card
    valueBox.BackgroundTransparency = 1
    valueBox.Position = UDim2.new(1, -72, 0, 0)
    valueBox.Size = UDim2.new(0, 72, 0, 20)
    valueBox.Font = Enum.Font.RobotoMono
    valueBox.Text = tostring(fmt(currentVal))
    valueBox.TextColor3 = CurrentTheme.text
    valueBox.TextSize = 13
    valueBox.TextXAlignment = Enum.TextXAlignment.Right
    valueBox.ClearTextOnFocus = false
    valueBox.ZIndex = 4

    local track = Instance.new("Frame")
    track.Name = "Track"
    track.Parent = card
    track.BackgroundColor3 = CurrentTheme.border
    track.BackgroundTransparency = 0.25
    track.BorderSizePixel = 0
    track.Position = UDim2.new(0, 0, 1, -12)
    track.Size = UDim2.new(1, 0, 0, 6)
    track.ZIndex = 3

    local trCorner = Instance.new("UICorner")
    trCorner.CornerRadius = UDim.new(1, 0)
    trCorner.Parent = track

    local pct = math.clamp((currentVal - minVal) / (maxVal - minVal), 0, 1)

    local fill = Instance.new("Frame")
    fill.Parent = track
    fill.BackgroundColor3 = CurrentTheme.accent
    fill.BorderSizePixel = 0
    fill.Size = UDim2.new(pct, 0, 1, 0)
    fill.ZIndex = 4

    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(1, 0)
    fillCorner.Parent = fill

    local thumb = Instance.new("Frame")
    thumb.Name = "Thumb"
    thumb.Parent = track
    thumb.BackgroundColor3 = CurrentTheme.accent
    thumb.BorderSizePixel = 0
    thumb.Size = UDim2.new(0, 15, 0, 15)
    thumb.AnchorPoint = Vector2.new(0.5, 0.5)
    thumb.Position = UDim2.new(pct, 0, 0.5, 0)
    thumb.ZIndex = 5

    local thCorner = Instance.new("UICorner")
    thCorner.CornerRadius = UDim.new(1, 0)
    thCorner.Parent = thumb

    local thumbStroke = Instance.new("UIStroke")
    thumbStroke.Color = CurrentTheme.accent
    thumbStroke.Transparency = 0.5
    thumbStroke.Thickness = 2
    thumbStroke.Parent = thumb

    local activeInput = nil

    local function setSlider(val, skipCallback)
        val = fmt(math.clamp(val, minVal, maxVal))
        local p = (val - minVal) / (maxVal - minVal)
        TweenObj(fill, 0.08, { Size = UDim2.new(p, 0, 1, 0) }):Play()
        TweenObj(thumb, 0.08, { Position = UDim2.new(p, 0, 0.5, 0) }):Play()
        valueBox.Text = tostring(val)
        if not skipCallback then
            setter(val)
        end
    end

    valueBox.FocusLost:Connect(function()
        local num = tonumber(valueBox.Text)
        if num then
            setSlider(num)
        else
            valueBox.Text = tostring(fmt(getter()))
        end
    end)

    local function updateFromPos(posX)
        local x = posX or Services.UserInputService:GetMouseLocation().X
        local relX = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
        setSlider(minVal + (maxVal - minVal) * relX)
    end

    track.InputBegan:Connect(function(input)
        if activeInput ~= nil then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            activeInput = input
            updateFromPos(input.Position.X)
        end
    end)
    thumb.InputBegan:Connect(function(input)
        if activeInput ~= nil then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            activeInput = input
        end
    end)

    AddConnection(Services.UserInputService.InputChanged, function(input)
        if activeInput == nil then return end
        if (input == activeInput or input.UserInputType == Enum.UserInputType.MouseMovement)
            and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            updateFromPos(input.Position.X)
        end
    end)
    AddConnection(Services.UserInputService.InputEnded, function(input)
        if input == activeInput then
            activeInput = nil
        end
    end)

    table.insert(State.ThemeBindings, function()
        label.TextColor3 = CurrentTheme.text
        desc.TextColor3 = CurrentTheme.textDim
        valueBox.TextColor3 = CurrentTheme.text
        track.BackgroundColor3 = CurrentTheme.border
        fill.BackgroundColor3 = CurrentTheme.accent
        thumb.BackgroundColor3 = CurrentTheme.accent
        thumbStroke.Color = CurrentTheme.accent
    end)
    table.insert(State.RefreshUIFromConfig, function()
        setSlider(getter(), true)
    end)
end

local function CreateDropdown(parent, labelText, descText, options, getter, setter, layoutOrder)
    local card = CreateCard(parent, layoutOrder, 64)
    card.ClipsDescendants = true

    local label = Instance.new("TextLabel")
    label.Parent = card
    label.BackgroundTransparency = 1
    label.Size = UDim2.new(0.55, 0, 0, 20)
    label.Font = Enum.Font.GothamMedium
    label.Text = labelText
    label.TextColor3 = CurrentTheme.text
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 3

    local desc = Instance.new("TextLabel")
    desc.Parent = card
    desc.BackgroundTransparency = 1
    desc.Position = UDim2.new(0, 0, 0, 21)
    desc.Size = UDim2.new(0.55, 0, 0, 20)
    desc.Font = Enum.Font.Gotham
    desc.Text = descText or ""
    desc.TextColor3 = CurrentTheme.textDim
    desc.TextSize = 11
    desc.TextXAlignment = Enum.TextXAlignment.Left
    desc.ZIndex = 3

    local selected = getter() or options[1]

    local dropBtn = Instance.new("TextButton")
    dropBtn.Parent = card
    dropBtn.BackgroundColor3 = CurrentTheme.surfaceLight
    dropBtn.BackgroundTransparency = 0.15
    dropBtn.Position = UDim2.new(1, -172, 0, 6)
    dropBtn.Size = UDim2.new(0, 172, 0, 32)
    dropBtn.Font = Enum.Font.GothamMedium
    dropBtn.Text = tostring(selected) .. "  ▼"
    dropBtn.TextColor3 = CurrentTheme.text
    dropBtn.TextSize = 11
    dropBtn.AutoButtonColor = false
    dropBtn.ZIndex = 4

    local dbc = Instance.new("UICorner")
    dbc.CornerRadius = UDim.new(0, 6)
    dbc.Parent = dropBtn

    local dbs = Instance.new("UIStroke")
    dbs.Color = CurrentTheme.border
    dbs.Transparency = 0.55
    dbs.Parent = dropBtn

    local listFrame = Instance.new("Frame")
    listFrame.Parent = card
    listFrame.BackgroundTransparency = 1
    listFrame.Position = UDim2.new(0, 0, 0, 50)
    listFrame.Size = UDim2.new(1, 0, 0, #options * 30)
    listFrame.Visible = false
    listFrame.ZIndex = 4

    local listLayout = Instance.new("UIListLayout")
    listLayout.Parent = listFrame
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    listLayout.Padding = UDim.new(0, 4)

    local open = false
    local function toggleOpen(forceClose)
        open = forceClose and false or (not open)
        if open then
            listFrame.Visible = true
            local targetH = 60 + (#options * 30)
            TweenObj(card, 0.18, { Size = UDim2.new(1, 0, 0, targetH) }):Play()
            dropBtn.Text = tostring(selected) .. "  ▲"
        else
            TweenObj(card, 0.18, { Size = UDim2.new(1, 0, 0, 64) }):Play()
            dropBtn.Text = tostring(selected) .. "  ▼"
            task.delay(0.18, function()
                if not open then listFrame.Visible = false end
            end)
        end
    end

    local optBtns = {}
    local function refreshOptionColors()
        for _, info in ipairs(optBtns) do
            local isSel = (info.val == selected)
            info.btn.BackgroundColor3 = isSel and CurrentTheme.accent or CurrentTheme.bg
            info.btn.BackgroundTransparency = isSel and 0.15 or 0.25
            info.btn.TextColor3 = isSel and CurrentTheme.bg or CurrentTheme.text
        end
    end

    for i, opt in ipairs(options) do
        local ob = Instance.new("TextButton")
        ob.Parent = listFrame
        ob.BorderSizePixel = 0
        ob.Size = UDim2.new(1, 0, 0, 26)
        ob.Font = Enum.Font.GothamMedium
        ob.Text = opt
        ob.TextSize = 11
        ob.AutoButtonColor = false
        ob.LayoutOrder = i
        ob.ZIndex = 5

        local oc = Instance.new("UICorner")
        oc.CornerRadius = UDim.new(0, 6)
        oc.Parent = ob

        ob.MouseButton1Click:Connect(function()
            selected = opt
            refreshOptionColors()
            toggleOpen(true)
            setter(opt)
        end)

        table.insert(optBtns, { btn = ob, val = opt })
    end
    refreshOptionColors()

    dropBtn.MouseButton1Click:Connect(function()
        toggleOpen(false)
    end)

    table.insert(State.ThemeBindings, function()
        label.TextColor3 = CurrentTheme.text
        desc.TextColor3 = CurrentTheme.textDim
        dropBtn.BackgroundColor3 = CurrentTheme.surfaceLight
        dropBtn.TextColor3 = CurrentTheme.text
        dbs.Color = CurrentTheme.border
        refreshOptionColors()
    end)
    table.insert(State.RefreshUIFromConfig, function()
        selected = getter() or options[1]
        dropBtn.Text = tostring(selected) .. (open and "  ▲" or "  ▼")
        refreshOptionColors()
    end)
end

local function CreateKeybind(parent, labelText, descText, allowMouseButtons, getter, setter, layoutOrder)
    local card = CreateCard(parent, layoutOrder, 64)

    local label = Instance.new("TextLabel")
    label.Parent = card
    label.BackgroundTransparency = 1
    label.Size = UDim2.new(0.55, 0, 0, 20)
    label.Font = Enum.Font.GothamMedium
    label.Text = labelText
    label.TextColor3 = CurrentTheme.text
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 3

    local desc = Instance.new("TextLabel")
    desc.Parent = card
    desc.BackgroundTransparency = 1
    desc.Position = UDim2.new(0, 0, 0, 21)
    desc.Size = UDim2.new(0.55, 0, 0, 20)
    desc.Font = Enum.Font.Gotham
    desc.Text = descText or ""
    desc.TextColor3 = CurrentTheme.textDim
    desc.TextSize = 11
    desc.TextXAlignment = Enum.TextXAlignment.Left
    desc.ZIndex = 3

    local bindBtn = Instance.new("TextButton")
    bindBtn.Parent = card
    bindBtn.BackgroundColor3 = CurrentTheme.surfaceLight
    bindBtn.BackgroundTransparency = 0.15
    bindBtn.Position = UDim2.new(1, -172, 0.5, -16)
    bindBtn.Size = UDim2.new(0, 172, 0, 32)
    bindBtn.Font = Enum.Font.RobotoMono
    bindBtn.Text = FormatBindName(getter())
    bindBtn.TextColor3 = CurrentTheme.text
    bindBtn.TextSize = 11
    bindBtn.AutoButtonColor = false
    bindBtn.ZIndex = 4

    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0, 6)
    bc.Parent = bindBtn

    local bs = Instance.new("UIStroke")
    bs.Color = CurrentTheme.border
    bs.Transparency = 0.55
    bs.Parent = bindBtn

    local listening = false
    local armed = false

    bindBtn.MouseButton1Click:Connect(function()
        if listening then return end
        listening = true
        armed = false
        State.ListeningForKey = true
        bindBtn.Text = "Press any key..."
        bindBtn.TextColor3 = CurrentTheme.accent
        task.delay(0.12, function()
            armed = true
        end)
    end)

    AddConnection(Services.UserInputService.InputBegan, function(input)
        if not listening or not armed then return end

        if input.KeyCode == Enum.KeyCode.Escape then
            listening = false
            armed = false
            State.ListeningForKey = false
            bindBtn.Text = FormatBindName(getter())
            bindBtn.TextColor3 = CurrentTheme.text
            return
        end

        local chosen = nil
        if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode ~= Enum.KeyCode.Unknown then
            chosen = input.KeyCode
        elseif allowMouseButtons and (
            input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.MouseButton2
            or input.UserInputType == Enum.UserInputType.MouseButton3
        ) then
            chosen = input.UserInputType
        end

        if chosen then
            listening = false
            armed = false
            setter(chosen)
            bindBtn.Text = FormatBindName(chosen)
            bindBtn.TextColor3 = CurrentTheme.text
            task.delay(0.1, function()
                State.ListeningForKey = false
            end)
        end
    end)

    table.insert(State.ThemeBindings, function()
        label.TextColor3 = CurrentTheme.text
        desc.TextColor3 = CurrentTheme.textDim
        bindBtn.BackgroundColor3 = CurrentTheme.surfaceLight
        bindBtn.TextColor3 = listening and CurrentTheme.accent or CurrentTheme.text
        bs.Color = CurrentTheme.border
    end)
    table.insert(State.RefreshUIFromConfig, function()
        bindBtn.Text = FormatBindName(getter())
    end)
end

local function CreateInput(parent, labelText, placeholder, getter, setter, layoutOrder)
    local card = CreateCard(parent, layoutOrder, 64)

    local label = Instance.new("TextLabel")
    label.Parent = card
    label.BackgroundTransparency = 1
    label.Size = UDim2.new(0.45, 0, 1, 0)
    label.Font = Enum.Font.GothamMedium
    label.Text = labelText
    label.TextColor3 = CurrentTheme.text
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 3

    local box = Instance.new("TextBox")
    box.Parent = card
    box.BackgroundColor3 = CurrentTheme.bg
    box.BackgroundTransparency = 0.2
    box.BorderSizePixel = 0
    box.Position = UDim2.new(1, -185, 0.5, -16)
    box.Size = UDim2.new(0, 185, 0, 32)
    box.Font = Enum.Font.Gotham
    box.PlaceholderText = placeholder
    box.PlaceholderColor3 = CurrentTheme.textDim
    box.Text = getter() or ""
    box.TextColor3 = CurrentTheme.text
    box.TextSize = 12
    box.ClearTextOnFocus = false
    box.ZIndex = 4

    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0, 6)
    bc.Parent = box

    local bs = Instance.new("UIStroke")
    bs.Color = CurrentTheme.border
    bs.Transparency = 0.55
    bs.Parent = box

    box.FocusLost:Connect(function()
        setter(box.Text)
    end)

    table.insert(State.ThemeBindings, function()
        label.TextColor3 = CurrentTheme.text
        box.BackgroundColor3 = CurrentTheme.bg
        box.TextColor3 = CurrentTheme.text
        box.PlaceholderColor3 = CurrentTheme.textDim
        bs.Color = CurrentTheme.border
    end)
    table.insert(State.RefreshUIFromConfig, function()
        box.Text = getter() or ""
    end)
end

local function CreateColorCycler(parent, labelText, getter, setter, layoutOrder)
    local card = CreateCard(parent, layoutOrder, 52)

    local label = Instance.new("TextLabel")
    label.Parent = card
    label.BackgroundTransparency = 1
    label.Size = UDim2.new(0.7, 0, 1, 0)
    label.Font = Enum.Font.GothamMedium
    label.Text = labelText
    label.TextColor3 = CurrentTheme.text
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 3

    local palette = {
        getter(),
        Color3.fromRGB(239, 68, 68),
        Color3.fromRGB(56, 189, 248),
        Color3.fromRGB(34, 197, 94),
        Color3.fromRGB(250, 204, 21),
        Color3.fromRGB(168, 85, 247),
        Color3.fromRGB(255, 255, 255),
    }

    local idx = 1
    local btn = Instance.new("TextButton")
    btn.Parent = card
    btn.BackgroundColor3 = getter()
    btn.Position = UDim2.new(1, -34, 0.5, -14)
    btn.Size = UDim2.new(0, 34, 0, 28)
    btn.Text = ""
    btn.AutoButtonColor = false
    btn.ZIndex = 4

    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0, 6)
    bc.Parent = btn

    local bs = Instance.new("UIStroke")
    bs.Color = CurrentTheme.border
    bs.Thickness = 2
    bs.Parent = btn

    btn.MouseButton1Click:Connect(function()
        idx = (idx % #palette) + 1
        local col = palette[idx]
        btn.BackgroundColor3 = col
        setter(col)
    end)

    table.insert(State.ThemeBindings, function()
        label.TextColor3 = CurrentTheme.text
        bs.Color = CurrentTheme.border
    end)
    table.insert(State.RefreshUIFromConfig, function()
        btn.BackgroundColor3 = getter()
    end)
end

local function CreateButton(parent, text, callback, layoutOrder, customColor)
    local btn = Instance.new("TextButton")
    btn.Parent = parent
    btn.BackgroundColor3 = customColor or CurrentTheme.surface
    btn.BackgroundTransparency = 0.25
    btn.BorderSizePixel = 0
    btn.Size = UDim2.new(1, 0, 0, 42)
    btn.Font = Enum.Font.GothamBold
    btn.Text = text
    btn.TextColor3 = CurrentTheme.text
    btn.TextSize = 13
    btn.AutoButtonColor = false
    btn.LayoutOrder = layoutOrder or 1
    btn.ZIndex = 3

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = btn

    local s = Instance.new("UIStroke")
    s.Color = CurrentTheme.border
    s.Transparency = 0.65
    s.Parent = btn

    btn.MouseEnter:Connect(function()
        TweenObj(btn, 0.15, { BackgroundTransparency = 0.08 }):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenObj(btn, 0.15, { BackgroundTransparency = 0.25 }):Play()
    end)
    btn.MouseButton1Click:Connect(function()
        if callback then callback() end
    end)

    table.insert(State.ThemeBindings, function()
        if not customColor then
            btn.BackgroundColor3 = CurrentTheme.surface
        end
        btn.TextColor3 = CurrentTheme.text
        s.Color = CurrentTheme.border
    end)

    return btn
end

-- ============================================================================
-- THEME SWITCHING
-- ============================================================================

local function ApplyTheme(themeName)
    if not Themes[themeName] then return end
    CurrentTheme = Themes[themeName]
    Config.UI.Theme = themeName

    UI.Main.BackgroundColor3 = CurrentTheme.glass
    UI.MainStroke.Color = CurrentTheme.border
    UI.TopBar.BackgroundColor3 = CurrentTheme.surface
    UI.TopBarMask.BackgroundColor3 = CurrentTheme.surface
    UI.Sidebar.BackgroundColor3 = CurrentTheme.surface
    sidebarStroke.Color = CurrentTheme.border
    UI.TitleText.TextColor3 = CurrentTheme.text
    UI.SubtitleText.TextColor3 = CurrentTheme.textDim

    UI.MobileRestoreBtn.BackgroundColor3 = CurrentTheme.surface
    UI.MobileRestoreStroke.Color = CurrentTheme.accent
    UI.MobileFallbackIcon.TextColor3 = CurrentTheme.accent

    for name, data in pairs(UI.TabButtons) do
        local active = (name == Config.UI.CurrentTab)
        data.button.BackgroundColor3 = CurrentTheme.surface
        local ind = data.button:FindFirstChild("Indicator")
        if ind then ind.BackgroundColor3 = CurrentTheme.accent end
        if data.textLabel then
            data.textLabel.TextColor3 = active and CurrentTheme.text or CurrentTheme.textDim
        end
        if data.icon then
            data.icon.ImageColor3 = active and CurrentTheme.accent or CurrentTheme.textDim
        end
    end

    for _, fn in ipairs(State.ThemeBindings) do
        pcall(fn)
    end
end

-- ============================================================================
-- POPULATE TABS
-- ============================================================================

-- 1. OVERVIEW TAB
do
    local frame = UI.ContentFrames.Overview
    local headerCard = CreateCard(frame, 1, 74)

    local greet = Instance.new("TextLabel")
    greet.Parent = headerCard
    greet.BackgroundTransparency = 1
    greet.Size = UDim2.new(1, 0, 0, 24)
    greet.Font = Enum.Font.GothamBold
    greet.Text = "TinyScript — NEMESIS Edition"
    greet.TextColor3 = CurrentTheme.text
    greet.TextSize = 15
    greet.TextXAlignment = Enum.TextXAlignment.Left
    greet.ZIndex = 3

    UI.OverviewHint = Instance.new("TextLabel")
    UI.OverviewHint.Parent = headerCard
    UI.OverviewHint.BackgroundTransparency = 1
    UI.OverviewHint.Position = UDim2.new(0, 0, 0, 26)
    UI.OverviewHint.Size = UDim2.new(1, 0, 0, 22)
    UI.OverviewHint.Font = Enum.Font.Gotham
    UI.OverviewHint.Text = "Aimbot + Silent Aim + Unified Bot/Player ESP  |  UI Key: " .. FormatBindName(Config.UI.ToggleKey)
    UI.OverviewHint.TextColor3 = CurrentTheme.textDim
    UI.OverviewHint.TextSize = 11
    UI.OverviewHint.TextXAlignment = Enum.TextXAlignment.Left
    UI.OverviewHint.ZIndex = 3

    local statusCard = CreateCard(frame, 2, 60)
    local statusLbl = Instance.new("TextLabel")
    statusLbl.Parent = statusCard
    statusLbl.BackgroundTransparency = 1
    statusLbl.Size = UDim2.new(1, 0, 1, 0)
    statusLbl.Font = Enum.Font.RobotoMono
    statusLbl.Text = "Scanning targets..."
    statusLbl.TextColor3 = CurrentTheme.accent
    statusLbl.TextSize = 12
    statusLbl.TextXAlignment = Enum.TextXAlignment.Left
    statusLbl.ZIndex = 3

    table.insert(State.ThemeBindings, function()
        greet.TextColor3 = CurrentTheme.text
        UI.OverviewHint.TextColor3 = CurrentTheme.textDim
        statusLbl.TextColor3 = CurrentTheme.accent
    end)

    task.spawn(function()
        while not State.Unloaded do
            statusLbl.Text = string.format(
                "Alive -> Players: %d  |  Bots: %d  |  mousemoverel: %s",
                State.AlivePlayerCount,
                State.AliveBotCount,
                MouseMoveRel and "OK" or "Camera Fallback"
            )
            task.wait(0.75)
        end
    end)

    CreateSectionHeader(frame, "Quick Switches", 3)

    State.SyncSetters.OverviewESP = CreateToggle(frame, "Master ESP", "Detect both bots and real players", function()
        return Config.ESP.Enabled
    end, function(v)
        Config.ESP.Enabled = v
        if State.SyncSetters.TabESP then State.SyncSetters.TabESP() end
    end, 4)

    State.SyncSetters.OverviewAimbot = CreateToggle(frame, "Aimbot", "True aimbot (Mouse or Camera fallback)", function()
        return Config.Aimbot.Enabled
    end, function(v)
        Config.Aimbot.Enabled = v
        if State.SyncSetters.TabAimbot then State.SyncSetters.TabAimbot() end
    end, 5)

    State.SyncSetters.OverviewSilent = CreateToggle(frame, "Silent Aim", "Built-in hook + TinyScript.SilentTarget sync", function()
        return Config.SilentAim.Enabled
    end, function(v)
        Config.SilentAim.Enabled = v
        if State.SyncSetters.TabSilent then State.SyncSetters.TabSilent() end
    end, 6)
end

-- 2. AIMBOT TAB
do
    local frame = UI.ContentFrames.Aimbot
    CreateSectionHeader(frame, "Aimbot (True Aim — Not Silent)", 1)

    State.SyncSetters.TabAimbot = CreateToggle(frame, "Enable Aimbot", "Moves real mouse/camera onto target", function()
        return Config.Aimbot.Enabled
    end, function(v)
        Config.Aimbot.Enabled = v
        if State.SyncSetters.OverviewAimbot then State.SyncSetters.OverviewAimbot() end
    end, 2)

    CreateDropdown(
        frame,
        "Aim Method",
        "Mouse (mousemoverel) or Camera (CFrame)",
        { "Mouse (mousemoverel)", "Camera (CFrame)" },
        function() return Config.Aimbot.Mode end,
        function(v) Config.Aimbot.Mode = v end,
        3
    )

    CreateToggle(frame, "Always On (No Key Hold)", "Track continuously without holding Aim Key", function()
        return Config.Aimbot.AlwaysOn
    end, function(v)
        Config.Aimbot.AlwaysOn = v
    end, 4)

    CreateKeybind(
        frame,
        "Aim Key",
        "Click then press any keyboard key or mouse button",
        true,
        function() return Config.Aimbot.AimKey end,
        function(bind) Config.Aimbot.AimKey = bind end,
        5
    )

    CreateSlider(frame, "Smoothness", "1 = instant snap, higher = smoother tracking", 1, 25, function()
        return Config.Aimbot.Smoothness
    end, 1, function(v)
        Config.Aimbot.Smoothness = v
    end, 6)

    CreateSlider(frame, "Mouse Sensitivity Scale", "Compensates in-game sensitivity for mousemoverel", 0.2, 3.0, function()
        return Config.Aimbot.SensitivityScale
    end, 2, function(v)
        Config.Aimbot.SensitivityScale = v
    end, 7)

    CreateDropdown(
        frame,
        "Target Body Part",
        "Bone/part aimed at (choose Custom to use box below)",
        { "Head", "UpperTorso", "HumanoidRootPart", "Torso", "LowerTorso", "Random", "Custom" },
        function() return Config.Aimbot.BodyPart end,
        function(v) Config.Aimbot.BodyPart = v end,
        8
    )

    CreateInput(frame, "Custom Body Part", "e.g. Head, Hitbox, Neck...", function()
        return Config.Aimbot.CustomBodyPart
    end, function(txt)
        Config.Aimbot.CustomBodyPart = txt
    end, 9)

    CreateDropdown(
        frame,
        "Target Priority",
        "Who to target first",
        { "Crosshair", "Distance", "Health" },
        function() return Config.Aimbot.Priority end,
        function(v) Config.Aimbot.Priority = v end,
        10
    )

    CreateSlider(frame, "Aimbot FOV", "Radius in pixels (999 = full screen)", 20, 999, function()
        return Config.Aimbot.FOV
    end, 0, function(v)
        Config.Aimbot.FOV = v
    end, 11)

    CreateToggle(frame, "Velocity Prediction (NEMESIS)", "Leads fast wall-running / sliding targets", function()
        return Config.Aimbot.Prediction
    end, function(v)
        Config.Aimbot.Prediction = v
    end, 12)

    CreateSlider(frame, "Prediction Lead (s)", "Lead time for moving targets", 0.01, 0.25, function()
        return Config.Aimbot.PredictionScale
    end, 2, function(v)
        Config.Aimbot.PredictionScale = v
    end, 13)

    CreateToggle(frame, "Wall Check", "Only lock visible enemies", function()
        return Config.Aimbot.WallCheck
    end, function(v)
        Config.Aimbot.WallCheck = v
    end, 14)

    CreateToggle(frame, "Team Check", "Ignore teammates", function()
        return Config.Aimbot.TeamCheck
    end, function(v)
        Config.Aimbot.TeamCheck = v
    end, 15)

    CreateToggle(frame, "Sticky Target", "Keep lock while target stays alive and in FOV", function()
        return Config.Aimbot.StickyTarget
    end, function(v)
        Config.Aimbot.StickyTarget = v
    end, 16)

    CreateSectionHeader(frame, "Triggerbot (Menu-Safe)", 17)

    CreateToggle(frame, "Enable Triggerbot", "Auto-fires when crosshair lands on enemy/bot", function()
        return Config.Triggerbot.Enabled
    end, function(v)
        Config.Triggerbot.Enabled = v
    end, 18)

    CreateSlider(frame, "Triggerbot Delay (ms)", "Delay between automatic shots", 0, 250, function()
        return Config.Triggerbot.DelayMs
    end, 0, function(v)
        Config.Triggerbot.DelayMs = v
    end, 19)
end

-- 3. SILENT AIM TAB
do
    local frame = UI.ContentFrames["Silent Aim"]
    CreateSectionHeader(frame, "Silent Aim (Hook + External Sync)", 1)

    State.SyncSetters.TabSilent = CreateToggle(frame, "Enable Silent Aim", "Turns Silent Aim active", function()
        return Config.SilentAim.Enabled
    end, function(v)
        Config.SilentAim.Enabled = v
        if State.SyncSetters.OverviewSilent then State.SyncSetters.OverviewSilent() end
    end, 2)

    CreateToggle(frame, "Use Built-in Hook", "Hooks Mouse/Ray/Remote directly (disable if using external)", function()
        return Config.SilentAim.UseBuiltinHook
    end, function(v)
        Config.SilentAim.UseBuiltinHook = v
    end, 3)

    CreateDropdown(
        frame,
        "Hook Method",
        "Which engine/remote calls to redirect",
        { "All (Mouse+Ray+Remote)", "Mouse + Camera", "Remote Only" },
        function() return Config.SilentAim.Method end,
        function(v) Config.SilentAim.Method = v end,
        4
    )

    CreateDropdown(
        frame,
        "Silent Body Part",
        "Bone/part selection (choose Custom for custom part name)",
        { "Head", "UpperTorso", "HumanoidRootPart", "Torso", "LowerTorso", "Random", "Custom" },
        function() return Config.SilentAim.BodyPart end,
        function(v) Config.SilentAim.BodyPart = v end,
        5
    )

    CreateInput(frame, "Custom Silent Part", "e.g. Head, Hitbox, Neck...", function()
        return Config.SilentAim.CustomBodyPart
    end, function(txt)
        Config.SilentAim.CustomBodyPart = txt
    end, 6)

    CreateDropdown(
        frame,
        "Silent Target Priority",
        "Who to target first (Crosshair / Distance / Health)",
        { "Crosshair", "Distance", "Health" },
        function() return Config.SilentAim.Priority end,
        function(v) Config.SilentAim.Priority = v end,
        7
    )

    CreateSlider(frame, "Silent Aim FOV", "Targeting radius in pixels", 20, 999, function()
        return Config.SilentAim.FOV
    end, 0, function(v)
        Config.SilentAim.FOV = v
    end, 8)

    CreateSlider(frame, "Hit Chance (%)", "Percentage of shots redirected", 1, 100, function()
        return Config.SilentAim.HitChance
    end, 0, function(v)
        Config.SilentAim.HitChance = v
    end, 9)

    CreateToggle(frame, "Velocity Prediction", "Lead moving targets in SilentTarget", function()
        return Config.SilentAim.Prediction
    end, function(v)
        Config.SilentAim.Prediction = v
    end, 10)

    CreateToggle(frame, "Wall Check", "Ignore targets behind walls", function()
        return Config.SilentAim.WallCheck
    end, function(v)
        Config.SilentAim.WallCheck = v
    end, 11)

    CreateToggle(frame, "Team Check", "Ignore teammates", function()
        return Config.SilentAim.TeamCheck
    end, function(v)
        Config.SilentAim.TeamCheck = v
    end, 12)
end

-- 4. ESP TAB
do
    local frame = UI.ContentFrames.ESP
    CreateSectionHeader(frame, "Unified Bots & Players ESP", 1)

    State.SyncSetters.TabESP = CreateToggle(frame, "Enable ESP", "Master switch for all ESP visuals", function()
        return Config.ESP.Enabled
    end, function(v)
        Config.ESP.Enabled = v
        if State.SyncSetters.OverviewESP then State.SyncSetters.OverviewESP() end
    end, 2)

    CreateToggle(frame, "Detect Bots (NPCs + Players)", "Detects both bots and real players automatically", function()
        return Config.ESP.DetectTargets
    end, function(v)
        Config.ESP.DetectTargets = v
    end, 3)

    CreateToggle(frame, "Team Check", "Hide teammates", function()
        return Config.ESP.TeamCheck
    end, function(v)
        Config.ESP.TeamCheck = v
    end, 4)

    CreateToggle(frame, "2D Box ESP", "Bounding box around targets", function()
        return Config.ESP.Boxes
    end, function(v)
        Config.ESP.Boxes = v
    end, 5)

    CreateDropdown(
        frame,
        "Box Style",
        "Cornered FPS brackets or Full rectangle",
        { "Cornered", "Full" },
        function() return Config.ESP.BoxStyle end,
        function(v) Config.ESP.BoxStyle = v end,
        6
    )

    CreateToggle(frame, "Chams / Highlight", "See-through glow", function()
        return Config.ESP.Chams
    end, function(v)
        Config.ESP.Chams = v
    end, 7)

    CreateToggle(frame, "Visible Line-of-Sight Color", "Optional raycast color change (costs slight FPS)", function()
        return Config.ESP.VisibleCheckColor
    end, function(v)
        Config.ESP.VisibleCheckColor = v
    end, 8)

    CreateToggle(frame, "Name & [BOT]/[PLAYER] Tag", "Labels distinguish bots and real players", function()
        return Config.ESP.Names
    end, function(v)
        Config.ESP.Names = v
    end, 9)

    CreateToggle(frame, "Health Bar", "Vertical health indicator", function()
        return Config.ESP.HealthBar
    end, function(v)
        Config.ESP.HealthBar = v
    end, 10)

    CreateToggle(frame, "Distance & HP Text", "Show distance in studs and HP", function()
        return Config.ESP.Distance
    end, function(v)
        Config.ESP.Distance = v
    end, 11)

    CreateToggle(frame, "Skeleton ESP", "Auto R6/R15 bone lines", function()
        return Config.ESP.Skeleton
    end, function(v)
        Config.ESP.Skeleton = v
    end, 12)

    CreateToggle(frame, "Off-Screen Threat Arrows", "Shows directional arrows for enemies behind you", function()
        return Config.ESP.OffscreenArrows
    end, function(v)
        Config.ESP.OffscreenArrows = v
    end, 13)

    CreateSlider(frame, "Max ESP Distance", "Cutoff distance in studs", 100, 3000, function()
        return Config.ESP.MaxDistance
    end, 0, function(v)
        Config.ESP.MaxDistance = v
    end, 14)

    CreateColorCycler(frame, "Real Player Color", function() return Config.ESP.PlayerColor end, function(col)
        Config.ESP.PlayerColor = col
    end, 15)

    CreateColorCycler(frame, "Bot / NPC Color", function() return Config.ESP.BotColor end, function(col)
        Config.ESP.BotColor = col
    end, 16)

    CreateColorCycler(frame, "Visible Target Color", function() return Config.ESP.VisibleColor end, function(col)
        Config.ESP.VisibleColor = col
    end, 17)

    CreateColorCycler(frame, "Skeleton Color", function() return Config.ESP.SkeletonColor end, function(col)
        Config.ESP.SkeletonColor = col
    end, 18)
end

-- 5. TRACERS & FOV TAB
do
    local frame = UI.ContentFrames["Tracers & FOV"]
    CreateSectionHeader(frame, "Tracers, Snap Line & FOV Circles", 1)

    CreateToggle(frame, "Enable Tracers", "Requires Master ESP enabled", function()
        return Config.ESP.Tracers
    end, function(v)
        Config.ESP.Tracers = v
    end, 2)

    CreateDropdown(
        frame,
        "Tracer Origin",
        "Screen anchor point",
        { "Bottom", "Center" },
        function() return Config.ESP.TracerOrigin end,
        function(v) Config.ESP.TracerOrigin = v end,
        3
    )

    CreateSlider(frame, "Tracer Thickness", "Line thickness in pixels", 1, 5, function()
        return Config.ESP.TracerThickness
    end, 1, function(v)
        Config.ESP.TracerThickness = v
    end, 4)

    CreateColorCycler(frame, "Player Tracer Color", function() return Config.ESP.TracerColor end, function(col)
        Config.ESP.TracerColor = col
    end, 5)

    CreateToggle(frame, "Show Aimbot FOV Circle", "Displays Aimbot FOV ring", function()
        return Config.Aimbot.ShowFOV
    end, function(v)
        Config.Aimbot.ShowFOV = v
    end, 6)

    CreateToggle(frame, "Show Target Snap Line", "Draws line from crosshair to locked target", function()
        return Config.Aimbot.ShowSnapLine
    end, function(v)
        Config.Aimbot.ShowSnapLine = v
    end, 7)

    CreateColorCycler(frame, "Aimbot FOV Color", function() return Config.Aimbot.FOVColor end, function(col)
        Config.Aimbot.FOVColor = col
    end, 8)

    CreateToggle(frame, "Show Silent Aim FOV Circle", "Displays Silent Aim FOV ring", function()
        return Config.SilentAim.ShowFOV
    end, function(v)
        Config.SilentAim.ShowFOV = v
    end, 9)

    CreateColorCycler(frame, "Silent FOV Color", function() return Config.SilentAim.FOVColor end, function(col)
        Config.SilentAim.FOVColor = col
    end, 10)
end

-- 6. UTILITY TAB
do
    local frame = UI.ContentFrames.Utility
    CreateSectionHeader(frame, "UI Controls & Keybind", 1)

    CreateKeybind(
        frame,
        "UI Toggle Key",
        "Choose any keyboard key to open/close the menu",
        false,
        function() return Config.UI.ToggleKey end,
        function(bind)
            Config.UI.ToggleKey = bind
            if UI.OverviewHint then
                UI.OverviewHint.Text = "Aimbot + Silent Aim + Unified Bot/Player ESP  |  UI Key: " .. FormatBindName(bind)
            end
        end,
        2
    )

    local themeCard = CreateCard(frame, 3, 86)
    local themeLbl = Instance.new("TextLabel")
    themeLbl.Parent = themeCard
    themeLbl.BackgroundTransparency = 1
    themeLbl.Size = UDim2.new(1, 0, 0, 20)
    themeLbl.Font = Enum.Font.GothamMedium
    themeLbl.Text = "UI Theme (s0ulz Style Presets)"
    themeLbl.TextColor3 = CurrentTheme.text
    themeLbl.TextSize = 13
    themeLbl.TextXAlignment = Enum.TextXAlignment.Left
    themeLbl.ZIndex = 3
    table.insert(State.ThemeBindings, function()
        themeLbl.TextColor3 = CurrentTheme.text
    end)

    local row = Instance.new("Frame")
    row.Parent = themeCard
    row.BackgroundTransparency = 1
    row.Position = UDim2.new(0, 0, 0, 28)
    row.Size = UDim2.new(1, 0, 0, 34)
    row.ZIndex = 3

    local rowLayout = Instance.new("UIListLayout")
    rowLayout.Parent = row
    rowLayout.FillDirection = Enum.FillDirection.Horizontal
    rowLayout.SortOrder = Enum.SortOrder.LayoutOrder
    rowLayout.Padding = UDim.new(0, 8)

    for i, tName in ipairs({ "Dark", "Blue", "Indigo", "Orange", "Slate" }) do
        local tb = Instance.new("TextButton")
        tb.Parent = row
        tb.BackgroundColor3 = Themes[tName].accent
        tb.BackgroundTransparency = 0.25
        tb.Size = UDim2.new(0, 92, 0, 30)
        tb.Font = Enum.Font.GothamBold
        tb.Text = tName
        tb.TextColor3 = (tName == "Dark") and Color3.fromRGB(20, 20, 25) or Color3.fromRGB(255, 255, 255)
        tb.TextSize = 11
        tb.AutoButtonColor = false
        tb.LayoutOrder = i
        tb.ZIndex = 4

        local tc = Instance.new("UICorner")
        tc.CornerRadius = UDim.new(0, 6)
        tc.Parent = tb

        tb.MouseButton1Click:Connect(function()
            ApplyTheme(tName)
            Notify("TinyScript", "Theme set to " .. tName, 2)
        end)
    end

    CreateSectionHeader(frame, "Config & Tools", 4)

    CreateButton(frame, "Save Config (JSON)", function()
        ConfigManager.Save()
    end, 5)

    CreateButton(frame, "Load Config (JSON)", function()
        if ConfigManager.Load(false) then
            ApplyTheme(Config.UI.Theme)
            if UI.OverviewHint then
                UI.OverviewHint.Text = "Aimbot + Silent Aim + Unified Bot/Player ESP  |  UI Key: " .. FormatBindName(Config.UI.ToggleKey)
            end
        end
    end, 6)

    CreateButton(frame, "Anti-AFK", function()
        if getconnections then
            for _, v in pairs(getconnections(LocalPlayer.Idled)) do
                v:Disable()
            end
        end
        Notify("TinyScript", "Anti-AFK enabled", 3)
    end, 7)

    CreateButton(frame, "Unlock FPS (999)", function()
        if setfpscap then
            setfpscap(999)
            Notify("TinyScript", "FPS cap unlocked", 3)
        else
            Notify("TinyScript", "setfpscap not supported on this executor", 3)
        end
    end, 8)

    CreateButton(frame, "Rejoin Server", function()
        Services.TeleportService:Teleport(game.PlaceId, LocalPlayer)
    end, 9)

    CreateButton(frame, "Unload TinyScript", function()
        if _G.TinyScriptNemesisCleanup then
            _G.TinyScriptNemesisCleanup()
        end
    end, 10, Themes.Dark.error)
end

-- 7. TINYSCRIPT TAB (WEBSITE & DISCORD)
do
    local frame = UI.ContentFrames.TinyScript
    local WebsiteUrl = "https://tinyscript.vercel.app"
    local DiscordCode = "EypkZGHv6Q"
    local DiscordUrl = "https://discord.gg/" .. DiscordCode

    local function CopyLink(text, label)
        local fn = setclipboard or toclipboard or (Clipboard and Clipboard.set)
        if fn then
            pcall(fn, tostring(text))
            Notify("TinyScript", label .. " copied to clipboard!", 3)
        else
            Notify("TinyScript", text, 5)
        end
    end

    CreateSectionHeader(frame, "TinyScript Official Links", 1)

    local siteCard = CreateCard(frame, 2, 68)
    local siteTitle = Instance.new("TextLabel")
    siteTitle.Parent = siteCard
    siteTitle.BackgroundTransparency = 1
    siteTitle.Size = UDim2.new(1, 0, 0, 20)
    siteTitle.Font = Enum.Font.GothamBold
    siteTitle.Text = "Official Website"
    siteTitle.TextColor3 = CurrentTheme.text
    siteTitle.TextSize = 14
    siteTitle.TextXAlignment = Enum.TextXAlignment.Left
    siteTitle.ZIndex = 3

    local siteUrlLbl = Instance.new("TextLabel")
    siteUrlLbl.Parent = siteCard
    siteUrlLbl.BackgroundTransparency = 1
    siteUrlLbl.Position = UDim2.new(0, 0, 0, 24)
    siteUrlLbl.Size = UDim2.new(1, 0, 0, 20)
    siteUrlLbl.Font = Enum.Font.RobotoMono
    siteUrlLbl.Text = WebsiteUrl
    siteUrlLbl.TextColor3 = CurrentTheme.accent
    siteUrlLbl.TextSize = 12
    siteUrlLbl.TextXAlignment = Enum.TextXAlignment.Left
    siteUrlLbl.ZIndex = 3

    CreateButton(frame, "Copy Website Link", function()
        CopyLink(WebsiteUrl, "Website URL")
    end, 3)

    local discCard = CreateCard(frame, 4, 68)
    local discTitle = Instance.new("TextLabel")
    discTitle.Parent = discCard
    discTitle.BackgroundTransparency = 1
    discTitle.Size = UDim2.new(1, 0, 0, 20)
    discTitle.Font = Enum.Font.GothamBold
    discTitle.Text = "Discord Server"
    discTitle.TextColor3 = CurrentTheme.text
    discTitle.TextSize = 14
    discTitle.TextXAlignment = Enum.TextXAlignment.Left
    discTitle.ZIndex = 3

    local discUrlLbl = Instance.new("TextLabel")
    discUrlLbl.Parent = discCard
    discUrlLbl.BackgroundTransparency = 1
    discUrlLbl.Position = UDim2.new(0, 0, 0, 24)
    discUrlLbl.Size = UDim2.new(1, 0, 0, 20)
    discUrlLbl.Font = Enum.Font.RobotoMono
    discUrlLbl.Text = DiscordUrl
    discUrlLbl.TextColor3 = CurrentTheme.accent
    discUrlLbl.TextSize = 12
    discUrlLbl.TextXAlignment = Enum.TextXAlignment.Left
    discUrlLbl.ZIndex = 3

    CreateButton(frame, "Copy Discord Invite", function()
        CopyLink(DiscordUrl, "Discord invite")
    end, 5)

    CreateButton(frame, "Join Discord (Desktop RPC)", function()
        local req = (syn and syn.request) or http_request or request or (http and http.request)
        local sent = false
        if req then
            sent = pcall(function()
                req({
                    Url = "http://127.0.0.1:6463/rpc?v=1",
                    Method = "POST",
                    Headers = {
                        ["Content-Type"] = "application/json",
                        ["Origin"] = "https://discord.com",
                    },
                    Body = Services.HttpService:JSONEncode({
                        cmd = "INVITE_BROWSER",
                        args = { code = DiscordCode },
                        nonce = Services.HttpService:GenerateGUID(false),
                    }),
                })
            end)
        end
        CopyLink(DiscordUrl, sent and "Discord prompt sent & invite" or "Discord invite")
    end, 6)

    table.insert(State.ThemeBindings, function()
        siteTitle.TextColor3 = CurrentTheme.text
        siteUrlLbl.TextColor3 = CurrentTheme.accent
        discTitle.TextColor3 = CurrentTheme.text
        discUrlLbl.TextColor3 = CurrentTheme.accent
    end)
end

-- ============================================================================
-- WINDOW CONTROLS & CLEANUP
-- ============================================================================

local function Cleanup()
    if State.Unloaded then return end
    State.Unloaded = true
    State.SilentActive = false
    State.SilentTarget = nil

    pcall(function()
        Services.RunService:UnbindFromRenderStep("TinyScriptNemesisLoop")
    end)

    for _, conn in ipairs(State.Connections) do
        if typeof(conn) == "RBXScriptConnection" then
            pcall(function() conn:Disconnect() end)
        end
    end
    table.clear(State.Connections)

    ESPSystem.ClearAll()

    if State.FOVCircleAim then pcall(function() State.FOVCircleAim:Remove() end) end
    if State.FOVCircleSilent then pcall(function() State.FOVCircleSilent:Remove() end) end
    if State.SnapLine then pcall(function() State.SnapLine:Remove() end) end

    if getgenv and getgenv().TinyScript then
        getgenv().TinyScript.SilentTarget = nil
        getgenv().TinyScript.SilentModel = nil
    end

    if UI.Screen then
        pcall(function() UI.Screen:Destroy() end)
    end
    _G.TinyScriptNemesisCleanup = nil
end

_G.TinyScriptNemesisCleanup = Cleanup

UI.MinimizeBtn.MouseButton1Click:Connect(function()
    Config.UI.Minimized = true
    UI.Main.Visible = false
    UI.MobileRestoreBtn.Visible = true
end)

UI.CloseBtn.MouseButton1Click:Connect(Cleanup)

AddConnection(Services.UserInputService.InputBegan, function(input, gameProcessed)
    if State.Unloaded or State.ListeningForKey then return end
    if gameProcessed and Services.UserInputService:GetFocusedTextBox() ~= nil then
        return
    end
    if input.KeyCode == Config.UI.ToggleKey then
        if Config.UI.Minimized then
            Config.UI.Minimized = false
            Config.UI.Hidden = false
            UI.MobileRestoreBtn.Visible = false
            UI.Main.Visible = true
            UI.Main.Size = UDim2.new(0, baseW, 0, baseH)
        else
            Config.UI.Hidden = not Config.UI.Hidden
            UI.Main.Visible = not Config.UI.Hidden
        end
    end
end)

-- ============================================================================
-- BOOTSTRAP
-- ============================================================================

if ConfigManager.Load(true) then
    ApplyTheme(Config.UI.Theme)
    if UI.OverviewHint then
        UI.OverviewHint.Text = "Aimbot + Silent Aim + Unified Bot/Player ESP  |  UI Key: " .. FormatBindName(Config.UI.ToggleKey)
    end
end

InstallSilentAimHooks()
TargetSystem.InitScanner()
TargetSystem.RefreshCache()
AimSystem.InitDrawings()

-- Refresh cached target list at 4 Hz (keeps RenderStepped zero-allocation)
AddConnection(Services.RunService.Heartbeat, function()
    if State.Unloaded then return end
    local now = os.clock()
    if (now - State.LastCacheRefresh) >= 0.25 then
        State.LastCacheRefresh = now
        TargetSystem.RefreshCache()
    end
end)

Services.RunService:BindToRenderStep("TinyScriptNemesisLoop", Enum.RenderPriority.Camera.Value + 1, function()
    if State.Unloaded then return end
    AimSystem.Step()
    ESPSystem.Step()
end)

SwitchTab("Overview")
TweenObj(UI.Main, 0.35, { Size = UDim2.new(0, baseW, 0, baseH) }):Play()
warn("[TinyScript] Warning: This script was vibecoded in 15 minutes.")
Notify("TinyScript | Warning", "This script was vibecoded in 15 minutes.", 7)
task.delay(1.2, function()
    if not State.Unloaded then
        Notify("TinyScript | NEMESIS", "Loaded! Press " .. FormatBindName(Config.UI.ToggleKey) .. " or - to toggle", 4)
    end
end)
