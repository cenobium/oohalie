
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
		local v35 = table.pack(bit32.band(bit32.rshift(n6, 29), 7))
		local v36 = table.pack(bit32.band(bit32.bxor(n6, v35[1]), 536870911))
		local v37 = table.pack(bit32.bxor(490645020, v36[1]))
		local v38 = table.pack(bit32.lshift(v37[1], 13))
		local v39 = table.pack(bit32.band(bit32.bxor(v37[1], v38[1]), 536870911))
		local v40 = table.pack(bit32.rshift(v39[1], 13))
		local v41 = table.pack(bit32.bxor(v39[1], v40[1]))
		local v42 = table.pack(bit32.lshift(v41[1], 14))
		local v43 = table.pack(bit32.band(bit32.bxor(v41[1], v42[1]), 536870911))
		local v44 = table.pack(bit32.band(bit32.rshift(v43[1], 0), 127))
		bit32.bxor(82, v44[1])
		local v45 = table.pack(bit32.band(bit32.rshift(v43[1], 7), 127))
		bit32.bxor(26, v45[1])
		local v46 = table.pack(bit32.band(bit32.rshift(v43[1], 14), 127))
		bit32.bxor(1110, v46[1])
		local v47 = table.pack(bit32.band(bit32.rshift(v43[1], 21), 127))
		bit32.bxor(75, v47[1])
		local v48 = table.pack(bit32.lshift(v43[1], 13))
		local v49 = table.pack(bit32.band(bit32.bxor(v43[1], v48[1]), 536870911))
		local v50 = table.pack(bit32.rshift(v49[1], 13))
		local v51 = table.pack(bit32.bxor(v49[1], v50[1]))
		local v52 = table.pack(bit32.lshift(v51[1], 14))
		local v53 = table.pack(bit32.band(bit32.bxor(v51[1], v52[1]), 536870911))
		local v54 = table.pack(bit32.band(bit32.rshift(v53[1], 0), 127))
		bit32.bxor(928, v54[1])
		local v55 = table.pack(bit32.band(bit32.rshift(v53[1], 7), 127))
		bit32.bxor(61, v55[1])
		local v56 = table.pack(bit32.band(bit32.rshift(v53[1], 14), 127))
		bit32.bxor(110, v56[1])
		local v57 = table.pack(bit32.band(bit32.rshift(v53[1], 21), 127))
		bit32.bxor(79, v57[1])
		local v58 = table.pack(bit32.lshift(v53[1], 13))
		local v59 = table.pack(bit32.band(bit32.bxor(v53[1], v58[1]), 536870911))
		local v60 = table.pack(bit32.rshift(v59[1], 13))
		local v61 = table.pack(bit32.bxor(v59[1], v60[1]))
		local v62 = table.pack(bit32.lshift(v61[1], 14))
		local v63 = table.pack(bit32.band(bit32.bxor(v61[1], v62[1]), 536870911))
		local v64 = table.pack(bit32.band(bit32.rshift(v63[1], 0), 127))
		bit32.bxor(85, v64[1])
		local v65 = table.pack(bit32.band(bit32.rshift(v63[1], 7), 127))
		bit32.bxor(29, v65[1])
		local v66 = table.pack(bit32.band(bit32.rshift(v63[1], 14), 127))
		bit32.bxor(1980, v66[1])
		local v67 = table.pack(bit32.band(bit32.rshift(v63[1], 21), 127))
		bit32.bxor(120, v67[1])
		local v68 = table.pack(bit32.lshift(v63[1], 13))
		local v69 = table.pack(bit32.band(bit32.bxor(v63[1], v68[1]), 536870911))
		local v70 = table.pack(bit32.rshift(v69[1], 13))
		local v71 = table.pack(bit32.bxor(v69[1], v70[1]))
		local v72 = table.pack(bit32.lshift(v71[1], 14))
		local v73 = table.pack(bit32.band(bit32.bxor(v71[1], v72[1]), 536870911))
		local v74 = table.pack(bit32.band(bit32.rshift(v73[1], 0), 127))
		bit32.bxor(966, v74[1])
		local v75 = table.pack(bit32.band(bit32.rshift(v73[1], 7), 127))
		bit32.bxor(27, v75[1])
		local v76 = table.pack(bit32.band(bit32.rshift(v73[1], 14), 127))
		bit32.bxor(123, v76[1])
		local v77 = table.pack(bit32.band(bit32.rshift(v73[1], 21), 127))
		bit32.bxor(25, v77[1])
		local v78 = table.pack(bit32.lshift(v73[1], 13))
		local v79 = table.pack(bit32.band(bit32.bxor(v73[1], v78[1]), 536870911))
		local v80 = table.pack(bit32.rshift(v79[1], 13))
		local v81 = table.pack(bit32.bxor(v79[1], v80[1]))
		local v82 = table.pack(bit32.lshift(v81[1], 14))
		local v83 = table.pack(bit32.band(bit32.bxor(v81[1], v82[1]), 536870911))
		local v84 = table.pack(bit32.band(bit32.rshift(v83[1], 0), 127))
		bit32.bxor(981, v84[1])
		local v85 = table.pack(bit32.band(bit32.rshift(v83[1], 7), 127))
		bit32.bxor(59, v85[1])
		local v86 = table.pack(bit32.band(bit32.rshift(v83[1], 14), 127))
		bit32.bxor(113, v86[1])
		local v87 = table.pack(bit32.band(bit32.rshift(v83[1], 21), 127))
		bit32.bxor(250, v87[1])
		local v88 = table.pack(bit32.lshift(v83[1], 13))
		local v89 = table.pack(bit32.band(bit32.bxor(v83[1], v88[1]), 536870911))
		local v90 = table.pack(bit32.rshift(v89[1], 13))
		local v91 = table.pack(bit32.bxor(v89[1], v90[1]))
		local v92 = table.pack(bit32.lshift(v91[1], 14))
		local v93 = table.pack(bit32.band(bit32.bxor(v91[1], v92[1]), 536870911))
		local v94 = table.pack(bit32.band(bit32.rshift(v93[1], 0), 127))
		bit32.bxor(1130, v94[1])
		local v95 = table.pack(bit32.band(bit32.rshift(v93[1], 7), 127))
		bit32.bxor(73, v95[1])
		local v96 = table.pack(bit32.band(bit32.rshift(v93[1], 14), 127))
		bit32.bxor(122, v96[1])
		local v97 = table.pack(bit32.band(bit32.rshift(v93[1], 21), 127))
		bit32.bxor(116, v97[1])
		local v98 = table.pack(bit32.lshift(v93[1], 13))
		local v99 = table.pack(bit32.band(bit32.bxor(v93[1], v98[1]), 536870911))
		local v100 = table.pack(bit32.rshift(v99[1], 13))
		local v101 = table.pack(bit32.bxor(v99[1], v100[1]))
		local v102 = table.pack(bit32.lshift(v101[1], 14))
		local v103 = table.pack(bit32.band(bit32.bxor(v101[1], v102[1]), 536870911))
		local v104 = table.pack(bit32.band(bit32.rshift(v103[1], 0), 127))
		bit32.bxor(82, v104[1])
		local v105 = table.pack(bit32.band(bit32.rshift(v103[1], 7), 127))
		bit32.bxor(103, v105[1])
		local v106 = table.pack(bit32.band(bit32.rshift(v103[1], 14), 127))
		bit32.bxor(6, v106[1])
		local v107 = table.pack(bit32.band(bit32.rshift(v103[1], 21), 127))
		bit32.bxor(156, v107[1])
		local v108 = table.pack(bit32.lshift(v103[1], 13))
		local v109 = table.pack(bit32.band(bit32.bxor(v103[1], v108[1]), 536870911))
		local v110 = table.pack(bit32.rshift(v109[1], 13))
		local v111 = table.pack(bit32.bxor(v109[1], v110[1]))
		local v112 = table.pack(bit32.lshift(v111[1], 14))
		local v113 = table.pack(bit32.band(bit32.bxor(v111[1], v112[1]), 536870911))
		local v114 = table.pack(bit32.band(bit32.rshift(v113[1], 0), 127))
		bit32.bxor(7, v114[1])
		local v115 = table.pack(bit32.band(bit32.rshift(v113[1], 7), 127))
		bit32.bxor(28, v115[1])
		local v116 = table.pack(bit32.band(bit32.rshift(v113[1], 14), 127))
		bit32.bxor(27, v116[1])
		local v117 = table.pack(bit32.band(bit32.rshift(v113[1], 21), 127))
		bit32.bxor(52, v117[1])
		local v118 = table.pack(bit32.lshift(v113[1], 13))
		local v119 = table.pack(bit32.band(bit32.bxor(v113[1], v118[1]), 536870911))
		local v120 = table.pack(bit32.rshift(v119[1], 13))
		local v121 = table.pack(bit32.bxor(v119[1], v120[1]))
		local v122 = table.pack(bit32.lshift(v121[1], 14))
		local v123 = table.pack(bit32.band(bit32.bxor(v121[1], v122[1]), 536870911))
		local v124 = table.pack(bit32.band(bit32.rshift(v123[1], 0), 127))
		bit32.bxor(80, v124[1])
		local v125 = table.pack(bit32.band(bit32.rshift(v123[1], 7), 127))
		bit32.bxor(66, v125[1])
		local v126 = table.pack(bit32.band(bit32.rshift(v123[1], 14), 127))
		bit32.bxor(100, v126[1])
		local v127 = table.pack(bit32.band(bit32.rshift(v123[1], 21), 127))
		bit32.bxor(120, v127[1])
		local v128 = table.pack(bit32.lshift(v123[1], 13))
		local v129 = table.pack(bit32.band(bit32.bxor(v123[1], v128[1]), 536870911))
		local v130 = table.pack(bit32.rshift(v129[1], 13))
		local v131 = table.pack(bit32.bxor(v129[1], v130[1]))
		local v132 = table.pack(bit32.lshift(v131[1], 14))
		local v133 = table.pack(bit32.band(bit32.bxor(v131[1], v132[1]), 536870911))
		local v134 = table.pack(bit32.band(bit32.rshift(v133[1], 0), 127))
		bit32.bxor(73, v134[1])
		local v135 = table.pack(bit32.band(bit32.rshift(v133[1], 7), 127))
		bit32.bxor(26, v135[1])
		local v136 = table.pack(bit32.band(bit32.rshift(v133[1], 14), 127))
		bit32.bxor(12, v136[1])
		local v137 = table.pack(bit32.band(bit32.rshift(v133[1], 21), 127))
		bit32.bxor(240, v137[1])
		local v138 = table.pack(bit32.lshift(v133[1], 13))
		local v139 = table.pack(bit32.band(bit32.bxor(v133[1], v138[1]), 536870911))
		local v140 = table.pack(bit32.rshift(v139[1], 13))
		local v141 = table.pack(bit32.bxor(v139[1], v140[1]))
		local v142 = table.pack(bit32.lshift(v141[1], 14))
		local v143 = table.pack(bit32.band(bit32.bxor(v141[1], v142[1]), 536870911))
		local v144 = table.pack(bit32.band(bit32.rshift(v143[1], 0), 127))
		bit32.bxor(1032, v144[1])
		local v145 = table.pack(bit32.band(bit32.rshift(v143[1], 7), 127))
		bit32.bxor(479579996, v145[1])
		local v146 = table.pack(bit32.band(bit32.rshift(v143[1], 14), 127))
		bit32.bxor(115, v146[1])
		local v147 = table.pack(bit32.band(bit32.rshift(v143[1], 21), 127))
		bit32.bxor(193, v147[1])
		local v148 = table.pack(bit32.lshift(v143[1], 13))
		local v149 = table.pack(bit32.band(bit32.bxor(v143[1], v148[1]), 536870911))
		local v150 = table.pack(bit32.rshift(v149[1], 13))
		local v151 = table.pack(bit32.bxor(v149[1], v150[1]))
		local v152 = table.pack(bit32.lshift(v151[1], 14))
		local v153 = table.pack(bit32.band(bit32.bxor(v151[1], v152[1]), 536870911))
		local v154 = table.pack(bit32.band(bit32.rshift(v153[1], 0), 127))
		bit32.bxor(1773, v154[1])
		local v155 = table.pack(bit32.band(bit32.rshift(v153[1], 7), 127))
		bit32.bxor(35, v155[1])
		local v156 = table.pack(bit32.band(bit32.rshift(v153[1], 14), 127))
		bit32.bxor(15, v156[1])
		local v157 = table.pack(bit32.band(bit32.rshift(v153[1], 21), 127))
		bit32.bxor(180, v157[1])
		local v158 = table.pack(bit32.lshift(v153[1], 13))
		local v159 = table.pack(bit32.band(bit32.bxor(v153[1], v158[1]), 536870911))
		local v160 = table.pack(bit32.rshift(v159[1], 13))
		local v161 = table.pack(bit32.bxor(v159[1], v160[1]))
		local v162 = table.pack(bit32.lshift(v161[1], 14))
		local v163 = table.pack(bit32.band(bit32.bxor(v161[1], v162[1]), 536870911))
		local v164 = table.pack(bit32.band(bit32.rshift(v163[1], 0), 127))
		bit32.bxor(43, v164[1])
		local v165 = table.pack(bit32.band(bit32.rshift(v163[1], 7), 127))
		bit32.bxor(84, v165[1])
		local v166 = table.pack(bit32.band(bit32.rshift(v163[1], 14), 127))
		bit32.bxor(1117, v166[1])
		local v167 = table.pack(bit32.band(bit32.rshift(v163[1], 21), 127))
		bit32.bxor(31, v167[1])
		local v168 = table.pack(bit32.lshift(v163[1], 13))
		local v169 = table.pack(bit32.band(bit32.bxor(v163[1], v168[1]), 536870911))
		local v170 = table.pack(bit32.rshift(v169[1], 13))
		local v171 = table.pack(bit32.bxor(v169[1], v170[1]))
		local v172 = table.pack(bit32.lshift(v171[1], 14))
		local v173 = table.pack(bit32.band(bit32.bxor(v171[1], v172[1]), 536870911))
		local v174 = table.pack(bit32.band(bit32.rshift(v173[1], 0), 127))
		bit32.bxor(939, v174[1])
		local v175 = table.pack(bit32.band(bit32.rshift(v173[1], 7), 127))
		bit32.bxor(85, v175[1])
		local v176 = table.pack(bit32.band(bit32.rshift(v173[1], 14), 127))
		bit32.bxor(94, v176[1])
		local v177 = table.pack(bit32.band(bit32.rshift(v173[1], 21), 127))
		bit32.bxor(20, v177[1])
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

		local v33 = table.pack(D_1())

		if v33[1] then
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

local v47 = table.pack(bit32.band(n5, 4294967295))
local v48 = table.pack(bit32.band(v47[1], 65535))
local n8
local v49 = bit32.band(51986 * v48[1] + bit32.lshift(bit32.band(51986 * bit32.rshift(v47[1], 16) + 52577 * v48[1], 65535), 16), 4294967295)
local v50 = table.pack(bit32.band(bit32.bnot(n5), 4294967295))
local v51 = table.pack(bit32.band(v50[1], 65535))
n8 = 3461721022 + v49 + bit32.band(51986 * v51[1] + bit32.lshift(bit32.band(51986 * bit32.rshift(v50[1], 16) + 52577 * v51[1], 65535), 16), 4294967295)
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
local v56 = tbl4[8]
local v57 = bit32.bxor(n8, 125640074)
fn4(v56, v57)
fn4(tbl3[7], 126811430)
fn4(tbl4[19], n7 - 4168155725)

do
	local v58 = tbl4[13]
	local v59 = bit32.bxor(n8, 125640074)
	fn4(v58, v59)
end

fn4(tbl4[38], v32 + 126811422)
fn4(tbl4[37], 126811430)
local n9

do
	local v58 = tbl4[11]
	n9 = n7 // v33
	local v59 = bit32.bxor(n8, 125640074)
	fn4(v58, v59)
end

fn4(tbl3[10], v32 - 4168155874)
fn4(tbl3[8], n9 - 4192016794)

do
	local v58 = tbl4[21]
	local v59 = bit32.bxor(n8, 125640074)
	fn4(v58, v59)
end

fn4(tbl4[23], 126811430)
fn4(tbl3[24], n9 + 102950502)

do
	local v58 = tbl3[19]
	local v59 = bit32.bxor(n8, 125640074)
	fn4(v58, v59)
end

fn4(tbl4[29], 126811430)
fn4(tbl4[33], n9 - 4192016794)

do
	local v58 = tbl3[13]
	local v59 = bit32.bxor(n8, 125640074)
	fn4(v58, v59)
	fn4(tbl4[24], v32 + 126811422)
	fn4(tbl3[15], 126811430)
	local v60 = tbl4[44]
	local v61 = bit32.bxor(n8, 125640074)
	fn4(v60, v61)
	local v62 = v58
end

fn4(tbl4[41], -4168155866)
fn4(tbl4[5], 126811430)

do
	local v58 = tbl4[30]
	local v59 = bit32.bxor(n8, 125640074)
	fn4(v58, v59)
end

fn4(tbl4[46], -4168155866)
fn4(tbl3[14], n9 - 4192016794)
local v58 = bit32.bxor(n8, 236)

do
	local v59 = tbl3[16]
	local v60 = bit32.bxor(v58, 125640038)
	fn4(v59, v60)
end

fn4(tbl4[15], 126811430)
fn4(tbl3[17], n9 - 4192016794)

do
	local v59 = tbl3[23]
	local v60 = bit32.bxor(v58, 125640038)
	fn4(v59, v60)
end

fn4(tbl3[2], 126811430)
fn4(tbl4[16], 126811430)

do
	local v59 = tbl4[42]
	local v60 = bit32.bxor(v58, 125640038)
	fn4(v59, v60)
end

local n10 = n9 - v34
fn4(tbl4[36], 126811430)
fn4(tbl3[9], n10 + 102950645)

do
	local v59 = tbl4[40]
	local v60 = bit32.bxor(v58, 125640038)
	fn4(v59, v60)
end

fn4(tbl4[32], 126811430)
fn4(tbl4[14], 126811430)
fn4(tbl4[22], 126811430)
fn4(tbl4[31], 126811430)
local v59
local v60 = tbl4[12]
v59 = bit32.bor(154, v35)
fn4(v60, 126811430)
fn12(new4, "new")
fn13(new4, nil)
local ScreenGui = new("ScreenGui")
local v61

do
	local Frame = new("Frame")
	Frame.Position = udim2(0, 0, 0, 0)
	Frame.Size = udim2(0, 267, 0, 177)
	Frame.Parent = ScreenGui
	local Path2D = new("Path2D")
	Path2D.Parent = Frame
	v61 = Path2D
end

do
	local setControlPoints = v61.SetControlPoints
	local tbl5 = {}
	local v62 = new4(udim2(0.5, 4, 0.5, -1), udim2(0, 0, 0, 0), udim2(0, -8, 0, -6))
	local v63 = new4(udim2(0, -1, 0.5, -8), udim2(0, 0, 0, 0), udim2(0, 0, 0, 0))
	local v64 = udim2(0.5, 9, 0, 4)
	local v65 = udim2(0, 0, 0, 0)
	tbl5[1] = v62
	tbl5[2] = v63

	do
		local values = table.pack(new4(v64, v65, udim2(0, 0, 0, 0)))
		table.move(values, 1, values.n, 3, tbl5)
	end

	setControlPoints(v61, tbl5)
end

do
	local length = v61:GetLength()
	local unpack_ = string.unpack
	local pack = string.pack
	bit32.band(length - length % 1, 536870911)
	fn5(unpack_("<I4", pack(">f", length)), 4)
end

do
	local positionOnCurve = v61:GetPositionOnCurve(0.8571428656578064)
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
	local positionOnCurve = v61:GetPositionOnCurve(0.80000001192092896)
	local unpack_ = string.unpack
	local pack = string.pack
	local scale = positionOnCurve.X.Scale
	bit32.band(scale - scale % 1, 536870911)
	fn5(unpack_("<I4", pack(">f", scale)), 4)
	local unpack_2 = string.unpack
	local pack2 = string.pack
	local scale2 = positionOnCurve.Y.Scale
	bit32.band(scale2 - scale2 % 1, 536870911)
	n11 = v59 - v36
	fn5(unpack_2("<I4", pack2("<f", scale2)), 4)
end

local v62

do
	local tangentOnCurve = v61:GetTangentOnCurve(0.40000000596046448)
	local unpack_ = string.unpack
	v62 = bit32.bxor(v58, 225)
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
	local tangentOnCurve = v61:GetTangentOnCurve(0.8571428656578064)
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
	local positionOnCurveArcLength = v61:GetPositionOnCurveArcLength(0.71428573131561279)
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
	local positionOnCurveArcLength = v61:GetPositionOnCurveArcLength(0.77777779102325439)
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
	local positionOnCurveArcLength = v61:GetPositionOnCurveArcLength(0.25)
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

local v63

do
	local tangentOnCurveArcLength = v61:GetTangentOnCurveArcLength(0.625)
	local unpack_ = string.unpack
	local pack = string.pack
	local x = tangentOnCurveArcLength.X
	bit32.band(x - x % 1, 536870911)
	fn5(unpack_("<I4", pack("<f", x)), 4)
	local unpack_2 = string.unpack
	local pack2 = string.pack
	local y = tangentOnCurveArcLength.Y
	bit32.band(y - y % 1, 536870911)
	local v64 = table.pack(pack2(">f", y))
	v63 = bit32.bxor(v62, 152)
	fn5(unpack_2("<I4", table.unpack(v64, 1, v64.n)), 4)
end

do
	local tangentOnCurveArcLength = v61:GetTangentOnCurveArcLength(0.45454546809196472)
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
	local tangentOnCurveArcLength = v61:GetTangentOnCurveArcLength(0.36363637447357178)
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
local v64 = game
local v65, v66, v67

do
	local v68 = workspace

	local function fn14(arg, arg2, key)
		local v69 = nil
		local v70 = nil
		local kind = type(arg)
		local v71 = fn8
		fn8("userdata", kind)

		if nil then
			local kind2 = typeof(arg)
			local v72 = fn8
			fn8("Instance", kind2)

			if nil then
				local parent = arg.Parent
				local parent2 = arg.Parent
				local v73 = tbl2

				if v73[not parent] then
					local v74 = fn8
					fn8(parent, parent2)

					if not nil then
						while true do
						end
					end
				end

				local name = arg.Name
				local name2 = arg.Name
				local kind3 = type(name)
				local v74 = fn8
				fn8("string", kind3)

				if nil then
					local v75 = fn8
					fn8(name, name2)
					local n13 = arg2 + 1454071232

					if nil then
						local n14 = #name2
						local v76 = fn8
						fn8(#name, n14)

						if nil then
							local str = tostring(arg)
							local v77 = bit32.bor(nil, n13)
							local v78 = fn8
							fn8(str, name)

							if nil then
								local v79 = fn8
								fn8(key, arg.ClassName)

								if nil then
									local descendantAdded = arg.DescendantAdded
									local descendantAdded2 = arg.DescendantAdded
									local v80 = fn8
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
											local v81 = n15
											local connect = descendantAdded.Connect
											local connect2 = descendantAdded.Connect
											fn12(connect, "Connect")
											fn12(connect2, "Connect")
											local v82 = fn8
											fn8(connect, connect2)

											if nil then
												while true do
												end
											else
												local flag = false
												local ancestryChanged = arg.AncestryChanged
												local v83 = ancestryChanged
												local connect3 = ancestryChanged.Connect
												local n16 = 411924338

												local function fn15()
													flag = true
												end

												n16 = 511947143
												local connection = connect3(v83, fn15)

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
															local v84, v85 = coroutine.resume(thread)
															local v86 = v85
															local v87 = tbl2[not v84]
															local flag2 = not v87
															local v88

															if v87 then
																v88 = tbl2[not v86]
															else
																v88 = flag2
															end

															if v88 then
																while true do
																end
															else
																local v89 = coroutine.status(thread)

																if not fn8("suspended", v89) then
																	fn5(177626117, 4)

																	while true do
																	end
																else
																	local ok, result = pcall(coroutine.close, thread)
																	local v90 = result
																	local v91 = tbl2[not ok]
																	local flag3 = not v91
																	local flag4

																	if v91 then
																		flag4 = not tbl2[not v90]
																	else
																		flag4 = flag3
																	end

																	if flag4 then
																		while true do
																		end
																	else
																		local v92 = coroutine.status(thread)

																		if not fn8("dead", v92) then
																			fn5(177626117, 4)
																			n = 267679836

																			while true do
																			end
																		else
																			local v93 = getmetatable(arg)
																			local v94 = fn8
																			fn8("The metatable is locked", v93)

																			if nil then
																				if v73 then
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

	fn14(v64, 516757271, "DataModel")
	fn14(v68, 516757271, "Workspace")
	local n13 = (n12 - v39) * v40

	if fn8(v64, v68.Parent) then
		fn4(115, 126811430)
		n = v31
		v65 = fn14
	else
		v65 = fn14
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	local Folder = new("Folder")
	v65(Folder, 516757271, "Folder")
	local ok, result = pcall(Folder.Clone, Vector3.new(51.28369, -714.7546, 455.71692), 348768467)
	local flag = not ok

	if not tbl2[flag] then
		fn5(fn10(463109678, result), 4)
	end

	local v69 = n

	if tbl2[flag] then
		fn5(177626117, 4)
		n = 267679836
		fn6()
	else
		fn4(71, 126811430)
		n = v69
	end

	local children, v70, v71 = Folder:GetChildren()
	local v72 = table.pack(D_1())

	if v72[1] then
		repeat
			fn5(177626117, 4)
			n = 267679836
			fn6()
			local v73 = table.pack(D_1())
		until not v73[1]
	end

	Folder:Destroy()
	local v73 = n
	local parent = Folder
	local Folder2 = new("Folder", parent)
	v65(Folder2, 516757271, "Folder")
	local v74

	if fn8(parent, Folder2.Parent) then
		v74 = v73
		fn4(249, 126811430)
		n = v74
	else
		v74 = v73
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
	local v75 = waitForChild(parent, name)
	local v76 = fn8(Folder2, v75)
	local v77 = bit32.bxor(v63, 142)

	if v76 then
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

	n = v74
	local HttpService = v64:GetService("HttpService")
	v65(HttpService, 516757271, "HttpService")
	local v78 = n
	local v79

	if fn8(v64, HttpService.Parent) then
		fn4(138, 126811430)
		n = v78
		v79 = v78
	else
		v79 = v78
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	local RunService = v64:GetService("RunService")
	v65(RunService, 516757271, "RunService")

	if fn8(v64, RunService.Parent) then
		fn4(46, 126811430)
		n = v79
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
	local v80 = bit32.bxor(v77, 180)
	fn13(isStudio)
	fn13(RunService.IsClient)
	fn13(RunService.IsServer)
	RunService:IsServer()

	if nil then
		local StarterPlayer = v64:GetService("StarterPlayer")
		v65(StarterPlayer, 516757271, "StarterPlayer")
		fn8(v64, StarterPlayer.Parent)

		if not nil then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		local children2, v81, v82 = StarterPlayer:GetChildren()
		local count = 0
		local v83 = table.pack(D_1())

		if v83[1] then
			repeat
				count += 1
				local v84 = table.pack(D_1())
			until not v84[1]
		end

		if nil then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end
	end

	if tbl2[not pcall(v64.GetChildren)] then
		fn5(177626117, 4)
		n = 267679836
		fn6()
	else
		fn4(85, 126811430)
		n16 = n16 * v43 + 4294954686
		n = v79
	end

	local v81 = Enum
	local v82 = n

	if fn8(type(v81), "userdata") then
		fn4(154, 126811430)
		n = v82
		v66 = v82
	else
		v66 = v82
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	if fn8(typeof(v81), "Enums") then
		fn4(139, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	local v83 = getmetatable(v81)

	if fn8("The metatable is locked", v83) then
		fn4(25, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	local innerBox = v81.HumanoidCollisionType.InnerBox
	v67 = bit32.bxor(v80, 204)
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

	local v84 = getmetatable(outerBox)

	if fn8("The metatable is locked", v84) then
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

	local v85 = type
	local v86 = bit32.band(n16, v44)

	if fn8(v85(value), "number") then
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

	local v87 = getmetatable(enumType)

	if fn8("The metatable is locked", v87) then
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
	local v88 = enumType:FromName(name2)

	if fn8(outerBox, v88) then
		fn4(28, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	local v89 = enumType:FromValue(value)

	if fn8(outerBox, v89) then
		fn4(150, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end
end

local v68

do
	local new5 = v26.new
	fn12(new5, "new")
	fn13(new5, {})
	local v69 = new5(2038272550)

	if fn8(type(v69), "userdata") then
		fn4(215, 126811430)
		n = v66
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	if fn8(typeof(v69), "Random") then
		fn4(79, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
		v67 = bit32.bxor(bit32.bxor(v67, 225), 225)
	end

	fn12(v69.NextUnitVector, "NextUnitVector")
	fn12(v69.NextInteger, "NextInteger")
	fn12(v69.NextNumber, "NextNumber")
	fn12(v69.Shuffle, "Shuffle")
	fn12(v69.Clone, "Clone")
	local v70 = new5(661955848)
	fn5(v70:NextInteger(663, 680), 4)
	local clone = v70:Clone()
	local unpack_ = string.unpack
	local pack = string.pack
	local v71 = clone:NextNumber()
	bit32.band(v71 - v71 % 1, 536870911)
	local v72 = unpack_("<I4", pack("<f", v71))
	v68 = bit32.bxor(v67, 135)
	fn5(v72, 4)
	local unpack_2 = string.unpack
	local pack2 = string.pack
	local v73 = clone:NextNumber()
	bit32.band(v73 - v73 % 1, 536870911)
	fn5(unpack_2("<I4", pack2(">f", v73)), 4)
	local unpack_3 = string.unpack
	local pack3 = string.pack
	local v74 = v70:NextNumber()
	bit32.band(v74 - v74 % 1, 536870911)
	fn5(unpack_3(">I4", pack3(">f", v74)), 4)
	fn5(v70:NextInteger(417, 1195), 4)
	fn5(clone:NextInteger(284, 398), 4)
	local unpack_4 = string.unpack
	local pack4 = string.pack
	local v75 = clone:NextNumber()
	bit32.band(v75 - v75 % 1, 536870911)
	fn5(unpack_4(">I4", pack4("<f", v75)), 4)
	local unpack_5 = string.unpack
	local pack5 = string.pack
	local v76 = clone:NextNumber()
	bit32.band(v76 - v76 % 1, 536870911)
	fn5(unpack_5("<I4", pack5(">f", v76)), 4)
	fn5(clone:NextInteger(190, 194), 4)
	fn5(clone:NextInteger(407, 790), 4)
	fn5(clone:Clone():NextInteger(357, 1124), 4)
end

local n13 = v46
local fn14

do
	local n14 = 784
	local n15 = 3173472736 + v52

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
		[3045501836] = n14,
		[3374664795] = 196,
		[2413606095] = 196,
		[3165766621] = n14,
		[584741820] = 196,
		[3715019286] = n14,
		[2368254057] = n14,
		[2099634831] = n14,
		[1026662467] = n14,
		[732058437] = n14,
		[3717895551] = n14,
		[1925592508] = 196,
		[1741256361] = n14,
		[1580889531] = 392,
		[3552076163] = n14,
		[1062344929] = n14,
		[1042997518] = 196,
		[914558303] = n14,
		[3257227102] = 196,
		[3656660437] = 196,
		[346394787] = n14,
		[278334787] = 392,
	}

	local env = getfenv()
	local tbl6 = {}
	local tbl7 = {}
	local n16 = 0
	local tbl8 = { 1, v2, 0, nil, 3 }

	while true do
		local v69 = tbl8[1]
		local v70 = tbl8[5]
		local n17 = tbl8[3] + v69
		local flag = v69 <= 0
		tbl8[3] = n17

		if n17 <= v70 then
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
						local v71 = fn10(463109678, k)

						if not tbl7[v71] then
							n16 += tbl5[v71] or 0
							tbl7[v71] = true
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

			local v71 = n16
			local v72 = getmetatable(env)
			local flag2 = type(v72) == "table"
			local v73, value

			if flag2 then
				v73 = v71
				value = rawget(v72, "__index")
			else
				v73 = v71
				value = flag2
			end

			if value then
				local v74 = v73
				env = value
				n16 = v74
				continue
			end

			n16 = v73
			env = nil
		else
			break
		end
	end

	local v69 = tbl8[2]
	fn4(n16 < n14 and 100 or 112, 126811430)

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

	local v70 = bit32.bxor(v68, 212213890)

	local function fn15(key, key2, arg)
		local v71 = nil
		local v72, v73, v74 = string.find(key, "[%:][^%p%P]*([0-9]+)[\n\r:][^%w%W]-")
		local n17 = v72
		local v75 = v73
		local n18 = v74
		local flag = not n17
		local flag2

		if n17 then
			flag2 = not v75
		else
			flag2 = flag
		end

		local match, v76, v77, v78, n19, v79, n20, v80, v81, v82, str, v83, v84, v85, v86, tbl9, v87, v88, v89, n21, flag3

		if flag2 then
			fn5(177626117, 4)
			n = 267679836

			if key then
				fn6()
				fn5(n17, 2)
				fn5(v75, 2)
				match = string.match
				v76 = bit32.bor(nil, v70)
				v77 = match(key, "[%:][^%a%A]*(%d%d*)[%:\r\n][^%x%X]-")
				v78 = fn5

				if n18 then
					n19 = v77
				else
					n19 = v77
					n18 = 0
				end

				v78(n18 + 0, 2)
				local v90 = fn5
				n19 = n19 or 0
				v90(n19 + 0, 2)
				local gmatch = string.gmatch
				v79 = gmatch(key, "[%:]([0-9][0-9]*)[^%x%X]*[\r:\n][^%a%A]*")
				n20 = v79()
				v80 = fn8
				fn8(v79(), nil)

				if not nil then
					fn5(177626117, 4)
					n = 267679836
					fn6()
				end

				v81 = fn5

				if n20 then
					v82 = v81
				else
					v82 = v81
					n20 = 0
				end

				v82(n20 + 0, 2)
				local sub = string.sub
				str = sub(key, n17 + 1, v75 - 1)
				v83 = string.char(string.byte(key, n17 + 1, v75 - 1))
				local byte = string.byte
				v84 = byte(key, n17 + 1, n17 + 1)
				fn5(str + 0, 2)
				fn5(v83 + 0, 2)
				v85 = fn4
				v86 = bit32.bor(nil, 1596550994)
				v85(v84, 126811430)
				tbl9 = { nil, n17 + 1 - 1, nil, 1, v75 - 1 + 0 }
				n17 = 0
				v87 = tbl9

				while true do
					v88 = v87[4]
					v89 = v87[5]
					n21 = v87[2] + v88
					flag3 = v88 <= 0
					v87[2] = n21

					if n21 <= v89 then
						local byte2 = string.byte
						n17 = n17 * 10 + byte2(key, n21, n21) - 48
					else
						break
					end
				end
			end
		else
			fn5(n17, 2)
			fn5(v75, 2)
			match = string.match
			v76 = bit32.bor(nil, v70)
			v77 = match(key, "[%:][^%a%A]*(%d%d*)[%:\r\n][^%x%X]-")
			v78 = fn5

			if n18 then
				n19 = v77
			else
				n19 = v77
				n18 = 0
			end

			v78(n18 + 0, 2)
			fn5((n19 or 0) + 0, 2)
			v79 = string.gmatch(key, "[%:]([0-9][0-9]*)[^%x%X]*[\r:\n][^%a%A]*")
			n20 = v79()
			v80 = fn8
			fn8(v79(), nil)

			if not nil then
				fn5(177626117, 4)
				n = 267679836
				fn6()
			end

			v81 = fn5

			if n20 then
				v82 = v81
			else
				v82 = v81
				n20 = 0
			end

			v82(n20 + 0, 2)
			str = string.sub(key, n17 + 1, v75 - 1)
			v83 = string.char(string.byte(key, n17 + 1, v75 - 1))
			v84 = string.byte(key, n17 + 1, n17 + 1)
			fn5(str + 0, 2)
			fn5(v83 + 0, 2)
			v85 = fn4
			v86 = bit32.bor(nil, 1596550994)
			v85(v84, 126811430)
			tbl9 = { nil, n17 + 1 - 1, nil, 1, v75 - 1 + 0 }
			n17 = 0
			v87 = tbl9

			while true do
				v88 = v87[4]
				v89 = v87[5]
				n21 = v87[2] + v88
				flag3 = v88 <= 0
				v87[2] = n21

				if n21 <= v89 then
					n17 = n17 * 10 + string.byte(key, n21, n21) - 48
				else
					break
				end
			end
		end

		fn5(n17, 2)
		local v90 = nil
		local n22 = 0
		local n23 = 503322937

		local function fn16(arg2)
			v90 = arg2
			local n24 = n22 + 1
			n23 = 940146054
			n22 = n24
		end

		n23 = 3019350707
		local v91, v92 = string.gsub(key, "%:[^%w%W]-([%d]+)[^%a%A]-[\n:\r]", fn16, 1)
		local v93 = v92
		local v94 = fn8
		fn8(n22, 1)

		if nil then
		else
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		local v95 = fn8
		fn8(v93, 1)

		if not nil then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		local v96 = fn5
		v96((v90 or 0) + 0, 2)
		local sub = string.sub
		local v97 = fn8
		fn8(sub(key, 2, 2), key2)

		if not nil then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		fn4(string.byte(key, 2, 2), 126811430)
	end

	v70 = bit32.bxor(v70, 262777052)
	fn15("main:17: attempt to perform arithmetic (mul) on thread and userdata", "a", 507453290)
	fn15("stdin:29: attempt to get length of a number value", "t", 507453290)

	fn3 = function(arg)
		local fn16 = nil
		local v71 = string.match(arg, ":(%d%d*)[:\r\n][^%d%D]-")
		local v72 = string.gmatch(arg, "[%:](%d%d*)[^%w%W]?[\r\n%:][^%x%X]?")()
		local v73, v74 = string.find(arg, "%:[^%c%C]*([%d]%d*)[^%p%P]-[\r\n%:]")
		local flag = not v73
		local flag2

		if v73 then
			flag2 = not v74
		else
			flag2 = flag
		end

		if flag2 then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		local str = string.sub(arg, v73 + 1, v74 - 1)
		local v75 = string.char(string.byte(arg, v73 + 1, v74 - 1))
		local v76 = nil
		local count = 0
		local v77 = str
		local n17 = 51307647

		fn16 = function(arg2)
			fn8(info(1, "f"), fn16)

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

			v76 = arg2
			count += 1
		end

		n17 = 248765955
		local v78, v79 = string.gsub(arg, "[%:][^%w%W]?(%d%d*)[^%u%U]*[%:\r\n][^%s%S]?", fn16, 1)
		fn8(count, 1)

		if nil then
		else
			fn5(177626117, 4)
			n = 267679836
			fn6()
			local n18 = nil - nil + 1133291460
		end

		fn8(v79, 1)

		if not nil then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		local flag3 = not v71
		local flag4

		if v71 then
			flag4 = not v72
		else
			flag4 = flag3
		end

		if flag4 or not v77 or not v75 or not v76 then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		local n18 = v71 + 0
		local n19 = v72 + 0
		local n20 = v77 + 0
		local n21 = v75 + 0
		local n22 = v76 + 0
		fn8(v71, v72)
		local v80

		if nil then
			v80 = n19
		else
			v80 = n19
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		fn8(v72, v77)
		local n23

		if not nil then
			fn5(177626117, 4)
			n = 267679836
			fn6()
			n23 = 1133291460
		end

		fn8(v77, v75)

		if not nil then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		fn8(v75, v76)

		if not nil then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		fn8(n18, v80)

		if not nil then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		fn8(v80, n20)

		if not nil then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		fn8(n20, n21)

		if not nil then
			fn5(177626117, 4)
			n = 267679836
			fn6()
		end

		fn8(n21, n22)
		if nil then
			return n18
		end

		while true do
			n23 *= 3
			fn5(177626117, 4)
			n = 267679836
			local v81 = fn6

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

	local v71 = fn3(result2)
	local v72 = fn3(result3)
	local v73 = fn3(result4)

	if fn8(v71, v72) then
		fn4(244, 126811430)
		n = v66
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	if fn8(v72, v73) then
		fn4(123, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
	end

	if fn8(v73, v71) then
		fn4(117, 126811430)
	else
		fn5(177626117, 4)
		n = 267679836
		fn6()
		v68 = bit32.bxor(bit32.bxor(v68, 143), 143)
	end

	for _, value in {}, nil, nil do
		local exitTo = nil

		while true do
			local kind = type(value)

			if fn8("function", kind) then
				info(value, "sl")
				local v74 = table.pack(D_1())
				if v74[1] then
					value = v74[3]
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
	local n17 = 221
	local n18 = 137
	local tbl11 = { -1, nil, v69, 255, 1 }

	while true do
		local v74 = tbl11[5]
		local v75 = tbl11[4]
		local n19 = tbl11[1] + v74
		local flag = v74 <= 0
		tbl11[1] = n19

		if n19 <= v75 then
			local v76 = n19
			local v77 = bit32.bxor(v68, v54)
			local n20 = (n17 * v76 + n18) % 256
			local n21 = (n17 * n20 + n18) % 256
			local n22 = (n17 * n21 + n18) % 256
			local n23 = (n17 * n22 + n18) % 256
			tbl9[v76] = n20 + n21 * 256 + n22 * 65536 + n23 * 16777216
			tbl10[v76] = n23
			v68 = bit32.bxor(v77, 209)
		else
			break
		end
	end

	buffer.create(16)
	luraph_runtime5(nil, table.pack(tbl9, tbl10), nil)
	local n19 = n15 // v55 - 4134550480

	fn14 = function()
		while true do
		end
	end

	tbl[5] = 2
	local n20 = 13
	local n21 = 14
	local n22 = 15
	local n23 = 16
	tbl[n20] = 4
	tbl[n21] = 8
	tbl[n22] = 12
	tbl[n23] = 16
	n19 = bit32.bxor(n19, n13 - 3843887371)
end

do
	local n14 = 21
	local n15 = 22
	local n16 = 23
	local n17 = 24
	tbl[n14] = 2
	tbl[n15] = 7
	tbl[n16] = 12
	tbl[n17] = 13
end

do
	local v69 = v56
	local n14 = 29
	local n15 = 30
	local n16 = 31
	local n17 = 32
	tbl[n14] = 4
	tbl[n15] = 5
	tbl[n16] = 10
	tbl[n17] = 15
	local v70 = luraph_runtime6(nil, table.pack(v), nil)

	local function fn15()
		bit32.bor(nil, 3184896601)

		while true do
		end
	end

	local function fn16(arg, arg2, arg3, arg4)
		if nil then
			local tbl5 = {}
			local tbl6 = {}
			local n18 = 1475709759
			local n19 = -1138959171
			local n20 = -1636031777
			local tbl7 = { "f", "5", "d", "9", "8", "e", "3", "0", "4", "c", "6", "2", "b", "1", "a", "7" }
			local n21 = 2704133120
			local tbl8 = { 0, nil, 1, nil, 128 }
			local v71 = tbl8[3]
			local v72 = tbl8[5]
			local n22 = tbl8[1] + v71
			local flag = v71 <= 0
			tbl8[1] = n22

			while true do
				local str = ""
				local tbl9 = { nil, 64, tbl8, 1, 0 }

				while true do
					local v73 = tbl9[4]
					local v74 = tbl9[2]
					local n23 = tbl9[5] + v73
					local flag2 = v73 <= 0
					tbl9[5] = n23

					if n23 <= v74 then
						n21 = (n19 * n21 + n20) % 4294967296
						str ..= tbl7[1 + (n21 - n21 % 268435456) / 268435456 % 16]
					else
						break
					end
				end

				tbl8 = tbl9[3]
				string.byte(str, 1, 64)

				if nil then
					tbl6 = table.pack(string.byte(arg, 1, 64))
				end

				local v73 = tbl8[3]
				local v74 = tbl8[5]
				n22 = tbl8[1] + v73
				local flag2 = v73 <= 0
				tbl8[1] = n22
				if n22 <= v74 then
					continue
				end
				break
			end

			local v73 = tbl8[2]
			local tbl9 = { [98] = 11, [48] = 0, [56] = 8, [69] = 14, [66] = 11, [102] = 15, [67] = 12 }
			local v74 = bit32.lshift(nil, 2)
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
			local tbl10 = { v73, 1, nil, -1, 31 }
			local v75 = tbl10[2]
			local v76 = tbl10[5]
			local n23 = tbl10[4] + v75
			local flag2 = v75 <= 0
			tbl10[4] = n23

			while true do
				local v77 = n23
				local n24 = v77 * 2 + 1
				local v78 = tbl6[n24]
				local v79 = tbl6[n24 + 1]

				if v78 then
					local v80 = v78
					local v81 = v79

					if v81 then
						tbl5[v77 + 1] = tbl9[v80] * 16 + tbl9[v81]
						local v82 = tbl10[2]
						local v83 = tbl10[5]
						n23 = tbl10[4] + v82
						local flag3 = v82 <= 0
						tbl10[4] = n23
						if n23 <= v83 then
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

	bit32.bxor(n13, 4008254)
	bit32.bxor(nil, nil)

	while true do
		local v71 = table.pack(bit32.band(bit32.rshift(v69, 14), 262143))
		local v72 = table.pack(bit32.band(bit32.rshift(v69, 28), 15))
		local v73 = table.pack(bit32.bxor(v69, v71[1], v72[1]))
		local v74 = table.pack(bit32.band(bit32.rshift(v73[1], 21), 127))
		bit32.bxor(0, 89, v74[1])
		local v75 = table.pack(bit32.band(bit32.rshift(v73[1], 14), 127))
		bit32.bxor(9, 101, v75[1])
		local v76 = table.pack(bit32.band(bit32.rshift(v73[1], 7), 127))
		bit32.bxor(83, 30, v76[1])
		local v77 = table.pack(bit32.band(v73[1], 127))
		bit32.bxor(161574327, 71, v77[1])
	end
end
