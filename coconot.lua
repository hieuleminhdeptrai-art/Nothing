-- ZamaRingV8 (Giao diện tiếng Việt + Xuyên vỏ khi tiếp cận + Lọc mảnh vỡ rớt)
local _0x2D33 = game:GetService(string.char(80,108,97,121,101,114,115))
local _0x98DB = game:GetService(string.char(82,117,110,83,101,114,118,105,99,101))
local _0x5290 = game:GetService(string.char(85,115,101,114,73,110,112,117,116,83,101,114,118,105,99,101))
local _0x11BC = game:GetService(string.char(87,111,114,107,115,112,97,99,101))

local _0x006E = _0x2D33.LocalPlayer
while not _0x006E do
	task.wait()
	_0x006E = _0x2D33.LocalPlayer
end

local _0xAA55 = (getgenv and getgenv()) or _G
if _0xAA55.__ZamaRingV8Cleanup then
	pcall(_0xAA55.__ZamaRingV8Cleanup)
end

local _0x9CE4 = {}
local function _0x054D(conn)
	table.insert(_0x9CE4, conn)
	return conn
end

local _0x879A = _0x006E:WaitForChild(string.char(80,108,97,121,101,114,71,117,105))
for _, name in ipairs({ string.char(83,117,112,101,114,82,105,110,103,80,97,114,116,115,71,85,73), string.char(90,97,109,97,82,105,110,103,86,56,95,77,111,100,101,114,110,85,73) }) do
	local _0x4122 = _0x879A:FindFirstChild(name)
	if _0x4122 then _0x4122:Destroy() end
end

-- Giữ quyền điều khiển vật lý quanh người chơi (Network / SimulationRadius)
if not _0xAA55.Network then
	_0xAA55.Network = {
		BaseParts = {},
		Velocity = Vector3.new(14, 14, 14),
	}
	pcall(function()
		_0x006E.ReplicationFocus = _0x11BC
	end)
	local _0xA755 = (getgenv and getgenv().sethiddenproperty) or sethiddenproperty
	_0x054D(_0x98DB.Heartbeat:Connect(function()
		if type(_0xA755) == string.char(102,117,110,99,116,105,111,110) then
			pcall(function()
				_0xA755(_0x006E, string.char(83,105,109,117,108,97,116,105,111,110,82,97,100,105,117,115), math.huge)
			end)
		end
	end))
end

-- ============================================================
-- GIAO DIỆN KÍNH TỐI (TIẾNG VIỆT)
-- ============================================================
local _0x4EBD = Instance.new(string.char(83,99,114,101,101,110,71,117,105))
_0x4EBD.Name = string.char(90,97,109,97,82,105,110,103,86,56,95,77,111,100,101,114,110,85,73)
_0x4EBD.ResetOnSpawn = false
_0x4EBD.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_0x4EBD.Parent = _0x879A

local _0x0374 = Instance.new(string.char(70,114,97,109,101))
_0x0374.Name = string.char(77,97,105,110)
_0x0374.Size = UDim2.new(0, 274, 0, 416)
_0x0374.Position = UDim2.new(1, -294, 0.5, -208)
_0x0374.BackgroundColor3 = Color3.fromRGB(16, 18, 25)
_0x0374.BorderSizePixel = 0
_0x0374.Active = true
_0x0374.Parent = _0x4EBD
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x0374).CornerRadius = UDim.new(0, 16)

local _0xA9C8 = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0xA9C8.Color = Color3.fromRGB(220, 58, 74)
_0xA9C8.Thickness = 1.2
_0xA9C8.Transparency = 0.25
_0xA9C8.Parent = _0x0374

local _0xB7D2 = Instance.new(string.char(85,73,71,114,97,100,105,101,110,116))
_0xB7D2.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(26, 29, 40)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(13, 14, 20)),
})
_0xB7D2.Rotation = 135
_0xB7D2.Parent = _0x0374

-- Thanh tiêu đề
local _0x9613 = Instance.new(string.char(70,114,97,109,101))
_0x9613.Size = UDim2.new(1, 0, 0, 44)
_0x9613.BackgroundColor3 = Color3.fromRGB(24, 27, 37)
_0x9613.BorderSizePixel = 0
_0x9613.Parent = _0x0374
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x9613).CornerRadius = UDim.new(0, 16)

local _0x3094 = Instance.new(string.char(70,114,97,109,101))
_0x3094.Size = UDim2.new(0, 8, 0, 8)
_0x3094.Position = UDim2.new(0, 14, 0.5, -4)
_0x3094.BackgroundColor3 = Color3.fromRGB(239, 68, 68)
_0x3094.BorderSizePixel = 0
_0x3094.Parent = _0x9613
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x3094).CornerRadius = UDim.new(1, 0)

local _0x5D94 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x5D94.Size = UDim2.new(1, -96, 1, 0)
_0x5D94.Position = UDim2.new(0, 28, 0, 0)
_0x5D94.BackgroundTransparency = 1
_0x5D94.Text = string.char(86,195,146,78,71,32,77,225,186,162,78,72,32,86,56)
_0x5D94.TextColor3 = Color3.fromRGB(248, 250, 252)
_0x5D94.Font = Enum.Font.GothamBold
_0x5D94.TextSize = 14
_0x5D94.TextXAlignment = Enum.TextXAlignment.Left
_0x5D94.Parent = _0x9613

local _0xE7EF = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0xE7EF.Size = UDim2.new(0, 26, 0, 26)
_0xE7EF.Position = UDim2.new(1, -64, 0.5, -13)
_0xE7EF.BackgroundColor3 = Color3.fromRGB(38, 42, 56)
_0xE7EF.TextColor3 = Color3.fromRGB(226, 232, 240)
_0xE7EF.Font = Enum.Font.GothamBold
_0xE7EF.TextSize = 15
_0xE7EF.Text = string.char(45)
_0xE7EF.Parent = _0x9613
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xE7EF).CornerRadius = UDim.new(0, 7)

local _0xDB54 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0xDB54.Size = UDim2.new(0, 26, 0, 26)
_0xDB54.Position = UDim2.new(1, -33, 0.5, -13)
_0xDB54.BackgroundColor3 = Color3.fromRGB(153, 27, 27)
_0xDB54.TextColor3 = Color3.fromRGB(255, 255, 255)
_0xDB54.Font = Enum.Font.GothamBold
_0xDB54.TextSize = 12
_0xDB54.Text = string.char(88)
_0xDB54.Parent = _0x9613
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xDB54).CornerRadius = UDim.new(0, 7)

-- Kéo thả bằng chuột và cảm ứng
local _0x6E2A, _0xE297, _0xD6CF, _0x6ABB = false, nil, nil, nil
_0x054D(_0x9613.InputBegan:Connect(function(inp)
	if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
		_0x6E2A = true
		_0xD6CF = inp.Position
		_0x6ABB = _0x0374.Position
		inp.Changed:Connect(function()
			if inp.UserInputState == Enum.UserInputState.End then _0x6E2A = false end
		end)
	end
end))
_0x054D(_0x9613.InputChanged:Connect(function(inp)
	if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
		_0xE297 = inp
	end
end))
_0x054D(_0x5290.InputChanged:Connect(function(inp)
	if inp == _0xE297 and _0x6E2A then
		local _0xD820 = inp.Position - _0xD6CF
		_0x0374.Position = UDim2.new(
			_0x6ABB.X.Scale, _0x6ABB.X.Offset + _0xD820.X,
			_0x6ABB.Y.Scale, _0x6ABB.Y.Offset + _0xD820.Y
		)
	end
end))

local _0x6CCE = Instance.new(string.char(70,114,97,109,101))
_0x6CCE.Size = UDim2.new(1, -24, 1, -58)
_0x6CCE.Position = UDim2.new(0, 12, 0, 50)
_0x6CCE.BackgroundTransparency = 1
_0x6CCE.Parent = _0x0374

local function _0x7FFC(posY, height, text, color)
	local _0x3C0C = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
	_0x3C0C.Size = UDim2.new(1, 0, 0, height)
	_0x3C0C.Position = UDim2.new(0, 0, 0, posY)
	_0x3C0C.BackgroundColor3 = color
	_0x3C0C.TextColor3 = Color3.fromRGB(255, 255, 255)
	_0x3C0C.Font = Enum.Font.GothamBold
	_0x3C0C.TextSize = 13
	_0x3C0C.Text = text
	_0x3C0C.Parent = _0x6CCE
	Instance.new(string.char(85,73,67,111,114,110,101,114), _0x3C0C).CornerRadius = UDim.new(0, 10)
	local _0x833E = Instance.new(string.char(85,73,83,116,114,111,107,101))
	_0x833E.Color = Color3.fromRGB(255, 255, 255)
	_0x833E.Transparency = 0.85
	_0x833E.Thickness = 1
	_0x833E.Parent = _0x3C0C
	return _0x3C0C
end

local _0xF47A = _0x7FFC(0, 36, string.char(71,79,77,32,77,225,186,162,78,72,58,32,84,225,186,174,84), Color3.fromRGB(37, 99, 235))
local _0x15C4 = _0x7FFC(44, 36, string.char(196,144,225,186,168,89,32,78,71,198,175,225,187,156,73,32,71,225,186,166,78,32,78,72,225,186,164,84), Color3.fromRGB(22, 163, 74))
local _0x826C = _0x7FFC(88, 34, string.char(68,225,187,170,78,71,32,196,144,225,186,168,89), Color3.fromRGB(185, 28, 28))

local _0x10A7 = Instance.new(string.char(70,114,97,109,101))
_0x10A7.Size = UDim2.new(1, 0, 0, 30)
_0x10A7.Position = UDim2.new(0, 0, 0, 130)
_0x10A7.BackgroundTransparency = 1
_0x10A7.Parent = _0x6CCE

local _0x2704 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x2704.Size = UDim2.new(0.54, -3, 1, 0)
_0x2704.BackgroundColor3 = Color3.fromRGB(21, 128, 61)
_0x2704.TextColor3 = Color3.fromRGB(255, 255, 255)
_0x2704.Font = Enum.Font.GothamBold
_0x2704.TextSize = 11
_0x2704.Text = string.char(67,72,225,187,136,32,77,225,186,162,78,72,32,82,225,187,154,84,58,32,66,225,186,172,84)
_0x2704.Parent = _0x10A7
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x2704).CornerRadius = UDim.new(0, 8)

local _0x75BD = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x75BD.Size = UDim2.new(0.46, -3, 1, 0)
_0x75BD.Position = UDim2.new(0.54, 3, 0, 0)
_0x75BD.BackgroundColor3 = Color3.fromRGB(124, 58, 237)
_0x75BD.TextColor3 = Color3.fromRGB(255, 255, 255)
_0x75BD.Font = Enum.Font.GothamBold
_0x75BD.TextSize = 11
_0x75BD.Text = string.char(88,85,89,195,138,78,32,86,225,187,142,58,32,66,225,186,172,84)
_0x75BD.Parent = _0x10A7
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x75BD).CornerRadius = UDim.new(0, 8)

local function _0xC460(posY, labelText)
	local _0xC532 = Instance.new(string.char(70,114,97,109,101))
	_0xC532.Size = UDim2.new(1, 0, 0, 38)
	_0xC532.Position = UDim2.new(0, 0, 0, posY)
	_0xC532.BackgroundColor3 = Color3.fromRGB(25, 28, 39)
	_0xC532.BorderSizePixel = 0
	_0xC532.Parent = _0x6CCE
	Instance.new(string.char(85,73,67,111,114,110,101,114), _0xC532).CornerRadius = UDim.new(0, 10)

	local _0x12D7 = Instance.new(string.char(85,73,83,116,114,111,107,101))
	_0x12D7.Color = Color3.fromRGB(63, 70, 92)
	_0x12D7.Transparency = 0.5
	_0x12D7.Thickness = 1
	_0x12D7.Parent = _0xC532

	local _0x8E45 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
	_0x8E45.Size = UDim2.new(0, 36, 0, 28)
	_0x8E45.Position = UDim2.new(0, 5, 0.5, -14)
	_0x8E45.BackgroundColor3 = Color3.fromRGB(42, 47, 63)
	_0x8E45.TextColor3 = Color3.fromRGB(248, 250, 252)
	_0x8E45.Font = Enum.Font.GothamBold
	_0x8E45.TextSize = 15
	_0x8E45.Text = string.char(60)
	_0x8E45.Parent = _0xC532
	Instance.new(string.char(85,73,67,111,114,110,101,114), _0x8E45).CornerRadius = UDim.new(0, 7)

	local _0x00D0 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
	_0x00D0.Size = UDim2.new(1, -92, 1, 0)
	_0x00D0.Position = UDim2.new(0, 46, 0, 0)
	_0x00D0.BackgroundTransparency = 1
	_0x00D0.TextColor3 = Color3.fromRGB(241, 245, 249)
	_0x00D0.Font = Enum.Font.GothamBold
	_0x00D0.TextSize = 12
	_0x00D0.Text = labelText
	_0x00D0.Parent = _0xC532

	local _0x1ACC = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
	_0x1ACC.Size = UDim2.new(0, 36, 0, 28)
	_0x1ACC.Position = UDim2.new(1, -41, 0.5, -14)
	_0x1ACC.BackgroundColor3 = Color3.fromRGB(42, 47, 63)
	_0x1ACC.TextColor3 = Color3.fromRGB(248, 250, 252)
	_0x1ACC.Font = Enum.Font.GothamBold
	_0x1ACC.TextSize = 15
	_0x1ACC.Text = string.char(62)
	_0x1ACC.Parent = _0xC532
	Instance.new(string.char(85,73,67,111,114,110,101,114), _0x1ACC).CornerRadius = UDim.new(0, 7)

	return _0x8E45, _0x00D0, _0x1ACC
end

local _0xE149 = 90
local _0x6EAE = 60
local _0xA7B4 = 120
local _0xDEFF, _0x6D07, _0x1DD1 = 10, 400, 10

local _0x0082, _0xFA0B, _0x9039 = _0xC460(170, string.char(66,195,161,110,32,107,195,173,110,104,58,32) .. _0xE149)
local _0x75DB, _0xC430, _0x77C1 = _0xC460(215, string.char(84,225,187,145,99,32,196,145,225,187,153,58,32) .. _0x6EAE)
local _0xF484, _0xD564, _0xDD83 = _0xC460(260, string.char(77,225,186,163,110,104,32,118,225,187,161,58,32,48,47) .. _0xA7B4)

local _0x922D = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x922D.Size = UDim2.new(1, 0, 0, 34)
_0x922D.Position = UDim2.new(0, 0, 0, 308)
_0x922D.BackgroundColor3 = Color3.fromRGB(15, 17, 24)
_0x922D.TextColor3 = Color3.fromRGB(148, 163, 184)
_0x922D.Font = Enum.Font.GothamSemibold
_0x922D.TextSize = 11
_0x922D.TextWrapped = true
_0x922D.Text = string.char(88,117,121,195,170,110,32,118,225,187,143,58,32,196,145,105,32,113,117,97,32,116,198,176,225,187,157,110,103,47,114,195,160,111,44,32,98,225,186,173,116,32,118,97,32,99,104,225,186,161,109,32,225,187,159,32,116,195,162,109)
_0x922D.Parent = _0x6CCE
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x922D).CornerRadius = UDim.new(0, 8)

-- ============================================================
-- PHÁT HIỆN RƠI SỚM + QUÉT MAP THEO TỪNG ĐỢT
-- ============================================================
local _0x6891 = 1.6
local _0xC74E = 3.2
local _0x43DF = 1.5
local _0x6672 = 60
local _0xD686 = 0.25

local _0xE759 = {}
local _0xF93E = {}
local _0xB4C7 = setmetatable({}, { __mode = string.char(107) })
local _0x6026 = setmetatable({}, { __mode = string.char(107) })

local _0xDC60 = {}
local _0xEE28 = setmetatable({}, { __mode = string.char(107) })
local _0xA49F = 1
local _0x2756 = nil

local _0xBF65 = true
local _0x2C3C = true -- Xuyên tường/rào chắn ở xa, chỉ bật va chạm khi áp sát mục tiêu
local _0xD2C7 = false
local _0xC2D6 = false

local function _0x531C()
	_0xD564.Text = string.format(string.char(77,225,186,163,110,104,32,118,225,187,161,58,32,37,100,47,37,100), #_0xE759, _0xA7B4)
end

local function _0xE145()
	while #_0xE759 > _0xA7B4 do
		local _0x186F = table.remove(_0xE759)
		if _0x186F then _0xF93E[_0x186F] = nil end
	end
	_0x531C()
end

local function _0xF377(_0xAC28)
	for _, plr in ipairs(_0x2D33:GetPlayers()) do
		local _0x1493 = plr.Character
		if _0x1493 and _0xAC28:IsDescendantOf(_0x1493) then return true end
	end
	return false
end

local function _0xDAD8(_0xAC28)
	if not _0xAC28 or not _0xAC28:IsA(string.char(66,97,115,101,80,97,114,116)) or _0xAC28.Anchored then return false end
	if not _0xAC28:IsDescendantOf(_0x11BC) then return false end
	if _0xAC28.Massless then return false end
	local _0xAAA6 = _0xAC28.Size
	if (_0xAAA6.X * _0xAAA6.Y * _0xAAA6.Z) < 1.5 then return false end
	if _0xF377(_0xAC28) then return false end
	if _0xAC28.Parent and _0xAC28.Parent:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100)) then return false end
	if _0xAC28.Name:lower() == string.char(104,97,110,100,108,101) then return false end
	return true
end

local function _0x7AD1(_0xAC28)
	if not _0xAC28 or not _0xAC28:IsA(string.char(66,97,115,101,80,97,114,116)) or _0xAC28.Anchored then return end
	if _0xEE28[_0xAC28] or _0xF377(_0xAC28) then return end
	_0xEE28[_0xAC28] = true
	if _0xB4C7[_0xAC28] == nil then _0xB4C7[_0xAC28] = _0xAC28.Position.Y end
	table.insert(_0xDC60, _0xAC28)
end

local function _0x41BF()
	local _0x822E = _0x11BC:FindFirstChild(string.char(83,116,114,117,99,116,117,114,101))
	if _0x822E then
		local _0xA3F2 = _0x822E:FindFirstChildOfClass(string.char(77,111,100,101,108))
		return _0xA3F2 or _0x822E
	end
	return _0x11BC
end

local function _0xBA32()
	table.clear(_0xDC60)
	_0xA49F = 1
	local _0x966E = _0x41BF()
	_0x2756 = _0x966E

	local _0xBE5B, _0x83D7 = pcall(function() return _0x966E:GetDescendants() end)
	if not _0xBE5B or not _0x83D7 then return end

	for i = 1, #_0x83D7 do
		local _0xAC28 = _0x83D7[i]
		if _0xAC28:IsA(string.char(66,97,115,101,80,97,114,116)) and not _0xAC28.Anchored and not _0xEE28[_0xAC28] and not _0xF377(_0xAC28) then
			_0xEE28[_0xAC28] = true
			_0xB4C7[_0xAC28] = _0xAC28.Position.Y
			table.insert(_0xDC60, _0xAC28)
		end
	end
end

local function _0xE375(part)
	if _0x6026[part] then return true end
	local _0x5EA3 = _0xB4C7[part]
	if _0x5EA3 == nil then
		_0xB4C7[part] = part.Position.Y
		return false
	end
	local _0xDEBC = (_0x5EA3 - part.Position.Y) >= _0x6891
	local _0xCABF = part.AssemblyLinearVelocity.Magnitude >= _0xC74E
		or part.AssemblyAngularVelocity.Magnitude >= _0x43DF
	if _0xDEBC or _0xCABF then
		_0x6026[part] = true
		return true
	end
	return false
end

local function _0x984E(_0xAC28, forceClaim)
	if not _0xDAD8(_0xAC28) or _0xF93E[_0xAC28] then return end
	if #_0xE759 >= _0xA7B4 then return end
	if not _0xBF65 or forceClaim or _0xE375(_0xAC28) then
		_0xF93E[_0xAC28] = true
		_0x6026[_0xAC28] = true
		table.insert(_0xE759, _0xAC28)
		pcall(function()
			_0xAC28.CanCollide = false
			_0xAC28.CustomPhysicalProperties = PhysicalProperties.new(0, 0, 0, 0, 0)
		end)
	end
end

local _0x3D56 = true
task.spawn(function()
	_0xBA32()
	if not _0xBF65 then
		for i = 1, math.min(#_0xDC60, _0xA7B4) do
			_0x984E(_0xDC60[i], false)
		end
	end
end)

_0x054D(_0x11BC.DescendantAdded:Connect(function(_0xAC28)
	if not _0x3D56 or not _0xAC28:IsA(string.char(66,97,115,101,80,97,114,116)) then return end
	task.defer(function()
		if not _0x3D56 or not _0xAC28.Parent or _0xAC28.Anchored or _0xF377(_0xAC28) then return end
		_0x7AD1(_0xAC28)
		local _0xBA17 = _0xAC28.AssemblyLinearVelocity.Magnitude >= _0xC74E
		_0x984E(_0xAC28, _0xBA17)
	end)
end))

_0x054D(_0x11BC.DescendantRemoving:Connect(function(_0xAC28)
	if not _0xF93E[_0xAC28] then return end
	_0xF93E[_0xAC28] = nil
	local _0x2AEC = table.find(_0xE759, _0xAC28)
	if _0x2AEC then table.remove(_0xE759, _0x2AEC) end
end))

-- Nút điều khiển
_0x054D(_0xF47A.MouseButton1Click:Connect(function()
	_0xD2C7 = not _0xD2C7
	_0xF47A.Text = _0xD2C7 and string.char(71,79,77,32,77,225,186,162,78,72,58,32,66,225,186,172,84) or string.char(71,79,77,32,77,225,186,162,78,72,58,32,84,225,186,174,84)
	_0xF47A.BackgroundColor3 = _0xD2C7 and Color3.fromRGB(29, 78, 216) or Color3.fromRGB(37, 99, 235)
end))

_0x054D(_0x15C4.MouseButton1Click:Connect(function()
	_0xC2D6 = true
	_0x15C4.Text = string.char(196,144,65,78,71,32,196,144,225,186,168,89,46,46,46)
end))

_0x054D(_0x826C.MouseButton1Click:Connect(function()
	_0xC2D6 = false
	_0x15C4.Text = string.char(196,144,225,186,168,89,32,78,71,198,175,225,187,156,73,32,71,225,186,166,78,32,78,72,225,186,164,84)
end))

_0x054D(_0x2704.MouseButton1Click:Connect(function()
	_0xBF65 = not _0xBF65
	_0x2704.Text = _0xBF65 and string.char(67,72,225,187,136,32,77,225,186,162,78,72,32,82,225,187,154,84,58,32,66,225,186,172,84) or string.char(67,72,225,187,136,32,77,225,186,162,78,72,32,82,225,187,154,84,58,32,84,225,186,174,84)
	_0x2704.BackgroundColor3 = _0xBF65 and Color3.fromRGB(21, 128, 61) or Color3.fromRGB(71, 85, 105)
end))

_0x054D(_0x75BD.MouseButton1Click:Connect(function()
	_0x2C3C = not _0x2C3C
	_0x75BD.Text = _0x2C3C and string.char(88,85,89,195,138,78,32,86,225,187,142,58,32,66,225,186,172,84) or string.char(88,85,89,195,138,78,32,86,225,187,142,58,32,84,225,186,174,84)
	_0x75BD.BackgroundColor3 = _0x2C3C and Color3.fromRGB(124, 58, 237) or Color3.fromRGB(71, 85, 105)
	_0x922D.Text = _0x2C3C and string.char(88,117,121,195,170,110,32,118,225,187,143,58,32,196,145,105,32,113,117,97,32,116,198,176,225,187,157,110,103,47,114,195,160,111,44,32,98,225,186,173,116,32,118,97,32,99,104,225,186,161,109,32,225,187,159,32,116,195,162,109) or string.char(86,97,32,99,104,225,186,161,109,32,116,104,198,176,225,187,157,110,103,58,32,98,225,186,173,116,32,118,97,32,99,104,225,186,161,109,32,115,225,187,155,109)
end))

_0x054D(_0x0082.MouseButton1Click:Connect(function()
	_0xE149 = math.max(5, _0xE149 - 5)
	_0xFA0B.Text = string.char(66,195,161,110,32,107,195,173,110,104,58,32) .. _0xE149
end))
_0x054D(_0x9039.MouseButton1Click:Connect(function()
	_0xE149 = math.min(1000, _0xE149 + 5)
	_0xFA0B.Text = string.char(66,195,161,110,32,107,195,173,110,104,58,32) .. _0xE149
end))
_0x054D(_0x75DB.MouseButton1Click:Connect(function()
	_0x6EAE = math.max(5, _0x6EAE - 5)
	_0xC430.Text = string.char(84,225,187,145,99,32,196,145,225,187,153,58,32) .. _0x6EAE
end))
_0x054D(_0x77C1.MouseButton1Click:Connect(function()
	_0x6EAE = math.min(400, _0x6EAE + 5)
	_0xC430.Text = string.char(84,225,187,145,99,32,196,145,225,187,153,58,32) .. _0x6EAE
end))
_0x054D(_0xF484.MouseButton1Click:Connect(function()
	_0xA7B4 = math.max(_0xDEFF, _0xA7B4 - _0x1DD1)
	_0xE145()
end))
_0x054D(_0xDD83.MouseButton1Click:Connect(function()
	_0xA7B4 = math.min(_0x6D07, _0xA7B4 + _0x1DD1)
	_0x531C()
end))

local function _0x3E63(myPos)
	local _0xC454, _0x4677 = nil, math.huge
	for _, plr in ipairs(_0x2D33:GetPlayers()) do
		if plr ~= _0x006E then
			local _0x1493 = plr.Character
			local _0x40D5 = _0x1493 and _0x1493:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
			local _0x966E = _0x1493 and (_0x1493:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116)) or _0x1493:FindFirstChild(string.char(84,111,114,115,111)) or _0x1493:FindFirstChild(string.char(85,112,112,101,114,84,111,114,115,111)))
			if _0x40D5 and _0x40D5.Health > 0 and _0x966E then
				local _0xF416 = (_0x966E.Position - myPos).Magnitude
				if _0xF416 < _0x4677 then
					_0x4677 = _0xF416
					_0xC454 = _0x966E
				end
			end
		end
	end
	return _0xC454
end

local _0x75C5 = 0
local _0x1C1F = 0
local _0x3974 = 0
local _0xC189 = 0

local _0x6A43 = RaycastParams.new()
_0x6A43.FilterType = Enum.RaycastFilterType.Exclude

_0x054D(_0x98DB.Heartbeat:Connect(function(dt)
	_0x1C1F += dt
	local _0xF70A = _0x006E.Character
	local _0x4406 = _0xF70A and (_0xF70A:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116)) or _0xF70A:FindFirstChild(string.char(84,111,114,115,111)) or _0xF70A:FindFirstChild(string.char(85,112,112,101,114,84,111,114,115,111)))
	if not _0x4406 then return end

	local _0xD75D = _0x41BF()
	if _0xD75D ~= _0x2756 then
		_0xBA32()
	end

	_0x3974 += dt
	if _0x3974 >= _0xD686 and (_0xD2C7 or _0xC2D6) and #_0xE759 < _0xA7B4 then
		_0x3974 = 0
		local _0x3B73 = #_0xDC60
		if _0x3B73 > 0 then
			local _0x87EA = 0
			while _0x87EA < _0x6672 and #_0xE759 < _0xA7B4 and _0x3B73 > 0 do
				if _0xA49F > _0x3B73 then _0xA49F = 1 end
				local _0xAC28 = _0xDC60[_0xA49F]
				_0xA49F += 1
				_0x87EA += 1

				if _0xAC28 and _0xAC28.Parent and not _0xAC28.Anchored then
					if not _0xF93E[_0xAC28] then _0x984E(_0xAC28, false) end
				else
					_0xDC60[_0xA49F - 1] = _0xDC60[_0x3B73]
					_0xDC60[_0x3B73] = nil
					_0x3B73 -= 1
					_0xA49F -= 1
				end
			end
		end
	end

	_0xC189 += dt
	if _0xC189 >= 0.15 then
		_0xC189 = 0
		_0x531C()
	end

	local _0xD1F0 = _0xC2D6 and _0x3E63(_0x4406.Position) or nil
	local _0xD7D5 = _0x6EAE / 60
	_0x75C5 += dt * (2.4 * _0xD7D5)

	local _0x69BA = math.max(_0xE149 * 3, 500)
	local _0x2153 = #_0xE759
	local _0x6220 = math.clamp(480 * _0xD7D5, 260, 1800)
	local _0xC87E = math.floor(_0x1C1F * 4) % 3

	for i = _0x2153, 1, -1 do
		local _0x8A37 = _0xE759[i]
		if not _0x8A37 or not _0x8A37.Parent or _0x8A37.Anchored or not _0x8A37:IsDescendantOf(_0x11BC) then
			if _0x8A37 then _0xF93E[_0x8A37] = nil end
			table.remove(_0xE759, i)
		elseif _0xD1F0 then
			local _0xFB76 = i % 3
			local _0xA9FD = _0xD1F0.AssemblyLinearVelocity
			local _0xD058 = _0xA9FD * math.clamp(_0xA9FD.Magnitude * 0.004, 0.08, 0.25)
			local _0xAA73 = (_0xFB76 - 1) * 0.42 + (_0xC87E == _0xFB76 and 0 or 0.15)
			local _0xFB05 = Vector3.new(math.cos(_0xAA73), (_0xFB76 - 1) * 0.55, math.sin(_0xAA73)) * 2.2
			local _0xADEE = _0xD1F0.Position + _0xD058 + _0xFB05

			local _0xD820 = _0xADEE - _0x8A37.Position
			local _0xFC06 = _0xD820.Magnitude
			if _0xFC06 > 0.25 then
				local _0x5630 = _0xD820.Unit
				local _0x967B = (_0xFB76 == _0xC87E)
				local _0xB1D7 = _0x967B and 1.15 or 0.85

				local _0xE733
				if _0x2C3C then
					_0xE733 = (_0xFC06 <= 11.5)
				else
					_0xE733 = (_0xFC06 < 35) or _0x967B
				end

				local _0xC24C = _0x11BC.Gravity * dt * 0.2
				if _0x2C3C and _0xFC06 > 11.5 and (i % 4 == 0) then
					local _0x17B9 = { _0x8A37 }
					if _0xF70A then table.insert(_0x17B9, _0xF70A) end
					if _0xD1F0.Parent then table.insert(_0x17B9, _0xD1F0.Parent) end
					_0x6A43.FilterDescendantsInstances = _0x17B9
					local _0x23DD = _0x11BC:Raycast(_0x8A37.Position, _0x5630 * math.min(_0xFC06, 28), _0x6A43)
					if _0x23DD then
						_0xC24C += 45
					end
				end

				pcall(function()
					_0x8A37.CanCollide = _0xE733
					_0x8A37.AssemblyLinearVelocity = _0x5630 * (_0x6220 * _0xB1D7) + Vector3.new(0, _0xC24C, 0)
					_0x8A37.AssemblyAngularVelocity = _0x967B and Vector3.new(10, 16, 10) or Vector3.new(4, 6, 4)
				end)
			end
		elseif _0xD2C7 then
			if (_0x8A37.Position - _0x4406.Position).Magnitude <= _0x69BA then
				local _0xB86D = _0x75C5 + (i / math.max(1, _0x2153)) * (math.pi * 2)
				local _0xCDE5 = Vector3.new(
					_0x4406.Position.X + math.cos(_0xB86D) * _0xE149,
					_0x4406.Position.Y + 4 + math.sin(_0x1C1F * 2 + i) * 2.5,
					_0x4406.Position.Z + math.sin(_0xB86D) * _0xE149
				)
				local _0xE86C = _0xCDE5 - _0x8A37.Position
				local _0x460B = Vector3.new(_0x8A37.Position.X - _0x4406.Position.X, 0, _0x8A37.Position.Z - _0x4406.Position.Z)
				_0x460B = _0x460B.Magnitude > 1e-3 and _0x460B.Unit or Vector3.new(1, 0, 0)
				local _0x5D11 = Vector3.new(-_0x460B.Z, 0, _0x460B.X)

				local _0x39F5 = _0x5D11 * math.clamp(_0xE149 * 0.65 * _0xD7D5, 25, 650) + _0xE86C * (5 * _0xD7D5)
				if _0x39F5.Magnitude > 950 then _0x39F5 = _0x39F5.Unit * 950 end

				pcall(function()
					_0x8A37.CanCollide = false
					_0x8A37.AssemblyLinearVelocity = _0x8A37.AssemblyLinearVelocity:Lerp(_0x39F5, math.clamp(dt * 12, 0.2, 0.9))
					_0x8A37.AssemblyAngularVelocity = Vector3.new(0, 4 * _0xD7D5, 0)
				end)
			end
		end
	end
end))

local _0x1434 = false
_0x054D(_0xE7EF.MouseButton1Click:Connect(function()
	_0x1434 = not _0x1434
	_0x6CCE.Visible = not _0x1434
	_0xE7EF.Text = _0x1434 and string.char(43) or string.char(45)
	_0x0374.Size = _0x1434 and UDim2.new(0, 274, 0, 44) or UDim2.new(0, 274, 0, 416)
end))

_0x054D(_0xDB54.MouseButton1Click:Connect(function()
	if _0xAA55.__ZamaRingV8Cleanup then _0xAA55.__ZamaRingV8Cleanup() end
end))

_0xAA55.__ZamaRingV8Cleanup = function()
	_0x3D56 = false
	_0xD2C7 = false
	_0xC2D6 = false
	for _, _0x1493 in ipairs(_0x9CE4) do
		pcall(function() _0x1493:Disconnect() end)
	end
	table.clear(_0x9CE4)
	if _0x4EBD and _0x4EBD.Parent then _0x4EBD:Destroy() end
end
