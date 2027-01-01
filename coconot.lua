-- ZamaRingV8 (Giao diện tiếng Việt + Xuyên vỏ khi tiếp cận + Lọc mảnh vỡ rớt)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
while not LocalPlayer do
	task.wait()
	LocalPlayer = Players.LocalPlayer
end

local env = (getgenv and getgenv()) or _G
if env.__ZamaRingV8Cleanup then
	pcall(env.__ZamaRingV8Cleanup)
end

local connections = {}
local function trackConn(conn)
	table.insert(connections, conn)
	return conn
end

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
for _, name in ipairs({ "SuperRingPartsGUI", "ZamaRingV8_ModernUI" }) do
	local old = PlayerGui:FindFirstChild(name)
	if old then old:Destroy() end
end

-- Giữ quyền điều khiển vật lý quanh người chơi (Network / SimulationRadius)
if not env.Network then
	env.Network = {
		BaseParts = {},
		Velocity = Vector3.new(14, 14, 14),
	}
	pcall(function()
		LocalPlayer.ReplicationFocus = Workspace
	end)
	local sethidden = (getgenv and getgenv().sethiddenproperty) or sethiddenproperty
	trackConn(RunService.Heartbeat:Connect(function()
		if type(sethidden) == "function" then
			pcall(function()
				sethidden(LocalPlayer, "SimulationRadius", math.huge)
			end)
		end
	end))
end

-- ============================================================
-- GIAO DIỆN KÍNH TỐI (TIẾNG VIỆT)
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "ZamaRingV8_ModernUI"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = PlayerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 274, 0, 416)
main.Position = UDim2.new(1, -294, 0.5, -208)
main.BackgroundColor3 = Color3.fromRGB(16, 18, 25)
main.BorderSizePixel = 0
main.Active = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 16)

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(220, 58, 74)
mainStroke.Thickness = 1.2
mainStroke.Transparency = 0.25
mainStroke.Parent = main

local mainGrad = Instance.new("UIGradient")
mainGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(26, 29, 40)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(13, 14, 20)),
})
mainGrad.Rotation = 135
mainGrad.Parent = main

-- Thanh tiêu đề
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 44)
header.BackgroundColor3 = Color3.fromRGB(24, 27, 37)
header.BorderSizePixel = 0
header.Parent = main
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 16)

local accentDot = Instance.new("Frame")
accentDot.Size = UDim2.new(0, 8, 0, 8)
accentDot.Position = UDim2.new(0, 14, 0.5, -4)
accentDot.BackgroundColor3 = Color3.fromRGB(239, 68, 68)
accentDot.BorderSizePixel = 0
accentDot.Parent = header
Instance.new("UICorner", accentDot).CornerRadius = UDim.new(1, 0)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -96, 1, 0)
title.Position = UDim2.new(0, 28, 0, 0)
title.BackgroundTransparency = 1
title.Text = "VÒNG MẢNH V8"
title.TextColor3 = Color3.fromRGB(248, 250, 252)
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 26, 0, 26)
minBtn.Position = UDim2.new(1, -64, 0.5, -13)
minBtn.BackgroundColor3 = Color3.fromRGB(38, 42, 56)
minBtn.TextColor3 = Color3.fromRGB(226, 232, 240)
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 15
minBtn.Text = "-"
minBtn.Parent = header
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 7)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 26, 0, 26)
closeBtn.Position = UDim2.new(1, -33, 0.5, -13)
closeBtn.BackgroundColor3 = Color3.fromRGB(153, 27, 27)
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
closeBtn.Text = "X"
closeBtn.Parent = header
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 7)

-- Kéo thả bằng chuột và cảm ứng
local dragging, dragInput, dragStart, startPos = false, nil, nil, nil
trackConn(header.InputBegan:Connect(function(inp)
	if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = inp.Position
		startPos = main.Position
		inp.Changed:Connect(function()
			if inp.UserInputState == Enum.UserInputState.End then dragging = false end
		end)
	end
end))
trackConn(header.InputChanged:Connect(function(inp)
	if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
		dragInput = inp
	end
end))
trackConn(UserInputService.InputChanged:Connect(function(inp)
	if inp == dragInput and dragging then
		local delta = inp.Position - dragStart
		main.Position = UDim2.new(
			startPos.X.Scale, startPos.X.Offset + delta.X,
			startPos.Y.Scale, startPos.Y.Offset + delta.Y
		)
	end
end))

local body = Instance.new("Frame")
body.Size = UDim2.new(1, -24, 1, -58)
body.Position = UDim2.new(0, 12, 0, 50)
body.BackgroundTransparency = 1
body.Parent = main

local function makeActionBtn(posY, height, text, color)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, 0, 0, height)
	b.Position = UDim2.new(0, 0, 0, posY)
	b.BackgroundColor3 = color
	b.TextColor3 = Color3.fromRGB(255, 255, 255)
	b.Font = Enum.Font.GothamBold
	b.TextSize = 13
	b.Text = text
	b.Parent = body
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)
	local s = Instance.new("UIStroke")
	s.Color = Color3.fromRGB(255, 255, 255)
	s.Transparency = 0.85
	s.Thickness = 1
	s.Parent = b
	return b
end

local ringToggleBtn = makeActionBtn(0, 36, "GOM MẢNH: TẮT", Color3.fromRGB(37, 99, 235))
local launchBtn = makeActionBtn(44, 36, "ĐẨY NGƯỜI GẦN NHẤT", Color3.fromRGB(22, 163, 74))
local stopLaunchBtn = makeActionBtn(88, 34, "DỪNG ĐẨY", Color3.fromRGB(185, 28, 28))

local pillsRow = Instance.new("Frame")
pillsRow.Size = UDim2.new(1, 0, 0, 30)
pillsRow.Position = UDim2.new(0, 0, 0, 130)
pillsRow.BackgroundTransparency = 1
pillsRow.Parent = body

local fallenOnlyBtn = Instance.new("TextButton")
fallenOnlyBtn.Size = UDim2.new(0.54, -3, 1, 0)
fallenOnlyBtn.BackgroundColor3 = Color3.fromRGB(21, 128, 61)
fallenOnlyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
fallenOnlyBtn.Font = Enum.Font.GothamBold
fallenOnlyBtn.TextSize = 11
fallenOnlyBtn.Text = "CHỈ MẢNH RỚT: BẬT"
fallenOnlyBtn.Parent = pillsRow
Instance.new("UICorner", fallenOnlyBtn).CornerRadius = UDim.new(0, 8)

local phaseHitboxBtn = Instance.new("TextButton")
phaseHitboxBtn.Size = UDim2.new(0.46, -3, 1, 0)
phaseHitboxBtn.Position = UDim2.new(0.54, 3, 0, 0)
phaseHitboxBtn.BackgroundColor3 = Color3.fromRGB(124, 58, 237)
phaseHitboxBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
phaseHitboxBtn.Font = Enum.Font.GothamBold
phaseHitboxBtn.TextSize = 11
phaseHitboxBtn.Text = "XUYÊN VỎ: BẬT"
phaseHitboxBtn.Parent = pillsRow
Instance.new("UICorner", phaseHitboxBtn).CornerRadius = UDim.new(0, 8)

local function makeStepperRow(posY, labelText)
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, 0, 0, 38)
	row.Position = UDim2.new(0, 0, 0, posY)
	row.BackgroundColor3 = Color3.fromRGB(25, 28, 39)
	row.BorderSizePixel = 0
	row.Parent = body
	Instance.new("UICorner", row).CornerRadius = UDim.new(0, 10)

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(63, 70, 92)
	stroke.Transparency = 0.5
	stroke.Thickness = 1
	stroke.Parent = row

	local dec = Instance.new("TextButton")
	dec.Size = UDim2.new(0, 36, 0, 28)
	dec.Position = UDim2.new(0, 5, 0.5, -14)
	dec.BackgroundColor3 = Color3.fromRGB(42, 47, 63)
	dec.TextColor3 = Color3.fromRGB(248, 250, 252)
	dec.Font = Enum.Font.GothamBold
	dec.TextSize = 15
	dec.Text = "<"
	dec.Parent = row
	Instance.new("UICorner", dec).CornerRadius = UDim.new(0, 7)

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -92, 1, 0)
	lbl.Position = UDim2.new(0, 46, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.TextColor3 = Color3.fromRGB(241, 245, 249)
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = 12
	lbl.Text = labelText
	lbl.Parent = row

	local inc = Instance.new("TextButton")
	inc.Size = UDim2.new(0, 36, 0, 28)
	inc.Position = UDim2.new(1, -41, 0.5, -14)
	inc.BackgroundColor3 = Color3.fromRGB(42, 47, 63)
	inc.TextColor3 = Color3.fromRGB(248, 250, 252)
	inc.Font = Enum.Font.GothamBold
	inc.TextSize = 15
	inc.Text = ">"
	inc.Parent = row
	Instance.new("UICorner", inc).CornerRadius = UDim.new(0, 7)

	return dec, lbl, inc
end

local radius = 90
local speed = 60
local maxDebris = 120
local MIN_DEBRIS, MAX_DEBRIS, DEBRIS_STEP = 10, 400, 10

local radDecBtn, radiusLbl, radIncBtn = makeStepperRow(170, "Bán kính: " .. radius)
local spdDecBtn, speedLbl, spdIncBtn = makeStepperRow(215, "Tốc độ: " .. speed)
local debDecBtn, debrisLbl, debIncBtn = makeStepperRow(260, "Mảnh vỡ: 0/" .. maxDebris)

local statusBar = Instance.new("TextLabel")
statusBar.Size = UDim2.new(1, 0, 0, 34)
statusBar.Position = UDim2.new(0, 0, 0, 308)
statusBar.BackgroundColor3 = Color3.fromRGB(15, 17, 24)
statusBar.TextColor3 = Color3.fromRGB(148, 163, 184)
statusBar.Font = Enum.Font.GothamSemibold
statusBar.TextSize = 11
statusBar.TextWrapped = true
statusBar.Text = "Xuyên vỏ: đi qua tường/rào, bật va chạm ở tâm"
statusBar.Parent = body
Instance.new("UICorner", statusBar).CornerRadius = UDim.new(0, 8)

-- ============================================================
-- PHÁT HIỆN RƠI SỚM + QUÉT MAP THEO TỪNG ĐỢT
-- ============================================================
local DROP_THRESHOLD = 1.6
local VEL_THRESHOLD = 3.2
local ANG_VEL_THRESHOLD = 1.5
local SCAN_BUDGET_PER_TICK = 60
local SCAN_INTERVAL = 0.25

local parts = {}
local partSet = {}
local baselineY = setmetatable({}, { __mode = "k" })
local claimedParts = setmetatable({}, { __mode = "k" })

local candidateQueue = {}
local candidateSet = setmetatable({}, { __mode = "k" })
local scanCursor = 1
local currentStructure = nil

local fallenOnly = true
local phaseHitbox = true -- Xuyên tường/rào chắn ở xa, chỉ bật va chạm khi áp sát mục tiêu
local ringEnabled = false
local launchEnabled = false

local function updateDebrisLabel()
	debrisLbl.Text = string.format("Mảnh vỡ: %d/%d", #parts, maxDebris)
end

local function trimDebrisToCap()
	while #parts > maxDebris do
		local removed = table.remove(parts)
		if removed then partSet[removed] = nil end
	end
	updateDebrisLabel()
end

local function isCharacterPart(obj)
	for _, plr in ipairs(Players:GetPlayers()) do
		local c = plr.Character
		if c and obj:IsDescendantOf(c) then return true end
	end
	return false
end

local function isBaseEligible(obj)
	if not obj or not obj:IsA("BasePart") or obj.Anchored then return false end
	if not obj:IsDescendantOf(Workspace) then return false end
	if obj.Massless then return false end
	local sz = obj.Size
	if (sz.X * sz.Y * sz.Z) < 1.5 then return false end
	if isCharacterPart(obj) then return false end
	if obj.Parent and obj.Parent:FindFirstChildOfClass("Humanoid") then return false end
	if obj.Name:lower() == "handle" then return false end
	return true
end

local function enqueueCandidate(obj)
	if not obj or not obj:IsA("BasePart") or obj.Anchored then return end
	if candidateSet[obj] or isCharacterPart(obj) then return end
	candidateSet[obj] = true
	if baselineY[obj] == nil then baselineY[obj] = obj.Position.Y end
	table.insert(candidateQueue, obj)
end

local function getScanRoot()
	local structure = Workspace:FindFirstChild("Structure")
	if structure then
		local mapModel = structure:FindFirstChildOfClass("Model")
		return mapModel or structure
	end
	return Workspace
end

local function rebuildCandidateQueue()
	table.clear(candidateQueue)
	scanCursor = 1
	local root = getScanRoot()
	currentStructure = root

	local ok, desc = pcall(function() return root:GetDescendants() end)
	if not ok or not desc then return end

	for i = 1, #desc do
		local obj = desc[i]
		if obj:IsA("BasePart") and not obj.Anchored and not candidateSet[obj] and not isCharacterPart(obj) then
			candidateSet[obj] = true
			baselineY[obj] = obj.Position.Y
			table.insert(candidateQueue, obj)
		end
	end
end

local function hasFallenOrDetached(part)
	if claimedParts[part] then return true end
	local baseY = baselineY[part]
	if baseY == nil then
		baselineY[part] = part.Position.Y
		return false
	end
	local dropped = (baseY - part.Position.Y) >= DROP_THRESHOLD
	local moving = part.AssemblyLinearVelocity.Magnitude >= VEL_THRESHOLD
		or part.AssemblyAngularVelocity.Magnitude >= ANG_VEL_THRESHOLD
	if dropped or moving then
		claimedParts[part] = true
		return true
	end
	return false
end

local function tryAddPart(obj, forceClaim)
	if not isBaseEligible(obj) or partSet[obj] then return end
	if #parts >= maxDebris then return end
	if not fallenOnly or forceClaim or hasFallenOrDetached(obj) then
		partSet[obj] = true
		claimedParts[obj] = true
		table.insert(parts, obj)
		pcall(function()
			obj.CanCollide = false
			obj.CustomPhysicalProperties = PhysicalProperties.new(0, 0, 0, 0, 0)
		end)
	end
end

local scanActive = true
task.spawn(function()
	rebuildCandidateQueue()
	if not fallenOnly then
		for i = 1, math.min(#candidateQueue, maxDebris) do
			tryAddPart(candidateQueue[i], false)
		end
	end
end)

trackConn(Workspace.DescendantAdded:Connect(function(obj)
	if not scanActive or not obj:IsA("BasePart") then return end
	task.defer(function()
		if not scanActive or not obj.Parent or obj.Anchored or isCharacterPart(obj) then return end
		enqueueCandidate(obj)
		local isFreshDebris = obj.AssemblyLinearVelocity.Magnitude >= VEL_THRESHOLD
		tryAddPart(obj, isFreshDebris)
	end)
end))

trackConn(Workspace.DescendantRemoving:Connect(function(obj)
	if not partSet[obj] then return end
	partSet[obj] = nil
	local idx = table.find(parts, obj)
	if idx then table.remove(parts, idx) end
end))

-- Nút điều khiển
trackConn(ringToggleBtn.MouseButton1Click:Connect(function()
	ringEnabled = not ringEnabled
	ringToggleBtn.Text = ringEnabled and "GOM MẢNH: BẬT" or "GOM MẢNH: TẮT"
	ringToggleBtn.BackgroundColor3 = ringEnabled and Color3.fromRGB(29, 78, 216) or Color3.fromRGB(37, 99, 235)
end))

trackConn(launchBtn.MouseButton1Click:Connect(function()
	launchEnabled = true
	launchBtn.Text = "ĐANG ĐẨY..."
end))

trackConn(stopLaunchBtn.MouseButton1Click:Connect(function()
	launchEnabled = false
	launchBtn.Text = "ĐẨY NGƯỜI GẦN NHẤT"
end))

trackConn(fallenOnlyBtn.MouseButton1Click:Connect(function()
	fallenOnly = not fallenOnly
	fallenOnlyBtn.Text = fallenOnly and "CHỈ MẢNH RỚT: BẬT" or "CHỈ MẢNH RỚT: TẮT"
	fallenOnlyBtn.BackgroundColor3 = fallenOnly and Color3.fromRGB(21, 128, 61) or Color3.fromRGB(71, 85, 105)
end))

trackConn(phaseHitboxBtn.MouseButton1Click:Connect(function()
	phaseHitbox = not phaseHitbox
	phaseHitboxBtn.Text = phaseHitbox and "XUYÊN VỎ: BẬT" or "XUYÊN VỎ: TẮT"
	phaseHitboxBtn.BackgroundColor3 = phaseHitbox and Color3.fromRGB(124, 58, 237) or Color3.fromRGB(71, 85, 105)
	statusBar.Text = phaseHitbox and "Xuyên vỏ: đi qua tường/rào, bật va chạm ở tâm" or "Va chạm thường: bật va chạm sớm"
end))

trackConn(radDecBtn.MouseButton1Click:Connect(function()
	radius = math.max(5, radius - 5)
	radiusLbl.Text = "Bán kính: " .. radius
end))
trackConn(radIncBtn.MouseButton1Click:Connect(function()
	radius = math.min(1000, radius + 5)
	radiusLbl.Text = "Bán kính: " .. radius
end))
trackConn(spdDecBtn.MouseButton1Click:Connect(function()
	speed = math.max(5, speed - 5)
	speedLbl.Text = "Tốc độ: " .. speed
end))
trackConn(spdIncBtn.MouseButton1Click:Connect(function()
	speed = math.min(400, speed + 5)
	speedLbl.Text = "Tốc độ: " .. speed
end))
trackConn(debDecBtn.MouseButton1Click:Connect(function()
	maxDebris = math.max(MIN_DEBRIS, maxDebris - DEBRIS_STEP)
	trimDebrisToCap()
end))
trackConn(debIncBtn.MouseButton1Click:Connect(function()
	maxDebris = math.min(MAX_DEBRIS, maxDebris + DEBRIS_STEP)
	updateDebrisLabel()
end))

local function getNearestPlayerRoot(myPos)
	local bestRoot, bestDist = nil, math.huge
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer then
			local c = plr.Character
			local hum = c and c:FindFirstChildOfClass("Humanoid")
			local root = c and (c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("Torso") or c:FindFirstChild("UpperTorso"))
			if hum and hum.Health > 0 and root then
				local d = (root.Position - myPos).Magnitude
				if d < bestDist then
					bestDist = d
					bestRoot = root
				end
			end
		end
	end
	return bestRoot
end

local orbitAngle = 0
local elapsed = 0
local discoveryAccumulator = 0
local uiAccumulator = 0

local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude

trackConn(RunService.Heartbeat:Connect(function(dt)
	elapsed += dt
	local char = LocalPlayer.Character
	local myRoot = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso"))
	if not myRoot then return end

	local desiredRoot = getScanRoot()
	if desiredRoot ~= currentStructure then
		rebuildCandidateQueue()
	end

	discoveryAccumulator += dt
	if discoveryAccumulator >= SCAN_INTERVAL and (ringEnabled or launchEnabled) and #parts < maxDebris then
		discoveryAccumulator = 0
		local queueLen = #candidateQueue
		if queueLen > 0 then
			local checked = 0
			while checked < SCAN_BUDGET_PER_TICK and #parts < maxDebris and queueLen > 0 do
				if scanCursor > queueLen then scanCursor = 1 end
				local obj = candidateQueue[scanCursor]
				scanCursor += 1
				checked += 1

				if obj and obj.Parent and not obj.Anchored then
					if not partSet[obj] then tryAddPart(obj, false) end
				else
					candidateQueue[scanCursor - 1] = candidateQueue[queueLen]
					candidateQueue[queueLen] = nil
					queueLen -= 1
					scanCursor -= 1
				end
			end
		end
	end

	uiAccumulator += dt
	if uiAccumulator >= 0.15 then
		uiAccumulator = 0
		updateDebrisLabel()
	end

	local targetRoot = launchEnabled and getNearestPlayerRoot(myRoot.Position) or nil
	local speedFactor = speed / 60
	orbitAngle += dt * (2.4 * speedFactor)

	local maxScanDist = math.max(radius * 3, 500)
	local count = #parts
	local launchSpeed = math.clamp(480 * speedFactor, 260, 1800)
	local activeBurstSlot = math.floor(elapsed * 4) % 3

	for i = count, 1, -1 do
		local p = parts[i]
		if not p or not p.Parent or p.Anchored or not p:IsDescendantOf(Workspace) then
			if p then partSet[p] = nil end
			table.remove(parts, i)
		elseif targetRoot then
			local burstSlot = i % 3
			local leadVel = targetRoot.AssemblyLinearVelocity
			local leadOffset = leadVel * math.clamp(leadVel.Magnitude * 0.004, 0.08, 0.25)
			local spreadAngle = (burstSlot - 1) * 0.42 + (activeBurstSlot == burstSlot and 0 or 0.15)
			local spread = Vector3.new(math.cos(spreadAngle), (burstSlot - 1) * 0.55, math.sin(spreadAngle)) * 2.2
			local aimPos = targetRoot.Position + leadOffset + spread

			local delta = aimPos - p.Position
			local dist = delta.Magnitude
			if dist > 0.25 then
				local dir = delta.Unit
				local isBurstNow = (burstSlot == activeBurstSlot)
				local velScale = isBurstNow and 1.15 or 0.85

				local shouldCollide
				if phaseHitbox then
					shouldCollide = (dist <= 11.5)
				else
					shouldCollide = (dist < 35) or isBurstNow
				end

				local nudgeY = Workspace.Gravity * dt * 0.2
				if phaseHitbox and dist > 11.5 and (i % 4 == 0) then
					local filter = { p }
					if char then table.insert(filter, char) end
					if targetRoot.Parent then table.insert(filter, targetRoot.Parent) end
					rayParams.FilterDescendantsInstances = filter
					local hit = Workspace:Raycast(p.Position, dir * math.min(dist, 28), rayParams)
					if hit then
						nudgeY += 45
					end
				end

				pcall(function()
					p.CanCollide = shouldCollide
					p.AssemblyLinearVelocity = dir * (launchSpeed * velScale) + Vector3.new(0, nudgeY, 0)
					p.AssemblyAngularVelocity = isBurstNow and Vector3.new(10, 16, 10) or Vector3.new(4, 6, 4)
				end)
			end
		elseif ringEnabled then
			if (p.Position - myRoot.Position).Magnitude <= maxScanDist then
				local angle = orbitAngle + (i / math.max(1, count)) * (math.pi * 2)
				local goal = Vector3.new(
					myRoot.Position.X + math.cos(angle) * radius,
					myRoot.Position.Y + 4 + math.sin(elapsed * 2 + i) * 2.5,
					myRoot.Position.Z + math.sin(angle) * radius
				)
				local toGoal = goal - p.Position
				local radial = Vector3.new(p.Position.X - myRoot.Position.X, 0, p.Position.Z - myRoot.Position.Z)
				radial = radial.Magnitude > 1e-3 and radial.Unit or Vector3.new(1, 0, 0)
				local tangent = Vector3.new(-radial.Z, 0, radial.X)

				local vel = tangent * math.clamp(radius * 0.65 * speedFactor, 25, 650) + toGoal * (5 * speedFactor)
				if vel.Magnitude > 950 then vel = vel.Unit * 950 end

				pcall(function()
					p.CanCollide = false
					p.AssemblyLinearVelocity = p.AssemblyLinearVelocity:Lerp(vel, math.clamp(dt * 12, 0.2, 0.9))
					p.AssemblyAngularVelocity = Vector3.new(0, 4 * speedFactor, 0)
				end)
			end
		end
	end
end))

local minimized = false
trackConn(minBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	body.Visible = not minimized
	minBtn.Text = minimized and "+" or "-"
	main.Size = minimized and UDim2.new(0, 274, 0, 44) or UDim2.new(0, 274, 0, 416)
end))

trackConn(closeBtn.MouseButton1Click:Connect(function()
	if env.__ZamaRingV8Cleanup then env.__ZamaRingV8Cleanup() end
end))

env.__ZamaRingV8Cleanup = function()
	scanActive = false
	ringEnabled = false
	launchEnabled = false
	for _, c in ipairs(connections) do
		pcall(function() c:Disconnect() end)
	end
	table.clear(connections)
	if gui and gui.Parent then gui:Destroy() end
end
