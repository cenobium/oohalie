
-- Luraph runtime function (from the VM object, not part of the script: not lifted).
-- LPH_ENCFUNC decrypts a function this way: (key, encrypted buffer, ...) -> function.
local function luraph_runtime1(...)
	error("Luraph runtime function, not devirtualized")
end

-- Luraph runtime function (from the VM object, not part of the script: not lifted).
-- LPH_ENCFUNC decrypts a function this way: (key, encrypted buffer, ...) -> function.
local function luraph_runtime2(...)
	error("Luraph runtime function, not devirtualized")
end

-- Luraph runtime function (from the VM object, not part of the script: not lifted).
-- LPH_ENCFUNC decrypts a function this way: (key, encrypted buffer, ...) -> function.
local function luraph_runtime3(...)
	error("Luraph runtime function, not devirtualized")
end

-- Luraph runtime function (from the VM object, not part of the script: not lifted).
-- LPH_ENCFUNC decrypts a function this way: (key, encrypted buffer, ...) -> function.
local function luraph_runtime4(...)
	error("Luraph runtime function, not devirtualized")
end

-- Luraph runtime function (from the VM object, not part of the script: not lifted).
-- LPH_ENCFUNC decrypts a function this way: (key, encrypted buffer, ...) -> function.
local function luraph_runtime5(...)
	error("Luraph runtime function, not devirtualized")
end

-- Luraph runtime function (from the VM object, not part of the script: not lifted).
-- LPH_ENCFUNC decrypts a function this way: (key, encrypted buffer, ...) -> function.
local function luraph_runtime6(...)
	error("Luraph runtime function, not devirtualized")
end

-- Luraph runtime function (from the VM object, not part of the script: not lifted).
-- LPH_ENCFUNC decrypts a function this way: (key, encrypted buffer, ...) -> function.
local function luraph_runtime7(...)
	error("Luraph runtime function, not devirtualized")
end

local tbl = {}
local v = nil
local v2 = nil
local v3 = nil
local v4 = nil
local v5 = nil
local v6 = nil
local v7 = nil
local v8 = nil
local v9 = nil
local v10 = nil
local v11 = nil
local v12 = nil
local v13 = nil
local v14 = nil
local v15 = nil
local v16 = nil
local v17 = nil
local v18 = nil
local v19 = nil
local v20 = nil
local v21 = nil
local v22 = v10
local fn = v16
local fn2 = v17
local fn3 = v20
local v23 = task
local cancel = v23.cancel
local spawn = v23.spawn
local defer = v23.defer
local delay = v23.delay
local wait = v23.wait
local v24, v25, v26, v27, v28, fn4, fn5, v29, info, traceback
local n, fn6, fn7, tbl2, fn8, fn9, fn10, fn11, new, new2
local new3

do
	local v30 = Instance
	v24 = Vector3
	local v31 = Vector2
	v25 = CFrame
	v26 = Random
	v27 = loadstring
	local tbl3 = {}
	v28 = bit32.rshift(nil, 8)
	tbl3[1] = 254
	tbl3[2] = 169
	tbl3[3] = 250
	tbl3[4] = 247
	tbl3[5] = 205
	tbl3[6] = 243
	tbl3[7] = 23
	tbl3[8] = 152
	tbl3[9] = 144
	tbl3[10] = 172
	tbl3[11] = 148
	tbl3[12] = 203
	local n2 = 12
	local tbl4 = { 155, 69, 71, 202, 54, 19, 206, 41, 158, 57, 170, 100 }
	local n3 = 12
	local n4 = 9352
	local tbl5 = {}
	local count = 0

	fn4 = function(arg, arg2)
		count += 1
		tbl5[count] = arg % 256

		if nil then
			bit32.bxor(arg2, 164991911)
		end
	end

	fn5 = function(arg, arg2)
		local tbl6 = { 0, arg2 + 0, nil, nil, 1 }

		while true do
			local v32 = tbl6[5]
			local v33 = tbl6[2]
			local n5 = tbl6[1] + v32
			local flag = v32 <= 0
			tbl6[1] = n5

			if n5 <= v33 then
				local n6 = arg % 256
				arg = (arg - n6) / 256
				count += 1
				tbl5[count] = n6
			else
				break
			end
		end
	end

	local function fn12(arg)
		local tbl6 = {}
		local tbl7 = { -1, 255, 1, nil, nil }
		local v32 = tbl7[3]
		local v33 = tbl7[2]
		local n5 = tbl7[1] + v32
		local flag = v32 <= 0
		tbl7[1] = n5
		local v34

		repeat
			tbl6[n5] = n5
			local v35 = tbl7[3]
			v34 = tbl7[2]
			n5 = tbl7[1] + v35
			local flag2 = v35 <= 0
			tbl7[1] = n5
		until not (n5 <= v34)

		local n6 = nil + arg
		return (nil)(table.unpack(nil, 1, (nil).n))
	end

	local function fn13()
		while true do
		end
	end

	v29 = assert(debug, "The debug library is required on Luau platforms. Please open a support ticket.")
	info = v29.info
	traceback = v29.traceback
	n = 320676027

	fn6 = function()
		local function fn14()
			while true do
			end
		end

		fn14(nil, nil, nil, nil, nil, 449819742)
		local n5 = 257128017
		local n6 = 634967

		while true do
			n5 = 28
		end
	end

	fn7 = function()
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	tbl2 = { [false] = true, [true] = false }
	local tbl6 = {}

	fn8 = function(key, key2)
		if not nil then
			if nil then
				if nil then
					return false
				end

				if nil then
					return true
				end
				return false
			end
		end

		tbl6[key] = true
		local v32 = tbl6[key2]
		tbl6[key] = nil
		return v32
	end

	fn9 = function(arg, arg2)
		local exitTo3 = nil

		while true do
			local v32 = tbl2[not arg2]

			if nil then
				arg = bit32.bxor(arg, 3467228157)
			end

			local exitTo = nil

			while true do
				if v32 then
					exitTo = 1
					break
				else
					local exitTo2 = nil

					while true do
						fn5(177626117, 4)
						n = 267679836
						local v33 = fn6
						fn6()

						if v33 then
							exitTo2 = 1
							break
						else
							if nil then
								if nil <= 4 then
									exitTo2 = 3
									break
								elseif nil <= 6 then
									if nil <= 5 then
										continue
									else
										exitTo2 = 4
										break
									end
								elseif not (nil <= 7) then
									if nil <= 8 then
										exitTo2 = 2
										break
									else
										continue
									end
								end
							else
								exitTo2 = 2
								break
							end

							break
						end
					end

					if exitTo2 == 1 then
						exitTo = 1
						break
					elseif exitTo2 == 2 then
						exitTo = 2
						break
					elseif exitTo2 == 3 then
						exitTo = 3
						break
					elseif exitTo2 == 4 then
						arg = 3608813875
						continue
					end

					break
				end
			end

			if exitTo == 1 then
				exitTo3 = 1
				break
			elseif exitTo == 2 then
				exitTo3 = 2
				break
			elseif exitTo == 3 then
				if nil <= 1 then
					if nil <= 0 then
						continue
					else
						exitTo3 = 4
						break
					end
				else
					exitTo3 = 3
					break
				end
			end

			break
		end

		local kind, v32

		if exitTo3 == 1 then
			kind = type(arg2)
			fn8("table", kind)

			if nil then
				v32 = getmetatable(arg2)
				fn8(nil, v32)

				if not nil then
					fn5(177626117, 4)
					n = 267679836
					fn6()
				end
			else
				fn5(177626117, 4)
				n = 267679836
				fn6()
				v32 = getmetatable(arg2)
				fn8(nil, v32)

				if not nil then
					fn5(177626117, 4)
					n = 267679836
					fn6()
					pcall(setmetatable, arg2, nil)
					return
				end
			end

			pcall(setmetatable, arg2, nil)
		elseif exitTo3 == 2 then
			pcall(setmetatable, arg2, nil)
			return
		elseif exitTo3 == 3 then
			if nil <= 2 then
				kind = type(arg2)
				fn8("table", kind)

				if nil then
					v32 = getmetatable(arg2)
					fn8(nil, v32)

					if not nil then
						fn5(177626117, 4)
						n = 267679836
						fn6()
						pcall(setmetatable, arg2, nil)
						return
					end
				else
					fn5(177626117, 4)
					n = 267679836
					fn6()
					v32 = getmetatable(arg2)
					fn8(nil, v32)

					if not nil then
						fn5(177626117, 4)
						n = 267679836
						fn6()
						pcall(setmetatable, arg2, nil)
						return
					end
				end
			elseif nil <= 3 then
				fn5(177626117, 4)
				n = 267679836
				fn6()
				pcall(setmetatable, arg2, nil)
				return
			else
				v32 = getmetatable(arg2)
				fn8(nil, v32)

				if not nil then
					fn5(177626117, 4)
					n = 267679836
					fn6()
					pcall(setmetatable, arg2, nil)
					return
				end
			end

			pcall(setmetatable, arg2, nil)
			return
		elseif exitTo3 == 4 then
			fn5(177626117, 4)
			n = 267679836
			fn6()
			v32 = getmetatable(arg2)
			fn8(nil, v32)

			if not nil then
				fn5(177626117, 4)
				n = 267679836
				fn6()
				pcall(setmetatable, arg2, nil)
				return
			end

			pcall(setmetatable, arg2, nil)
			return
		end
	end

	fn10 = function(arg, arg2)
		local v32 = nil
		local v33 = table.pack(string.byte(arg2, 1, -1))

		if nil then
		end

		local v34 = v33
		local tbl7 = { v32, v34.n + 0, 0, nil, 1 }

		while true do
			local v35 = tbl7[5]
			local v36 = tbl7[2]
			local n5 = tbl7[3] + v35
			local flag = v35 <= 0
			tbl7[3] = n5

			if n5 <= v36 then
				local v37 = bit32.bxor(2166136261, v34[n5])

				if not nil then
					local n6 = v37 % 65536
				end
			else
				break
			end
		end

		return 3201079750
	end

	fn11 = function(arg, arg2)
		local v32 = table.pack(D_1())

		if v32[1] then
			local v33 = v32[2]

			while true do
				arg2[fn10(463109678, v33)] = nil
				local v34 = table.pack(D_1())

				if v34[1] then
					v33 = v34[2]
				else
					break
				end
			end
		end

		local v33 = D_1()

		if v33 then
			repeat
				fn5(177626117, 4)
				n = 267679836
				fn6()
				local v34 = table.pack(D_1())
			until not v34[1]
		end
	end

	new = v30.new
	new2 = v24.new
	new3 = v31.new
end

local color = Color3.new
local rect = Rect.new
local udim2 = UDim2.new
local udim = UDim.new
local new4 = Path2DControlPoint.new
local fn12, v30, n2

do
	local tbl3 = {
		what = "C",
		linedefined = -1,
		lastlinedefined = -1,
		isvararg = true,
		short_src = "[C]",
		currentline = -1,
		namewhat = "",
		source = "=[C]",
	}

	local v31 = bit32.lshift(nil, 7)
	tbl3.nparams = 0

	fn12 = function()
	end

	fn12(getmetatable, "getmetatable")
	fn12(setmetatable, "setmetatable")
	fn12(tonumber, "tonumber")
	fn12(tostring, "tostring")
	fn12(rawset, "rawset")
	fn12(rawget, "rawget")
	fn12(select, "select")
	fn12(xpcall, "xpcall")
	fn12(assert, "assert")
	fn12(error, "error")
	fn12(pcall, "pcall")
	fn12(type, "type")
	fn12(next, "next")
	fn12(getfenv, "getfenv")
	fn12(setfenv, "setfenv")
	fn12(typeof, "typeof")
	fn12(string.gmatch, "gmatch")
	local n3 = v31 // 4
	fn12(string.format, "format")
	fn12(string.match, "match")
	fn12(string.find, "find")
	fn12(string.char, "char")
	fn12(string.byte, "byte")
	fn12(string.gsub, "gsub")
	fn12(string.sub, "sub")
	fn12(string.rep, "rep")
	fn12(string.unpack, "unpack")
	fn12(string.pack, "pack")
	fn12(table.concat, "concat")
	local v32 = bit32.bor(v28, 99100855)
	fn12(table.insert, "insert")
	fn12(table.pack, "pack")
	fn12(table.clear, "clear")
	fn12(table.create, "create")
	fn12(table.move, "move")
	fn12(bit32.bor, "bor")
	fn12(bit32.bnot, "bnot")
	fn12(bit32.bxor, "bxor")
	fn12(bit32.band, "band")
	fn12(bit32.lshift, "lshift")
	fn12(bit32.rshift, "rshift")
	fn12(bit32.rrotate, "rrotate")
	fn12(bit32.lrotate, "lrotate")
	fn12(bit32.countlz, "countlz")
	fn12(bit32.countrz, "countrz")
	fn12(buffer.len, "len")
	fn12(buffer.fill, "fill")
	fn12(buffer.copy, "copy")
	fn12(buffer.create, "create")
	fn12(buffer.tostring, "tostring")
	local fromstring = buffer.fromstring
	v30 = bit32.bor(n3, v32)
	fn12(fromstring, "fromstring")
	fn12(buffer.readstring, "readstring")
	fn12(buffer.writestring, "writestring")
	fn12(buffer.readi8, "readi8")
	fn12(buffer.readu8, "readu8")
	fn12(buffer.readi16, "readi16")
	fn12(buffer.readu16, "readu16")
	fn12(buffer.readi32, "readi32")
	fn12(buffer.readu32, "readu32")
	fn12(buffer.readf32, "readf32")
	fn12(buffer.readf64, "readf64")
	fn12(buffer.writei8, "writei8")
	fn12(buffer.writeu8, "writeu8")
	fn12(buffer.writei16, "writei16")
	fn12(buffer.writeu16, "writeu16")
	fn12(buffer.writei32, "writei32")
	fn12(buffer.writeu32, "writeu32")
	fn12(buffer.writef32, "writef32")
	fn12(buffer.writef64, "writef64")
	fn12(buffer.readbits, "readbits")
	fn12(buffer.writebits, "writebits")
	fn12(coroutine.isyieldable, "isyieldable")
	fn12(coroutine.running, "running")
	fn12(coroutine.create, "create")
	fn12(coroutine.status, "status")
	n2 = v32 // 237
end

fn12(coroutine.yield, "yield")
fn12(coroutine.close, "close")
fn12(coroutine.resume, "resume")
fn12(coroutine.wrap, "wrap")
fn12(cancel, "cancel")
fn12(spawn, "spawn")
fn12(defer, "defer")
fn12(delay, "delay")
fn12(wait, "wait")
fn12(unpack, "unpack")
fn12(info, "info")
fn12(traceback, "traceback")
fn12(v27)
local n3

do
	local v31 = pcall
	local v32 = xpcall
	local n4 = 252010003
	local n5 = 254659314
	new3(0.30759785177309873, 0.90867722539421814, 0.82060905168472298)
	new("Folder")
	local ScreenGui = new("ScreenGui")
	local Frame = new("Frame")
	local Path2D = new("Path2D")
	Frame.Parent = ScreenGui
	Path2D.Parent = Frame
	n3 = v30 // 174
	vector.create(0.84622388155991823, 0.97672496589575319, 0.21343205744148586)

	local function fn13()
		assert(0.95815275902984687)
		getfenv(0)
		select("#", 0.91569232893769226, 0.21775880724280272, 0.54702410728950368)
		tonumber(0.47147750055509674)
		tostring(0.8528876539357082)
		rawequal(scratch, scratch)
		local tbl3 = {}
		next(tbl3)
		pairs(tbl3)(tbl3)
		ipairs(tbl3)(tbl3, 1)
		rawlen(tbl3)
		rawget(tbl3, 0.29279062823098778)
		rawset(tbl3, 0.99093546393299126, 0.27164824808827326)
		getmetatable(tbl3)
		setmetatable(tbl3, tbl3)
		setmetatable(tbl3, nil)
		info(578, "slnaf")
		bit32.bor(192, 169)
		bit32.bxor(210, 95)
		bit32.band(235, 234)
		bit32.bnot(199)
		bit32.lshift(84, 6)
		bit32.rshift(136, 12)
		bit32.lrotate(179, 29)
		bit32.rrotate(70, 30)
		bit32.countlz(168)
		bit32.countrz(168)
		local v33 = buffer.create(201)
		buffer.len(v33)
		buffer.fromstring("")
		buffer.tostring(v33)
		buffer.readi8(v33, 26)
		buffer.readu8(v33, 2)
		buffer.readi16(v33, 3)
		buffer.readu16(v33, 24)
		buffer.readi32(v33, 0)
		buffer.readu32(v33, 23)
		buffer.readf32(v33, 23)
		buffer.readf64(v33, 24)
		buffer.writei8(v33, 28, -74)
		buffer.writeu8(v33, 13, 24)
		buffer.writei16(v33, 8, -18991)
		buffer.writeu16(v33, 21, 34669)
		buffer.writei32(v33, 23, -1081818927)
		buffer.writeu32(v33, 8, 1828623533)
		buffer.writef32(v33, 15, 51090)
		buffer.writef64(v33, 7, 36266)
		buffer.readstring(v33, 3, 30)
		buffer.writestring(v33, 10, "Luraph", 0)
		buffer.readbits(v33, 105, 29)
		buffer.writebits(v33, 67, 5, 543682915)
		buffer.copy(v33, 32, v33, 0, 16)
		buffer.fill(v33, 27, 224, 3)
		local v34 = v26.new()
		v34:NextInteger(2, 425)
		v34:NextNumber(48, 77)
		v34:NextUnitVector()
		v34:NextNumber()
		v34:Shuffle({})
		v34:Clone()
		local n6 = Vector3.new(0.9607476, 0.9115809, 0.65453887) + Vector3.new(0.22764656, 0.20770463, 0.17713892)
		local vector_ = Vector3.new(0.9607476, 0.9115809, 0.65453887)
		local vector_2 = Vector3.new(0.22764656, 0.20770463, 0.17713892)
		local vector_3 = Vector3.new(1, 0, 0)
		local vector_4 = Vector3.new(0, 1, 0)
		local v35 = v25.new()
		local v36 = v25.new(vector_)
		v25.Angles(0.68453111893872221, 0.29207391732554, 0.88776048027955368)
		local xyz = Enum.RotationOrder.XYZ
		v25.new(vector_, n6)
		v25.new(vector_.X, vector_.Y, vector_.Z)
		v25.new(vector_.X, vector_.Y, vector_.Z, 0, 0, 0, 1)
		v25.new(vector_.X, vector_.Y, vector_.Z, 1, 0, 0, 0, 1, 0, 0, 0, 1)
		v25.lookAt(vector_, n6, vector_4)
		v25.lookAlong(vector_, vector_2, vector_4)
		v25.fromEulerAnglesXYZ(0.68453111893872221, 0.29207391732554, 0.88776048027955368)
		v25.fromEulerAnglesYXZ(0.68453111893872221, 0.29207391732554, 0.88776048027955368)
		v25.fromOrientation(0.68453111893872221, 0.29207391732554, 0.88776048027955368)
		v25.fromAxisAngle(vector_2.Unit, 0.68453111893872221)
		v25.fromRotationBetweenVectors(vector_3, vector_4)
		v25.fromMatrix(vector_, vector_3, vector_4, Vector3.new(0, 0, 1))
		v25.fromEulerAngles(0.68453111893872221, 0.29207391732554, 0.88776048027955368, xyz)
		v35:Inverse()
		v35:Orthonormalize()
		v35:Lerp(v36, 0.40260760798916195)
		v35:ToWorldSpace(v36)
		v35:ToObjectSpace(v36)
		v35:ToEulerAnglesXYZ()
		v35:ToEulerAnglesYXZ()
		v35:PointToWorldSpace(vector_)
		v35:PointToObjectSpace(vector_)
		v35:VectorToWorldSpace(vector_2)
		v35:VectorToObjectSpace(vector_2)
		v35:ToEulerAngles(xyz)
		v35:GetComponents()
		v35:ToOrientation()
		v35:ToAxisAngle()
		v35:FuzzyEq(v36)
		v35:AngleBetween(v36)
		v24.FromAxis(Enum.Axis.X)

		v24.FromNormalId(Enum.NormalId.Top)
		;(Vector3.new(0.9521168, 0.29567546, 0.38922137)):Abs()
		local vector_5 = Vector3.new(0.9521168, 0.29567546, 0.38922137)
		local vector_6 = Vector3.new(0.41993958, 0.3875434, 0.8545033)
		vector_5:Ceil()
		vector_5:Floor()
		vector_5:Sign()
		vector_5:Dot(vector_6)
		vector_5:Cross(vector_6)
		vector_5:Angle(vector_6)
		vector_5:FuzzyEq(vector_6)
		vector_5:Lerp(vector_6, 0.39552423355572097)
		vector_5:Max(vector_6)

		vector_5:Min(vector_6)
		;(Vector2.new(0.027684979140758514, 0.45638412237167358)):Abs()
		;(Vector2.new(0.027684979140758514, 0.45638412237167358)):Ceil()
		;(Vector2.new(0.027684979140758514, 0.45638412237167358)):Floor()
		;(Vector2.new(0.027684979140758514, 0.45638412237167358)):Sign()
		;(Vector2.new(0.027684979140758514, 0.45638412237167358)):Dot(Vector2.new(0.26476767659187317, 0.10785263776779175))
		local vector2 = Vector2.new(0.027684979140758514, 0.45638412237167358)
		local vector22 = Vector2.new(0.26476767659187317, 0.10785263776779175)
		vector2:Cross(vector22)
		vector2:Angle(vector22)
		vector2:FuzzyEq(vector22)
		vector2:Lerp(vector22, 0.9500971631608246)
		vector2:Max(vector22)
		vector2:Min(vector22)
		local v37 = udim
		local v38 = udim(-0.27349506162492054, -105)
		local v39 = udim
		local v40 = udim(0.17391728823609465, -127)
		udim2(-0.64294977655312735, -116, -0.89117889950715212, -47):Lerp(udim2(-0.41886253294337394, -38, 0.18711120725645691, -109), 0.63825366947679929)
		local enumType = Enum.HumanoidHealthDisplayType.DisplayWhenDamaged.EnumType:FromValue(1).EnumType.AlwaysOff.EnumType
		local fromName = enumType.FromName
		local v41 = fromName
		local displayWhenDamaged = fromName(enumType, "DisplayWhenDamaged")
		local enumType2 = displayWhenDamaged.EnumType
		enumType2:GetEnumItems()
		enumType2:FromName(displayWhenDamaged.Name)
		enumType2:FromValue(displayWhenDamaged.Value)
		local v42 = udim2(0.097679214008367682, 44, 0.18008667264816516, 34)
		local v43 = udim2(0.083060636578404026, 13, 0.080382231861720443, 21)
		local v44 = udim2(0.87765557367283042, 135, 0.95154140779043606, 140)
		local v45 = new4
		local v46 = new4(v42, v43, v43)
		new4(v42:Lerp(v44, 0.27701132389139976))
		local tbl4 = {}
		local v47 = new4(v44)
		tbl4[1] = v46
		tbl4[2] = v47
		local v48 = utf8.char(83, 1861, 365836)
		utf8.codepoint(v48, 1, #v48)
		utf8.len(v48)
		utf8.offset(v48, 1)
		utf8.offset(v48, -3)
		local v49, v50, v51 = utf8.codes(v48)
		v49(v50, v51)
		v49(v50, utf8.offset(v48, 1))
		local v52 = utf8.char(107, 846)
		utf8.nfcnormalize(v52)
		utf8.nfdnormalize(v48)
		utf8.graphemes(v52, 1, #v52)()
		n4 = (521239 * n4 + 918453) % 268435456
		n5 = (1 * n5 + 210965998) % 268435456
	end

	local v33 = coroutine.wrap(fn13)
	local tbl3 = {}
	local count = 0

	local function fn14()
		local v34 = nil
		count += 1
		n5 = (1 * n5 + 130598850) % 268435456
		n4 = (855905 * n4 + 59444055) % 268435456
	end

	setmetatable(tbl3, { __index = fn14, __newindex = fn14 })
	local ok, result = pcall(fn14)

	if tbl2[not ok] then
		fn4(12, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	if tbl2[not result] then
		fn5(177626117, 4)
		n = 267679836
		fn6()
		n2 = n2 // 15 + 390614
	else
		fn4(82, 126811430)
	end

	local v34 = luraph_runtime1(nil, table.pack(n4, n5), nil)
	local flag = false
	local v35 = luraph_runtime3(nil, table.pack(v31, v22), nil)

	local function fn15()
		n4 = (424001 * n4 + 66774051) % 268435456
		n5 = (1 * n5 + 244577114) % 268435456
	end

	local v36 = luraph_runtime4(nil, table.pack(n5, n4), nil)

	local function fn16()
		n5 = n5 - n5 % 2 + 1
		n4 = (356641 * n4 + 228711983) % 268435456
	end

	local count2 = 0

	fn = function()
		count2 += 1
		n5 = (1 * n5 + 268298220) % 268435456
		n4 = (440935 * n4 + 120515409) % 268435456
		fn()
	end

	fn2 = function(arg)
		if arg ~= 19998 then
			if arg ~= 19997 then
				if arg == 18597 then
					fn13(arg)
				end
			else
				fn13(arg)
			end

			fn2(arg + 1)

			if arg == 19997 then
				if not v32(v34, v36) then
					n5 = n5 - n5 % 2 + 1
					n4 = (911305 * n4 + 254322837) % 268435456
					return
				end

				fn15()

				if not v31(v34) then
					n5 = n5 - n5 % 2 + 1
					n4 = (920781 * n4 + 19200813) % 268435456
					return
				end

				if v32(fn16, fn) then
					n5 = n5 - n5 % 2 + 1
					n4 = (193595 * n4 + 240110961) % 268435456
					n4 = (730259 * n4 + 3867367) % 268435456
					return
				end

				v35()

				if flag then
					n5 = n5 - n5 % 2 + 1
					n4 = (799209 * n4 + 41210607) % 268435456
					return
				end

				n4 = (135657 * n4 + 97513795) % 268435456
				n5 = (1 * n5 + 40574400) % 268435456
			end

			n4 = (714569 * n4 + 224591009) % 268435456
			n5 = (1 * n5 + 157712098) % 268435456
			return
		end

		v34()
		n5 = (1 * n5 + 142105872) % 268435456
		n4 = (1036787 * n4 + 213093429) % 268435456
	end

	coroutine.resume(coroutine.create(fn2), 1)
	ScreenGui:Destroy()
	fn5(n4, 4)
	fn5(n5, 4)
end

local v31 = n

do
	local n4 = 1346607110
	local n5 = 1794163849

	local v32 = coroutine.wrap(function()
		coroutine.yield(n4)
		coroutine.yield(n5)
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end)

	if fn8(v32(), n4) then
		fn4(76, 126811430)
		n = v31
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	if fn8(v32(), n5) then
		fn4(108, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end
end

do
	local thread = coroutine.create(wait)
	coroutine.resume(thread, 0)
	local v32 = coroutine.status(thread)
	fn8("suspended", v32)

	if not nil then
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	pcall(coroutine.close, thread)
end

do
	local v32 = nil
	local flag = false

	spawn(function()
		v32 = coroutine.running()
		wait(0)
		flag = true
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end)

	if flag then
		fn5(177626117, 4)
		n = 267679836
		fn6()
		bit32.bor(n2, n3)
		n2 = 418515
	else
	end

	local flag2 = not pcall(coroutine.close, v32)
end

if not nil then
	fn5(177626117, 4)
	n = 267679836
	fn6()
end

do
	local close = coroutine.close

	local v32 = spawn(function()
		coroutine.yield()
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end)

	close(v32)
end

do
	local close = coroutine.close
	local v32 = defer(fn7)
	close(v32)
end

do
	local close = coroutine.close
	local v32 = delay(697, fn7)
	close(v32)
end

local function fn13()
end

fn13(getfenv, -22711)
fn13(setfenv, -19671)
fn13(getmetatable)
fn13(setmetatable)
fn13(tonumber)
fn13(tostring)
fn13(rawset)
fn13(rawget)
fn13(assert)
fn13(type)
fn13(next)
fn13(typeof)
fn13(string.gmatch)
fn13(string.format)
fn13(string.match)
local n4

do
	local find = string.find
	local v32 = bit32.rshift(n3, 14)
	fn13(find)
	fn13(string.byte)
	fn13(string.gsub)
	fn13(string.sub)
	fn13(string.rep)
	fn13(string.char, nil)
	fn13(string.unpack)
	fn13(string.pack)
	fn13(table.concat)
	fn13(table.insert)
	fn13(table.clear)
	fn13(table.create, nil)
	fn13(table.move)
	fn13(bit32.bor, nil)
	fn13(bit32.bxor, nil)
	fn13(bit32.band, nil)
	fn13(bit32.bnot)
	fn13(bit32.lshift)
	fn13(bit32.rshift)
	fn13(bit32.rrotate)
	fn13(bit32.lrotate)
	fn13(bit32.countlz)
	fn13(bit32.countrz)
	fn13(buffer.len)
	fn13(buffer.fill)
	fn13(buffer.copy)
	n4 = v32 - n2
end

fn13(buffer.create, nil)
fn13(buffer.tostring)
fn13(buffer.fromstring)
fn13(buffer.readstring)
fn13(buffer.writestring)
fn13(buffer.readi8)
fn13(buffer.readu8)
fn13(buffer.readi16)
fn13(buffer.readu16)
fn13(buffer.readi32)
fn13(buffer.readu32)
fn13(buffer.readf32)
fn13(buffer.readf64)
fn13(buffer.writei8)
fn13(buffer.writeu8)
fn13(buffer.writei16)
fn13(buffer.writeu16)
fn13(buffer.writei32)
fn13(buffer.writeu32)
fn13(buffer.writef32)
fn13(buffer.writef64)
fn13(buffer.readbits)
fn13(buffer.writebits)
fn13(coroutine.create)
fn13(coroutine.status)
fn13(coroutine.close)
fn13(coroutine.resume)
fn13(coroutine.wrap)
fn13(cancel)
fn13(spawn)
fn13(defer)
fn13(delay)
fn13(wait, {})
local n5, n6

do
	local n7 = 3703069754
	fn13(unpack)
	fn13(info)
	fn13(v27)
	fn12(new, "new")
	fn13(new, nil)
	fn12(new2, "new")
	fn12(new3, "new")
	fn12(color, "new")
	fn12(rect, "new")
	local fromAxis = v24.FromAxis
	fn12(fromAxis, "FromAxis")
	local n8 = n2 + n7
	fn13(fromAxis, nil)
	local v32 = fromAxis(Enum.Axis.Y)
	local v33 = v24.FromNormalId(Enum.NormalId.Left)
	local kind = type(v32)
	local kind2 = type(v33)
	fn4(kind == "vector" and 173 or 30, 126811430)
	n5 = kind2 == "vector" and 27 or 95
	fn4(n5, 126811430)
	local x = v33.X
	fn5(v32.Y * 787196078, 4)
	n6 = n8 // n7
	fn5(x * -1 * 2195048052, 4)

	if fn8("vector", kind) then
		fn4(254, 126811430)
		n = v31
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	if fn8("vector", kind2) then
		fn4(81, n4 - 4167737586)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	fn4(v32.X == 0 and 43 or 30, n6 - 4168155867)
	fn4(v32.Y == 1 and 41 or 193, 126811430)
	local flag = v32.Z == 0
	local n9

	if flag then
		bit32.bor(n4, n6)
		n4 = 4294549016
		n9 = 104
	else
		n9 = flag
	end

	fn4(n9 or 123, 126811430)
	fn4(v33.X == -1 and 195 or 210, n6 + 126811429)
	fn4(v33.Y == 0 and 34 or 58, 126811430)
	fn4(v33.Z == 0 and 114 or 121, n4 - 4167737586)
end

fn12(udim2, "new")
fn12(udim, "new")
fn11(utf8, { [3618514669] = 76652006, [3187245354] = 484863713, [580934430] = 779338014 }, 265442937)
local tbl3 = { utf8.nfcnormalize("왛써졨쳇칲ḑ챘뵷눎"):byte(1, -1) }
local tbl4 = { utf8.nfdnormalize("パ횩켃챶Ѷỉ옱"):byte(1, -1) }
local v32, v33, v34, v35, v36, v37, v38, v39, v40, n7

do
	local v41 = tbl3[26]
	fn4(v41, 126811430)
	local v42 = tbl3[27]
	fn4(v42, 126811430)
	fn4(tbl3[25], n4 - 4167737586)
	local v43 = tbl4[35]
	fn4(v43, n6 - 4168155867)
	fn4(tbl4[9], 126811430)
	v32 = bit32.band(n4, v41)
	fn4(tbl3[4], v32 + 126811422)
	v33 = v43
	v34 = tbl4[3]
	fn4(v34, 126811430)
	v35 = tbl3[3]
	fn4(v35, 126811430)
	v36 = tbl4[17]
	fn4(v36, 126811430)
	fn4(tbl4[10], 126811430)
	v37 = tbl4[48]
	fn4(v37, 126811430)
	v38 = tbl4[6]
	fn4(v38, v32 + 126811422)
	fn4(tbl4[7], n6 + 126811429)
	fn4(tbl3[21], 126811430)
	v39 = tbl4[1]
	fn4(v39, v32 - 4168155874)
	v40 = tbl4[20]
	fn4(v40, n6 - 4168155867)
	fn4(tbl3[1], 126811430)
	n7 = n6 - v42
end

fn4(tbl4[27], v32 - 4168155874)
local v41 = tbl3[22]
fn4(v41, n7 + 126811571)
local v42 = tbl4[43]
fn4(v42, 126811430)
fn4(tbl4[49], v32 + 126811422)
local v43 = tbl4[2]
fn4(v43, n7 - 4168155725)
fn4(tbl4[39], 126811430)
fn4(tbl3[11], v32 - 4168155874)
local v44 = tbl4[4]
fn4(v44, 126811430)
local v45 = tbl3[20]
fn4(v45, 126811430)
fn4(tbl4[28], v32 - 4168155874)
fn4(tbl4[47], 126811430)
local v46

do
	local v47 = tbl3[12]
	fn4(v47, 126811430)
	fn4(tbl3[5], 126811430)
	fn4(tbl4[25], 126811430)
	v46 = tbl3[6]
	fn4(v46, 126811430)
	local v48 = v47
end

local v47 = bit32.band(n5, 4294967295)
local v48 = bit32.band(v47, 65535)
local n8
local v49 = bit32.band(51986 * v48 + bit32.lshift(bit32.band(51986 * bit32.rshift(v47, 16) + 52577 * v48, 65535), 16), 4294967295)
local v50 = bit32.band(bit32.bnot(n5), 4294967295)
local v51 = bit32.band(v50, 65535)
n8 = 3461721022 + v49 + bit32.band(51986 * v51 + bit32.lshift(bit32.band(51986 * bit32.rshift(v50, 16) + 52577 * v51, 65535), 16), 4294967295)
local v52 = tbl3[18]
fn4(v52, v32 + 126811422)
local v53 = tbl4[26]
fn4(v53, n7 - 4168155725)

do
	local v54 = tbl4[18]
	local v55 = bit32.bxor(n8, 125640074)
	fn4(v54, v55)
end

local v54 = tbl4[34]
fn4(v54, 126811430)
local v55 = tbl4[45]
fn4(v55, n7 + 126811571)

do
	local v56 = tbl4[8]
	local v57 = bit32.bxor(n8, 125640074)
	fn4(v56, v57)
end

fn4(tbl3[7], 126811430)
fn4(tbl4[19], n7 - 4168155725)

do
	local v56 = tbl4[13]
	local v57 = bit32.bxor(n8, 125640074)
	fn4(v56, v57)
end

fn4(tbl4[38], v32 + 126811422)
fn4(tbl4[37], 126811430)
local n9

do
	local v56 = tbl4[11]
	n9 = n7 // v33
	local v57 = bit32.bxor(n8, 125640074)
	fn4(v56, v57)
end

fn4(tbl3[10], v32 - 4168155874)
fn4(tbl3[8], n9 - 4192016794)

do
	local v56 = tbl4[21]
	local v57 = bit32.bxor(n8, 125640074)
	fn4(v56, v57)
end

fn4(tbl4[23], 126811430)
fn4(tbl3[24], n9 + 102950502)

do
	local v56 = tbl3[19]
	local v57 = bit32.bxor(n8, 125640074)
	fn4(v56, v57)
end

fn4(tbl4[29], 126811430)
fn4(tbl4[33], n9 - 4192016794)

do
	local v56 = tbl3[13]
	local v57 = bit32.bxor(n8, 125640074)
	fn4(v56, v57)
	fn4(tbl4[24], v32 + 126811422)
	fn4(tbl3[15], 126811430)
	local v58 = tbl4[44]
	local v59 = bit32.bxor(n8, 125640074)
	fn4(v58, v59)
	local v60 = v56
end

fn4(tbl4[41], -4168155866)
fn4(tbl4[5], 126811430)

do
	local v56 = tbl4[30]
	local v57 = bit32.bxor(n8, 125640074)
	fn4(v56, v57)
end

fn4(tbl4[46], -4168155866)
fn4(tbl3[14], n9 - 4192016794)
local v56 = bit32.bxor(n8, 236)

do
	local v57 = tbl3[16]
	local v58 = bit32.bxor(v56, 125640038)
	fn4(v57, v58)
end

fn4(tbl4[15], 126811430)
fn4(tbl3[17], n9 - 4192016794)

do
	local v57 = tbl3[23]
	local v58 = bit32.bxor(v56, 125640038)
	fn4(v57, v58)
end

fn4(tbl3[2], 126811430)
fn4(tbl4[16], 126811430)

do
	local v57 = tbl4[42]
	local v58 = bit32.bxor(v56, 125640038)
	fn4(v57, v58)
end

local n10 = n9 - v34
fn4(tbl4[36], 126811430)
fn4(tbl3[9], n10 + 102950645)

do
	local v57 = tbl4[40]
	local v58 = bit32.bxor(v56, 125640038)
	fn4(v57, v58)
end

fn4(tbl4[32], 126811430)
fn4(tbl4[14], 126811430)
fn4(tbl4[22], 126811430)
fn4(tbl4[31], 126811430)
local v57
local v58 = tbl4[12]
v57 = bit32.bor(154, v35)
fn4(v58, 126811430)
fn12(new4, "new")
fn13(new4, nil)
local ScreenGui = new("ScreenGui")
local v59

do
	local Frame = new("Frame")
	Frame.Position = udim2(0, 0, 0, 0)
	Frame.Size = udim2(0, 267, 0, 177)
	Frame.Parent = ScreenGui
	local Path2D = new("Path2D")
	Path2D.Parent = Frame
	v59 = Path2D
end

do
	local setControlPoints = v59.SetControlPoints
	local tbl5 = {}
	local v60 = new4(udim2(0.5, 4, 0.5, -1), udim2(0, 0, 0, 0), udim2(0, -8, 0, -6))
	local v61 = new4(udim2(0, -1, 0.5, -8), udim2(0, 0, 0, 0), udim2(0, 0, 0, 0))
	local v62 = udim2(0.5, 9, 0, 4)
	local v63 = udim2(0, 0, 0, 0)
	tbl5[1] = v60
	tbl5[2] = v61

	do
		local values = table.pack(new4(v62, v63, udim2(0, 0, 0, 0)))
		table.move(values, 1, values.n, 3, tbl5)
	end

	setControlPoints(v59, tbl5)
end

do
	local length = v59:GetLength()
	local unpack_ = string.unpack
	local pack = string.pack
	bit32.band(length - length % 1, 536870911)
	fn5(unpack_("<I4", pack(">f", length)), 4)
end

do
	local positionOnCurve = v59:GetPositionOnCurve(0.8571428656578064)
	local unpack_ = string.unpack
	local pack = string.pack
	local scale = positionOnCurve.X.Scale
	bit32.band(scale - scale % 1, 536870911)
	fn5(unpack_(">I4", pack(">f", scale)), 4)
	local unpack_2 = string.unpack
	local pack2 = string.pack
	local scale2 = positionOnCurve.Y.Scale
	bit32.band(scale2 - scale2 % 1, 536870911)
	fn5(unpack_2(">I4", pack2("<f", scale2)), 4)
end

local n11

do
	local positionOnCurve = v59:GetPositionOnCurve(0.80000001192092896)
	local unpack_ = string.unpack
	local pack = string.pack
	local scale = positionOnCurve.X.Scale
	bit32.band(scale - scale % 1, 536870911)
	fn5(unpack_("<I4", pack(">f", scale)), 4)
	local unpack_2 = string.unpack
	local pack2 = string.pack
	local scale2 = positionOnCurve.Y.Scale
	bit32.band(scale2 - scale2 % 1, 536870911)
	n11 = v57 - v36
	fn5(unpack_2("<I4", pack2("<f", scale2)), 4)
end

local v60

do
	local tangentOnCurve = v59:GetTangentOnCurve(0.40000000596046448)
	local unpack_ = string.unpack
	v60 = bit32.bxor(v56, 225)
	local pack = string.pack
	local x = tangentOnCurve.X
	bit32.band(x - x % 1, 536870911)
	fn5(unpack_("<I4", pack("<f", x)), 4)
	local unpack_2 = string.unpack
	local pack2 = string.pack
	local y = tangentOnCurve.Y
	bit32.band(y - y % 1, 536870911)
	fn5(unpack_2(">I4", pack2("<f", y)), 4)
end

local n12

do
	local tangentOnCurve = v59:GetTangentOnCurve(0.8571428656578064)
	local unpack_ = string.unpack
	local pack = string.pack
	local x = tangentOnCurve.X
	bit32.band(x - x % 1, 536870911)
	n12 = n10 + v37
	fn5(unpack_("<I4", pack("<f", x)), 4)
	local unpack_2 = string.unpack
	local pack2 = string.pack
	local y = tangentOnCurve.Y
	bit32.band(y - y % 1, 536870911)
	fn5(unpack_2("<I4", pack2("<f", y)), 4)
end

do
	local positionOnCurveArcLength = v59:GetPositionOnCurveArcLength(0.71428573131561279)
	local unpack_ = string.unpack
	local pack = string.pack
	local scale = positionOnCurveArcLength.X.Scale
	bit32.band(scale - scale % 1, 536870911)
	fn5(unpack_(">I4", pack(">f", scale)), 4)
	local unpack_2 = string.unpack
	local pack2 = string.pack
	local scale2 = positionOnCurveArcLength.Y.Scale
	bit32.band(scale2 - scale2 % 1, 536870911)
	fn5(unpack_2(">I4", pack2("<f", scale2)), 4)
end

do
	local positionOnCurveArcLength = v59:GetPositionOnCurveArcLength(0.77777779102325439)
	local unpack_ = string.unpack
	local pack = string.pack
	local scale = positionOnCurveArcLength.X.Scale
	bit32.band(scale - scale % 1, 536870911)
	local n13 = n11 // v38
	fn5(unpack_(">I4", pack("<f", scale)), 4)
	local unpack_2 = string.unpack
	local pack2 = string.pack
	local scale2 = positionOnCurveArcLength.Y.Scale
	bit32.band(scale2 - scale2 % 1, 536870911)
	fn5(unpack_2("<I4", pack2("<f", scale2)), 4)
end

do
	local positionOnCurveArcLength = v59:GetPositionOnCurveArcLength(0.25)
	local unpack_ = string.unpack
	local pack = string.pack
	local scale = positionOnCurveArcLength.X.Scale
	bit32.band(scale - scale % 1, 536870911)
	fn5(unpack_(">I4", pack(">f", scale)), 4)
	local unpack_2 = string.unpack
	local pack2 = string.pack
	local scale2 = positionOnCurveArcLength.Y.Scale
	bit32.band(scale2 - scale2 % 1, 536870911)
	fn5(unpack_2("<I4", pack2("<f", scale2)), 4)
end

local v61

do
	local tangentOnCurveArcLength = v59:GetTangentOnCurveArcLength(0.625)
	local unpack_ = string.unpack
	local pack = string.pack
	local x = tangentOnCurveArcLength.X
	bit32.band(x - x % 1, 536870911)
	fn5(unpack_("<I4", pack("<f", x)), 4)
	local unpack_2 = string.unpack
	local pack2 = string.pack
	local y = tangentOnCurveArcLength.Y
	bit32.band(y - y % 1, 536870911)
	local v62 = table.pack(pack2(">f", y))
	v61 = bit32.bxor(v60, 152)
	fn5(unpack_2("<I4", table.unpack(v62, 1, v62.n)), 4)
end

do
	local tangentOnCurveArcLength = v59:GetTangentOnCurveArcLength(0.45454546809196472)
	local unpack_ = string.unpack
	local pack = string.pack
	local x = tangentOnCurveArcLength.X
	bit32.band(x - x % 1, 536870911)
	fn5(unpack_(">I4", pack(">f", x)), 4)
	local unpack_2 = string.unpack
	local pack2 = string.pack
	local y = tangentOnCurveArcLength.Y
	bit32.band(y - y % 1, 536870911)
	fn5(unpack_2(">I4", pack2("<f", y)), 4)
end

do
	local tangentOnCurveArcLength = v59:GetTangentOnCurveArcLength(0.36363637447357178)
	local unpack_ = string.unpack
	local pack = string.pack
	local x = tangentOnCurveArcLength.X
	bit32.band(x - x % 1, 536870911)
	fn5(unpack_("<I4", pack("<f", x)), 4)
	local unpack_2 = string.unpack
	local pack2 = string.pack
	local y = tangentOnCurveArcLength.Y
	bit32.band(y - y % 1, 536870911)
	fn5(unpack_2("<I4", pack2("<f", y)), 4)
end

ScreenGui:Destroy()
fn11(math, { [2388903017] = 907008945, [432183669] = 111342554, [427562459] = 1617819745 }, 265442937)

fn11(v29, {
	[1599872104] = 1692933504,
	[2859554640] = 264188889,
	[2883840068] = 1507979528,
	[7180523] = 812128530,
	[884037687] = 2115431769,
}, 265442937)

fn11(v23, { [1106733630] = 1370680115, [4038654507] = 457106072 }, 265442937)
local v62 = game
local v63, v64, v65

do
	local v66 = workspace

	local function fn14(arg, arg2, key)
		local v67 = nil
		local v68 = nil
		local kind = type(arg)
		local v69 = fn8
		fn8("userdata", kind)

		if nil then
			local kind2 = typeof(arg)
			local v70 = fn8
			fn8("Instance", kind2)

			if nil then
				local parent = arg.Parent
				local parent2 = arg.Parent
				local v71 = tbl2

				if v71[not parent] then
					local v72 = fn8
					fn8(parent, parent2)

					if not nil then
						while true do
						end
					end
				end

				local name = arg.Name
				local name2 = arg.Name
				local kind3 = type(name)
				local v72 = fn8
				fn8("string", kind3)

				if nil then
					local v73 = fn8
					fn8(name, name2)
					local n13 = arg2 + 1454071232

					if nil then
						local n14 = #name2
						local v74 = fn8
						fn8(#name, n14)

						if nil then
							local str = tostring(arg)
							local v75 = fn8
							fn8(str, name)

							if nil then
								local v76 = fn8
								fn8(key, arg.ClassName)

								if nil then
									local descendantAdded = arg.DescendantAdded
									local descendantAdded2 = arg.DescendantAdded
									local v77 = fn8
									fn8(descendantAdded, descendantAdded2)

									if nil then
										while true do
										end
									elseif nil then
										local n15 = 1440583917

										if not n14 then
											while true do
											end
										else
											local v78 = n15
											local connect = descendantAdded.Connect
											local connect2 = descendantAdded.Connect
											fn12(connect, "Connect")
											fn12(connect2, "Connect")
											local v79 = fn8
											fn8(connect, connect2)

											if nil then
												while true do
												end
											else
												local flag = false
												local ancestryChanged = arg.AncestryChanged
												local v80 = ancestryChanged
												local connect3 = ancestryChanged.Connect
												local n16 = 411924338

												local function fn15()
													flag = true
												end

												n16 = 511947143
												local connection = connect3(v80, fn15)

												if nil then
													while true do
													end
												else
													if nil then
														local disconnect = connection.Disconnect
														fn12(disconnect, "Disconnect")
														fn13(disconnect, nil)
														disconnect(connection)

														if nil then
															while true do
															end
														else
															local wait2 = descendantAdded.Wait
															fn12(wait2, "Wait")
															local n17 = 293636066

															local function fn16()
																return (wait2(descendantAdded))
															end

															n17 = 75410229
															local thread = coroutine.create(fn16)
															local v81, v82 = coroutine.resume(thread)
															local v83 = v82
															local v84 = tbl2[not v81]
															local flag2 = not v84
															local v85

															if v84 then
																v85 = tbl2[not v83]
															else
																v85 = flag2
															end

															if v85 then
																while true do
																end
															else
																local v86 = coroutine.status(thread)

																if not fn8("suspended", v86) then
																	fn5(177626117, 4)

																	while true do
																	end
																else
																	local ok, result = pcall(coroutine.close, thread)
																	local v87 = result
																	local v88 = tbl2[not ok]
																	local flag3 = not v88
																	local flag4

																	if v88 then
																		flag4 = not tbl2[not v87]
																	else
																		flag4 = flag3
																	end

																	if flag4 then
																		while true do
																		end
																	else
																		local v89 = coroutine.status(thread)

																		if not fn8("dead", v89) then
																			fn5(177626117, 4)
																			n = 267679836

																			while true do
																			end
																		else
																			local v90 = getmetatable(arg)
																			local v91 = fn8
																			fn8("The metatable is locked", v90)

																			if nil then
																				if v71 then
																					return
																				end

																				while true do
																				end
																			else
																				while true do
																				end
																			end
																		end
																	end
																end
															end
														end
													else
														while true do
														end
													end
												end
											end
										end
									else
										while true do
										end
									end
								else
									while true do
									end
								end
							else
								while true do
								end
							end
						else
							while true do
							end
						end
					else
						while true do
						end
					end
				else
					while true do
					end
				end
			else
				while true do
				end
			end
		else
			while true do
			end
		end
	end

	fn14(v62, 516757271, "DataModel")
	fn14(v66, 516757271, "Workspace")
	local n13 = (n12 - v39) * v40

	if fn8(v62, v66.Parent) then
		fn4(115, 126811430)
		n = v31
		v63 = fn14
	else
		v63 = fn14
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	local Folder = new("Folder")
	v63(Folder, 516757271, "Folder")
	local ok, result = pcall(Folder.Clone, Vector3.new(51.28369, -714.7546, 455.71692), 348768467)
	local flag = not ok

	if not tbl2[flag] then
		fn5(fn10(463109678, result), 4)
	end

	local v67 = n

	if tbl2[flag] then
		fn5(177626117, 4)
		n = 267679836
		fn6()
	else
		fn4(71, 126811430)
		n = v67
	end

	local children, v68, v69 = Folder:GetChildren()
	local v70 = D_1()

	if v70 then
		repeat
			fn5(177626117, 4)
			n = 267679836
			fn6()
			local v71 = table.pack(D_1())
		until not v71[1]
	end

	Folder:Destroy()
	local v71 = n
	local parent = Folder
	local Folder2 = new("Folder", parent)
	v63(Folder2, 516757271, "Folder")
	local v72

	if fn8(parent, Folder2.Parent) then
		v72 = v71
		fn4(249, 126811430)
		n = v72
	else
		v72 = v71
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	if fn8(Folder2.Parent, Folder2.Parent) then
		fn4(105, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	local waitForChild = parent.WaitForChild
	fn12(waitForChild, "WaitForChild")
	local n14 = 236
	fn13(waitForChild, nil)
	local name = tostring(823642292)
	Folder2.Name = name
	local v73 = waitForChild(parent, name)
	local v74 = fn8(Folder2, v73)
	local v75 = bit32.bxor(v61, 142)

	if v74 then
		fn4(73, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	parent:Destroy()
	Folder2:Destroy()

	if tbl2[not Folder2.Parent] then
		fn5(177626117, 4)
		n = 267679836
		fn6()
	else
		fn4(245, 126811430)
	end

	local n15 = n13 + v41

	if tbl2[not pcall(function()
		Folder2.Parent = parent
	end)] then
		fn5(177626117, 4)
		n = 267679836
		fn6()
	else
		fn4(115, 126811430)
	end

	n = v72
	local HttpService = v62:GetService("HttpService")
	v63(HttpService, 516757271, "HttpService")
	local v76 = n
	local v77

	if fn8(v62, HttpService.Parent) then
		fn4(138, 126811430)
		n = v76
		v77 = v76
	else
		v77 = v76
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	local RunService = v62:GetService("RunService")
	v63(RunService, 516757271, "RunService")

	if fn8(v62, RunService.Parent) then
		fn4(46, 126811430)
		n = v77
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	fn12(RunService.IsStudio, "IsStudio")
	local n16 = n14 - v42
	fn12(RunService.IsClient, "IsClient")
	fn12(RunService.IsServer, "IsServer")
	local isStudio = RunService.IsStudio
	local v78 = bit32.bxor(v75, 180)
	fn13(isStudio)
	fn13(RunService.IsClient)
	fn13(RunService.IsServer)
	RunService:IsServer()

	if nil then
		local StarterPlayer = v62:GetService("StarterPlayer")
		v63(StarterPlayer, 516757271, "StarterPlayer")
		fn8(v62, StarterPlayer.Parent)

		if not nil then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		local children2, v79, v80 = StarterPlayer:GetChildren()
		local count = 0
		local v81 = D_1()

		if v81 then
			repeat
				count += 1
				local v82 = table.pack(D_1())
			until not v82[1]
		end

		if nil then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end
	end

	if tbl2[not pcall(v62.GetChildren)] then
		fn5(177626117, 4)
		n = 267679836
		fn6()
	else
		fn4(85, 126811430)
		n16 = n16 * v43 + 4294954686
		n = v77
	end

	local v79 = Enum
	local v80 = n

	if fn8(type(v79), "userdata") then
		fn4(154, 126811430)
		n = v80
		v64 = v80
	else
		v64 = v80
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	if fn8(typeof(v79), "Enums") then
		fn4(139, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	local v81 = getmetatable(v79)

	if fn8("The metatable is locked", v81) then
		fn4(25, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	local innerBox = v79.HumanoidCollisionType.InnerBox
	v65 = bit32.bxor(v78, 204)
	local outerBox = innerBox.EnumType.OuterBox

	if fn8(type(outerBox), "userdata") then
		fn4(191, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	local n17 = 3173472444

	if fn8(typeof(outerBox), "EnumItem") then
		fn4(81, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	local v82 = getmetatable(outerBox)

	if fn8("The metatable is locked", v82) then
		fn4(107, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	fn12(outerBox.IsA, "IsA")
	fn13(outerBox.IsA)
	local name2 = outerBox.Name
	local value = outerBox.Value

	if fn8(type(name2), "string") then
		fn4(198, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	local v83 = type

	if fn8(v83(value), "number") then
		fn4(187, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	local enumType = outerBox.EnumType

	if fn8(outerBox, enumType[name2]) then
		fn4(68, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	if fn8(type(enumType), "userdata") then
		fn4(95, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	local n18 = n17 + v45

	if fn8(typeof(enumType), "Enum") then
		fn4(31, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	local v84 = getmetatable(enumType)

	if fn8("The metatable is locked", v84) then
		fn4(181, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	fn12(enumType.FromName, "FromName")
	fn12(enumType.FromValue, "FromValue")
	fn13(enumType.FromName)
	fn13(enumType.FromValue)
	local v85 = enumType:FromName(name2)

	if fn8(outerBox, v85) then
		fn4(28, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	local v86 = enumType:FromValue(value)

	if fn8(outerBox, v86) then
		fn4(150, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end
end

local v66

do
	local new5 = v26.new
	fn12(new5, "new")
	fn13(new5, {})
	local v67 = new5(2038272550)

	if fn8(type(v67), "userdata") then
		fn4(215, 126811430)
		n = v64
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	if fn8(typeof(v67), "Random") then
		fn4(79, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
		v65 = bit32.bxor(bit32.bxor(v65, 225), 225)
	end

	fn12(v67.NextUnitVector, "NextUnitVector")
	fn12(v67.NextInteger, "NextInteger")
	fn12(v67.NextNumber, "NextNumber")
	fn12(v67.Shuffle, "Shuffle")
	fn12(v67.Clone, "Clone")
	local v68 = new5(661955848)
	fn5(v68:NextInteger(663, 680), 4)
	local clone = v68:Clone()
	local unpack_ = string.unpack
	local pack = string.pack
	local v69 = clone:NextNumber()
	bit32.band(v69 - v69 % 1, 536870911)
	local v70 = unpack_("<I4", pack("<f", v69))
	v66 = bit32.bxor(v65, 135)
	fn5(v70, 4)
	local unpack_2 = string.unpack
	local pack2 = string.pack
	local v71 = clone:NextNumber()
	bit32.band(v71 - v71 % 1, 536870911)
	fn5(unpack_2("<I4", pack2(">f", v71)), 4)
	local unpack_3 = string.unpack
	local pack3 = string.pack
	local v72 = v68:NextNumber()
	bit32.band(v72 - v72 % 1, 536870911)
	fn5(unpack_3(">I4", pack3(">f", v72)), 4)
	fn5(v68:NextInteger(417, 1195), 4)
	fn5(clone:NextInteger(284, 398), 4)
	local unpack_4 = string.unpack
	local pack4 = string.pack
	local v73 = clone:NextNumber()
	bit32.band(v73 - v73 % 1, 536870911)
	fn5(unpack_4(">I4", pack4("<f", v73)), 4)
	local unpack_5 = string.unpack
	local pack5 = string.pack
	local v74 = clone:NextNumber()
	bit32.band(v74 - v74 % 1, 536870911)
	fn5(unpack_5("<I4", pack5(">f", v74)), 4)
	fn5(clone:NextInteger(190, 194), 4)
	fn5(clone:NextInteger(407, 790), 4)
	fn5(clone:Clone():NextInteger(357, 1124), 4)
end

local n13 = v46
local n14

do
	local n15 = 784
	local n16 = 3173472736 + v52

	local tbl5 = {
		[122978819] = 196,
		[1951863842] = 784,
		[2199753567] = 784,
		[2359951007] = 784,
		[2263963565] = 784,
		[3475323621] = 196,
		[4162923655] = 196,
		[2884560144] = 196,
		[1874691097] = 784,
		[4234483547] = 196,
		[3045501836] = n15,
		[3374664795] = 196,
		[2413606095] = 196,
		[3165766621] = n15,
		[584741820] = 196,
		[3715019286] = n15,
		[2368254057] = n15,
		[2099634831] = n15,
		[1026662467] = n15,
		[732058437] = n15,
		[3717895551] = n15,
		[1925592508] = 196,
		[1741256361] = n15,
		[1580889531] = 392,
		[3552076163] = n15,
		[1062344929] = n15,
		[1042997518] = 196,
		[914558303] = n15,
		[3257227102] = 196,
		[3656660437] = 196,
		[346394787] = n15,
		[278334787] = 392,
	}

	local env = getfenv()
	local tbl6 = {}
	local tbl7 = {}
	local n17 = 0
	local tbl8 = { 1, v2, 0, nil, 3 }

	while true do
		local v67 = tbl8[1]
		local v68 = tbl8[5]
		local n18 = tbl8[3] + v67
		local flag = v67 <= 0
		tbl8[3] = n18

		if n18 <= v68 then
			type(env)
			if nil then
				break
			end

			if nil then
				break
			end
			tbl6[env] = true
			local count = 0

			for k in env, nil, nil do
				count += 1
				local kind = type(k)

				if fn8("string", kind) then
					if #k < 20 then
						local v69 = fn10(463109678, k)

						if not tbl7[v69] then
							n17 += tbl5[v69] or 0
							tbl7[v69] = true
							if count > 50 then
								break
							end
							continue
						end
					end
				end

				if count > 50 then
					break
				end
			end

			local v69 = n17
			local v70 = getmetatable(env)
			local flag2 = type(v70) == "table"
			local v71, value

			if flag2 then
				v71 = v69
				value = rawget(v70, "__index")
			else
				v71 = v69
				value = flag2
			end

			if value then
				local v72 = v71
				env = value
				n17 = v72
				continue
			end

			n17 = v71
			env = nil
		else
			break
		end
	end

	local v67 = tbl8[2]
	fn4(n17 < n15 and 100 or 112, 126811430)

	if nil then
		fn5(177626117, 4)
		n = 267679836
		fn6()
		n13 = n13 * v53 + 4294945288
	end

	local ok, result = pcall(assert, false)

	if ok or not result or type(result) ~= "string" then
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	local ok2, result2 = pcall(function(B,...)(...)[...]=nil;end)
	local ok3, result3 = pcall(function(B,...)return(...)[...];end)
	local ok4, result4 = pcall(function(B,...)return(...)();end)

	if ok2 or ok3 or ok4 then
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	local v68 = bit32.bxor(v66, 212213890)

	local function fn14(key, key2, arg)
		local v69 = nil
		local v70, v71, v72 = string.find(key, "[%:][^%p%P]*([0-9]+)[\n\r:][^%w%W]-")
		local n18 = v70
		local v73 = v71
		local n19 = v72
		local flag = not n18
		local flag2

		if n18 then
			flag2 = not v73
		else
			flag2 = flag
		end

		local match, v74, v75, v76, n20, v77, n21, v78, v79, v80, str, v81, v82, v83, v84, tbl9, v85, v86, v87, n22, flag3

		if flag2 then
			fn5(177626117, 4)
			n = 267679836

			if key then
				fn6()
				fn5(n18, 2)
				fn5(v73, 2)
				match = string.match
				v74 = bit32.bor(nil, v68)
				v75 = match(key, "[%:][^%a%A]*(%d%d*)[%:\r\n][^%x%X]-")
				v76 = fn5

				if n19 then
					n20 = v75
				else
					n20 = v75
					n19 = 0
				end

				v76(n19 + 0, 2)
				local v88 = fn5
				n20 = n20 or 0
				v88(n20 + 0, 2)
				local gmatch = string.gmatch
				v77 = gmatch(key, "[%:]([0-9][0-9]*)[^%x%X]*[\r:\n][^%a%A]*")
				n21 = v77()
				v78 = fn8
				fn8(v77(), nil)

				if not nil then
					fn5(177626117, 4)
					n = 267679836
					fn6()
				end

				v79 = fn5

				if n21 then
					v80 = v79
				else
					v80 = v79
					n21 = 0
				end

				v80(n21 + 0, 2)
				local sub = string.sub
				str = sub(key, n18 + 1, v73 - 1)
				v81 = string.char(string.byte(key, n18 + 1, v73 - 1))
				local byte = string.byte
				v82 = byte(key, n18 + 1, n18 + 1)
				fn5(str + 0, 2)
				fn5(v81 + 0, 2)
				v83 = fn4
				v84 = bit32.bor(nil, 1596550994)
				v83(v82, 126811430)
				tbl9 = { nil, n18 + 1 - 1, nil, 1, v73 - 1 + 0 }
				n18 = 0
				v85 = tbl9

				while true do
					v86 = v85[4]
					v87 = v85[5]
					n22 = v85[2] + v86
					flag3 = v86 <= 0
					v85[2] = n22

					if n22 <= v87 then
						local byte2 = string.byte
						n18 = n18 * 10 + byte2(key, n22, n22) - 48
					else
						break
					end
				end
			end
		else
			fn5(n18, 2)
			fn5(v73, 2)
			match = string.match
			v74 = bit32.bor(nil, v68)
			v75 = match(key, "[%:][^%a%A]*(%d%d*)[%:\r\n][^%x%X]-")
			v76 = fn5

			if n19 then
				n20 = v75
			else
				n20 = v75
				n19 = 0
			end

			v76(n19 + 0, 2)
			fn5((n20 or 0) + 0, 2)
			v77 = string.gmatch(key, "[%:]([0-9][0-9]*)[^%x%X]*[\r:\n][^%a%A]*")
			n21 = v77()
			v78 = fn8
			fn8(v77(), nil)

			if not nil then
				fn5(177626117, 4)
				n = 267679836
				fn6()
			end

			v79 = fn5

			if n21 then
				v80 = v79
			else
				v80 = v79
				n21 = 0
			end

			v80(n21 + 0, 2)
			str = string.sub(key, n18 + 1, v73 - 1)
			v81 = string.char(string.byte(key, n18 + 1, v73 - 1))
			v82 = string.byte(key, n18 + 1, n18 + 1)
			fn5(str + 0, 2)
			fn5(v81 + 0, 2)
			v83 = fn4
			v84 = bit32.bor(nil, 1596550994)
			v83(v82, 126811430)
			tbl9 = { nil, n18 + 1 - 1, nil, 1, v73 - 1 + 0 }
			n18 = 0
			v85 = tbl9

			while true do
				v86 = v85[4]
				v87 = v85[5]
				n22 = v85[2] + v86
				flag3 = v86 <= 0
				v85[2] = n22

				if n22 <= v87 then
					n18 = n18 * 10 + string.byte(key, n22, n22) - 48
				else
					break
				end
			end
		end

		fn5(n18, 2)
		local v88 = nil
		local n23 = 0
		local n24 = 503322937

		local function fn15(arg2)
			v88 = arg2
			local n25 = n23 + 1
			n24 = 940146054
			n23 = n25
		end

		n24 = 3019350707
		local v89, v90 = string.gsub(key, "%:[^%w%W]-([%d]+)[^%a%A]-[\n:\r]", fn15, 1)
		local v91 = v90
		local v92 = fn8
		fn8(n23, 1)

		if nil then
		else
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		local v93 = fn8
		fn8(v91, 1)

		if not nil then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		local v94 = fn5
		v94((v88 or 0) + 0, 2)
		local sub = string.sub
		local v95 = fn8
		fn8(sub(key, 2, 2), key2)

		if not nil then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		fn4(string.byte(key, 2, 2), 126811430)
	end

	v68 = bit32.bxor(v68, 262777052)
	fn14("main:17: attempt to perform arithmetic (mul) on thread and userdata", "a", 507453290)
	fn14("stdin:29: attempt to get length of a number value", "t", 507453290)

	fn3 = function(arg)
		local fn15 = nil
		local v69 = string.match(arg, ":(%d%d*)[:\r\n][^%d%D]-")
		local v70 = string.gmatch(arg, "[%:](%d%d*)[^%w%W]?[\r\n%:][^%x%X]?")()
		local v71, v72 = string.find(arg, "%:[^%c%C]*([%d]%d*)[^%p%P]-[\r\n%:]")
		local flag = not v71
		local flag2

		if v71 then
			flag2 = not v72
		else
			flag2 = flag
		end

		if flag2 then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		local str = string.sub(arg, v71 + 1, v72 - 1)
		local v73 = string.char(string.byte(arg, v71 + 1, v72 - 1))
		local v74 = nil
		local count = 0
		local v75 = str
		local n18 = 51307647

		fn15 = function(arg2)
			fn8(info(1, "f"), fn15)

			if not nil then
				fn5(177626117, 4)
				n = 267679836
				fn6()
			end

			local gsub = string.gsub

			if not fn8(info(2, "f"), gsub) then
				fn5(177626117, 4)
				n = 267679836
				fn6()
			end

			fn8(info(3, "f"), fn3)

			if not nil then
				fn5(177626117, 4)
				n = 267679836
				fn6()
			end

			v74 = arg2
			count += 1
		end

		n18 = 248765955
		local v76, v77 = string.gsub(arg, "[%:][^%w%W]?(%d%d*)[^%u%U]*[%:\r\n][^%s%S]?", fn15, 1)
		fn8(count, 1)

		if nil then
		else
			fn5(177626117, 4)
			n = 267679836
			fn6()
			local n19 = nil - nil + 1133291460
		end

		fn8(v77, 1)

		if not nil then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		local flag3 = not v69
		local flag4

		if v69 then
			flag4 = not v70
		else
			flag4 = flag3
		end

		if flag4 or not v75 or not v73 or not v74 then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		local n19 = v69 + 0
		local n20 = v70 + 0
		local n21 = v75 + 0
		local n22 = v73 + 0
		local n23 = v74 + 0
		fn8(v69, v70)
		local v78

		if nil then
			v78 = n20
		else
			v78 = n20
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		fn8(v70, v75)
		local n24

		if not nil then
			fn5(177626117, 4)
			n = 267679836
			fn6()
			n24 = 1133291460
		end

		fn8(v75, v73)

		if not nil then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		fn8(v73, v74)

		if not nil then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		fn8(n19, v78)

		if not nil then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		fn8(v78, n21)

		if not nil then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		fn8(n21, n22)

		if not nil then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		fn8(n22, n23)
		if nil then
			return n19
		end

		while true do
			n24 *= 3
			fn5(177626117, 4)
			n = 267679836
			local v79 = fn6

			fn6()
			;(nil)[55] = nil
			;(nil)[56] = nil
			;(nil)[57] = nil
			;(nil)[58] = nil
			;(nil)[59] = nil
			;(nil)[60] = nil
			;(nil)[61] = nil
			;(nil)[62] = nil
			;(nil)[63] = nil
			;(nil)[64] = nil
			;(nil)[65] = nil
			;(nil)[66] = nil
			;(nil)[67] = nil

			upv26[3856314663] = nil
			;(nil)(2382747890)
			;(nil)(nil, nil, nil)
		end
	end

	local v69 = fn3(result2)
	local v70 = fn3(result3)
	local v71 = fn3(result4)

	if fn8(v69, v70) then
		fn4(244, 126811430)
		n = v64
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	if fn8(v70, v71) then
		fn4(123, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	if fn8(v71, v69) then
		fn4(117, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
		v66 = bit32.bxor(bit32.bxor(v66, 143), 143)
	end

	for _, value in {}, nil, nil do
		local exitTo = nil

		while true do
			local kind = type(value)

			if fn8("function", kind) then
				info(value, "sl")
				local v72 = table.pack(D_1())
				if v72[1] then
					value = v72[3]
					continue
				end
				exitTo = 1
				break
			else
				break
			end
		end

		if exitTo == 1 then
			break
		end
	end

	fn9(431198926, getfenv()["nil --[[ the caller's registers ]]"])
	setmetatable(getfenv()["nil --[[ the caller's registers ]]"], nil)
	local tbl9 = {}
	local tbl10 = {}
	local n18 = 221
	local n19 = 137
	local tbl11 = { -1, nil, v67, 255, 1 }

	while true do
		local v72 = tbl11[5]
		local v73 = tbl11[4]
		local n20 = tbl11[1] + v72
		local flag = v72 <= 0
		tbl11[1] = n20

		if n20 <= v73 then
			local v74 = n20
			local v75 = bit32.bxor(v66, v54)
			local n21 = (n18 * v74 + n19) % 256
			local n22 = (n18 * n21 + n19) % 256
			local n23 = (n18 * n22 + n19) % 256
			local n24 = (n18 * n23 + n19) % 256
			tbl9[v74] = n21 + n22 * 256 + n23 * 65536 + n24 * 16777216
			tbl10[v74] = n24
			v66 = bit32.bxor(v75, 209)
		else
			break
		end
	end

	buffer.create(16)
	luraph_runtime5(nil, table.pack(tbl9, tbl10), nil)
	n14 = n16 // v55 - 4134550480
end

local function fn14()
	while true do
	end
end

tbl[5] = 2

do
	local n15 = 13
	local n16 = 14
	local n17 = 15
	local n18 = 16
	tbl[n15] = 4
	tbl[n16] = 8
	tbl[n17] = 12
	tbl[n18] = 16
end

n14 = bit32.bxor(n14, n13 - 3843887371)

do
	local n15 = 21
	local n16 = 22
	local n17 = 23
	local n18 = 24
	tbl[n15] = 2
	tbl[n16] = 7
	tbl[n17] = 12
	tbl[n18] = 13
end

do
	local n15 = 29
	local n16 = 30
	local n17 = 31
	local n18 = 32
	tbl[n15] = 4
	tbl[n16] = 5
	tbl[n17] = 10
	tbl[n18] = 15
end

do
	local v67 = luraph_runtime6(nil, table.pack(v), nil)

	local function fn15()
		bit32.bor(nil, 3184896601)

		while true do
		end
	end

	local function fn16(arg, arg2, arg3, arg4)
		if nil then
			local tbl5 = {}
			local tbl6 = {}
			local n15 = 1475709759
			local n16 = -1138959171
			local n17 = -1636031777
			local tbl7 = { "f", "5", "d", "9", "8", "e", "3", "0", "4", "c", "6", "2", "b", "1", "a", "7" }
			local n18 = 2704133120
			local tbl8 = { 0, nil, 1, nil, 128 }
			local v68 = tbl8[3]
			local v69 = tbl8[5]
			local n19 = tbl8[1] + v68
			local flag = v68 <= 0
			tbl8[1] = n19

			while true do
				local str = ""
				local tbl9 = { nil, 64, tbl8, 1, 0 }

				while true do
					local v70 = tbl9[4]
					local v71 = tbl9[2]
					local n20 = tbl9[5] + v70
					local flag2 = v70 <= 0
					tbl9[5] = n20

					if n20 <= v71 then
						n18 = (n16 * n18 + n17) % 4294967296
						str ..= tbl7[1 + (n18 - n18 % 268435456) / 268435456 % 16]
					else
						break
					end
				end

				tbl8 = tbl9[3]
				string.byte(str, 1, 64)

				if nil then
					tbl6 = table.pack(string.byte(arg, 1, 64))
				end

				local v70 = tbl8[3]
				local v71 = tbl8[5]
				n19 = tbl8[1] + v70
				local flag2 = v70 <= 0
				tbl8[1] = n19
				if n19 <= v71 then
					continue
				end
				break
			end

			local v70 = tbl8[2]
			local tbl9 = { [98] = 11, [48] = 0, [56] = 8, [69] = 14, [66] = 11, [102] = 15, [67] = 12 }
			tbl9[100] = 13
			tbl9[97] = 10
			tbl9[49] = 1
			tbl9[65] = 10
			tbl9[55] = 7
			tbl9[57] = 9
			tbl9[52] = 4
			tbl9[99] = 12
			tbl9[51] = 3
			tbl9[70] = 15
			tbl9[68] = 13
			tbl9[53] = 5
			tbl9[101] = 14
			tbl9[50] = 2
			tbl9[54] = 6
			local tbl10 = { v70, 1, nil, -1, 31 }
			local v71 = tbl10[2]
			local v72 = tbl10[5]
			local n20 = tbl10[4] + v71
			local flag2 = v71 <= 0
			tbl10[4] = n20

			while true do
				local v73 = n20
				local n21 = v73 * 2 + 1
				local v74 = tbl6[n21]
				local v75 = tbl6[n21 + 1]

				if v74 then
					local v76 = v74
					local v77 = v75

					if v77 then
						tbl5[v73 + 1] = tbl9[v76] * 16 + tbl9[v77]
						local v78 = tbl10[2]
						local v79 = tbl10[5]
						n20 = tbl10[4] + v78
						local flag3 = v78 <= 0
						tbl10[4] = n20
						if n20 <= v79 then
							continue
						end
						return (fn15(arg2, tbl5, arg3, arg4))
					end

					return nil
				else
					break
				end
			end

			return nil
		end

		return nil
	end

	local function fn17(arg, arg2, arg3, arg4)
		if tbl2[not arg] then
			return (fn15(arg2, arg, arg3, arg4))
		end
		return nil
	end
end

bit32.bxor(n13, 4008254)
bit32.bxor(nil, nil)

while true do
end
