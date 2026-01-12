--[[ Obfuscated by Hermanos ]]--
local _0x1a2b3c = string.char
local _0x4d5e6f = table.concat
local _0x7g8h9i = function(_0xstr) local _0xout = {} for _0xi = 1, #_0xstr do _0xout[_0xi] = _0x1a2b3c(_0xstr:byte(_0xi) - 1) end return _0x4d5e6f(_0xout) end
local _0xDEC = function(_0xs) local _0xr = "" for _0xi = 1, #_0xs, 2 do _0xr = _0xr .. _0x1a2b3c(tonumber(_0xs:sub(_0xi, _0xi + 1), 16)) end return _0xr end

local _0xSVC = {
    _0xPLY = _0xDEC("506c6179657273"),
    _0xWRK = _0xDEC("776f726b7370616365"),
    _0xRUN = _0xDEC("52756e53657276696365"),
    _0xUIS = _0xDEC("55736572496e70757453657276696365"),
    _0xSTS = _0xDEC("5374617473"),
    _0xCOR = _0xDEC("436f7265477569"),
    _0xCHR = _0xDEC("4368617261637465724164646564"),
    _0xHRP = _0xDEC("48756d616e6f6964526f6f7450617274"),
    _0xHUM = _0xDEC("48756d616e6f6964"),
    _0xNET = _0xDEC("4e6574776f726b"),
    _0xPNG = _0xDEC("446174612050696e67"),
    _0xFIR = _0xDEC("4669726553657276657222"),
    _0xINV = _0xDEC("496e766f6b6553657276657222")
}

local _0xG = game
local _0xGS = _0xG.GetService
local _0xP = _0xGS(_0xG, _0xSVC._0xPLY)
local _0xLP = _0xP.LocalPlayer
local _0xCAM = _0xGS(_0xG, "Workspace").CurrentCamera
local _0xRS = _0xGS(_0xG, _0xSVC._0xRUN)
local _0xUI = _0xGS(_0xG, _0xSVC._0xUIS)
local _0xST = _0xGS(_0xG, _0xSVC._0xSTS)

local _0xCHAR = _0xLP.Character or _0xLP.CharacterAdded:Wait()
_0xLP.CharacterAdded:Connect(function(_0xc) _0xCHAR = _0xc end)

getgenv()[_0x7g8h9i("Tfuujoht")] = {
    [_0x7g8h9i("TjmfouBjn")] = false,
    [_0x7g8h9i("TjmfouBjnNpef")] = _0x7g8h9i("GPW"),
    [_0x7g8h9i("BjnQbsu")] = _0xSVC._0xHRP,
    [_0x7g8h9i("BjnSbohf")] = 2500,
    [_0x7g8h9i("Qsfejdujpo")] = 0.137,
    [_0x7g8h9i("TipxGPW")] = false,
    [_0x7g8h9i("GPWSbejvt")] = 300,
    [_0x7g8h9i("FTQ`Mjof")] = false,
    [_0x7g8h9i("UbshfuJoejdbups")] = false
}

getgenv()[_0x7g8h9i("Tubuf")] = {
    [_0x7g8h9i("Ubshfu")] = nil,
    [_0x7g8h9i("BjnQpjou")] = nil
}

local _0xSETT = getgenv()[_0x7g8h9i("Tfuujoht")]
local _0xSTATE = getgenv()[_0x7g8h9i("Tubuf")]

local _0xCG = (typeof(gethui) == "function" and gethui()) or _0xGS(_0xG, _0xSVC._0xCOR)
local _0xOLD = _0xCG:FindFirstChild(_0x7g8h9i("Ifsnbopt`BoujGsff{f"))
if _0xOLD then _0xOLD:Destroy() end

local _0xVS = Instance.new(_0x7g8h9i("TdsffoHvj"))
_0xVS.Name = _0x7g8h9i("Ifsnbopt`BoujGsff{f")
_0xVS.Parent = _0xCG
_0xVS.ResetOnSpawn = false

local _0xFOV = Instance.new(_0x7g8h9i("JnbhfMbcfm"))
_0xFOV.Name = _0x7g8h9i("GPW")
_0xFOV.Image = _0x7g8h9i("scybttfuje;04681:6898")
_0xFOV.BackgroundTransparency = 1
_0xFOV.ImageColor3 = Color3.fromRGB(0, 255, 120)
_0xFOV.ImageTransparency = 0.8
_0xFOV.Parent = _0xVS
_0xFOV.Visible = false

local _0xVISC = { [_0x7g8h9i("Epnf")] = nil, [_0x7g8h9i("Cfbn")] = nil }

task.spawn(function()
    while true do
        task.wait()
        local _0xSA = _0xSETT[_0x7g8h9i("TjmfouBjn")]
        local _0xEL = _0xSETT[_0x7g8h9i("FTQ`Mjof")]
        local _0xTI = _0xSETT[_0x7g8h9i("UbshfuJoejdbups")]
        
        if not _0xSA and not _0xEL and not _0xTI then
            _0xSTATE[_0x7g8h9i("Ubshfu")] = nil
            _0xFOV.Visible = false
            local _0xD = _0xVISC[_0x7g8h9i("Epnf")]
            local _0xB = _0xVISC[_0x7g8h9i("Cfbn")]
            if _0xD then _0xD.Visible = false end
            if _0xB then _0xB.Enabled = false end
            task.wait(0.5)
            continue
        end

        local _0xCH = _0xLP.Character
        if _0xCH and _0xCH:FindFirstChild(_0xSVC._0xHRP) then
            local _0xCLO = nil
            local _0xMD = _0xSETT[_0x7g8h9i("BjnSbohf")]
            local _0xMP = _0xUI:GetMouseLocation()
            local _0xMYP = _0xCH[_0xSVC._0xHRP].Position
            
            for _, _0xPLR in pairs(_0xP:GetPlayers()) do
                if _0xPLR ~= _0xLP and _0xPLR.Character and _0xPLR.Character:FindFirstChild(_0xSVC._0xHRP) and _0xPLR.Character:FindFirstChild(_0xSVC._0xHUM) and _0xPLR.Character[_0xSVC._0xHUM].Health > 0 then
                    local _0xHR = _0xPLR.Character[_0xSVC._0xHRP]
                    local _0xDI = (_0xMYP - _0xHR.Position).Magnitude
                    
                    if _0xDI <= _0xSETT[_0x7g8h9i("BjnSbohf")] then
                        local _0xSP, _0xOS = _0xCAM:WorldToViewportPoint(_0xHR.Position)
                        local _0xVAL = false
                        
                        if _0xSETT[_0x7g8h9i("TjmfouBjnNpef")] == _0x7g8h9i("471") then
                            _0xVAL = true
                        elseif _0xSETT[_0x7g8h9i("TjmfouBjnNpef")] == _0x7g8h9i("GPW") and _0xOS then
                            if (Vector2.new(_0xSP.X, _0xSP.Y) - _0xMP).Magnitude <= _0xSETT[_0x7g8h9i("GPWSbejvt")] then
                                _0xVAL = true
                            end
                        end

                        if _0xVAL and _0xDI < _0xMD then
                            _0xMD = _0xDI
                            _0xCLO = _0xPLR
                        end
                    end
                end
            end

            _0xSTATE[_0x7g8h9i("Ubshfu")] = _0xCLO

            if _0xCLO and _0xCLO.Character and _0xCLO.Character:FindFirstChild(_0xSETT[_0x7g8h9i("BjnQbsu")]) then
                local _0xTP = _0xCLO.Character[_0xSETT[_0x7g8h9i("BjnQbsu")]]
                local _0xPG = (_0xST[_0xSVC._0xNET].ServerStatsItem[_0xSVC._0xPNG]:GetValue() or 50) / 1000
                local _0xVEL = _0xTP.Velocity
                local _0xDV = Vector3.new(_0xVEL.X, _0xVEL.Y * 0.5, _0xVEL.Z)
                _0xSTATE[_0x7g8h9i("BjnQpjou")] = _0xTP.Position + (_0xDV * (_0xPG + _0xSETT[_0x7g8h9i("Qsfejdujpo")]))
            else
                _0xSTATE[_0x7g8h9i("BjnQpjou")] = nil
            end
        else
            _0xSTATE[_0x7g8h9i("Ubshfu")] = nil
        end
    end
end)

_0xRS.RenderStepped:Connect(function()
    local _0xTG = _0xSTATE[_0x7g8h9i("Ubshfu")]
    
    if _0xSETT[_0x7g8h9i("TipxGPW")] and _0xSETT[_0x7g8h9i("TjmfouBjnNpef")] == _0x7g8h9i("GPW") then
        local _0xM = _0xUI:GetMouseLocation()
        _0xFOV.Visible = true
        _0xFOV.Size = UDim2.fromOffset(_0xSETT[_0x7g8h9i("GPWSbejvt")] * 2, _0xSETT[_0x7g8h9i("GPWSbejvt")] * 2)
        _0xFOV.Position = UDim2.new(0, _0xM.X - _0xSETT[_0x7g8h9i("GPWSbejvt")], 0, _0xM.Y - _0xSETT[_0x7g8h9i("GPWSbejvt")])
    else
        _0xFOV.Visible = false
    end

    if _0xTG and _0xTG.Character and _0xTG.Character:FindFirstChild(_0xSVC._0xHRP) then
        local _0xRT = _0xTG.Character[_0xSVC._0xHRP]
        
        if _0xSETT[_0x7g8h9i("UbshfuJoejdbups")] then
            if not _0xVISC[_0x7g8h9i("Epnf")] then
                local _0xD = Instance.new(_0x7g8h9i("TqifsfIboemfBepsonfou"))
                _0xD.Color3 = Color3.fromRGB(0, 255, 0)
                _0xD.Transparency = 0.6
                _0xD.Radius = 5
                _0xD.AlwaysOnTop = true
                _0xD.ZIndex = 10
                _0xVISC[_0x7g8h9i("Epnf")] = _0xD
            end
            _0xVISC[_0x7g8h9i("Epnf")].Adornee = _0xRT
            _0xVISC[_0x7g8h9i("Epnf")].Parent = _0xRT
            _0xVISC[_0x7g8h9i("Epnf")].Visible = true
        elseif _0xVISC[_0x7g8h9i("Epnf")] then
            _0xVISC[_0x7g8h9i("Epnf")].Visible = false
        end
        
        if _0xSETT[_0x7g8h9i("FTQ`Mjof")] and _0xLP.Character[_0xSVC._0xHRP] then
            if not _0xVISC[_0x7g8h9i("Cfbn")] then
                local _0xA0 = Instance.new(_0x7g8h9i("Buubdinfou"))
                local _0xA1 = Instance.new(_0x7g8h9i("Buubdinfou"))
                local _0xBM = Instance.new(_0x7g8h9i("Cfbn"))
                _0xBM.FaceCamera = true
                _0xBM.Color = ColorSequence.new(Color3.fromRGB(255, 0, 0))
                _0xBM.Width0 = 0.2
                _0xBM.Width1 = 0.2
                _0xBM.Texture = _0x7g8h9i("scybttfuje;557222382")
                _0xBM.Transparency = NumberSequence.new(0.1)
                _0xBM.Attachment0 = _0xA0
                _0xBM.Attachment1 = _0xA1
                _0xVISC[_0x7g8h9i("Cfbn")] = _0xBM
            end
            _0xVISC[_0x7g8h9i("Cfbn")].Attachment0.Parent = _0xLP.Character[_0xSVC._0xHRP]
            _0xVISC[_0x7g8h9i("Cfbn")].Attachment1.Parent = _0xRT
            _0xVISC[_0x7g8h9i("Cfbn")].Parent = _0xLP.Character[_0xSVC._0xHRP]
            _0xVISC[_0x7g8h9i("Cfbn")].Enabled = true
        elseif _0xVISC[_0x7g8h9i("Cfbn")] then
            _0xVISC[_0x7g8h9i("Cfbn")].Enabled = false
        end
    else
        if _0xVISC[_0x7g8h9i("Epnf")] then _0xVISC[_0x7g8h9i("Epnf")].Visible = false end
        if _0xVISC[_0x7g8h9i("Cfbn")] then _0xVISC[_0x7g8h9i("Cfbn")].Enabled = false end
    end
end)

local function _0xSAFE(_0xTBL, _0xPOS, _0xDIR, _0xMYP, _0xDEP, _0xVIS)
    if _0xDEP > 3 then return end
    if _0xVIS[_0xTBL] then return end
    _0xVIS[_0xTBL] = true
    for _0xK, _0xV in pairs(_0xTBL) do
        if typeof(_0xV) == _0x7g8h9i("Wfdups4") then
            if _0xV.Magnitude > 50 then _0xTBL[_0xK] = _0xPOS
            elseif _0xV.Magnitude <= 50 then _0xTBL[_0xK] = _0xDIR end
        elseif typeof(_0xV) == _0x7g8h9i("DGsbnf") then
            _0xTBL[_0xK] = CFrame.lookAt(_0xMYP, _0xPOS)
        elseif type(_0xV) == _0x7g8h9i("ubcmf") then
            _0xSAFE(_0xV, _0xPOS, _0xDIR, _0xMYP, _0xDEP + 1, _0xVIS)
        end
    end
end

local _0xONC
_0xONC = hookmetamethod(_0xG, _0x7g8h9i("``obnfdbmm"), newcclosure(function(_0xSELF, ...)
    if not _0xSETT[_0x7g8h9i("TjmfouBjn")] or not _0xSTATE[_0x7g8h9i("BjnQpjou")] then return _0xONC(_0xSELF, ...) end
    local _0xMTH = getnamecallmethod()
    local _0xNM = tostring(_0xSELF.Name):lower()
    local _0xFLT = {_0x7g8h9i("vqebuf"), _0x7g8h9i("vj"), _0x7g8h9i("hvj"), _0x7g8h9i("ebub"), _0x7g8h9i("tbwf"), _0x7g8h9i("mpbe"), _0x7g8h9i("jowfoupsz"), _0x7g8h9i("de"), _0x7g8h9i("difdl")}
    for _, _0xF in ipairs(_0xFLT) do
        if _0xNM:find(_0xF) then return _0xONC(_0xSELF, ...) end
    end
    if _0xMTH == _0x7g8h9i("GjsfTfswfs") or _0xMTH == _0x7g8h9i("JowplfTfswfs") then
        local _0xPOS = _0xSTATE[_0x7g8h9i("BjnQpjou")]
        local _0xMYP = _0xLP.Character[_0xSVC._0xHRP].Position
        local _0xDIR = (_0xPOS - _0xMYP).Unit
        local _0xARGS = {...}
        local _0xMOD = false
        for _0xI, _0xV in ipairs(_0xARGS) do
            if typeof(_0xV) == _0x7g8h9i("Wfdups4") then
                if _0xV.Magnitude > 50 then _0xARGS[_0xI] = _0xPOS; _0xMOD = true
                else _0xARGS[_0xI] = _0xDIR; _0xMOD = true end
            elseif typeof(_0xV) == _0x7g8h9i("DGsbnf") then
                _0xARGS[_0xI] = CFrame.lookAt(_0xMYP, _0xPOS)
                _0xMOD = true
            elseif type(_0xV) == _0x7g8h9i("ubcmf") then
                _0xSAFE(_0xV, _0xPOS, _0xDIR, _0xMYP, 0, {})
                _0xMOD = true
            end
        end
        if _0xMOD then return _0xONC(_0xSELF, unpack(_0xARGS)) end
    end
    return _0xONC(_0xSELF, ...)
end))

local _0xCFG = Instance.new(_0x7g8h9i("Gsbnf"))
_0xCFG.Size = UDim2.fromOffset(320, 380)
_0xCFG.Position = UDim2.new(0.5, 0, 0.5, 0)
_0xCFG.AnchorPoint = Vector2.new(0.5, 0.5)
_0xCFG.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
_0xCFG.Active = true
_0xCFG.Draggable = true
_0xCFG.Parent = _0xVS
Instance.new(_0x7g8h9i("VJDpsofs"), _0xCFG).CornerRadius = UDim.new(0, 15)

local _0xLST = Instance.new(_0x7g8h9i("VJMjtuMbzpvu"))
_0xLST.Parent = _0xCFG
_0xLST.Padding = UDim.new(0, 8)
_0xLST.HorizontalAlignment = Enum.HorizontalAlignment.Center

local _0xTTL = Instance.new(_0x7g8h9i("UfyuMbcfm"))
_0xTTL.Text = _0x7g8h9i("Ifsnbopt!Nfnpsz!Gjy")
_0xTTL.Font = Enum.Font.GothamBold
_0xTTL.TextColor3 = Color3.new(1, 1, 1)
_0xTTL.TextSize = 22
_0xTTL.Size = UDim2.new(1, 0, 0, 60)
_0xTTL.BackgroundTransparency = 1
_0xTTL.Parent = _0xCFG

local function _0xADDBTN(_0xTXT, _0xKEY)
    local _0xB = Instance.new(_0x7g8h9i("UfyuCvuupo"))
    _0xB.Size = UDim2.new(0.9, 0, 0, 50)
    _0xB.Text = _0xTXT .. _0x7g8h9i("!;!PGG")
    _0xB.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    _0xB.TextColor3 = Color3.new(1, 1, 1)
    _0xB.Font = Enum.Font.GothamBold
    _0xB.TextSize = 18
    _0xB.Parent = _0xCFG
    Instance.new(_0x7g8h9i("VJDpsofs"), _0xB).CornerRadius = UDim.new(0, 8)
    _0xB.MouseButton1Click:Connect(function()
        if _0xKEY == _0x7g8h9i("TjmfouBjnNpef") then
            _0xSETT[_0xKEY] = (_0xSETT[_0xKEY] == _0x7g8h9i("GPW")) and _0x7g8h9i("471") or _0x7g8h9i("GPW")
            _0xB.Text = _0x7g8h9i("Npef;!") .. _0xSETT[_0xKEY]
        else
            _0xSETT[_0xKEY] = not _0xSETT[_0xKEY]
            _0xB.BackgroundColor3 = _0xSETT[_0xKEY] and Color3.fromRGB(0, 180, 100) or Color3.fromRGB(60, 60, 60)
            _0xB.Text = _0xTXT .. _0x7g8h9i("!;!") .. (_0xSETT[_0xKEY] and _0x7g8h9i("PO") or _0x7g8h9i("PGG"))
        end
    end)
end

_0xADDBTN(_0x7g8h9i("Tjmfou!Bjn"), _0x7g8h9i("TjmfouBjn"))
_0xADDBTN(_0x7g8h9i("Npef;!GPW0471"), _0x7g8h9i("TjmfouBjnNpef"))
_0xADDBTN(_0x7g8h9i("Tipx!Sbejvt"), _0x7g8h9i("TipxGPW"))
_0xADDBTN(_0x7g8h9i("Hsffo!Epnf"), _0x7g8h9i("UbshfuJoejdbups"))
_0xADDBTN(_0x7g8h9i("Sfe!Mjof"), _0x7g8h9i("FTQ`Mjof"))

_0xUI.InputBegan:Connect(function(_0xINP)
    if _0xINP.KeyCode == Enum.KeyCode.RightControl then _0xCFG.Visible = not _0xCFG.Visible end
end)

print(_0x7g8h9i("Ifsnbopt!Nfnpsz!Mfbl!Gjyfe"))
