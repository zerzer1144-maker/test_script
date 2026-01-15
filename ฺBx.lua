local _0x1a2b = {"HermanosRunning", "Players", "LocalPlayer", "RunService", "UserInputService", "CurrentCamera", "CoreGui", "PlayerGui", "Hermanos_GodAim", "ScreenGui", "FOV_Circle", "rbxassetid://3570695787", "ConfigFrame", "GothamBold", "UICorner", "UIPadding", "UIListLayout", "TextLabel", "TextButton", "SphereHandleAdornment", "Beam", "Attachment", "HumanoidRootPart", "Humanoid", "UpperTorso", "RenderStepped", "InputBegan", "RightControl"}
local _0x3c4d = function(a) return string.char(a + 1) end
local _0x5e6f = {SilentAim = true, SilentAimMode = "FOV", AimPart = "UpperTorso", AimRange = 3000, FOVRadius = 350, ShowFOV = true, TeamCheck = true, TriggerKey = Enum.KeyCode.X, Prediction = 0, TargetIndicator = true, ESP_Line = true, ToggleKey = Enum.KeyCode.RightControl}

if getgenv()[_0x1a2b[1]] then getgenv()[_0x1a2b[1]] = false; task.wait(0.2) end
getgenv()[_0x1a2b[1]] = true

local _0x7g8h = game:GetService(_0x1a2b[2])
local _0x9i0j = _0x7g8h[_0x1a2b[3]]
local _0x1k2l = game:GetService(_0x1a2b[4])
local _0x3m4n = game:GetService(_0x1a2b[5])
local _0x5o6p = workspace[_0x1a2b[6]]

local function _0x7q8r()
    if gethui then return gethui() end
    local _0x9s0t, _0x1u2v = pcall(function() return game:GetService(_0x1a2b[7]) end)
    if _0x9s0t and _0x1u2v then return _0x1u2v end
    return _0x9i0j:FindFirstChild(_0x1a2b[8])
end
local _0x3w4x = _0x7q8r()
getgenv().Settings = _0x5e6f

local _0x1y2z = {Target = nil, AimPoint = nil, UI_Visible = true}

if _0x3w4x:FindFirstChild(_0x1a2b[9]) then _0x3w4x[_0x1a2b[9]]:Destroy() end

local _0x3a4b = Instance.new(_0x1a2b[10])
_0x3a4b.Name = _0x1a2b[9]
_0x3a4b.Parent = _0x3w4x
_0x3a4b.ResetOnSpawn = false
_0x3a4b.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local _0x5c6d = Instance.new("ImageLabel")
_0x5c6d.Name = _0x1a2b[11]
_0x5c6d.Parent = _0x3a4b
_0x5c6d.Image = _0x1a2b[12]
_0x5c6d.BackgroundTransparency = 1
_0x5c6d.ImageColor3 = Color3.fromRGB(0, 255, 120)
_0x5c6d.ImageTransparency = 0.8
_0x5c6d.Visible = false

local _0x7e8f = Instance.new("Frame")
_0x7e8f.Name = _0x1a2b[13]
_0x7e8f.Size = UDim2.fromOffset(320, 380)
_0x7e8f.Position = UDim2.new(0.5, 0, 0.5, 0)
_0x7e8f.AnchorPoint = Vector2.new(0.5, 0.5)
_0x7e8f.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
_0x7e8f.BorderSizePixel = 0
_0x7e8f.Active = true
_0x7e8f.Draggable = true
_0x7e8f.Parent = _0x3a4b

local _0x9g0h = Instance.new(_0x1a2b[15])
_0x9g0h.CornerRadius = UDim.new(0, 15)
_0x9g0h.Parent = _0x7e8f

local _0x1i2j = Instance.new(_0x1a2b[16]); _0x1i2j.PaddingTop = UDim.new(0, 15); _0x1i2j.Parent = _0x7e8f
local _0x3k4l = Instance.new(_0x1a2b[17]); _0x3k4l.Parent = _0x7e8f; _0x3k4l.Padding = UDim.new(0, 10); _0x3k4l.HorizontalAlignment = Enum.HorizontalAlignment.Center; _0x3k4l.SortOrder = Enum.SortOrder.LayoutOrder

local _0x5m6n = Instance.new(_0x1a2b[18])
_0x5m6n.Text = "Hermanos : Raw Logic"
_0x5m6n.Font = Enum.Font[_0x1a2b[14]]
_0x5m6n.TextColor3 = Color3.fromRGB(255, 255, 255)
_0x5m6n.TextSize = 24
_0x5m6n.Size = UDim2.new(1, 0, 0, 40)
_0x5m6n.BackgroundTransparency = 1
_0x5m6n.Parent = _0x7e8f

local function _0x7o8p(_0x9q0r, _0x1s2t, _0x3u4v)
    local _0x5w6x = Instance.new(_0x1a2b[19])
    _0x5w6x.Name = _0x9q0r
    _0x5w6x.Size = UDim2.new(0.9, 0, 0, 45)
    _0x5w6x.LayoutOrder = _0x3u4v
    _0x5w6x.Font = Enum.Font[_0x1a2b[14]]
    _0x5w6x.TextSize = 16
    _0x5w6x.TextColor3 = Color3.fromRGB(255, 255, 255)
    _0x5w6x.AutoButtonColor = false
    _0x5w6x.Parent = _0x7e8f
    Instance.new(_0x1a2b[15], _0x5w6x).CornerRadius = UDim.new(0, 8)
    
    local function _0x7y8z()
        local _0x1a2b_val = _0x5e6f[_0x1s2t]
        if _0x1s2t == "SilentAimMode" then
            _0x5w6x.Text = "Mode: " .. _0x1a2b_val
            _0x5w6x.BackgroundColor3 = Color3.fromRGB(0, 180, 100)
        else
            _0x5w6x.Text = _0x9q0r .. " : " .. (_0x1a2b_val and "ON" or "OFF")
            _0x5w6x.BackgroundColor3 = _0x1a2b_val and Color3.fromRGB(0, 180, 100) or Color3.fromRGB(60, 60, 60)
        end
    end
    _0x7y8z()
    
    _0x5w6x.MouseButton1Click:Connect(function()
        if _0x1s2t == "SilentAimMode" then
            if _0x5e6f[_0x1s2t] == "FOV" then _0x5e6f[_0x1s2t] = "180"
            elseif _0x5e6f[_0x1s2t] == "180" then _0x5e6f[_0x1s2t] = "360"
            else _0x5e6f[_0x1s2t] = "FOV" end
        else _0x5e6f[_0x1s2t] = not _0x5e6f[_0x1s2t] end
        _0x7y8z()
    end)
end

_0x7o8p("Silent Aim", "SilentAim", 1)
_0x7o8p("Mode", "SilentAimMode", 2)
_0x7o8p("Team Check", "TeamCheck", 3)
_0x7o8p("Show Radius", "ShowFOV", 4)
_0x7o8p("Green Dome", "TargetIndicator", 5)
_0x7o8p("Red Line", "ESP_Line", 6)

local _0x1a2b_vis = {
    Dome = Instance.new(_0x1a2b[20]),
    Beam = Instance.new(_0x1a2b[21]),
    Att0 = Instance.new(_0x1a2b[22]),
    Att1 = Instance.new(_0x1a2b[22])
}
_0x1a2b_vis.Dome.Color3 = Color3.fromRGB(0, 255, 0); _0x1a2b_vis.Dome.Transparency = 0.5; _0x1a2b_vis.Dome.Radius = 4; _0x1a2b_vis.Dome.AlwaysOnTop = true; _0x1a2b_vis.Dome.ZIndex = 10
_0x1a2b_vis.Beam.Color = ColorSequence.new(Color3.fromRGB(255, 0, 0)); _0x1a2b_vis.Beam.Width0 = 0.2; _0x1a2b_vis.Beam.Width1 = 0.2; _0x1a2b_vis.Beam.Texture = "rbxassetid://446111271"; _0x1a2b_vis.Beam.Transparency = NumberSequence.new(0.1); _0x1a2b_vis.Beam.FaceCamera = true; _0x1a2b_vis.Beam.Attachment0 = _0x1a2b_vis.Att0; _0x1a2b_vis.Beam.Attachment1 = _0x1a2b_vis.Att1

task.spawn(function()
    while getgenv()[_0x1a2b[1]] do
        task.wait() 
        if not _0x5e6f.SilentAim then _0x1y2z.Target = nil; continue end

        local _0x3c4d_char = _0x9i0j.Character
        if not _0x3c4d_char then continue end
        local _0x5e6f_root = _0x3c4d_char:FindFirstChild(_0x1a2b[23])
        if not _0x5e6f_root then continue end

        local _0x7g8h_closest = nil
        local _0x9i0j_dist = math.huge 
        
        for _, _0x1k2l_plr in ipairs(_0x7g8h:GetPlayers()) do
            if _0x1k2l_plr ~= _0x9i0j and _0x1k2l_plr.Character then
                if _0x5e6f.TeamCheck and _0x1k2l_plr.Team == _0x9i0j.Team then continue end
                
                local _0x3m4n_eRoot = _0x1k2l_plr.Character:FindFirstChild(_0x1a2b[23])
                local _0x5o6p_eHum = _0x1k2l_plr.Character:FindFirstChild(_0x1a2b[24])
                
                if _0x3m4n_eRoot and _0x5o6p_eHum and _0x5o6p_eHum.Health > 0 then
                    local _0x7q8r_dist = (_0x5e6f_root.Position - _0x3m4n_eRoot.Position).Magnitude
                    if _0x7q8r_dist <= _0x5e6f.AimRange then
                        local _0x9s0t_screenPos, _0x1u2v_onScreen = _0x5o6p:WorldToViewportPoint(_0x3m4n_eRoot.Position)
                        local _0x3w4x_isValid = false
                        
                        if _0x5e6f.SilentAimMode == "360" then _0x3w4x_isValid = true 
                        elseif _0x5e6f.SilentAimMode == "FOV" and _0x1u2v_onScreen then _0x3w4x_isValid = true
                        elseif _0x5e6f.SilentAimMode == "180" then
                            local _0x1y2z_dir = (_0x3m4n_eRoot.Position - _0x5e6f_root.Position).Unit
                            if _0x1y2z_dir:Dot(_0x5e6f_root.CFrame.LookVector) > 0 then _0x3w4x_isValid = true end
                        end
                        
                        if _0x3w4x_isValid and _0x7q8r_dist < _0x9i0j_dist then
                            _0x9i0j_dist = _0x7q8r_dist
                            _0x7g8h_closest = _0x1k2l_plr
                        end
                    end
                end
            end
        end
        _0x1y2z.Target = _0x7g8h_closest
    end
end)

local _0x1v2w
_0x1v2w = _0x1k2l[_0x1a2b[25]]:Connect(function()
    if not getgenv()[_0x1a2b[1]] then 
        _0x1v2w:Disconnect(); if _0x3a4b then _0x3a4b:Destroy() end; return 
    end
    
    if _0x3a4b and _0x3a4b:FindFirstChild(_0x1a2b[11]) then
        local _0x3x4y = _0x3a4b[_0x1a2b[11]]
        if _0x5e6f.ShowFOV and _0x5e6f.SilentAimMode == "FOV" then
            local _0x5z6a = _0x3m4n:GetMouseLocation()
            _0x3x4y.Visible = true
            _0x3x4y.Size = UDim2.fromOffset(_0x5e6f.FOVRadius * 2, _0x5e6f.FOVRadius * 2)
            _0x3x4y.Position = UDim2.new(0, _0x5z6a.X - _0x5e6f.FOVRadius, 0, _0x5z6a.Y - _0x5e6f.FOVRadius)
        else _0x3x4y.Visible = false end
    end

    local _0x7b8c = _0x1y2z.Target
    local _0x9d0e = _0x9i0j.Character

    if _0x7b8c and _0x7b8c.Character and _0x7b8c.Character:FindFirstChild(_0x5e6f.AimPart) and _0x9d0e then
        local _0x1f2g = _0x7b8c.Character[_0x5e6f.AimPart]
        local _0x3h4i = _0x9d0e:FindFirstChild(_0x1a2b[23])
        
        if _0x3h4i then
            _0x1y2z.AimPoint = _0x1f2g.Position 

            if _0x5e6f.TargetIndicator then 
                _0x1a2b_vis.Dome.Adornee = _0x1f2g; _0x1a2b_vis.Dome.Parent = _0x1f2g; _0x1a2b_vis.Dome.Visible = true 
            else _0x1a2b_vis.Dome.Visible = false end

            if _0x5e6f.ESP_Line then 
                _0x1a2b_vis.Att0.Parent = _0x3h4i; _0x1a2b_vis.Att1.Parent = _0x1f2g; _0x1a2b_vis.Beam.Parent = _0x3h4i; _0x1a2b_vis.Beam.Enabled = true 
            else _0x1a2b_vis.Beam.Enabled = false end
            
            if _0x3m4n:IsKeyDown(_0x5e6f.TriggerKey) then
                 local _0x5j6k = Vector3.new(_0x1y2z.AimPoint.X, _0x3h4i.Position.Y, _0x1y2z.AimPoint.Z)
                 _0x3h4i.CFrame = CFrame.new(_0x3h4i.Position, _0x5j6k)
            end
            return
        end
    end
    _0x1y2z.AimPoint = nil; _0x1a2b_vis.Dome.Visible = false; _0x1a2b_vis.Beam.Enabled = false
end)

local _0x7l8m
_0x7l8m = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
    if not _0x5e6f.SilentAim or not _0x1y2z.AimPoint then return _0x7l8m(self, ...) end
    local _0x9n0o = getnamecallmethod()
    local _0x1p2q = {...}
    
    if _0x9n0o == "InvokeServer" or _0x9n0o == "FireServer" then
        if typeof(_0x1p2q[2]) == "Vector3" then 
            _0x1p2q[2] = _0x1y2z.AimPoint 
            return _0x7l8m(self, unpack(_0x1p2q))
        elseif typeof(_0x1p2q[1]) == "Vector3" then 
            _0x1p2q[1] = _0x1y2z.AimPoint 
            return _0x7l8m(self, unpack(_0x1p2q))
        elseif typeof(_0x1p2q[1]) == "CFrame" then 
            _0x1p2q[1] = CFrame.new(_0x1y2z.AimPoint) 
            return _0x7l8m(self, unpack(_0x1p2q)) 
        end
    end
    return _0x7l8m(self, ...)
end))

_0x3m4n.InputBegan:Connect(function(_0x3r4s, _0x5t6u)
    if not _0x5t6u and _0x3r4s.KeyCode == _0x5e6f.ToggleKey then
        _0x1y2z.UI_Visible = not _0x1y2z.UI_Visible
        _0x7e8f.Visible = _0x1y2z.UI_Visible
    end
end)