
--// SETTINGS
local SkeletonEnabled = true
local BoxEnabled = true
local RadarEnabled = false
local OofArrowsEnabled = true
local MenuOpen = true
local LookLineEnabled = false
local Box3DEnabled = true
local Box2DEnabled = false
local NameESPEnabled = false
local OutlineEnabled = true
local RainbowOutline = false
local OutlineFill = false
local OutlineColor = Color3.fromRGB(255, 0, 0) -- Default red outline
local TracersEnabled = false
local TracerTop = false
local TracerMiddle = false
local TracerBottom = true
local TracerMouse = false

-- Aimbot Settings
local AimbotEnabled = false
local AimbotKey = Enum.UserInputType.MouseButton2 -- Right click by default
local FOVEnabled = false
local FOVSize = 100 -- FOV radius in pixels
local AimbotSmoothness = 0.1 -- Smoothness factor (0-1, lower = smoother)
local AimbotTarget = "Head" -- Target part: "Head" or "HumanoidRootPart"

-- Spin Bot Settings
local SpinBotEnabled = false
local SpinSpeed = 50 -- Rotation speed

-- Speed Hack Settings
local SpeedHackEnabled = false
local SpeedMultiplier = 1.5 -- Default speed multiplier

-- FOV Circle
local FOVCircle = Drawing.new("Circle")
FOVCircle.Visible = false
FOVCircle.Radius = FOVSize
FOVCircle.Color = Color3.fromRGB(255, 255, 255)
FOVCircle.Thickness = 1
FOVCircle.Filled = false
FOVCircle.Transparency = 0.5

--// SERVICES
local Player = game:GetService("Players").LocalPlayer
local Players = game:GetService("Players")
local Camera = workspace.CurrentCamera
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

--// GUI
local gui = Instance.new("ScreenGui", Player.PlayerGui)

--// DRAWING HELPER
local function DrawLine()
    local l = Drawing.new("Line")
    l.Visible = false
    l.Color = Color3.fromRGB(255,0,0)
    l.Thickness = 1
    l.Transparency = 1
    return l
end


---- fag glow

-- 🌈 RAINBOW FUNCTION
local function GetRainbowColor()
    local t = tick() * 2 -- speed (change 2 to faster/slower)
    return Color3.fromHSV((t % 1), 1, 1)
end



--================ fag / rainbow glow =================--





--================ SKELETON =================--
local function DrawSkeleton(plr)
    repeat task.wait() until plr.Character and plr.Character:FindFirstChild("Humanoid")
    local limbs = {
        Head_UpperTorso = DrawLine(),
        UpperTorso_LowerTorso = DrawLine(),
        UpperTorso_LeftUpperArm = DrawLine(),
        LeftUpperArm_LeftLowerArm = DrawLine(),
        LeftLowerArm_LeftHand = DrawLine(),
        UpperTorso_RightUpperArm = DrawLine(),
        RightUpperArm_RightLowerArm = DrawLine(),
        RightLowerArm_RightHand = DrawLine(),
        LowerTorso_LeftUpperLeg = DrawLine(),
        LeftUpperLeg_LeftLowerLeg = DrawLine(),
        LeftLowerLeg_LeftFoot = DrawLine(),
        LowerTorso_RightUpperLeg = DrawLine(),
        RightUpperLeg_RightLowerLeg = DrawLine(),
        RightLowerLeg_RightFoot = DrawLine(),
    }

    local function Visibility(state)
        for _, v in pairs(limbs) do
            v.Visible = state and SkeletonEnabled
        end
    end

    RunService.RenderStepped:Connect(function()
        if not plr.Character or not plr.Character:FindFirstChild("HumanoidRootPart") then
            Visibility(false)
            return
        end
        local root, vis = Camera:WorldToViewportPoint(plr.Character.HumanoidRootPart.Position)
        if vis and root.Z > 0 and plr.Character.Humanoid.Health > 0 then
            if not SkeletonEnabled then Visibility(false) return end
            local H = Camera:WorldToViewportPoint(plr.Character.Head.Position)
            local UT = Camera:WorldToViewportPoint(plr.Character.UpperTorso.Position)
            local LT = Camera:WorldToViewportPoint(plr.Character.LowerTorso.Position)
            local LUA = Camera:WorldToViewportPoint(plr.Character.LeftUpperArm.Position)
            local LLA = Camera:WorldToViewportPoint(plr.Character.LeftLowerArm.Position)
            local LH = Camera:WorldToViewportPoint(plr.Character.LeftHand.Position)
            local RUA = Camera:WorldToViewportPoint(plr.Character.RightUpperArm.Position)
            local RLA = Camera:WorldToViewportPoint(plr.Character.RightLowerArm.Position)
            local RH = Camera:WorldToViewportPoint(plr.Character.RightHand.Position)
            local LUL = Camera:WorldToViewportPoint(plr.Character.LeftUpperLeg.Position)
            local LLL = Camera:WorldToViewportPoint(plr.Character.LeftLowerLeg.Position)
            local LF = Camera:WorldToViewportPoint(plr.Character.LeftFoot.Position)
            local RUL = Camera:WorldToViewportPoint(plr.Character.RightUpperLeg.Position)
            local RLL = Camera:WorldToViewportPoint(plr.Character.RightLowerLeg.Position)
            local RF = Camera:WorldToViewportPoint(plr.Character.RightFoot.Position)

            limbs.Head_UpperTorso.From = Vector2.new(H.X,H.Y)
            limbs.Head_UpperTorso.To = Vector2.new(UT.X,UT.Y)
            limbs.UpperTorso_LowerTorso.From = Vector2.new(UT.X,UT.Y)
            limbs.UpperTorso_LowerTorso.To = Vector2.new(LT.X,LT.Y)
            limbs.UpperTorso_LeftUpperArm.From = Vector2.new(UT.X,UT.Y)
            limbs.UpperTorso_LeftUpperArm.To = Vector2.new(LUA.X,LUA.Y)
            limbs.LeftUpperArm_LeftLowerArm.From = Vector2.new(LUA.X,LUA.Y)
            limbs.LeftUpperArm_LeftLowerArm.To = Vector2.new(LLA.X,LLA.Y)
            limbs.LeftLowerArm_LeftHand.From = Vector2.new(LLA.X,LLA.Y)
            limbs.LeftLowerArm_LeftHand.To = Vector2.new(LH.X,LH.Y)
            limbs.UpperTorso_RightUpperArm.From = Vector2.new(UT.X,UT.Y)
            limbs.UpperTorso_RightUpperArm.To = Vector2.new(RUA.X,RUA.Y)
            limbs.RightUpperArm_RightLowerArm.From = Vector2.new(RUA.X,RUA.Y)
            limbs.RightUpperArm_RightLowerArm.To = Vector2.new(RLA.X,RLA.Y)
            limbs.RightLowerArm_RightHand.From = Vector2.new(RLA.X,RLA.Y)
            limbs.RightLowerArm_RightHand.To = Vector2.new(RH.X,RH.Y)
            limbs.LowerTorso_LeftUpperLeg.From = Vector2.new(LT.X,LT.Y)
            limbs.LowerTorso_LeftUpperLeg.To = Vector2.new(LUL.X,LUL.Y)
            limbs.LeftUpperLeg_LeftLowerLeg.From = Vector2.new(LUL.X,LUL.Y)
            limbs.LeftUpperLeg_LeftLowerLeg.To = Vector2.new(LLL.X,LLL.Y)
            limbs.LeftLowerLeg_LeftFoot.From = Vector2.new(LLL.X,LLL.Y)
            limbs.LeftLowerLeg_LeftFoot.To = Vector2.new(LF.X,LF.Y)
            limbs.LowerTorso_RightUpperLeg.From = Vector2.new(LT.X,LT.Y)
            limbs.LowerTorso_RightUpperLeg.To = Vector2.new(RUL.X,RUL.Y)
            limbs.RightUpperLeg_RightLowerLeg.From = Vector2.new(RUL.X,RUL.Y)
            limbs.RightUpperLeg_RightLowerLeg.To = Vector2.new(RLL.X,RLL.Y)
            limbs.RightLowerLeg_RightFoot.From = Vector2.new(RLL.X,RLL.Y)
            limbs.RightLowerLeg_RightFoot.To = Vector2.new(RF.X,RF.Y)

            Visibility(true)
        else
            Visibility(false)
        end
    end)
end


--================ GLOW =================--

-- Function to update all existing outline colors
local function UpdateAllOutlineColors()
    for _, plr in pairs(Players:GetPlayers()) do
        if plr.Character then
            local highlight = plr.Character:FindFirstChild("ESP_Outline")
            if highlight then
                if RainbowOutline then
                    local rainbowColor = GetRainbowColor()
                    highlight.OutlineColor = rainbowColor
                    if OutlineFill then
                        highlight.FillColor = rainbowColor
                    end
                else
                    if plr.Team == Player.Team then
                        local teamColor = Color3.fromRGB(0,255,0)
                        highlight.OutlineColor = teamColor
                        if OutlineFill then
                            highlight.FillColor = teamColor
                        end
                    else
                        highlight.OutlineColor = OutlineColor
                        if OutlineFill then
                            highlight.FillColor = OutlineColor
                        end
                    end
                end
            end
        end
    end
end

local function CreateOutline(plr)
    local highlight = Instance.new("Highlight")
    highlight.Name = "ESP_Outline"
    highlight.FillTransparency = OutlineFill and 0.3 or 1
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

    local function Apply()
        if plr.Character then
            highlight.Parent = plr.Character
            highlight.Adornee = plr.Character
        end
    end

    Apply()
    plr.CharacterAdded:Connect(function()
        task.wait(0.5)
        Apply()
    end)

    RunService.RenderStepped:Connect(function()
        if not plr.Character then return end

        if not OutlineEnabled then
            highlight.Enabled = false
            return
        end

        highlight.Enabled = true

        -- Update fill transparency
        highlight.FillTransparency = OutlineFill and 0.3 or 1

        -- 🌈 FIXED COLOR LOGIC
        if RainbowOutline then
            highlight.OutlineColor = GetRainbowColor()
            if OutlineFill then
                highlight.FillColor = GetRainbowColor()
            end
        else
            if plr.Team == Player.Team then
                highlight.OutlineColor = Color3.fromRGB(0,255,0)
                if OutlineFill then
                    highlight.FillColor = Color3.fromRGB(0,255,0)
                end
            else
                highlight.OutlineColor = OutlineColor
                if OutlineFill then
                    highlight.FillColor = OutlineColor
                end
            end
        end
    end)
end


--================ NEW 3D BOX ESP =================--
local function DrawBox(plr)
    local lines = {}
    
    -- 12 lines for box
    for i = 1, 12 do
        local l = Drawing.new("Line")
        l.Visible = false
        l.Color = Color3.fromRGB(255, 0, 0)
        l.Thickness = 1
        l.Transparency = 1
        lines[i] = l
    end

    local function Visibility(state)
        for _, l in pairs(lines) do
            l.Visible = state and BoxEnabled
        end
    end

    RunService.RenderStepped:Connect(function()
        if not BoxEnabled or not Box3DEnabled then
            Visibility(false)
            return
        end

        if not plr.Character or not plr.Character:FindFirstChild("HumanoidRootPart") then
            Visibility(false)
            return
        end

        local char = plr.Character
        local hrp = char.HumanoidRootPart
        local size = char:GetExtentsSize()
        local cf = hrp.CFrame

        local corners = {
            cf * CFrame.new(-size.X/2,  size.Y/2, -size.Z/2),
            cf * CFrame.new( size.X/2,  size.Y/2, -size.Z/2),
            cf * CFrame.new(-size.X/2, -size.Y/2, -size.Z/2),
            cf * CFrame.new( size.X/2, -size.Y/2, -size.Z/2),

            cf * CFrame.new(-size.X/2,  size.Y/2,  size.Z/2),
            cf * CFrame.new( size.X/2,  size.Y/2,  size.Z/2),
            cf * CFrame.new(-size.X/2, -size.Y/2,  size.Z/2),
            cf * CFrame.new( size.X/2, -size.Y/2,  size.Z/2),
        }

        local pts = {}
        for i, v in pairs(corners) do
            local p, vis = Camera:WorldToViewportPoint(v.Position)
            if not vis or p.Z < 0 then
                Visibility(false)
                return
            end
            pts[i] = Vector2.new(p.X, p.Y)
        end

        -- front
        lines[1].From, lines[1].To = pts[1], pts[2]
        lines[2].From, lines[2].To = pts[2], pts[4]
        lines[3].From, lines[3].To = pts[4], pts[3]
        lines[4].From, lines[4].To = pts[3], pts[1]

        -- back
        lines[5].From, lines[5].To = pts[5], pts[6]
        lines[6].From, lines[6].To = pts[6], pts[8]
        lines[7].From, lines[7].To = pts[8], pts[7]
        lines[8].From, lines[8].To = pts[7], pts[5]

        -- connections
        lines[9].From, lines[9].To = pts[1], pts[5]
        lines[10].From, lines[10].To = pts[2], pts[6]
        lines[11].From, lines[11].To = pts[3], pts[7]
        lines[12].From, lines[12].To = pts[4], pts[8]

        Visibility(true)
    end)
end
--================ RADAR =================--
local RadarDots = {}
local RadarBackground
local RadarBorder
local LocalPlayerDot
local RadarInfo = {
    Position = Vector2.new(200,200),
    Radius = 100,
    Scale = 1,
    RadarBack = Color3.fromRGB(10,10,10),
    RadarBorder = Color3.fromRGB(75,75,75),
    LocalPlayerDot = Color3.fromRGB(255,255,255),
    PlayerDot = Color3.fromRGB(60,170,255),
    Team = Color3.fromRGB(0,255,0),
    Enemy = Color3.fromRGB(255,0,0),
    Health_Color = false,
    Team_Check = true
}

local function CreateCircle(Transparency, Color, Radius, Filled, Thickness)
    local c = Drawing.new("Circle")
    c.Transparency = Transparency
    c.Color = Color
    c.Visible = false
    c.Thickness = Thickness
    c.Position = Vector2.new(0,0)
    c.Radius = Radius
    c.Filled = Filled
    return c
end

local function CreateSquare(Transparency, Color, Size, Filled, Thickness)
    local s = Drawing.new("Square")
    s.Transparency = Transparency
    s.Color = Color
    s.Visible = false
    s.Thickness = Thickness
    s.Position = Vector2.new(0,0)
    s.Size = Size
    s.Filled = Filled
    return s
end

local function CreateLocalDot()
    local d = Drawing.new("Triangle")
    d.Visible = true
    d.Filled = true
    d.Thickness = 1
    d.Color = RadarInfo.LocalPlayerDot
    d.PointA = RadarInfo.Position + Vector2.new(0,-6)
    d.PointB = RadarInfo.Position + Vector2.new(-3,6)
    d.PointC = RadarInfo.Position + Vector2.new(3,6)
    return d
end

local function GetRelative(pos)
    local char = Player.Character
    if char and char.PrimaryPart then
        local pmpart = char.PrimaryPart
        local camerapos = Vector3.new(Camera.CFrame.Position.X, pmpart.Position.Y, Camera.CFrame.Position.Z)
        local newcf = CFrame.new(pmpart.Position, camerapos)
        local r = newcf:PointToObjectSpace(pos)
        return r.X, r.Z
    end
    return 0,0
end

local function PlaceDot(plr)
    local dot = Drawing.new("Circle")
    dot.Visible = true
    dot.Filled = true
    dot.Color = RadarInfo.PlayerDot
    dot.Radius = 3
    RadarDots[plr] = dot
    RunService.RenderStepped:Connect(function()
        if not RadarEnabled then dot.Visible = false return end
        local char = plr.Character
        if char and char.PrimaryPart and char:FindFirstChildOfClass("Humanoid") and char:FindFirstChildOfClass("Humanoid").Health > 0 then
            local relx, rely = GetRelative(char.PrimaryPart.Position)
            local newpos = RadarInfo.Position - Vector2.new(relx * RadarInfo.Scale, rely * RadarInfo.Scale)
            if (newpos - RadarInfo.Position).magnitude > RadarInfo.Radius-2 then
                local dist = (RadarInfo.Position - newpos).magnitude
                local calc = (RadarInfo.Position - newpos).unit * (dist - RadarInfo.Radius)
                newpos = Vector2.new(newpos.X+calc.X,newpos.Y+calc.Y)
                dot.Radius = 2
            else
                dot.Radius = 3
            end
            dot.Position = newpos
            dot.Color = (RadarInfo.Team_Check and plr.TeamColor == Player.TeamColor) and RadarInfo.Team or RadarInfo.Enemy
            dot.Visible = true
        else
            dot.Visible = false
        end
    end)
end

local function InitRadar()
    if RadarBackground then return end
    
    -- Check if square radar is enabled
    local isSquare = _G.RadarSettings and _G.RadarSettings.Square or false
    
    if isSquare then
        local size = Vector2.new(RadarInfo.Radius * 2, RadarInfo.Radius * 2)
        local position = RadarInfo.Position - Vector2.new(RadarInfo.Radius, RadarInfo.Radius) -- Center the square
        RadarBackground = CreateSquare(0.9, RadarInfo.RadarBack, size, true, 1)
        RadarBorder = CreateSquare(0.75, RadarInfo.RadarBorder, size, false, 3)
        RadarBackground.Position = position
        RadarBorder.Position = position
    else
        RadarBackground = CreateCircle(0.9, RadarInfo.RadarBack, RadarInfo.Radius, true, 1)
        RadarBorder = CreateCircle(0.75, RadarInfo.RadarBorder, RadarInfo.Radius, false, 3)
    end
    LocalPlayerDot = CreateLocalDot()
    RadarBackground.Visible = true
    RadarBorder.Visible = true
    for _,plr in pairs(Players:GetPlayers()) do
        if plr ~= Player then
            PlaceDot(plr)
        end
    end
    Players.PlayerAdded:Connect(function(plr)
        if plr ~= Player then
            PlaceDot(plr)
        end
    end)
    -- Update radar each frame
    RunService.RenderStepped:Connect(function()
        if not RadarEnabled then
            RadarBackground.Visible = false
            RadarBorder.Visible = false
            LocalPlayerDot.Visible = false
            for _,d in pairs(RadarDots) do d.Visible=false end
            return
        end
        RadarBackground.Visible = true
        RadarBorder.Visible = true
        LocalPlayerDot.Visible = true
        
        -- Update position for both circle and square radar
        if RadarBackground then
            RadarBackground.Position = RadarInfo.Position
        end
        if RadarBorder then
            RadarBorder.Position = RadarInfo.Position
        end
        LocalPlayerDot.PointA = RadarInfo.Position + Vector2.new(0,-6)
        LocalPlayerDot.PointB = RadarInfo.Position + Vector2.new(-3,6)
        LocalPlayerDot.PointC = RadarInfo.Position + Vector2.new(3,6)
    end)
end

--================ MAKE RADAR DRAGGABLE =================--
local dragging = false
local offset = Vector2.new()
UIS.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        local mouse = UIS:GetMouseLocation()
        local isSquare = _G.RadarSettings and _G.RadarSettings.Square or false
        
        -- Check if click is within radar bounds
        local clickInBounds
        if isSquare then
            -- Square bounds check
            local squarePos = RadarInfo.Position - Vector2.new(RadarInfo.Radius, RadarInfo.Radius)
            local squareSize = Vector2.new(RadarInfo.Radius * 2, RadarInfo.Radius * 2)
            clickInBounds = mouse.X >= squarePos.X and mouse.X <= squarePos.X + squareSize.X and
                           mouse.Y >= squarePos.Y and mouse.Y <= squarePos.Y + squareSize.Y
        else
            -- Circle bounds check
            clickInBounds = (mouse - RadarInfo.Position).magnitude <= RadarInfo.Radius
        end
        
        if clickInBounds then
            dragging = true
            offset = RadarInfo.Position - mouse
        end
    end
end)
UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        RadarInfo.Position = UIS:GetMouseLocation() + offset
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

--================ OOF ARROWS =================--
local DistFromCenter = 80
local TriangleHeight = 16
local TriangleWidth = 16
local TriangleFilled = true
local TriangleColor = Color3.fromRGB(255,255,255)

local function ShowArrow(PLAYER)
    local Arrow = Drawing.new("Triangle")
    Arrow.Visible = false
    Arrow.Filled = TriangleFilled
    Arrow.Thickness = 1
    Arrow.Color = TriangleColor

    RunService.RenderStepped:Connect(function()
        if not OofArrowsEnabled then Arrow.Visible = false return end
        if PLAYER and PLAYER.Character and PLAYER.Character.PrimaryPart and Player.Character.PrimaryPart then
            local _,vis = Camera:WorldToViewportPoint(PLAYER.Character.PrimaryPart.Position)
            if not vis then
                local screenCenter = Camera.ViewportSize/2
                local rel = PLAYER.Character.PrimaryPart.Position - Player.Character.PrimaryPart.Position
                local dir = Vector2.new(rel.X, rel.Z)
                if dir.Magnitude ~= 0 then dir = dir.Unit end
                -- Base of the arrow
                local base = dir * DistFromCenter
                local side = Vector2.new(-dir.Y, dir.X) * (TriangleWidth/2)
                local tip = dir * (DistFromCenter + TriangleHeight)
                
                Arrow.PointA = screenCenter + base + side
                Arrow.PointB = screenCenter + base - side
                Arrow.PointC = screenCenter + tip

                Arrow.Visible = true
            else
                Arrow.Visible = false
            end
        else
            Arrow.Visible = false
        end
    end)
end


--================ LOOK LINE ESP =================--
local LookLineSettings = {
    Color = Color3.fromRGB(255, 203, 138),
    Thickness = 1,
    Transparency = 1,
    AutoThickness = true,
    Length = 15,
    Smoothness = 0.2
}

--================ LOOK LINE ESP =================--
local LookLineSettings = {
    Color = Color3.fromRGB(255, 203, 138),
    Thickness = 1,
    Transparency = 1,
    AutoThickness = true,
    Length = 15,
    Smoothness = 0.2
}

local function DrawLookLine(plr)
    local line = Drawing.new("Line")
    line.Visible = false
    line.Color = LookLineSettings.Color
    line.Thickness = LookLineSettings.Thickness

    local cone = Drawing.new("Triangle")
    cone.Visible = false
    cone.Filled = true
    cone.Color = LookLineSettings.Color

    RunService.RenderStepped:Connect(function()
        if not LookLineEnabled then
            line.Visible = false
            cone.Visible = false
            return
        end

        if not plr.Character 
        or not plr.Character:FindFirstChild("Head")
        or not plr.Character:FindFirstChild("HumanoidRootPart")
        or not plr.Character:FindFirstChild("Humanoid")
        or plr.Character.Humanoid.Health <= 0 then
            line.Visible = false
            cone.Visible = false
            return
        end

        local head = plr.Character.Head
        local headpos, onScreen = Camera:WorldToViewportPoint(head.Position)

        if not onScreen then
            line.Visible = false
            cone.Visible = false
            return
        end

        local dist = (Player.Character.HumanoidRootPart.Position - plr.Character.HumanoidRootPart.Position).Magnitude

        if LookLineSettings.AutoThickness then
            line.Thickness = math.clamp(1/dist * 100, 0.1, 3)
        else
            line.Thickness = LookLineSettings.Thickness
        end

        line.From = Vector2.new(headpos.X, headpos.Y)

        local offset = CFrame.new(0, 0, -LookLineSettings.Length)
        local found = false
        local finalPos

        for i = 1, 50 do
            local cf = head.CFrame:ToWorldSpace(offset)
            local pos, vis = Camera:WorldToViewportPoint(cf.Position)

            if vis then
                finalPos = cf.Position
                line.To = Vector2.new(pos.X, pos.Y)
                line.Visible = true
                found = true
                break
            end

            offset = offset * CFrame.new(0, 0, LookLineSettings.Smoothness)
        end

        if not found then
            line.Visible = false
            cone.Visible = false
            return
        end

        -- 🔺 FIXED AIM CONE
        local tipPos, vis = Camera:WorldToViewportPoint(finalPos)
        if vis then
            local from = line.From
            local to = Vector2.new(tipPos.X, tipPos.Y)
            local dir = (to - from)

            if dir.Magnitude > 0 then
                dir = dir.Unit
            end

            -- 🔥 distance-scaled cone (FIX)
            local coneLength = math.clamp(dist * 0.02, 6, 20)
            local coneWidth = coneLength * 0.5

            local perp = Vector2.new(-dir.Y, dir.X)

            cone.PointA = to
            cone.PointB = to - dir * coneLength + perp * coneWidth
            cone.PointC = to - dir * coneLength - perp * coneWidth
            cone.Visible = true
        else
            cone.Visible = false
        end
    end)
end

------------========= 2d box nih ====---
local function Draw2DBox(plr)
    local box = Drawing.new("Square")
    box.Visible = false
    box.Color = Color3.fromRGB(255,0,0)
    box.Thickness = 1
    box.Filled = false

    RunService.RenderStepped:Connect(function()
        if not BoxEnabled or not Box2DEnabled then
            box.Visible = false
            return
        end

        if not plr.Character or not plr.Character:FindFirstChild("HumanoidRootPart") then
            box.Visible = false
            return
        end

        local root, vis = Camera:WorldToViewportPoint(plr.Character.HumanoidRootPart.Position)
        if not vis then
            box.Visible = false
            return
        end

        local head = Camera:WorldToViewportPoint(plr.Character.Head.Position)
        local leg = Camera:WorldToViewportPoint(plr.Character.HumanoidRootPart.Position - Vector3.new(0,3,0))

        local height = math.abs(head.Y - leg.Y)
        local width = height / 2

        box.Size = Vector2.new(width, height)
        box.Position = Vector2.new(root.X - width/2, root.Y - height/2)

        box.Visible = true
    end)
end
--================ UI =================--
local function makeDraggable(frame, dragBar)
    local dragging, dragStart, startPos
    dragBar.InputBegan:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 then
            dragging=true dragStart=i.Position startPos=frame.Position
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if dragging and i.UserInputType==Enum.UserInputType.MouseMovement then
            local delta=i.Position-dragStart
            frame.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+delta.X,startPos.Y.Scale,startPos.Y.Offset+delta.Y)
        end
    end)
    dragBar.InputEnded:Connect(function() dragging=false end)
end

local function createWindow(title,pos)
    local frame=Instance.new("Frame",gui)
    frame.Size=UDim2.new(0,220,0,330)
    frame.Position=pos
    frame.BackgroundColor3=Color3.fromRGB(18,18,18)
    local top=Instance.new("TextLabel",frame)
    top.Size=UDim2.new(1,0,0,22)
    top.BackgroundColor3=Color3.fromRGB(25,25,25)
    top.Text=title
    top.TextColor3=Color3.fromRGB(200,150,255)
    makeDraggable(frame,top)
    return frame
end

-----------------------------tracers

--================ TRACERS =================--
local function DrawTracer(plr)
    local line = Drawing.new("Line")
    line.Visible = false
    line.Thickness = 1
    line.Transparency = 1

    RunService.RenderStepped:Connect(function()
        if not TracersEnabled then
            line.Visible = false
            return
        end

        if not plr.Character 
        or not plr.Character:FindFirstChild("HumanoidRootPart")
        or not plr.Character:FindFirstChild("Humanoid")
        or plr.Character.Humanoid.Health <= 0 then
            line.Visible = false
            return
        end

        local hrp = plr.Character.HumanoidRootPart
        local pos, vis = Camera:WorldToViewportPoint(hrp.Position)

        if not vis or pos.Z < 0 then
            line.Visible = false
            return
        end

        local to = Vector2.new(pos.X, pos.Y)
        local from

        -- ð INDIVIDUAL TRACER TOGGLES
        if TracerTop then
            from = Vector2.new(Camera.ViewportSize.X/2, 0)
        elseif TracerMiddle then
            from = Camera.ViewportSize / 2
        elseif TracerBottom then
            from = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y)
        elseif TracerMouse then
            from = UIS:GetMouseLocation() - Vector2.new(0,36)
        else
            -- Default to Bottom if no tracer is selected
            from = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y)
        end

        -- 🎨 COLORS
        if RainbowOutline then
            line.Color = GetRainbowColor()
        else
            if plr.Team == Player.Team then
                line.Color = Color3.fromRGB(0,255,0)
            else
                line.Color = Color3.fromRGB(255,0,0)
            end
        end

        -- 📏 DISTANCE THICKNESS
        local dist = (Camera.CFrame.Position - hrp.Position).Magnitude
        line.Thickness = math.clamp(300 / dist, 0.5, 2)

        line.From = from
        line.To = to
        line.Visible = true
    end)
end





-----------------#############name esp
local function DrawNameESP(plr)
    local text = Drawing.new("Text")
    text.Visible = false
    text.Center = true
    text.Outline = true
    text.Font = 2
    text.Color = Color3.fromRGB(255,255,255)

    RunService.RenderStepped:Connect(function()
        if not NameESPEnabled then
            text.Visible = false
            return
        end

        local char = plr.Character
        if not char or not char:FindFirstChild("HumanoidRootPart") then
            text.Visible = false
            return
        end

        local hrp = char.HumanoidRootPart
        local size = char:GetExtentsSize()
        local cf = hrp.CFrame

        -- 🔥 TOP OF 3D BOX
        local topWorld = (cf * CFrame.new(0, size.Y/2, 0)).Position
        local topPos, vis = Camera:WorldToViewportPoint(topWorld)

        if not vis then
            text.Visible = false
            return
        end

        -- 🔥 DISTANCE SCALING (FIXED SMALL)
        local dist = (Camera.CFrame.Position - hrp.Position).Magnitude
        local scale = math.clamp(200 / dist, 0.5, 1.2)

        text.Size = 11 * scale

        -- 🔥 POSITION (SLIGHTLY ABOVE BOX)
        text.Position = Vector2.new(
            topPos.X,
            topPos.Y - (8 * scale)
        )

        text.Text = plr.Name
        text.Visible = true
    end)
end


local function createToggle(parent,text,y,callback,hasMenu)
    local label=Instance.new("TextLabel",parent)
    label.Position=UDim2.new(0,8,0,y)
    label.Size=UDim2.new(1,-60,0,18)
    label.Text=text
    label.TextColor3=Color3.new(1,1,1)
    label.BackgroundTransparency=1

    local toggle=Instance.new("Frame",parent)
    toggle.Size=UDim2.new(0,26,0,12)
    toggle.Position=UDim2.new(1,-32,0,y+3)
    toggle.BackgroundColor3=Color3.fromRGB(40,40,40)

    local dot=Instance.new("Frame",toggle)
    dot.Size=UDim2.new(0,12,0,12)
    local state=true
    dot.Position=UDim2.new(1,-12,0,0)
    dot.BackgroundColor3=Color3.fromRGB(170,100,255)

    toggle.InputBegan:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 then
            state = not state
            dot.Position = state and UDim2.new(1,-12,0,0) or UDim2.new(0,0,0,0)
            dot.BackgroundColor3 = state and Color3.fromRGB(170,100,255) or Color3.fromRGB(120,120,120)
            callback(state)
        end
    end)

    --================ THREE DOT MENU =================--
    if hasMenu then
        local dots = Instance.new("TextButton", parent)
        dots.Size = UDim2.new(0,20,0,18)
        dots.Position = UDim2.new(1,-55,0,y)
        dots.Text = "⋯"
        dots.BackgroundTransparency = 1
        dots.TextColor3 = Color3.new(1,1,1)

local menu = Instance.new("Frame", parent)

        menu.Name = text .. "_Menu" -- 🔥 THIS FIXES EVERYTHING
        menu.Size = UDim2.new(0,150,0,60)
        menu.Position = UDim2.new(1,5,0,y)
        menu.BackgroundColor3 = Color3.fromRGB(20,20,20)
        menu.Visible = false

        local sliderLabel = Instance.new("TextLabel", menu)
        sliderLabel.Size = UDim2.new(1,0,0,20)
        sliderLabel.Text = "Length"
        sliderLabel.TextColor3 = Color3.new(1,1,1)
        sliderLabel.BackgroundTransparency = 1

        local slider = Instance.new("Frame", menu)
        slider.Size = UDim2.new(1,-10,0,10)
        slider.Position = UDim2.new(0,5,0,25)
        slider.BackgroundColor3 = Color3.fromRGB(50,50,50)

        local fill = Instance.new("Frame", slider)
        fill.Size = UDim2.new(LookLineSettings.Length/100,0,1,0)
        fill.BackgroundColor3 = Color3.fromRGB(170,100,255)

        local dragging = false

        slider.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging = true
            end
        end)

        UIS.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging = false
            end
        end)

        UIS.InputChanged:Connect(function(input)
            if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
                local percent = math.clamp(
                    (input.Position.X - slider.AbsolutePosition.X) / slider.AbsoluteSize.X,
                    0,1
                )
                fill.Size = UDim2.new(percent,0,1,0)
                LookLineSettings.Length = math.floor(percent * 100)
            end
        end)

        dots.MouseButton1Click:Connect(function()
            menu.Visible = not menu.Visible
        end)
    end
end

--================ WINDOWS =================--
local win2 = createWindow("Visuals",UDim2.new(0.45,0,0.32,0))
local win3 = createWindow("Aimbot",UDim2.new(0.02,0,0.32,0))
local win4 = createWindow("Misc",UDim2.new(0.25,0,0.32,0))
local function getMenuByName(parent, name)
    for _, v in ipairs(parent:GetChildren()) do
        if v:IsA("Frame") and v.Name == name .. "_Menu" then
            return v
        end
    end
end

createToggle(win2,"Skeleton",30,function(v) SkeletonEnabled=v end)
createToggle(win2,"Outline",180,function(v)
    OutlineEnabled = v
end,true) -- true = has menu

-- Add fill and color options inside Outline menu
do
    local parent = win2
    local y = 180
    -- find the last created menu (belongs to Outline)
    local menu
    for _, child in ipairs(parent:GetChildren()) do
        if child:IsA("Frame") and child.Position.Y.Offset == y + 0 and child.Size == UDim2.new(0,150,0,60) then
            menu = child
        end
    end

    if menu then
        -- destroy existing children
        for _, v in ipairs(menu:GetChildren()) do v:Destroy() end
        menu.Size = UDim2.new(0,150,0,80)

        -- add Rainbow toggle
        createToggle(menu,"Rainbow",5,function(v)
            RainbowOutline = v
        end)
        
        -- add Fill toggle
        createToggle(menu,"Fill",30,function(v)
            OutlineFill = v
        end)
        
        -- add Color Picker button
        local colorBtn = Instance.new("TextButton", menu)
        colorBtn.Size = UDim2.new(1,-10,0,20)
        colorBtn.Position = UDim2.new(0,5,0,55)
        colorBtn.Text = "Color: Red"
        colorBtn.BackgroundColor3 = OutlineColor
        colorBtn.TextColor3 = Color3.new(1,1,1)
        colorBtn.Font = Enum.Font.SourceSans
        colorBtn.TextSize = 12
        
        -- Store current color index globally
        local _currentColorIndex = 1

        colorBtn.MouseButton1Click:Connect(function()
            -- Simple color cycling
            local colors = {
                {name = "Red", color = Color3.fromRGB(255, 0, 0)},
                {name = "Blue", color = Color3.fromRGB(0, 0, 255)},
                {name = "Green", color = Color3.fromRGB(0, 255, 0)},
                {name = "Yellow", color = Color3.fromRGB(255, 255, 0)},
                {name = "Purple", color = Color3.fromRGB(255, 0, 255)},
                {name = "Orange", color = Color3.fromRGB(255, 165, 0)},
                {name = "White", color = Color3.fromRGB(255, 255, 255)},
                {name = "Black", color = Color3.fromRGB(0, 0, 0)}
            }
            
            -- Cycle to next color
            _currentColorIndex = (_currentColorIndex % #colors) + 1
            OutlineColor = colors[_currentColorIndex].color
            colorBtn.Text = "Color: " .. colors[_currentColorIndex].name
            colorBtn.BackgroundColor3 = OutlineColor
            
            -- Update all existing outline colors immediately
            UpdateAllOutlineColors()
        end)
    end
end
createToggle(win2,"Name ESP",155,function(v) NameESPEnabled=v end)

-- BOX WITH CLEAN 3 DOT MENU (2D + 3D, NO SLIDER)
local function createBoxToggle(parent, y)
    -- create main toggle WITH menu
    createToggle(parent, "Box", y, function(v) BoxEnabled=v end, true)

    -- find the LAST created menu (this belongs to Box)
    local menu
    for _, child in ipairs(parent:GetChildren()) do
        if child:IsA("Frame") and child.Size == UDim2.new(0,150,0,60) then
            menu = child
        end
    end

    if menu then
        -- 🔥 REMOVE EVERYTHING INSIDE (removes slider)
        for _, v in ipairs(menu:GetChildren()) do
            v:Destroy()
        end

        -- 🔥 resize for 2 toggles
        menu.Size = UDim2.new(0,150,0,60)

        -- ✅ 2D BOX TOGGLE
        createToggle(menu, "2D Box", 5, function(v)
            Box2DEnabled = v
        end)

        -- ✅ 3D BOX TOGGLE
        createToggle(menu, "3D Box", 30, function(v)
            Box3DEnabled = v
        end)
    end
end

-- USE IT HERE
createBoxToggle(win2, 55)

createToggle(win2,"Radar",80,function(v)
    RadarEnabled=v
    if v then InitRadar() end
end,true)

createToggle(win2,"Oof Arrows",105,function(v) OofArrowsEnabled=v end)

-- Add Radar menu with square option
do
    local menu = getMenuByName(win2, "Radar")
    
    if menu then
        -- Clear existing content
        for _, v in ipairs(menu:GetChildren()) do v:Destroy() end
        
        menu.Size = UDim2.new(0,150,0,40)
        
        -- Add Square Radar toggle
        createToggle(menu, "Square", 5, function(v)
            -- Store the preference
            if _G.RadarSettings == nil then
                _G.RadarSettings = {}
            end
            _G.RadarSettings.Square = v
            
            -- Recreate radar with new shape
            if RadarBackground then
                RadarBackground:Remove()
                RadarBackground = nil
            end
            if RadarBorder then
                RadarBorder:Remove()
                RadarBorder = nil
            end
            InitRadar()
        end)
    end
end

createToggle(win2,"Look Line",130,function(v) LookLineEnabled=v end,true)

createToggle(win2,"Tracers",205,function(v)
    TracersEnabled = v
end,true)

createToggle(win2,"FOV",230,function(v) FOVEnabled=v end)

-- Unload Button
local unloadBtn = Instance.new("TextButton", win2)
unloadBtn.Size = UDim2.new(0,200,0,25)
unloadBtn.Position = UDim2.new(0,10,0,260)
unloadBtn.Text = "Unload Script"
unloadBtn.BackgroundColor3 = Color3.fromRGB(180, 60, 60)
unloadBtn.TextColor3 = Color3.new(1,1,1)
unloadBtn.Font = Enum.Font.SourceSans
unloadBtn.TextSize = 14

unloadBtn.MouseButton1Click:Connect(function()
    -- Clean up all Drawing objects
    for _, drawing in pairs(Drawing.getObjects()) do
        if drawing and drawing.Remove then
            drawing:Remove()
        end
    end
    
    -- Clean up all Highlights
    for _, plr in pairs(Players:GetPlayers()) do
        if plr.Character then
            local highlight = plr.Character:FindFirstChild("ESP_Outline")
            if highlight then
                highlight:Destroy()
            end
        end
    end
    
    -- Clean up GUI
    if gui then
        gui:Destroy()
    end
    
    -- Stop all scripts
    for _, connection in pairs(getconnections(game:GetService("UserInputService").InputBegan)) do
        if connection then
            connection:Disconnect()
        end
    end
    
    for _, connection in pairs(getconnections(RunService.RenderStepped)) do
        if connection then
            connection:Disconnect()
        end
    end
    
    -- Clear script
    script:Destroy()
end)

--================ AIMBOT WINDOW =================--
createToggle(win3,"Auto Aim",30,function(v) AimbotEnabled=v end,true)

-- Add Auto Aim menu with keybind option
do
    local menu = getMenuByName(win3, "Auto Aim")
    
    if menu then
        -- Clear existing content
        for _, v in ipairs(menu:GetChildren()) do v:Destroy() end
        
        menu.Size = UDim2.new(0,150,0,80)
        
        -- Add keybind option
        createToggle(menu, "Right Click", 5, function(v)
            if v then
                AimbotKey = Enum.UserInputType.MouseButton2
            else
                AimbotKey = Enum.UserInputType.MouseButton1 -- Left click
            end
        end)
        
        -- Add Smoothness slider
        local smoothnessLabel = Instance.new("TextLabel", menu)
        smoothnessLabel.Size = UDim2.new(1,0,0,20)
        smoothnessLabel.Position = UDim2.new(0,0,0,30)
        smoothnessLabel.Text = "Smoothness"
        smoothnessLabel.TextColor3 = Color3.new(1,1,1)
        smoothnessLabel.BackgroundTransparency = 1
        
        local smoothnessSlider = Instance.new("Frame", menu)
        smoothnessSlider.Size = UDim2.new(1,-10,0,10)
        smoothnessSlider.Position = UDim2.new(0,5,0,55)
        smoothnessSlider.BackgroundColor3 = Color3.fromRGB(50,50,50)
        
        local smoothnessFill = Instance.new("Frame", smoothnessSlider)
        smoothnessFill.Size = UDim2.new(AimbotSmoothness,0,1,0)
        smoothnessFill.BackgroundColor3 = Color3.fromRGB(170,100,255)
        
        local smoothnessDragging = false
        
        smoothnessSlider.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                smoothnessDragging = true
            end
        end)
        
        UIS.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                smoothnessDragging = false
            end
        end)
        
        UIS.InputChanged:Connect(function(input)
            if smoothnessDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
                local percent = math.clamp(
                    (input.Position.X - smoothnessSlider.AbsolutePosition.X) / smoothnessSlider.AbsoluteSize.X,
                    0,1
                )
                smoothnessFill.Size = UDim2.new(percent,0,1,0)
                AimbotSmoothness = percent
            end
        end)
    end
end

--================ MISC WINDOW =================--
createToggle(win4,"Speed Hack",30,function(v) SpeedHackEnabled=v end,true)
createToggle(win4,"Spin Bot",55,function(v) SpinBotEnabled=v end,true)

-- Add Speed Hack menu with speed slider
do
    local menu = getMenuByName(win4, "Speed Hack")
    
    if menu then
        -- Clear existing content
        for _, v in ipairs(menu:GetChildren()) do v:Destroy() end
        
        menu.Size = UDim2.new(0,150,0,80)
        
        -- Add Speed slider
        local speedLabel = Instance.new("TextLabel", menu)
        speedLabel.Size = UDim2.new(1,0,0,20)
        speedLabel.Position = UDim2.new(0,0,0,30)
        speedLabel.Text = "Speed Multiplier"
        speedLabel.TextColor3 = Color3.new(1,1,1)
        speedLabel.BackgroundTransparency = 1
        
        local speedSlider = Instance.new("Frame", menu)
        speedSlider.Size = UDim2.new(1,-10,0,10)
        speedSlider.Position = UDim2.new(0,5,0,55)
        speedSlider.BackgroundColor3 = Color3.fromRGB(50,50,50)
        
        local speedFill = Instance.new("Frame", speedSlider)
        speedFill.Size = UDim2.new((SpeedMultiplier - 1) / 4,0,1,0) -- 1-5 range, so (1.5-1)/4 = 0.125
        speedFill.BackgroundColor3 = Color3.fromRGB(170,100,255)
        
        local speedDragging = false
        
        speedSlider.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                speedDragging = true
            end
        end)
        
        UIS.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                speedDragging = false
            end
        end)
        
        UIS.InputChanged:Connect(function(input)
            if speedDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
                local percent = math.clamp(
                    (input.Position.X - speedSlider.AbsolutePosition.X) / speedSlider.AbsoluteSize.X,
                    0,1
                )
                speedFill.Size = UDim2.new(percent,0,1,0)
                SpeedMultiplier = 1 + (percent * 4) -- 1-5 range
            end
        end)
    end
end

-- Add Spin Bot menu with speed slider
do
    local menu = getMenuByName(win4, "Spin Bot")
    
    if menu then
        -- Clear existing content
        for _, v in ipairs(menu:GetChildren()) do v:Destroy() end
        
        menu.Size = UDim2.new(0,150,0,80)
        
        -- Add Spin Speed slider
        local spinLabel = Instance.new("TextLabel", menu)
        spinLabel.Size = UDim2.new(1,0,0,20)
        spinLabel.Position = UDim2.new(0,0,0,30)
        spinLabel.Text = "Spin Speed"
        spinLabel.TextColor3 = Color3.new(1,1,1)
        spinLabel.BackgroundTransparency = 1
        
        local spinSlider = Instance.new("Frame", menu)
        spinSlider.Size = UDim2.new(1,-10,0,10)
        spinSlider.Position = UDim2.new(0,5,0,55)
        spinSlider.BackgroundColor3 = Color3.fromRGB(50,50,50)
        
        local spinFill = Instance.new("Frame", spinSlider)
        spinFill.Size = UDim2.new(SpinSpeed / 100,0,1,0) -- 0-100 range
        spinFill.BackgroundColor3 = Color3.fromRGB(170,100,255)
        
        local spinDragging = false
        
        spinSlider.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                spinDragging = true
            end
        end)
        
        UIS.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                spinDragging = false
            end
        end)
        
        UIS.InputChanged:Connect(function(input)
            if spinDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
                local percent = math.clamp(
                    (input.Position.X - spinSlider.AbsolutePosition.X) / spinSlider.AbsoluteSize.X,
                    0,1
                )
                spinFill.Size = UDim2.new(percent,0,1,0)
                SpinSpeed = percent * 100 -- 0-100 range
            end
        end)
    end
end

--================ SPEED HACK LOGIC =================--
local originalWalkSpeed = 16 -- Default Roblox walk speed
local originalJumpPower = 50 -- Default Roblox jump power

-- Speed hack loop
RunService.Heartbeat:Connect(function()
    if Player.Character and Player.Character:FindFirstChild("Humanoid") then
        local humanoid = Player.Character.Humanoid
        
        if SpeedHackEnabled then
            -- Apply speed multiplier
            humanoid.WalkSpeed = originalWalkSpeed * SpeedMultiplier
            humanoid.JumpPower = originalJumpPower * SpeedMultiplier
        else
            -- Restore original values
            humanoid.WalkSpeed = originalWalkSpeed
            humanoid.JumpPower = originalJumpPower
        end
    end
end)

--================ SPIN BOT LOGIC =================--
-- Spin bot loop
RunService.Heartbeat:Connect(function()
    if SpinBotEnabled and Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = Player.Character.HumanoidRootPart
        local currentAngle = hrp.Orientation.Y
        
        -- Calculate new angle (add spin speed)
        local newAngle = currentAngle + SpinSpeed
        
        -- Apply rotation
        hrp.CFrame = CFrame.new(hrp.Position) * CFrame.Angles(0, math.rad(newAngle), 0)
    end
end)

--================ AIMBOT LOGIC =================--
local function getClosestPlayer()
    local closest = nil
    local maxDistance = FOVSize -- Only check within FOV
    
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= Player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") and plr.Character:FindFirstChild("Humanoid") and plr.Character.Humanoid.Health > 0 then
            local targetPart = plr.Character:FindFirstChild(AimbotTarget)
            if not targetPart then
                targetPart = plr.Character:FindFirstChild("HumanoidRootPart")
            end
            
            local pos, vis = Camera:WorldToViewportPoint(targetPart.Position)
            
            if vis and pos.Z > 0 then
                local mousePos = UIS:GetMouseLocation()
                local distance = (Vector2.new(pos.X, pos.Y) - mousePos).Magnitude
                
                -- Check if player is within FOV
                if distance <= FOVSize and distance < maxDistance then
                    maxDistance = distance
                    closest = plr
                end
            end
        end
    end
    
    return closest
end

-- Smooth aimbot
local currentTarget = nil
local isAiming = false

-- Aimbot input handling
UIS.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.UserInputType == AimbotKey and AimbotEnabled then
        isAiming = true
    end
end)

UIS.InputEnded:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.UserInputType == AimbotKey then
        isAiming = false
        currentTarget = nil
    end
end)

-- Smooth aiming loop
RunService.RenderStepped:Connect(function()
    -- Update FOV circle
    if FOVEnabled then
        FOVCircle.Visible = true
        FOVCircle.Position = UIS:GetMouseLocation()
        FOVCircle.Radius = FOVSize
    else
        FOVCircle.Visible = false
    end
    
    -- Smooth aimbot logic
    if isAiming and AimbotEnabled then
        local target = getClosestPlayer()
        if target and target.Character then
            currentTarget = target
            
            local targetPart = target.Character:FindFirstChild(AimbotTarget)
            if not targetPart then
                targetPart = target.Character:FindFirstChild("HumanoidRootPart")
            end
            
            if targetPart then
                local currentLookAt = Camera.CFrame.LookVector
                local targetLookAt = (targetPart.Position - Camera.CFrame.Position).Unit
                
                -- Smooth interpolation
                local newLookAt = currentLookAt:Lerp(targetLookAt, AimbotSmoothness)
                Camera.CFrame = CFrame.new(Camera.CFrame.Position, Camera.CFrame.Position + newLookAt * 1000)
            end
        else
            currentTarget = nil
        end
    end
end)

do
    local menu = getMenuByName(win2, "Tracers")

    if menu then
        for _, v in ipairs(menu:GetChildren()) do v:Destroy() end

        menu.Size = UDim2.new(0,150,0,110)

        -- Create individual toggles for each tracer mode
        createToggle(menu, "Top", 5, function(v) 
            TracerTop = v
            -- Ensure only one tracer mode is active at a time
            if v then
                TracerMiddle = false
                TracerBottom = false
                TracerMouse = false
            end
        end)

        createToggle(menu, "Middle", 30, function(v) 
            TracerMiddle = v
            -- Ensure only one tracer mode is active at a time
            if v then
                TracerTop = false
                TracerBottom = false
                TracerMouse = false
            end
        end)

        createToggle(menu, "Bottom", 55, function(v) 
            TracerBottom = v
            -- Ensure only one tracer mode is active at a time
            if v then
                TracerTop = false
                TracerMiddle = false
                TracerMouse = false
            end
        end)

        createToggle(menu, "Mouse", 80, function(v) 
            TracerMouse = v
            -- Ensure only one tracer mode is active at a time
            if v then
                TracerTop = false
                TracerMiddle = false
                TracerBottom = false
            end
        end)
    end
end

--================ LOAD PLAYERS =================--
for _,v in pairs(Players:GetPlayers()) do
    if v~=Player then
    DrawSkeleton(v)
    DrawBox(v)
    ShowArrow(v)
    DrawLookLine(v)
    Draw2DBox(v)
    DrawNameESP(v)
    CreateOutline(v)
    DrawTracer(v)
    end
end

Players.PlayerAdded:Connect(function(v)
    if v~=Player then
    DrawSkeleton(v)
    DrawBox(v)
    ShowArrow(v)
    DrawLookLine(v)
    Draw2DBox(v)
    DrawNameESP(v)
    CreateOutline(v)
    DrawTracer(v)
    end
end)
--================ MENU TOGGLE =================--
UIS.InputBegan:Connect(function(input,gp)
    if gp then return end
    if input.KeyCode==Enum.KeyCode.Delete then
        MenuOpen = not MenuOpen
        for _,frame in pairs(gui:GetChildren()) do
            frame.Visible=MenuOpen
        end
    end
end)

-- Fix menu after respawn
Player.CharacterAdded:Connect(function()
    -- Ensure GUI parent is still valid
    if not gui.Parent then
        gui.Parent = Player.PlayerGui
    end
    -- Ensure menu visibility is maintained
    for _,frame in pairs(gui:GetChildren()) do
        frame.Visible=MenuOpen
    end
end)