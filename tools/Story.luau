-- Bloxtown Tales story toolkit (Edit mode). require(game.ServerStorage.Story:Clone())
local S = {}
local RAD = math.rad
local function A(x, y, z) return CFrame.Angles(RAD(x or 0), RAD(y or 0), RAD(z or 0)) end
S.A = A

S.root = workspace:FindFirstChild("Set") or Instance.new("Folder")
S.root.Name = "Set"; S.root.Parent = workspace

function S.part(props, parent)
	local p = Instance.new(props.Class or "Part")
	p.Anchored = true; p.TopSurface = Enum.SurfaceType.Smooth; p.BottomSurface = Enum.SurfaceType.Smooth
	p.Material = Enum.Material.SmoothPlastic
	for k, v in props do if k ~= "Class" then p[k] = v end end
	p.Parent = parent or S.root
	return p
end
local part = S.part

function S.light(p, color, range, bright)
	local l = Instance.new("PointLight"); l.Color = color; l.Range = range or 12; l.Brightness = bright or 2; l.Parent = p
	return l
end

-- string of bulbs from a to b
function S.bulbs(a, b, n, parent)
	local cols = {Color3.fromRGB(255,80,80), Color3.fromRGB(255,220,60), Color3.fromRGB(80,200,255), Color3.fromRGB(120,255,120), Color3.fromRGB(255,120,230)}
	part({Size = Vector3.new(0.12, 0.12, (b - a).Magnitude), CFrame = CFrame.lookAt((a + b) / 2, b), Color = Color3.fromRGB(30,30,30)}, parent)
	for i = 0, n do
		local t = i / n; local pos = a:Lerp(b, t) - Vector3.new(0, math.sin(t * math.pi) * 1.2, 0)
		local c = cols[i % #cols + 1]
		local bp = part({Shape = Enum.PartType.Ball, Size = Vector3.new(0.6,0.6,0.6), Position = pos, Color = c, Material = Enum.Material.Neon}, parent)
		if i % 3 == 0 then S.light(bp, c, 10, 1.5) end
	end
end

function S.house(cf, color, roof, parent)
	local m = Instance.new("Model"); m.Name = "House"; m.Parent = parent or S.root
	part({Size = Vector3.new(34, 18, 24), CFrame = cf * CFrame.new(0, 9, 0), Color = color}, m)
	for _, s in {-1, 1} do
		part({Size = Vector3.new(36, 1, 15), CFrame = cf * CFrame.new(0, 23, s * 6.2) * A(s * -38, 0, 0), Color = roof}, m)
	end
	part({Size = Vector3.new(34, 7, 1), CFrame = cf * CFrame.new(0, 20, 0), Color = roof}, m)
	part({Size = Vector3.new(5, 9, 0.4), CFrame = cf * CFrame.new(0, 4.5, 12.1), Color = Color3.fromRGB(110,70,40)}, m)
	for _, x in {-10, 10} do
		local w = part({Size = Vector3.new(6, 5, 0.3), CFrame = cf * CFrame.new(x, 10, 12.1), Color = Color3.fromRGB(255,214,120), Material = Enum.Material.Neon}, m)
		S.light(w, Color3.fromRGB(255,200,120), 14, 1)
		part({Size = Vector3.new(7, 6, 0.2), CFrame = cf * CFrame.new(x, 10, 12.0), Color = Color3.fromRGB(240,240,240)}, m)
	end
	return m
end

function S.tree(pos, parent)
	part({Shape = Enum.PartType.Cylinder, Size = Vector3.new(8, 1.6, 1.6), CFrame = CFrame.new(pos + Vector3.new(0, 4, 0)) * A(0, 0, 90), Color = Color3.fromRGB(100,70,45)}, parent)
	part({Shape = Enum.PartType.Ball, Size = Vector3.new(9, 9, 9), Position = pos + Vector3.new(0, 10, 0), Color = Color3.fromRGB(40,120,50), Material = Enum.Material.Grass}, parent)
end

function S.lamp(pos, parent)
	part({Size = Vector3.new(0.6, 14, 0.6), Position = pos + Vector3.new(0, 7, 0), Color = Color3.fromRGB(40,40,45)}, parent)
	local h = part({Size = Vector3.new(1.6, 0.8, 1.6), Position = pos + Vector3.new(0, 14.2, 0), Color = Color3.fromRGB(255,240,200), Material = Enum.Material.Neon}, parent)
	local sl = Instance.new("SpotLight"); sl.Face = Enum.NormalId.Bottom; sl.Range = 26; sl.Angle = 110; sl.Brightness = 3; sl.Color = Color3.fromRGB(255,225,170); sl.Parent = h
end

function S.car(cf, color, parent)
	local m = Instance.new("Model"); m.Name = "Car"; m.Parent = parent or S.root
	part({Size = Vector3.new(14, 3, 7), CFrame = cf * CFrame.new(0, 2.2, 0), Color = color}, m)
	part({Size = Vector3.new(8, 2.6, 6.4), CFrame = cf * CFrame.new(-0.5, 5, 0), Color = color}, m)
	part({Size = Vector3.new(8.1, 1.8, 6.5), CFrame = cf * CFrame.new(-0.5, 5.1, 0), Color = Color3.fromRGB(150,200,230), Transparency = 0.3}, m)
	for _, x in {-4.5, 4.5} do for _, z in {-3.3, 3.3} do
		part({Shape = Enum.PartType.Cylinder, Size = Vector3.new(1, 2.6, 2.6), CFrame = cf * CFrame.new(x, 1.3, z) * A(0, 90, 0), Color = Color3.fromRGB(20,20,20)}, m)
	end end
	for _, z in {-2.4, 2.4} do
		local hl = part({Size = Vector3.new(0.3, 0.8, 1.4), CFrame = cf * CFrame.new(7.05, 2.6, z), Color = Color3.fromRGB(255,250,220), Material = Enum.Material.Neon}, m)
		local sl = Instance.new("SpotLight"); sl.Face = Enum.NormalId.Right; sl.Range = 30; sl.Brightness = 2; sl.Parent = hl
	end
	return m
end

-------------------------------------------------- characters
S.FACE = {happy = 28999175, shock = 7074882, grin = 616395480, smile = 12145059, nervous = 7317606, evil = 8329438, angry = 7074827, uwu = 15431991}

local function weldTo(p, base, off)
	p.CFrame = base.CFrame * off
	p:SetAttribute("off", base.Name)
	return p
end

-- spec: name, skin, shirt, pants, shoes, face, hair{color,kind}, hat{kind,color}, glasses, scale
function S.char(spec)
	local d = Instance.new("HumanoidDescription")
	local skin = spec.skin or Color3.fromRGB(255, 215, 170)
	for _, k in {"HeadColor", "LeftArmColor", "RightArmColor"} do d[k] = skin end
	d.TorsoColor = spec.shirt or Color3.fromRGB(40, 180, 70)
	d.LeftLegColor = spec.pants or Color3.fromRGB(40, 60, 140); d.RightLegColor = d.LeftLegColor
	local m = game.Players:CreateHumanoidModelFromDescription(d, Enum.HumanoidRigType.R15)
	m.Name = spec.name or "Char"
	for _, p in m:GetDescendants() do
		if p:IsA("BasePart") then
			p.Anchored = true; p.Material = Enum.Material.SmoothPlastic
			if p.Name:find("Hand") then p.Color = skin end
			if p.Name:find("UpperArm") or p.Name:find("LowerArm") then p.Color = spec.sleeves or d.TorsoColor end
			if p.Name:find("Foot") then p.Color = spec.shoes or Color3.fromRGB(240, 240, 240) end
		end
	end
	if spec.sleeves == "skin" then for _, n in {"LeftUpperArm","RightUpperArm","LeftLowerArm","RightLowerArm"} do m[n].Color = skin end end
	local head = m.Head
	head.Transparency = 1
	for _, c in head:GetChildren() do if c:IsA("Decal") or c:IsA("FaceControls") or c:IsA("WrapTarget") then c:Destroy() end end
	local fh = Instance.new("Part"); fh.Name = "FakeHead"; fh.Anchored = true; fh.Size = Vector3.new(2, 1, 1); fh.Color = skin; fh.CanCollide = false
	local sm = Instance.new("SpecialMesh"); sm.MeshType = Enum.MeshType.Head; sm.Scale = Vector3.new(1.25, 1.25, 1.25); sm.Parent = fh
	local fd = Instance.new("Decal"); fd.Name = "face"; fd.Face = Enum.NormalId.Front; fd.Parent = fh
	fh.Parent = m
	local extras = Instance.new("Folder"); extras.Name = "Extras"; extras.Parent = m
	local function x(props) local p = S.part(props, extras); p.CanCollide = false; return p end
	-- extras are defined relative to FakeHead (head size ~2.5 x 1.25 x 1.25 visually)
	local offs = {}
	if spec.hair then
		local hc = spec.hair.color or Color3.fromRGB(110, 65, 35)
		if spec.hair.kind == "bun" then
			offs[x({Size = Vector3.new(1.32, 0.42, 1.32), Color = hc, Name = "Hair"})] = CFrame.new(0, 0.55, -0.03)
			offs[x({Shape = Enum.PartType.Ball, Size = Vector3.new(0.7, 0.7, 0.7), Color = hc, Name = "Bun"})] = CFrame.new(0, 0.9, -0.3)
		elseif spec.hair.kind == "long" then
			offs[x({Size = Vector3.new(1.32, 0.42, 1.32), Color = hc, Name = "Hair"})] = CFrame.new(0, 0.55, -0.03)
			offs[x({Size = Vector3.new(1.34, 1.5, 0.25), Color = hc, Name = "HairBack"})] = CFrame.new(0, -0.05, -0.62)
		else
			offs[x({Size = Vector3.new(1.34, 0.36, 1.34), Color = hc, Name = "Hair"})] = CFrame.new(0, 0.54, 0.03)
			offs[x({Size = Vector3.new(1.34, 0.22, 0.3), Color = hc, Name = "Fringe"})] = CFrame.new(0, 0.45, 0.58) * A(-15, 0, 0)
		end
	end
	if spec.hat then
		local k, c = spec.hat.kind, spec.hat.color or Color3.fromRGB(220, 30, 40)
		if k == "headband" then
			offs[x({Size = Vector3.new(1.38, 0.2, 1.38), Color = c, Name = "Band"})] = CFrame.new(0, 0.33, 0)
		elseif k == "beanie" then
			offs[x({Size = Vector3.new(1.38, 0.6, 1.38), Color = c, Name = "Beanie"})] = CFrame.new(0, 0.62, 0)
			offs[x({Size = Vector3.new(1.42, 0.2, 1.42), Color = c:Lerp(Color3.new(1,1,1), 0.25), Name = "Cuff"})] = CFrame.new(0, 0.33, 0)
		elseif k == "party" then
			local p = x({Size = Vector3.new(1, 1, 1), Color = c, Name = "PartyHat"})
			local mm = Instance.new("SpecialMesh"); mm.MeshType = Enum.MeshType.FileMesh; mm.MeshId = "rbxassetid://1033714"; mm.Scale = Vector3.new(0.45, 0.65, 0.45); mm.VertexColor = Vector3.new(c.R, c.G, c.B); mm.Parent = p
			offs[p] = CFrame.new(0, 1.0, 0) * A(0, 0, -8)
		elseif k == "top" then
			offs[x({Shape = Enum.PartType.Cylinder, Size = Vector3.new(0.1, 1.7, 1.7), Color = c, Name = "Brim"})] = CFrame.new(0, 0.62, 0) * A(0, 0, 90)
			offs[x({Shape = Enum.PartType.Cylinder, Size = Vector3.new(1.0, 1.05, 1.05), Color = c, Name = "Top"})] = CFrame.new(0, 1.15, 0) * A(0, 0, 90)
			offs[x({Shape = Enum.PartType.Cylinder, Size = Vector3.new(0.22, 1.08, 1.08), Color = Color3.fromRGB(200, 30, 40), Name = "Ribbon"})] = CFrame.new(0, 0.78, 0) * A(0, 0, 90)
		elseif k == "cap" then
			offs[x({Size = Vector3.new(1.36, 0.42, 1.36), Color = c, Name = "Cap"})] = CFrame.new(0, 0.55, 0)
			offs[x({Size = Vector3.new(1.0, 0.1, 0.6), Color = c, Name = "Visor"})] = CFrame.new(0, 0.38, 0.85)
		end
	end
	if spec.glasses then
		for _, sx in {-0.26, 0.26} do
			offs[x({Size = Vector3.new(0.4, 0.3, 0.06), Color = Color3.fromRGB(20, 20, 20), Transparency = 0.35, Name = "Lens"})] = CFrame.new(sx, 0.12, 0.64)
		end
		offs[x({Size = Vector3.new(1.0, 0.05, 0.05), Color = Color3.fromRGB(20, 20, 20), Name = "Bridge"})] = CFrame.new(0, 0.2, 0.65)
	end
	for p, o in offs do p:SetAttribute("ox", o) end
	S._offs = S._offs or {}
	S._offs[m] = offs
	m.Parent = S.chars or S.root
	S.face(m, spec.face or "smile")
	return m
end

function S.face(m, f)
	local id = S.FACE[f] or f
	m.FakeHead.face.Texture = "rbxassetid://" .. tostring(id)
end

-- pose: table of joint name -> {x,y,z} degrees. cf = world CFrame for HumanoidRootPart.
local CHAIN = {
	{"LowerTorso", "Root"}, {"UpperTorso", "Waist"}, {"Head", "Neck"},
	{"LeftUpperArm", "LeftShoulder"}, {"LeftLowerArm", "LeftElbow"}, {"LeftHand", "LeftWrist"},
	{"RightUpperArm", "RightShoulder"}, {"RightLowerArm", "RightElbow"}, {"RightHand", "RightWrist"},
	{"LeftUpperLeg", "LeftHip"}, {"LeftLowerLeg", "LeftKnee"}, {"LeftFoot", "LeftAnkle"},
	{"RightUpperLeg", "RightHip"}, {"RightLowerLeg", "RightKnee"}, {"RightFoot", "RightAnkle"},
}
function S.pose(m, cf, pose)
	pose = pose or {}
	m.HumanoidRootPart.CFrame = cf
	m.HumanoidRootPart.Transparency = 1
	for _, e in CHAIN do
		local child = m[e[1]]; local c = child:FindFirstChild(e[2])
		local a0, a1 = c.Attachment0, c.Attachment1
		local r = pose[e[2]] and A(pose[e[2]][1], pose[e[2]][2], pose[e[2]][3]) or CFrame.new()
		child.CFrame = a0.WorldCFrame * r * a1.CFrame:Inverse()
	end
	local head = m.Head
	m.FakeHead.CFrame = head.CFrame * CFrame.new(0, 0.05, 0)
	for _, p in m.Extras:GetChildren() do local o = p:GetAttribute("ox"); if o then p.CFrame = m.FakeHead.CFrame * CFrame.Angles(0, math.pi, 0) * o end end
	return m
end

-- handy poses
S.P = {
	stand = {},
	wave = {RightShoulder = {0, 0, 150}, RightElbow = {0, 0, 20}},
	cheer = {RightShoulder = {0, 0, 160}, LeftShoulder = {0, 0, -160}, RightElbow = {0, 0, 15}, LeftElbow = {0, 0, -15}},
	dance1 = {RightShoulder = {0, 0, 140}, LeftShoulder = {0, 0, -40}, Waist = {0, 15, 8}, LeftHip = {0, 0, -10}, Neck = {0, 0, 10}},
	dance2 = {LeftShoulder = {0, 0, -140}, RightShoulder = {0, 0, 40}, Waist = {0, -15, -8}, RightHip = {0, 0, 10}, Neck = {0, 0, -10}},
	shrug = {RightShoulder = {0, 0, 35}, LeftShoulder = {0, 0, -35}, RightElbow = {0, 0, 70}, LeftElbow = {0, 0, -70}, Neck = {0, 0, 10}},
	-- dribble: right hand pushed down by side, slight crouch
	dribble = {Root = {0, 0, 0}, Waist = {-12, 0, 0}, RightShoulder = {40, 0, 18}, RightElbow = {35, 0, 0}, LeftShoulder = {-15, 0, -20}, LeftElbow = {40, 0, 0},
		LeftHip = {25, 0, 0}, LeftKnee = {-35, 0, 0}, RightHip = {25, 0, 0}, RightKnee = {-35, 0, 0}, Neck = {8, 0, 0}},
	dribble2 = {Waist = {-14, 10, 0}, RightShoulder = {55, 0, 10}, RightElbow = {20, 0, 0}, LeftShoulder = {-20, 0, -30}, LeftElbow = {50, 0, 0},
		LeftHip = {35, 0, 0}, LeftKnee = {-45, 0, 0}, RightHip = {10, 0, 0}, RightKnee = {-20, 0, 0}, Neck = {10, -10, 0}},
	shoot = {RightShoulder = {170, 0, 0}, LeftShoulder = {160, 0, 0}, RightElbow = {10, 0, 0}, LeftElbow = {10, 0, 0}, LeftHip = {-10, 0, 0}, RightHip = {-10, 0, 0}, RightKnee = {0,0,0}},
	dunk = {RightShoulder = {175, 0, 10}, LeftShoulder = {120, 0, -20}, LeftHip = {40, 0, 0}, LeftKnee = {-70, 0, 0}, RightHip = {-10, 0, 0}, Waist = {8, 0, 0}},
	cannon = {Waist = {25, 0, 0}, LeftHip = {95, 0, 0}, RightHip = {95, 0, 0}, LeftKnee = {-120, 0, 0}, RightKnee = {-120, 0, 0}, RightShoulder = {60, 0, 20}, LeftShoulder = {60, 0, -20}, RightElbow = {60,0,0}, LeftElbow = {60,0,0}},
	jumpjoy = {RightShoulder = {0, 0, 165}, LeftShoulder = {0, 0, -165}, LeftHip = {30, 0, -10}, LeftKnee = {-50, 0, 0}, RightHip = {-15, 0, 10}},
	point = {RightShoulder = {90, 0, 0}, Neck = {0, 0, 0}},
	sit = {LeftHip = {90, 0, 0}, RightHip = {90, 0, 0}, LeftKnee = {-90, 0, 0}, RightKnee = {-90, 0, 0}},
	sitcheer = {LeftHip = {90, 0, 0}, RightHip = {90, 0, 0}, LeftKnee = {-90, 0, 0}, RightKnee = {-90, 0, 0}, RightShoulder = {0, 0, 160}, LeftShoulder = {0, 0, -160}},
	armsfold = {RightShoulder = {60, 0, 30}, LeftShoulder = {60, 0, -30}, RightElbow = {90, 0, -40}, LeftElbow = {90, 0, 40}},
	swim = {RightShoulder = {0, 0, 120}, LeftShoulder = {0, 0, -60}},
}

function S.ball(pos, parent)
	local b = part({Shape = Enum.PartType.Ball, Size = Vector3.new(1.3, 1.3, 1.3), Position = pos, Color = Color3.fromRGB(235, 110, 30), Material = Enum.Material.SmoothPlastic, Name = "Basketball"}, parent)
	for i = 1, 2 do
		part({Shape = Enum.PartType.Cylinder, Size = Vector3.new(0.04, 1.34, 1.34), CFrame = CFrame.new(pos) * A(0, i * 90, 0), Color = Color3.fromRGB(30, 20, 15)}, b)
	end
	part({Shape = Enum.PartType.Cylinder, Size = Vector3.new(0.04, 1.34, 1.34), CFrame = CFrame.new(pos) * A(0, 0, 90), Color = Color3.fromRGB(30, 20, 15)}, b)
	return b
end
function S.moveball(b, pos)
	local d = pos - b.Position
	for _, p in b:GetDescendants() do if p:IsA("BasePart") then p.Position += d end end
	b.Position = pos
end

function S.hoop(cf, parent)
	local m = Instance.new("Model"); m.Name = "Hoop"; m.Parent = parent or S.root
	part({Size = Vector3.new(0.8, 14, 0.8), CFrame = cf * CFrame.new(0, 7, -2), Color = Color3.fromRGB(50, 50, 55)}, m)
	part({Size = Vector3.new(0.6, 0.6, 3), CFrame = cf * CFrame.new(0, 13.6, -0.5), Color = Color3.fromRGB(50, 50, 55)}, m)
	part({Size = Vector3.new(7, 4.5, 0.3), CFrame = cf * CFrame.new(0, 14.5, 1), Color = Color3.fromRGB(245, 245, 245)}, m)
	part({Size = Vector3.new(2.6, 2, 0.32), CFrame = cf * CFrame.new(0, 13.6, 1), Color = Color3.fromRGB(230, 50, 40), Transparency = 0}, m)
	part({Size = Vector3.new(2.2, 1.6, 0.34), CFrame = cf * CFrame.new(0, 13.6, 1), Color = Color3.fromRGB(245, 245, 245)}, m)
	local rim = part({Shape = Enum.PartType.Cylinder, Size = Vector3.new(0.2, 2.6, 2.6), CFrame = cf * CFrame.new(0, 12.6, 2.6) * A(0, 0, 90), Color = Color3.fromRGB(240, 90, 30)}, m)
	part({Shape = Enum.PartType.Cylinder, Size = Vector3.new(0.22, 2.3, 2.3), CFrame = rim.CFrame, Color = Color3.fromRGB(20, 20, 30), Transparency = 1}, m)
	for i = 0, 7 do
		local a = i / 8 * math.pi * 2
		part({Size = Vector3.new(0.08, 1.6, 0.08), CFrame = cf * CFrame.new(math.cos(a) * 1.1, 11.8, 2.6 + math.sin(a) * 1.1) * A(math.sin(a) * 10, 0, -math.cos(a) * 10), Color = Color3.new(1, 1, 1)}, m)
	end
	return m
end

-- camera with 90 degree roll so a landscape capture rotates into a portrait frame
function S.cam(pos, look, fov)
	local c = workspace.CurrentCamera
	c.FieldOfView = fov or 50
	c.CFrame = CFrame.lookAt(pos, look) * CFrame.Angles(0, 0, math.rad(90))
	return c
end

return S
