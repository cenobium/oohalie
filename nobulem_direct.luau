do
	local function cameraMode(arg, env, arg2, arg3)
		local callback = env[1];
		local theCameraMode = env[2];
		local theMouseBehavior = env[3];
		return function(camera)
			if camera == nil then
				callback();
				return;
			elseif camera.Mode == Enum.CameraMode.LockFirstPerson then
				callback();
				return;
			else
				local maxZoom = camera.MaxZoom;
				if maxZoom then
					if maxZoom <= 1 then
						callback();
						return;
					end;
				end;
			end;
			theCameraMode.CameraMode = camera.Mode;
			theCameraMode.CameraMinZoomDistance = camera.MinZoom;
			theCameraMode.CameraMaxZoomDistance = camera.MaxZoom;
			theMouseBehavior.MouseBehavior = camera.MouseBehavior;
		end;
	end

	local function blockedUntil(arg, env, arg2)
		local theBlockedUntil = env[1];
		local callback = env[2];
		local convert = env[3];
		return function(arg3)
			theBlockedUntil.blockedUntil = {};
			theBlockedUntil.reasons = {};
			callback(arg3, convert(arg3));
		end;
	end

	local function clamp(arg, env)
		local slot1 = env[1];
		local convert = env[2];
		local math = env[3];
		return function(arg2, value, arg3, arg4)
			local v = slot1[arg2] and convert(slot1[arg2].Value) or value;
			v = if v then if v ~= v then value else v else value;
			value = math.clamp;
			return value(v, arg3, arg4);
		end;
	end

	local function jSONEncode(arg, env, arg2, arg3, arg4)
		local convert = env[1];
		local table = env[2];
		local convert2 = env[3];
		local httpService = env[4];
		return function(arg5)
			local tbl, tbl2 = {}, {};
			for k in convert(arg5) do
				if k ~= "time" then
					if k ~= "status" then
						tbl[#tbl + 1] = k;
					end;
				end;
			end;
			table.sort(tbl);
			for k, v in convert2(tbl) do
				tbl2[#tbl2 + 1] = v .. "=" .. httpService:JSONEncode({arg5[v]});
			end;
			tbl = table.concat;
			return tbl(tbl2, ";");
		end;
	end

	local function queue(env, arg)
		local convert = env[1];
		local slot2 = env[2];
		return function(arg2)
			convert(arg2);
			slot2:queue(false);
		end;
	end

	local function owned(env)
		local callback = env[1];
		local theInfo = env[2];
		local slot3 = env[3];
		local table = env[4];
		local getSetting = env[5];
		local slot6 = env[6];
		local callback2 = env[7];
		local textLabel = env[8];
		local convert = env[9];
		return function(arg)
			local owned2, tbl, tbl2 = {}, {}, {"All"};
			for k, v in callback(arg) do
				local v2 = theInfo.info.AllMountTypesByName[k];
				if v == theInfo.knit.Enums.MountOwnershipStatus.Owned then
					if slot3[v2] then
						owned2[k] = v2;
						tbl[slot3[v2]] = true;
					end;
				end;
			end;
			for k in callback(tbl) do
				tbl2[#tbl2 + 1] = k;
			end;
			table.sort(tbl2, function(arg2, arg3)
				if arg2 == "All" then
					return arg3 ~= "All";
				end;
				if arg3 == "All" then
					return false;
				end;
				return arg2 < arg3;
			end);
			theInfo.owned = owned2;
			theInfo.updating = true;
			getSetting(slot6[5][slot6[4]], tbl2, "All");
			theInfo.updating = false;
			callback2();
			tbl = 0;
			for k in callback(owned2) do
				tbl += 1;
			end;
			textLabel:SetText(tbl == 0 and "No unlocked vehicles yet. New unlocks appear automatically." or convert(tbl) .. " unlocked vehicles. Uses your base spawn pads.");
		end;
	end

	local function value(arg, arg2, env, arg3)
		local theUpdating = env[1];
		local convert = env[2];
		local slot3 = env[3];
		local slot4 = env[4];
		local table = env[5];
		local callback = env[6];
		local slot7 = env[7];
		local callback2 = env[8];
		return function()
			if theUpdating.updating then
				return;
			end;
			local tbl, owned2 = {}, theUpdating.owned;
			for k, v in convert(owned2) do
				if slot3[5][slot3[4]].Value == "All" then
					tbl[#tbl + 1] = k;
				elseif slot4[v] == slot3[5][slot3[4]].Value then
					tbl[#tbl + 1] = k;
				end;
			end;
			table.sort(tbl);
			callback(slot7[5][slot7[4]], tbl);
			callback2();
		end;
	end

	local function faction(env, arg, arg2)
		local slot1 = env[1];
		local convert = env[2];
		local convert2 = env[3];
		local convert3 = env[4];
		return function(arg3, arg4)
			if slot1:isPlayerLoading(arg3) then
				return true;
			end;
			if arg4.Friends then
				if convert(arg3) then
					return true;
				end;
			end;
			if arg4.Knocked then
				if convert2(arg3) then
					return true;
				end;
			end;
			if arg4.Faction then
				if convert3(arg3) then
					return true;
				end;
			end;
			return false;
		end;
	end

	local function userInputType(arg, arg2, env, arg3, arg4)
		local theToggled = env[1];
		local slot2 = env[2];
		return function(arg5, arg6, arg7)
			if not(arg7) then
				return false;
			end;
			if arg5.touched[arg6.gun] then
				return true;
			end;
			arg7 = arg6.trigger;
			if arg7 == Enum.UserInputType.MouseButton1 then
				arg6 = arg5.touchFire or theToggled.Toggled ~= true and arg5:mouseDown();
				return arg6;
			elseif arg7 == Enum.UserInputType.MouseButton2 then
				local touchFire = arg5.touchFire or theToggled.Toggled ~= true and not arg5:touchOnly() and slot2:IsMouseButtonPressed(Enum.UserInputType.MouseButton2);
				return touchFire;
			elseif arg7.EnumType == Enum.KeyCode then
				if arg7 ~= Enum.KeyCode.None then
					return slot2:IsKeyDown(arg7);
				end;
			end;
			return false;
		end;
	end

	local function lower(arg, env, arg2, arg3)
		local convert = env[1];
		return function(arg4)
			local str = convert(arg4 or ""):lower();
			if str:find("oil", 1, true) then
				return "Oil & Gas";
			elseif str:find("gas", 1, true) then
				return "Oil & Gas";
			elseif str:find("drill", 1, true) then
				return "Oil & Gas";
			elseif str:find("pump", 1, true) then
				return "Oil & Gas";
			end;
			if str:find("door", 1, true) then
				return "Doors & Gates";
			elseif str:find("gate", 1, true) then
				return "Doors & Gates";
			elseif str:find("hatch", 1, true) then
				return "Doors & Gates";
			end;
			if str:find("shield", 1, true) then
				return "Defenses";
			elseif str:find("cram", 1, true) then
				return "Defenses";
			elseif str:find("turret", 1, true) then
				return "Defenses";
			elseif str:find("uav", 1, true) then
				return "Defenses";
			elseif str:find("ugv", 1, true) then
				return "Defenses";
			elseif str:find("bunker", 1, true) then
				return "Defenses";
			end;
			return "Other";
		end;
	end

	local function character(arg, arg2, env, arg3)
		local theRequireWeapon = env[1];
		local player = env[2];
		return function()
			if not(theRequireWeapon.RequireWeapon) then
				return true;
			end;
			local character2 = player.Character;
			return character2 ~= nil and character2:FindFirstChildOfClass("Tool") ~= nil;
		end;
	end

	local function damageSettings(arg, arg2, env, arg3, arg4)
		local callback3 = env[5];
		local callback4 = env[6];
		local instance = env[7];
		local convert = env[1];
		local theShieldMode = env[2];
		local callback = env[3];
		local callback2 = env[4];
		return function()
			local v;
			local n, v2 = -1;
			local function fn(object)
				if object then
					if not(object:IsA("Tool")) then
						return;
					end;
				else
					return;
				end;
				local v3 = convert(object.Name);
				if not(v3) then
					return;
				end;
				local n2;
				if theShieldMode.ShieldMode then
					local n3 = type(v3.DamageSettings) == "table" and callback(v3.DamageSettings.BaseShield) or 0;
					n2 = n3 > 0 and 1000000 + n3 * (callback(v3.FireRate) or 60) or callback2(v3);
				else
					n2 = (callback2(v3));
				end;
				if n2 > n then
					v, n, v2 = object, n2, v3;
				end;
			end;
			local backpack = callback3();
			if backpack then
				for k, child in callback4(backpack:GetChildren()) do
					fn(child);
				end;
			end;
			backpack = instance:FindFirstChildOfClass("Backpack");
			if backpack then
				for k, child in callback4(backpack:GetChildren()) do
					fn(child);
				end;
			end;
			backpack, fn = v, v2;
			return backpack, fn;
		end;
	end

	local function enabled(arg, env, arg2)
		local slot1 = env[1];
		local theProtected = env[2];
		local convert = env[3];
		local slot4 = env[4];
		local convert2 = env[5];
		local task = env[6];
		local slot7 = env[7];
		return function(object, arg3)
			if arg3 ~= slot1 then
				return;
			end;
			arg3 = theProtected.Enabled and theProtected.Protected;
			if theProtected.Enabled then
				theProtected.pause(1.2);
			end;
			local v, v2 = convert(object);
			if v2 then
				if not(slot4[object]) then
					if not(convert2(v2)) then
						task.spawn(slot7, object, v2, 15);
					end;
				end;
			elseif arg3 then
				task.delay(0.4, function()
					if object.Parent then
						if object.Enabled then
							pcall(fireproximityprompt, object);
						end;
					end;
				end);
			end;
		end;
	end

	local function none(arg, env)
		local slot1 = env[1];
		local getSetting = env[2];
		local getSetting2 = env[3];
		return function(arg2)
			local v = slot1[getSetting("SK_Primary", "None")];
			local SK_Link = getSetting2("SK_Link") and v or slot1[getSetting("SK_Secondary", "None")];
			return v, SK_Link;
		end;
	end

	local function canCollide(arg, arg2, env, arg3, arg4)
		local convert = env[1];
		return function(arg5, arg6)
			local v = arg5.records[arg6];
			if not v then
				return;
			end;
			arg5.records[arg6] = nil;
			for k, connection in convert(v.connections) do
				connection:Disconnect();
			end;
			pcall(function()
				arg6.CanTouch = v.CanTouch;
				arg6.CanCollide = v.CanCollide;
			end);
		end;
	end

	local function huge(env)
		local math = env[1];
		return function(weapon)
			local overheatCount, fireRate = weapon and weapon.OverheatCount, weapon and weapon.FireRate;
			weapon = type(overheatCount) == "number" and overheatCount > 1 and overheatCount < math.huge and type(fireRate) == "number" and fireRate > 0 and fireRate < math.huge;
			return weapon;
		end;
	end

	local function vehicleGunNoOverheat(env)
		local theVehicleGunNoOverheat = env[1];
		return function()
			local vehicleGunNoOverheat2 = theVehicleGunNoOverheat and theVehicleGunNoOverheat.VehicleGunNoOverheat;
			return (vehicleGunNoOverheat2 and vehicleGunNoOverheat2.Value) == true;
		end;
	end

	local function zero(arg, arg2, arg3, env, arg4, arg5)
		local callback = env[1];
		local convert = env[2];
		local vector3 = env[3];
		local task = env[4];
		local slot5 = env[5];
		return function(arg6, arg7)
			local v, v2, v3 = callback();
			if v2 then
				if not(v3) then
					return false, "Wait for your character to spawn";
				end;
			else
				return false, "Wait for your character to spawn";
			end;
			local v4 = arg6:destination(arg7);
			if not v4 then
				arg6 = convert(arg7);
				return false, "Base location unavailable for " .. arg6;
			end;
			v3.Sit = false;
			v2.CFrame = v4;
			v2.AssemblyLinearVelocity = vector3.zero;
			v2.AssemblyAngularVelocity = vector3.zero;
			task.spawn(function()
				pcall(function()
					slot5:RequestStreamAroundAsync(v4.Position, 0.35);
				end);
			end);
			return true;
		end;
	end

	local function abs(arg, arg2, arg3, env)
		local convert = env[1];
		local thePlayers = env[2];
		local slot3 = env[3];
		local convert2 = env[4];
		local theKindNames = env[5];
		local vector3 = env[6];
		local math = env[7];
		return function(arg4)
			local players, n, v, v2 = thePlayers.players, 6;
			for k, player in convert(players) do
				k = player ~= slot3 and player.Character;
				local humanoidRootPart = k and (k:FindFirstChild("HumanoidRootPart"));
				if humanoidRootPart then
					if (humanoidRootPart.Position - arg4).Magnitude < 20 then
						local kindNames, v3, v4, v5 = theKindNames.kindNames, n, v, v2;
						for k2 in convert2(kindNames) do
							local v6 = k:FindFirstChild(k2);
							if v6 then
								if v6:IsA("BasePart") then
									local v7, n2 = v6.CFrame:PointToObjectSpace(arg4), v6.Size * 0.5;
									local magnitude = vector3.new(math.max(math.abs(v7.X) - n2.X, 0), math.max(math.abs(v7.Y) - n2.Y, 0), math.max(math.abs(v7.Z) - n2.Z, 0)).Magnitude;
									magnitude = if k2 == "HumanoidRootPart" then magnitude + 0.05 else magnitude;
									if magnitude < v3 then
										v3, v4, v5 = magnitude, player, v6;
									else
									end;
								else
								end;
							else
							end;
						end;
						n, v, v2 = v3, v4, v5;
					else
					end;
				else
				end;
			end;
			return v, v2;
		end;
	end

	local function destroy(arg, arg2)
		return function(arg3)
			if arg3 then
				pcall(function()
					arg3:Destroy();
				end);
			end;
		end;
	end

	local function random(arg, env)
		local theStrafeDistance = env[1];
		local v = env[2];
		local theRandomCF = env[3];
		local vector3 = env[4];
		local math = env[5];
		local vector32 = env[6];
		return function(arg2)
			local n, n2, value2 = theStrafeDistance.StrafeDistance and theStrafeDistance.StrafeDistance.Value or 8, theStrafeDistance.StrafeHeight and theStrafeDistance.StrafeHeight.Value or 0, theStrafeDistance.StrafeMode and theStrafeDistance.StrafeMode.Value;
			if value2 then
				if value2 == "Random" then
					local v2, randomCF = v.clock(), theRandomCF.RandomCF;
					if if randomCF then v2 - theRandomCF.RandomLast > 0.09 else not randomCF then
						theRandomCF.RandomLast = v2;
						local v3 = vector3.new((math.random() * 2 - 1) * n, math.random() * math.max(n * 0.35, 1) + n2, (math.random() * 2 - 1) * n);
						theRandomCF.RandomCF = vector32.lookAt(arg2 + v3, arg2);
					end;
					return theRandomCF.RandomCF;
				end;
			end;
			value2 = theStrafeDistance.StrafeSpeed and theStrafeDistance.StrafeSpeed.Value or 40;
			local n3 = value2 * 0.12;
			value2 = math.rad(360 * (v.clock() * n3 % 1));
			local n4, lookAt = vector32.Angles(0, value2, 0) * vector32.new(0, 0, n) + (arg2 + vector3.new(0, n2, 0)), vector32.lookAt;
			return lookAt(n4.Position, arg2);
		end;
	end

	local function aimbotBallistics(arg, env)
		local theAimbotBallistics = env[1];
		local theSolve = env[2];
		local slot3 = env[3];
		return function(part, arg2)
			if part then
				if not(part.Parent) then
					return nil;
				end;
			else
				return nil;
			end;
			local value2 = theAimbotBallistics.AimbotBallistics == nil or theAimbotBallistics.AimbotBallistics.Value;
			if value2 then
				local v = theSolve.Solve(part, slot3[5][slot3[4]].CFrame.Position, arg2);
				if v then
					return v;
				end;
			end;
			local position, n = part.Position, theSolve.PartVelocity(part) * (arg2 or 0);
			return position + n;
		end;
	end

	local function mapRevealAll(arg, arg2, env, arg3, arg4, arg5)
		local theAlive = env[1];
		local convert = env[2];
		local theShown = env[3];
		local theMapRevealAll = env[4];
		local slot5 = env[5];
		local task = env[6];
		return function()
			while theAlive.alive do
				if convert(theShown.shown) then
					pcall(slot5);
				elseif theMapRevealAll.MapRevealAll then
					if theMapRevealAll.MapRevealAll.Value then
						pcall(slot5);
					end;
				end;
				task.wait(1);
			end;
		end;
	end

	local function data(arg, arg2, env, arg3)
		local slot1 = env[1];
		local convert = env[2];
		local instance = env[3];
		return function()
			if slot1[5][slot1[4]] then
				local v = slot1[5][slot1[4]];
				return v;
			end;
			pcall(function()
				local v = convert(instance:WaitForChild("Packages", 5):WaitForChild("Knit", 5));
				local research = v.Data and v.Data.Research;
				slot1[5][slot1[4]] = {controller = v.GetController("ResearchController"), mountInfo = v.GetService("MountInfoService"), upgrades = research and research.Upgrades or {}};
			end);
			local v = slot1[5][slot1[4]];
			return v;
		end;
	end

	local function records()
		return function(arg, arg2, arg3, arg4)
			local tbl = arg.records[arg2];
			if tbl then
			else
				tbl = {};
				arg.records[arg2] = tbl;
			end;
			if not(tbl[arg3]) then
				tbl[arg3] = {original = arg2[arg3], category = arg4};
			end;
			return tbl[arg3].original;
		end;
	end

	local function done(env, arg, arg2)
		local slot1 = env[1];
		local table = env[2];
		local task = env[3];
		local v = env[4];
		return function(object, value, ...)
			if not object or not object:IsA("RemoteFunction") then
				return false, "remote unavailable";
			end;
			if not(value()) then
				return false, "cancelled";
			end;
			if slot1[object] then
				return false, "previous request still pending";
			end;
			local tbl = {done = false};
			local v2 = table.pack(...);
			slot1[object] = tbl;
			task.spawn(function()
				tbl.result = table.pack(pcall(object.InvokeServer, object, table.unpack(v2, 1, v2.n)));
				tbl.done = true;
				if slot1[object] == tbl then
					slot1[object] = nil;
				end;
			end);
			local n = v.clock() + 10;
			while true do
				local done2 = tbl.done;
				local flag = (if done2 then not done2 else value()) and v.clock() < n;
				if not flag then
					break;
				end;
				task.wait(0.05);
			end;
			if not(value()) then
				return false, "cancelled";
			end;
			if not(tbl.done) then
				return false, "request timed out";
			end;
			n = table.unpack;
			return n(tbl.result, 1, tbl.result.n);
		end;
	end

	local function name(arg, arg2, arg3, env, arg4)
		local theAlive = env[1];
		local theCrateWhitelistPlayers = env[2];
		local convert = env[3];
		local thePlayers = env[4];
		local table = env[5];
		return function()
			if theAlive.alive then
				if theCrateWhitelistPlayers.CrateWhitelistPlayers then
					if not(theCrateWhitelistPlayers.CrateWhitelistTeams) then
						return;
					end;
				else
					return;
				end;
			else
				return;
			end;
			local tbl, tbl2, tbl3 = {}, {}, {};
			for k, player in convert(thePlayers.players) do
				tbl[#tbl + 1] = player.Name;
				if player.Team then
					if not(tbl3[player.Team.Name]) then
						tbl3[player.Team.Name] = true;
						tbl2[#tbl2 + 1] = player.Team.Name;
					end;
				end;
			end;
			table.sort(tbl);
			table.sort(tbl2);
			theCrateWhitelistPlayers.CrateWhitelistPlayers:SetValues(tbl);
			theCrateWhitelistPlayers.CrateWhitelistTeams:SetValues(tbl2);
			if theCrateWhitelistPlayers.MunitionExcludePlayers then
				theCrateWhitelistPlayers.MunitionExcludePlayers:SetValues(tbl);
			end;
		end;
	end

	local function markerId(env2, env)
		local getSetting = env[1];
		local vector3 = env[2];
		local getSetting2 = env[3];
		local theMarkerId = env[4];
		local instance = env[5];
		local convert = env[6];
		local slot7 = env[7];
		local task = env[8];
		return function(arg)
			if not(getSetting("HitMarkerEnabled")) then
				return;
			end;
			local HitMarkerColor = arg == "kill" and vector3.fromRGB(255, 70, 70) or getSetting2("HitMarkerColor", vector3.new(1, 1, 1));
			theMarkerId.markerId = (theMarkerId.markerId or 0) + 1;
			local markerId2 = theMarkerId.markerId;
			instance.Visible = true;
			arg = convert2(instance:GetChildren());
			for k, v in convert(env2:Zm(arg)) do
				v.BackgroundColor3 = HitMarkerColor;
				v.BackgroundTransparency = 0;
				slot7:Create(v, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {BackgroundTransparency = 1}):Play();
			end;
			task.delay(0.36, function()
				if theMarkerId.markerId == markerId2 then
					instance.Visible = false;
				end;
			end);
		end;
	end

	local function chooseJob(arg, arg2, arg3, env)
		local theManualCash = env[1];
		local v = env[2];
		local thePriorityJob = env[3];
		return function(arg4, arg5)
			if theManualCash.manualCash then
				return false;
			elseif arg4.activeLease then
				return false;
			elseif arg4:_toggleOn(arg5) then
				if arg4:OnCooldown(arg5) then
					return false;
				end;
			else
				return false;
			end;
			local v2 = theManualCash.jobs[arg5];
			if v2 then
				if v.clock() < v2.nextRun then
					return false;
				end;
			end;
			v2 = thePriorityJob.priorityJob();
			if thePriorityJob.heldJob() then
				if v2 ~= arg5 then
					return false;
				end;
			end;
			if v2 then
				if v2 ~= arg5 then
					return false;
				end;
			end;
			if v2 == arg5 then
				return true;
			end;
			if theManualCash.chooseJob then
				v2 = theManualCash:chooseJob();
				if v2 then
					return v2 == arg5;
				end;
			end;
			return arg4.queue[1] == nil or arg4.queue[1] == arg5;
		end;
	end

	local function getParts(env)
		local convert = env[2];
		local callback = env[1];
		return function(arg)
			local ok, result = pcall(function()
				local parts = callback().Parts:GetParts(arg);
				return parts:expect();
			end);
			local n = ok and convert(result) or 0;
			return n;
		end;
	end

	local function fn(arg, env, arg2)
		local task = env[1];
		local slot2 = env[2];
		return function()
			task.delay(0, slot2);
		end;
	end

	local function alive(arg, arg2, env, arg3)
		local theAlive = env[1];
		local slot2 = env[2];
		local task = env[3];
		return function()
			while theAlive.alive do
				pcall(slot2);
				task.wait(0.4);
			end;
		end;
	end

	local function team(env)
		local theOwner = env[1];
		return function(arg)
			local v = theOwner.owner(arg);
			return v and v.Team and v.Team.Name or arg and arg.Name or "None";
		end;
	end

	local function customGuns(env, arg)
		local slot1 = env[1];
		local callback = env[2];
		local convert = env[3];
		return function(arg2, arg3, arg4)
			if type(slot1) ~= "function" then
				return;
			elseif type(arg2) ~= "table" then
				return;
			end;
			local function fn2(arg5, arg6)
				if type(arg5) ~= "function" then
					return;
				elseif arg6 > 2 then
					return;
				end;
				local ok, result = pcall(slot1, arg5);
				if ok then
					if type(result) ~= "table" then
						return;
					end;
				else
					return;
				end;
				for k, v in callback(result) do
					if type(v) == "table" and not arg4[v] and convert(v) then
						arg4[v] = true;
						arg3[#arg3 + 1] = v;
					elseif type(v) == "function" then
						if arg6 < 2 then
							fn2(v, arg6 + 1);
						end;
					end;
				end;
			end;
			local value2 = rawget(arg2, "WeaponBinds");
			if type(value2) == "table" then
				for k, v in callback(value2) do
					if type(v) == "table" then
						for k2, v2 in callback(v) do
							if type(v2) == "function" then
								fn2(v2, 0);
							end;
						end;
					elseif type(v) == "function" then
						fn2(v, 0);
					end;
				end;
			end;
			value2 = rawget(arg2, "customGuns") or rawget(arg2, "CustomGuns");
			if type(value2) == "table" then
				for k, v in callback(value2) do
					if type(v) == "function" then
						fn2(v, 0);
					end;
				end;
			end;
		end;
	end

	local function mouseButton1(arg, env, arg2)
		local theMouseHeld = env[1];
		return function(arg3)
			if arg3.UserInputType == Enum.UserInputType.MouseButton1 then
				theMouseHeld.mouseHeld = false;
			end;
		end;
	end

	local function tint(env, arg)
		local slot1 = env[1];
		return function(arg2, arg3)
			local tint2 = arg2.tint or slot1[arg3];
			return tint2;
		end;
	end

	local function findFirstChild(env2, env)
		local convert = env[1];
		local string = env[2];
		return function(instance)
			if not(instance) then
				return false;
			end;
			if instance:FindFirstChild("Riot Shield") then
				return true;
			elseif instance:FindFirstChild("SRiot Shield") then
				return true;
			end;
			local v = convert2(instance:GetChildren());
			for k, v2 in convert(env2:Zm(v)) do
				if string.find(string.lower(v2.Name), "riot shield", 1, true) then
					return true;
				end;
			end;
			return false;
		end;
	end

	local function clock(arg, arg2, env, arg3)
		local callback = env[1];
		local theRelayed = env[2];
		local v = env[3];
		local convert = env[4];
		return function()
			local relayed = callback();
			if relayed then
				return relayed;
			end;
			relayed = theRelayed.relayed;
			if relayed then
				if v.clock() - (theRelayed.relayedAt or 0) < 5 then
					if convert(relayed) then
						return relayed;
					end;
				end;
			end;
			return nil;
		end;
	end

	local function cFrame(arg, arg2, env)
		local slot1 = env[1];
		local slot2 = env[2];
		local vector3 = env[3];
		local vector32 = env[4];
		return function()
			if slot1[5][slot1[4]] then
				if slot2[5][slot2[4]] then
					slot1[5][slot1[4]].CFrame = vector3.new(slot2[5][slot2[4]].CFrame.Position + vector32.new(0, 48, 0));
				end;
			end;
		end;
	end

	local function rampageVictim(arg, arg2, env, arg3)
		local slot1 = env[1];
		local slot2 = env[2];
		local theRampageVictim = env[3];
		local slot4 = env[4];
		return function(arg4)
			slot1[arg4] = nil;
			slot2[arg4] = nil;
			if arg4 == theRampageVictim.RampageVictim then
				theRampageVictim.RampageVictim = nil;
			end;
			if arg4 == theRampageVictim.Target then
				slot4:ClearSelection();
			end;
		end;
	end

	local function getChildren(env2, env, arg)
		local convert = env[1];
		local string = env[2];
		return function(player)
			local character2 = player.Character;
			if not(character2) then
				return false;
			end;
			player = convert2(character2:GetChildren());
			for k, v in convert(env2:Zm(player)) do
				if string.find(string.lower(v.Name), "riot shield", 1, true) then
					return true;
				end;
			end;
			return false;
		end;
	end

	local function fromVehicleId(arg, arg2, env)
		local convert = env[1];
		local slot2 = env[2];
		local theFind = env[3];
		local callback = env[4];
		local slot5 = env[5];
		local callback2 = env[6];
		local convert2 = env[7];
		local callback3 = env[8];
		return function(arg3, arg4, arg5, arg6, arg7)
			local modifiers = arg3.Modifiers or {};
			if arg4 ~= "Any" then
				if arg4 == "Other" then
					for k, v in convert(slot2) do
						if v[arg3.Type] then
							return false;
						end;
					end;
				elseif slot2[arg4] then
					if not(slot2[arg4][arg3.Type]) then
						return false;
					end;
				else
					return false;
				end;
			end;
			if arg5 == "Gun" then
				if not(theFind.find(callback(modifiers.FromWeaponType), "Gun")) then
					return false;
				end;
			elseif arg5 ~= "Any" then
				local tbl, tbl2, flag = slot5[arg5] or {}, {"FromVehicleType", "OnVehicleType", "ItemType"}, false;
				for k, v in callback2(tbl2) do
					k = modifiers[v];
					for k2, v2 in callback2(callback(k)) do
						flag = if tbl[v2] then true else flag;
					end;
				end;
				if flag then
					if not(flag) then
						return false;
					end;
				elseif modifiers.FromVehicleId then
					if tbl[convert2(modifiers.FromVehicleId) or ""] then
					elseif flag then
					else
						return false;
					end;
				elseif flag then
				else
					return false;
				end;
			end;
			if arg6 then
				if (callback3(arg3.Requirement) or 0) > arg6 then
					return false;
				end;
			end;
			if arg7 then
				arg5 = callback3(modifiers.Distance) or callback3(modifiers.WithinDistance);
				if arg5 then
					if arg5 > arg7 then
						return false;
					end;
				else
					return false;
				end;
			end;
			return true;
		end;
	end

	local function fn2(env, arg)
		local slot1 = env[1];
		return function(arg2)
			local ok, result = pcall(slot1, arg2);
			return ok and result == true;
		end;
	end

	local function new(arg, env, arg2, arg3)
		local vector3 = env[1];
		local theGui = env[2];
		local vector32 = env[3];
		local math = env[4];
		return function(name2)
			local frame = Instance.new("Frame");
			frame.Name = name2;
			frame.AnchorPoint = vector3.new(0.5, 0.5);
			frame.BorderSizePixel = 0;
			frame.BackgroundTransparency = 1;
			frame.Visible = false;
			frame.Parent = theGui.Gui;
			local uiStroke, v;
			if name2 == "Circle" then
				local uiCorner = Instance.new("UICorner");
				uiCorner.CornerRadius = UDim.new(0.5, 0);
				uiCorner.Parent = frame;
				uiStroke = Instance.new("UIStroke");
				uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
				uiStroke.Parent = frame;
				v = uiStroke;
			else
				v = uiStroke;
			end;
			local tbl = {Visible = false, Radius = 0};
			tbl.Position = vector3.zero;
			tbl.From = vector3.zero;
			tbl.To = vector3.zero;
			tbl.Thickness = 2;
			tbl.Transparency = 1;
			tbl.Color = vector32.new(1, 1, 1);
			tbl.Filled = false;
			tbl.ZIndex = 999;
			local tbl2, flag = {}, false;
			local function fn3()
				if flag then
					return;
				end;
				flag = true;
				tbl.Visible = false;
				frame:Destroy();
			end;
			local tbl3 = {__index = function(arg4, arg5)
				if arg5 == "Remove" then
					return fn3;
				elseif arg5 == "Destroy" then
					return fn3;
				end;
				return tbl[arg5];
			end, __newindex = function(transparency, arg4, zIndex)
				if tbl2[arg4] then
					if tbl[arg4] == zIndex then
						return;
					end;
				end;
				tbl2[arg4] = true;
				tbl[arg4] = zIndex;
				if flag then
					return;
				end;
				if arg4 == "Visible" then
					frame.Visible = not not zIndex;
				elseif arg4 == "ZIndex" then
					frame.ZIndex = zIndex;
				elseif arg4 == "Color" then
					frame.BackgroundColor3 = zIndex;
					if v then
						v.Color = zIndex;
					end;
				elseif arg4 == "Transparency" or arg4 == "Filled" then
					transparency = 1 - math.clamp(tbl.Transparency, 0, 1);
					frame.BackgroundTransparency = (name2 == "Line" or tbl.Filled) and transparency or 1;
					if v then
						v.Transparency = transparency;
						v.Enabled = not tbl.Filled;
					end;
				elseif name2 == "Circle" then
					if arg4 == "Radius" then
						frame.Size = UDim2.fromOffset(zIndex * 2, zIndex * 2);
					elseif arg4 == "Position" then
						frame.Position = UDim2.fromOffset(zIndex.X, zIndex.Y);
					elseif arg4 == "Thickness" then
						v.Thickness = zIndex;
					end;
				elseif arg4 == "From" or arg4 == "To" or arg4 == "Thickness" then
					local n, n2 = tbl.To - tbl.From, (tbl.From + tbl.To) / 2;
					frame.Position = UDim2.fromOffset(n2.X, n2.Y);
					frame.Size = UDim2.fromOffset(n.Magnitude, tbl.Thickness);
					frame.Rotation = math.deg(math.atan2(n.Y, n.X));
				end;
			end};
			return setmetatable({}, tbl3);
		end;
	end

	local function setText(arg, arg2, arg3, env, arg4, arg5)
		local theAlive = env[1];
		local theUnloaded = env[2];
		local theFactories = env[3];
		local slot4 = env[4];
		local theAutoCountermeasures = env[5];
		local textLabel = env[6];
		local convert = env[7];
		local getSetting = env[8];
		local task = env[9];
		return function()
			local n = 0;
			while true do
				local flag = theAlive.alive and not theUnloaded.Unloaded;
				if not flag then
					break;
				end;
				if theFactories.factories then
				else
					if n < 20 then
						flag = n + 1;
						pcall(slot4);
						n = flag;
					else
					end;
				end;
				if theAutoCountermeasures.AutoCountermeasures and theAutoCountermeasures.AutoCountermeasures.Value then
					if theFactories.factories then
						flag = 0;
						for k in convert(theFactories.handlers) do
							flag = if k.Parent then flag + 1 else flag;
						end;
						if theFactories.incoming then
							getSetting("Missile incoming");
						elseif theFactories.locked and theAutoCountermeasures.CountermeasureOnLock and theAutoCountermeasures.CountermeasureOnLock.Value then
							getSetting("Locked on");
						elseif flag == 0 then
							textLabel:SetText("Countermeasures: Re-enter vehicle to arm");
						else
							textLabel:SetText("Countermeasures: Armed (" .. flag .. ")");
						end;
					else
						textLabel:SetText("Countermeasures: Unavailable");
					end;
				else
					textLabel:SetText("Countermeasures: Off");
				end;
				task.wait(0.15);
			end;
		end;
	end

	local function isDescendantOf(arg, env, arg2, arg3)
		local instance = env[1];
		local convert = env[2];
		local slot3 = env[3];
		return function(object)
			if object then
				if not(object.Parent) then
					return false;
				end;
			else
				return false;
			end;
			local gameSystems = instance:FindFirstChild("Game Systems");
			if not(gameSystems) then
				return false;
			end;
			for k, v in convert(slot3) do
				k = gameSystems:FindFirstChild(v);
				if k then
					if object:IsDescendantOf(k) then
						return true;
					end;
				end;
			end;
			return false;
		end;
	end

	local function crate(env, arg, arg2)
		local slot1 = env[1];
		return function(arg3)
			if arg3.Name == "Crate Workspace" then
				slot1[5][slot1[4]]("Crate Workspace");
			elseif arg3.Name == "Collectibles Workspace" then
				slot1[5][slot1[4]]("Crate Workspace");
			end;
		end;
	end

	local function pos(env, arg)
		local slot1 = env[1];
		local v = env[2];
		local vector3 = env[3];
		local convert = env[4];
		return function(instance)
			local name2 = slot1[instance.Name];
			if name2 then
				if name2.Exact then
					return name2.Pos;
				elseif v.clock() - name2.At < 15 then
					return name2.Pos;
				end;
			end;
			local essentials = instance:FindFirstChild("Essentials");
			local baseSpawn = essentials and (essentials:FindFirstChild("BaseSpawn"));
			if baseSpawn then
				if baseSpawn:IsA("BasePart") then
					slot1[instance.Name] = {Pos = baseSpawn.Position, Exact = true};
					return baseSpawn.Position;
				end;
			end;
			baseSpawn, essentials = vector3.zero, 0;
			for k, descendant in convert(instance:GetDescendants()) do
				if descendant:IsA("BasePart") then
					baseSpawn += descendant.Position;
					essentials += 1;
					if essentials >= 200 then
						break;
					end;
				else
				end;
			end;
			local pos2 = essentials > 0 and baseSpawn / essentials or name2 and name2.Pos or nil;
			if pos2 then
				name2, essentials = instance.Name, {Pos = pos2};
				essentials.At, slot1[name2] = v.clock(), essentials;
			end;
			return pos2;
		end;
	end

	local function artilleryAimPart(env, arg, arg2)
		local theSilent = env[1];
		local callback = env[2];
		local convert = env[3];
		local vector3 = env[4];
		return function(arg3, arg4, arg5, arg6, arg7)
			local silent = theSilent.Silent;
			if silent then
				if silent.Enabled then
					if silent.IsTargeting then
						if not(theSilent.ArtilleryEnabled()) then
							return nil;
						end;
					else
						return nil;
					end;
				else
					return nil;
				end;
			else
				return nil;
			end;
			if type(arg3) ~= "table" then
				return nil;
			elseif callback(arg5) ~= "Vector3" then
				return nil;
			elseif callback(arg7) ~= "Vector3" then
				return nil;
			end;
			arg6 = convert(if callback(arg6) == "Vector3" then arg6.Magnitude else arg6);
			if arg6 then
				if arg7.Y >= 0 then
					return nil;
				end;
			else
				return nil;
			end;
			local value2 = rawget(arg3, "overrideAim");
			if value2 == true then
				return nil;
			elseif type(value2) == "table" then
				if value2[arg4] then
					return nil;
				end;
			end;
			value2 = rawget(arg3, "vehicle");
			local artilleryAimPart2 = theSilent.ArtilleryAimPart and theSilent.ArtilleryAimPart(value2) or silent.Target;
			if callback(artilleryAimPart2) ~= "Instance" then
				return nil;
			elseif artilleryAimPart2:IsA("BasePart") then
				if not(artilleryAimPart2.Parent) then
					return nil;
				end;
			else
				return nil;
			end;
			if callback(value2) == "Instance" then
				if artilleryAimPart2:IsDescendantOf(value2) then
					return nil;
				end;
			end;
			silent = rawget(arg3, "allSettings");
			value2 = type(silent) == "table" and silent[arg4];
			local v, v2, v3 = theSilent.HighArc(arg5, artilleryAimPart2.Position, theSilent.PartVelocity(artilleryAimPart2), arg6, -arg7.Y, 0, nil, false, type(value2) == "table" and value2.Distance or nil);
			if not(v) then
				return nil;
			end;
			arg7 = rawget(arg3, "crosshairs");
			arg3 = type(arg7) == "table" and arg7[arg4];
			local radiusPart = type(arg3) == "table" and arg3.radiusPart;
			if callback(radiusPart) == "Instance" then
				if radiusPart:IsA("BasePart") then
					pcall(function()
						radiusPart.Position = v3 + vector3.new(0, radiusPart.Size.Y / 2, 0);
					end);
				end;
			end;
			return v * 500000, v2, v3;
		end;
	end

	local function applying(arg, env)
		local slot1 = env[1];
		local theGeneration = env[2];
		local player = env[3];
		local callback = env[4];
		local task = env[5];
		local slot6 = env[6];
		local slot7 = env[7];
		local convert = env[8];
		return function(arg2, arg3, arg4, arg5)
			if arg2 then
				if not arg3 then
					return false;
				end;
			else
				return false;
			end;
			if not(arg5) then
				if slot1[5][slot1[4]] then
					if arg4 ~= theGeneration.generation then
						return false;
					end;
				else
					return false;
				end;
				if arg2 ~= player.Character then
					return false;
				end;
			end;
			local v = callback(arg2, 8);
			if not v then
				return false;
			end;
			while theGeneration.applying do
				if arg4 ~= theGeneration.generation then
					return false;
				end;
				task.wait(0.05);
			end;
			theGeneration.applying = true;
			local clone;
			pcall(function()
				clone = arg3:Clone();
			end);
			clone = clone or arg3;
			local flag = false;
			pcall(function()
				v:ApplyDescriptionClientServer(clone);
				flag = true;
			end);
			if not flag then
				pcall(function()
					v:ApplyDescriptionReset(clone);
					flag = true;
				end);
			end;
			if not flag then
				pcall(function()
					v:ApplyDescription(clone);
					flag = true;
				end);
			end;
			if not flag then
				arg5, arg4 = pcall(slot6, arg2, v, clone);
				flag = arg5 and arg4 == true;
			else
			end;
			pcall(slot7, arg2, v, clone);
			if clone ~= arg3 then
				convert(clone);
			end;
			theGeneration.applying = false;
			return flag;
		end;
	end

	local function duoPartner(arg, env, arg2, arg3)
		local theDuoPartner = env[1];
		local convert = env[2];
		return function()
			local value2 = theDuoPartner.DuoPartner and theDuoPartner.DuoPartner.Value;
			if convert(value2) == "Instance" then
				return value2.Name;
			end;
			return type(value2) == "string" and value2 ~= "" and value2 or nil;
		end;
	end

	local function completed(arg, env)
		local callback = env[1];
		local callback2 = env[2];
		local callback3 = env[3];
		local slot4 = env[4];
		local callback4 = env[5];
		local callback5 = env[6];
		local callback6 = env[7];
		local slot8 = env[8];
		local player = env[9];
		local slot10 = env[10];
		local theHeldJob = env[11];
		local textLabel = env[12];
		local convert = env[13];
		local callback7 = env[14];
		return function(arg2, arg3, value)
			local v = callback(callback2(arg2, arg3), arg3);
			local v2 = callback3();
			if v2 then
				slot4:waitFor(function()
					local v3 = callback2(arg2, arg3);
					local flag = callback(v3, arg3) > v or v3 and v3.Completed == true;
					return flag;
				end, 3, "quest");
			end;
			local v3 = callback2(arg2, arg3);
			callback4(v3, arg3);
			local flag = v3 and v3.Completed == true;
			flag = flag or (if callback(v3, arg3) >= arg3.goal then callback5(arg2, arg3) else flag);
			local v4, v5 = callback6();
			if v5 then
				if slot8[5][slot8[4]] then
					if player.Character == slot10[5][slot10[4]] then
						if not(theHeldJob.heldJob()) then
							theHeldJob.travelTo(slot8[5][slot8[4]].Position, {owner = "quest", finalCF = slot8[5][slot8[4]]});
							slot8[5][slot8[4]] = nil;
						end;
					end;
				end;
			end;
			value(false);
			if flag and not(arg3.kind == "drone" and theHeldJob.isHolding("Drone")) then
				textLabel:SetText("Quest Status: Completed");
				convert({Title = "Auto Quest", Description = arg3.label .. " quest completed", Time = 4});
				callback7();
			elseif v2 then
				textLabel:SetText(callback(v3, arg3) > v and "Quest Status: Progress confirmed - finding the next target" or "Quest Status: Waiting for server-confirmed quest progress");
			end;
		end;
	end

	local function isA(env)
		local callback = env[1];
		local slot2 = env[2];
		return function(object)
			if object:IsA("Model") then
				if object.Parent then
					if object.Parent:IsA("Folder") then
						callback(object, slot2);
					end;
				end;
			end;
		end;
	end

	local function remote(arg, arg2, env, arg3)
		local convert = env[1];
		local convert2 = env[2];
		local v = env[3];
		local theRemoteLaunched = env[4];
		local getSetting = env[5];
		local task = env[6];
		local convert3 = env[7];
		local math = env[8];
		local convert4 = env[9];
		local convert5 = env[10];
		local convert6 = env[11];
		local thePosition = env[12];
		local callback = env[13];
		return function(arg4)
			if arg4.remote then
				local v2 = convert(arg4.remote);
				if if v2 then not convert2(arg4.remote) else not v2 then
					if v.clock() - (theRemoteLaunched.remoteLaunched or 0) < 6 then
						getSetting("Waiting for the console");
						task.wait(0.3);
						return;
					end;
					getSetting("Launching a " .. arg4.remote);
					local v3, v4 = convert3(arg4.remote);
					theRemoteLaunched.remoteLaunched = v.clock();
					if not(v3) then
						return v4;
					end;
					v2 = v3;
				else
				end;
				getSetting(("Controlling the %s (battery %d%%)"):format(v2.Name, math.floor(convert4(v2:GetAttribute("BatteryPercent")) or 100)));
				task.wait(1);
				return;
			end;
			local v2, v3 = convert5(arg4.types);
			if not(v2) then
				return v3;
			end;
			if convert6(v2) then
				return;
			end;
			if arg4.land then
				if (v2:GetPivot().Position - thePosition.Position).Magnitude > 12 then
					callback(v2, thePosition);
				end;
			end;
			getSetting("Sitting in " .. v2.Name .. " (banks every 150s)");
			task.wait(1);
		end;
	end

	local function autoCaptureEnabled(arg, env)
		local theAutoCaptureEnabled = env[1];
		return function()
			local autoCaptureEnabled2 = theAutoCaptureEnabled.AutoCaptureEnabled;
			if autoCaptureEnabled2 then
				if autoCaptureEnabled2.Value then
					autoCaptureEnabled2:SetValue(false);
				end;
			end;
		end;
	end

	local function mgSuppressed(env, arg)
		local convert = env[1];
		return function(arg2)
			for k in convert(arg2.mgSuppressed) do
				arg2:releaseGun(k);
			end;
		end;
	end

	local function dirty(arg, env, arg2, arg3)
		local theDirty = env[1];
		return function()
			theDirty.dirty = true;
		end;
	end

	local function armor(env, arg)
		local callback = env[1];
		return function(arg2, armor2)
			local armor3 = arg2.jobs.armor;
			armor3.status = armor2;
			callback(armor3.label, "Armor: " .. armor2);
		end;
	end

	local function claimTarget(env, arg)
		local instance = env[1];
		local theAlive = env[2];
		local slot3 = env[3];
		local task = env[4];
		local table = env[6];
		local convert4 = env[13];
		local slot5 = env[5];
		local theIsTargeting = env[7];
		local theSilentSecondary = env[8];
		local callback = env[9];
		local convert = env[10];
		local convert2 = env[11];
		local convert3 = env[12];
		return function()
			local packages = instance and (instance:WaitForChild("Packages", 30));
			local knit = packages and (packages:WaitForChild("Knit", 30));
			if knit then
				if not(theAlive.alive) then
					return;
				end;
			else
				return;
			end;
			local ok, result = pcall(slot3, knit);
			if ok then
				if type(result) ~= "table" then
					return;
				end;
			else
				return;
			end;
			local v;
			for i = 1, 60, 1 do
				knit, ok = pcall(result.GetController, "RocketController");
				if knit and type(ok) == "table" and type(ok.Fire) == "function" then
					v = ok;
					break;
				end;
				if not(theAlive.alive) then
					return;
				end;
				task.wait(1);
			end;
			if not v then
				return;
			end;
			local fire = v.Fire;
			local function fire2(arg2, arg3, ...)
				pcall(slot5, arg3);
				return fire(arg2, arg3, ...);
			end;
			v.Fire = fire2;
			table.insert(theAlive.cleanups, function()
				if v.Fire == fire2 then
					v.Fire = fire;
				end;
			end);
			local function fn3(arg2)
				if theAlive.alive then
					if theIsTargeting.Enabled then
						if not(theIsTargeting.IsTargeting) then
							return nil;
						end;
					else
						return nil;
					end;
				else
					return nil;
				end;
				if theSilentSecondary.SilentSecondary then
					if not(theSilentSecondary.SilentSecondary.Value) then
						return nil;
					end;
				end;
				local target = theIsTargeting.Target;
				if callback(target) ~= "Instance" then
					return nil;
				elseif target:IsA("BasePart") then
					if not(target.Parent) then
						return nil;
					end;
				else
					return nil;
				end;
				if theAlive:isLoadingTarget(target) then
					return nil;
				end;
				local v2 = convert(target);
				local v3 = v2 and convert2(v2) or convert3(target);
				if callback(v3) ~= "Instance" then
					return nil;
				elseif v3:IsA("BasePart") then
					if not(v3.Parent) then
						return nil;
					end;
				else
					return nil;
				end;
				if callback(arg2) == "Instance" then
					if v3:IsDescendantOf(arg2) then
						return nil;
					end;
				end;
				return v3;
			end;
			packages, ok = {TorpedoControl = function(arg2, arg3)
				return arg3 ~= nil;
			end, DepthCharge = function(arg2, arg3, arg4)
				return arg3 ~= nil or type(arg4) == "table" and type(arg4.UserData) == "table" and arg4.UserData.DepthChargeReady == true;
			end, FireForget = function()
				return true;
			end, GuidedBomb = function()
				return true;
			end, SetFireMissile = function()
				return true;
			end}, instance:FindFirstChild("RocketSimulationShared");
			ok = ok and (ok:FindFirstChild("Behaviors"));
			for k, package in convert4(packages) do
				local v2, flag, result2 = ok and (ok:FindFirstChild(k)), false;
				if v2 then
					result = nil;
					result, result2 = pcall(slot3, v2);
					flag = result;
				else
				end;
				if flag and type(result2) == "table" and type(result2.Input) == "function" then
					local input = result2.Input;
					local function input2(arg2, arg3, ...)
						local v3 = input(arg2, arg3, ...);
						if type(arg3) ~= "table" then
							return v3;
						end;
						local ok2, target = pcall(fn3, arg3.vehicle);
						if ok2 then
							if not(target) then
								return v3;
							end;
						else
							return v3;
						end;
						ok2 = arg3.target;
						if callback(ok2) == "Instance" then
							if ok2.Parent then
								if ok2 ~= target then
									if ok2 ~= arg3.nobulemTarget then
										return v3;
									end;
								end;
							end;
						end;
						if not(package(arg3, v3, arg2)) then
							return v3;
						end;
						ok2 = type(v3) == "table" and v3 or {};
						ok2.Target = target;
						ok2.Cruise = nil;
						arg3.nobulemTarget = target;
						return ok2;
					end;
					result2.Input = input2;
					table.insert(theAlive.cleanups, function()
						if result2.Input == input2 then
							result2.Input = input;
						end;
					end);
				end;
			end;
			result = instance:FindFirstChild("TurretSystem");
			result = result and (result:FindFirstChild("TurretController"));
			result = result and (result:FindFirstChild("LockOnControl"));
			local flag, v2, result2 = false;
			if result then
				flag, result2 = pcall(slot3, result);
			else
				result2 = v2;
			end;
			if flag and type(result2) == "table" and type(result2.ClaimTarget) == "function" then
				local claimTarget2 = result2.ClaimTarget;
				local function claimTarget3(arg2, ...)
					local v3 = table.pack(claimTarget2(arg2, ...));
					pcall(function()
						local target = type(arg2) == "table" and arg2.Target;
						if callback(target) ~= "Instance" then
							return;
						elseif not(target:IsA("ObjectValue")) then
							return;
						end;
						if target.Value ~= nil then
							if target.Value.Parent then
								return;
							end;
						end;
						local v4 = fn3(arg2.vehicle);
						if not v4 then
							return;
						end;
						target.Value = v4;
						task.delay(0.35, function()
							if target.Parent then
								if target.Value == v4 then
									target.Value = nil;
								end;
							end;
						end);
					end);
					local unpack = table.unpack;
					return unpack(v3, 1, v3.n);
				end;
				result2.ClaimTarget = claimTarget3;
				table.insert(theAlive.cleanups, function()
					if result2.ClaimTarget == claimTarget3 then
						result2.ClaimTarget = claimTarget2;
					end;
				end);
			end;
		end;
	end

	local function generation(env, arg)
		local v = env[1];
		local player = env[2];
		local slot3 = env[3];
		local theHeartbeat = env[4];
		local task = env[5];
		return function(ctx, value, arg2, arg3, value2)
			local n, character2, generation2 = v.clock() + arg2, player.Character, ctx.generation;
			while true do
				if not(ctx:valid(arg3, character2, generation2)) then
					return false;
				end;
				if value() then
					return true;
				end;
				if value2 then
					if value2() == false then
						return false;
					end;
				end;
				slot3:Touch(arg3);
				if value2 then
					theHeartbeat.Heartbeat:Wait();
				else
					task.wait(0.1);
				end;
				arg2 = v.clock();
				if arg2 >= n then
					break;
				end;
			end;
			return ctx:valid(arg3, character2, generation2) and value() == true;
		end;
	end

	local function findFirstChildWhichIsA(arg, arg2)
		return function(instance)
			local prompt = instance:FindFirstChild("Prompt");
			local weaponGiver = prompt and (prompt:FindFirstChild("Weapon Giver") or prompt:FindFirstChildWhichIsA("ProximityPrompt"));
			if weaponGiver then
				if weaponGiver:IsA("ProximityPrompt") then
					return weaponGiver;
				end;
			end;
			return instance:FindFirstChildWhichIsA("ProximityPrompt", true);
		end;
	end

	local function configs(arg, env)
		local instance = env[1];
		local slot2 = env[2];
		return function(arg2, arg3)
			local tbl = arg2.configs[arg3];
			if tbl ~= nil then
				return tbl or nil;
			end;
			local v = instance and (instance:FindFirstChild(arg3));
			local settings = v and (v:FindFirstChild("Settings"));
			if settings then
				if not(settings:IsA("ModuleScript")) then
					arg2.configs[arg3] = false;
					return nil;
				end;
			else
				arg2.configs[arg3] = false;
				return nil;
			end;
			local ok, result = pcall(slot2, settings, true);
			if ok then
				if type(result) ~= "table" then
					return nil;
				end;
			else
				return nil;
			end;
			tbl = {name = arg3, config = v, settings = result};
			arg2.configs[arg3] = tbl;
			arg2.dirty = true;
			return tbl;
		end;
	end

	local function activated(env2, env, arg)
		local instance = env[1];
		local callback = env[2];
		return function()
			local playerGui = instance:FindFirstChildOfClass("PlayerGui");
			if not(playerGui) then
				return false;
			end;
			local tbl = {"UI", "Container", "Overlay", "DownedUI"};
			for k, v in callback(tbl) do
				playerGui = playerGui:FindFirstChild(v);
				if not(playerGui) then
					return false;
				end;
			end;
			local flag = false;
			tbl = callback2(playerGui:GetDescendants());
			for k, v in callback(env2:Zm(tbl)) do
				if v:IsA("GuiButton") and v.Name:lower():find("give", 1, true) then
					pcall(function()
						local v2 = callback2(getconnections(v.Activated));
						for k2, v3 in callback(env2:Zm(v2)) do
							v3:Fire();
							flag = true;
						end;
					end);
					if not flag then
						if pcall(function()
							firesignal(v.Activated);
						end) then
							flag = true;
						else
						end;
					else
					end;
				else
				end;
			end;
			return flag;
		end;
	end

	local function get(arg, arg2)
		return function(arg3, arg4)
			if not arg3 then
				return nil;
			end;
			local ok, result = pcall(function()
				return arg3.Operations:Get();
			end);
			if ok then
				if type(result) ~= "table" then
					return nil;
				end;
			else
				return nil;
			end;
			return result[arg4.id];
		end;
	end

	local function inst(arg, arg2, env, arg3)
		local theHeldModel = env[1];
		local player = env[2];
		local v = env[3];
		local vector3 = env[4];
		local math = env[6];
		local convert2 = env[7];
		local convert = env[5];
		return function(arg4, arg5, arg6)
			local v2 = theHeldModel.heldModel(arg6);
			if not v2 then
				arg4:status(arg5, "No carried item; looking for a pickup");
				return false;
			end;
			local character2 = player.Character;
			local generation2 = arg4.generation;
			local function fn3()
				local v3 = theHeldModel.heldModel(arg6);
				return v3 == v2;
			end;
			local function fn4()
				arg4:diagnosticFailure(arg5, "Carried item disappeared or no longer matches the delivery");
				arg4.carryOwner[arg6], arg4.carryRetryAt[arg5] = nil, nil;
				arg4.selectionCache = nil;
				arg4:status(arg5, "Item no longer carried; looking for a pickup");
				return false;
			end;
			local function fn5()
				if not(fn3()) then
					return fn4();
				end;
				arg4.carryRetryAt[arg5] = v.clock() + 5;
				arg4.selectionCache = nil;
				return false;
			end;
			for i = 1, 3, 1 do
				if not(arg4:valid(arg5, character2, generation2)) then
					return false;
				end;
				if not(fn3()) then
					return (fn4());
				end;
				local v3 = theHeldModel.depositEntry(arg6);
				if not v3 then
					arg4:diagnosticTarget(arg5, nil, "Deposit " .. arg6);
					arg4:diagnosticFailure(arg5, "No supported deposit available; check loading, cooldowns and deposit options");
					arg4:status(arg5, "Waiting for an available deposit");
					return fn5();
				end;
				arg4:diagnosticTarget(arg5, v3.inst, "Deposit " .. arg6);
				arg4:status(arg5, "Delivering " .. arg6);
				if not(theHeldModel.travelTo(v3.position + vector3.new(0, 2, 0), {owner = arg5, carrying = true, loadedTarget = v3.inst, shouldRun = fn3})) then
					if not(fn3()) then
						return (fn4());
					end;
					arg4.failures[v3.inst] = v.clock() + 5;
					arg4:diagnosticFailure(arg5, "Deposit travel interrupted; trying another destination");
					arg4:status(arg5, "Delivery interrupted; checking another deposit");
					continue;
				end;
				if not(fn3()) then
					return (fn4());
				end;
				local function fn6()
					local alignTarget = theHeldModel.alignTarget;
					return alignTarget(v3.inst, arg5, character2, generation2, 2, fn3);
				end;
				local function fn7()
					v3.position = convert(v3.inst);
					v3.action = v3.inst:GetAttribute("ActionType");
					v3.prompt = v3.inst:FindFirstChild("DepositPrompt");
					return v3.position ~= nil and not v3.inst:GetAttribute("Disabled") and (v3.action == "Touch" or v3.prompt and v3.prompt.Enabled);
				end;
				if not(arg4:waitFor(fn7, 2, arg5, fn6)) then
					if not(fn3()) then
						return (fn4());
					end;
					arg4.failures[v3.inst] = v.clock() + 5;
					arg4:diagnosticFailure(arg5, "Deposit prompt disabled, missing or destination unloaded");
					continue;
				end;
				if not(fn3()) then
					return (fn4());
				end;
				fn7 = theHeldModel.cashValue();
				local function fn8()
					local v4 = theHeldModel.inventoryContains(arg6, v2);
					return not v4;
				end;
				fn6 = if v3.action == "Touch" then arg4:touchUntil(v3.inst, v3.position + vector3.new(0, 2, 0), fn8, 3, arg5) else theHeldModel.fire(v3.prompt, arg5, fn8, {shouldRun = fn3});
				if fn6 then
					arg4.carryOwner[arg6] = nil;
					arg4.carryRetryAt[arg5] = nil;
					arg4.selectionCache = nil;
					i, fn8 = math.max(0, theHeldModel.cashValue() - fn7), arg4.jobs[arg5];
					if fn8 then
						fn8.count = fn8.count + 1;
					end;
					local lastFailure = arg4.diagnostics.lastFailure;
					if lastFailure then
						if lastFailure.job == arg5 then
							arg4.diagnostics.lastFailure = nil;
						end;
					end;
					lastFailure = i > 0 and " | +$" .. convert2(i) or v3.storage and " | stored";
					local str = lastFailure or v3.factory and " | sent to factory" or v3.inst:GetAttribute("DepositHandlerId") == "Collector" and " | added to collector" or "";
					arg4:status(arg5, "Delivered" .. (fn8 and ": " .. fn8.count or "") .. str);
					return true;
				end;
				if not(fn3()) then
					return (fn4());
				end;
				arg4.failures[v3.inst] = v.clock() + 5;
				arg4:diagnosticFailure(arg5, "Deposit interaction did not remove the item from inventory");
			end;
			arg4:status(arg5, "Deposit refused; keeping the item for retry");
			return fn5();
		end;
	end

	local function controller(env, arg, arg2, arg3)
		local callback = env[1];
		local textLabel = env[2];
		local textLabel2 = env[3];
		local convert2 = env[5];
		local convert3 = env[6];
		local callback2 = env[7];
		local slot8 = env[8];
		local v = env[9];
		local convert4 = env[10];
		local convert = env[4];
		return function()
			local v2 = callback();
			if not(v2 and v2.controller and v2.mountInfo) then
				textLabel:SetText("Research Status: Waiting for game");
				return;
			end;
			local flag = false;
			pcall(function()
				flag = v2.controller:IsWarLabUnlocked();
			end);
			if not flag then
				textLabel:SetText("Research Status: War Lab locked");
				textLabel2:SetText("Next Action: Buy the Lab Terminal Screen");
				return;
			end;
			pcall(function()
				v2.controller:ConfirmDoneResearch();
			end);
			local n = 0;
			pcall(function()
				n = convert(v2.controller:GetPoints()) or 0;
			end);
			local v3, n2 = convert2(v2), 0;
			for k in convert3(v3) do
				local n3 = 0;
				pcall(function()
					n3 = v2.controller:GetTimeLeft(k);
				end);
				n2 = if n3 > 0 then n2 + 1 else n2;
			end;
			textLabel:SetText(("Research Status: %d active, %d points"):format(n2, n));
			local v4, v5 = callback2(v2, n, v3);
			if not v4 then
				if v5 then
					textLabel2:SetText(("Next Action: Need %d points for %s %s"):format(v5.cost, v5.name, v5.display));
				else
					textLabel2:SetText("Next Action: Nothing left to research");
				end;
				return;
			end;
			textLabel2:SetText(("Next Action: Researching %s %s (%d -> %d)"):format(v4.name, v4.display, v4.stage, v4.stage + 1));
			local ok, result, result2 = pcall(function()
				return v2.controller:StartResearch(v4.name, v4.upgrade):expect();
			end);
			if not(ok and result) then
				slot8[v4.name] = v.clock() + 60;
				v3 = ok and result2 or result;
				textLabel2:SetText("Next Action: Skipped " .. v4.name .. (v3 and " (" .. convert4(v3) .. ")" or ""));
			end;
		end;
	end

	local function createBodyVelocity(env, arg, arg2)
		local callback = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local vector3 = env[4];
		return function(parent)
			callback();
			slot2[5][slot2[4]] = parent;
			slot3[5][slot3[4]] = Instance.new("BodyVelocity");
			slot3[5][slot3[4]].Name = "NobulemVehicleFlyVelocity";
			slot3[5][slot3[4]].MaxForce = vector3.new(1000000000, 1000000000, 1000000000);
			slot3[5][slot3[4]].P = 5000;
			slot3[5][slot3[4]].Velocity = vector3.zero;
			slot3[5][slot3[4]].Parent = parent;
		end;
	end

	local function max(env, arg)
		local callback = env[1];
		local math = env[2];
		return function(weapon)
			local n, v, v2 = weapon and callback(weapon.HumanoidDamageMultiplier) or 1, math.max(1, math.floor(weapon and callback(weapon.Bullets) or 1)), math.max(15, weapon and callback(weapon.FireRate) or 600);
			return n, v, v2, 10 * n;
		end;
	end

	local function pending(env, arg, arg2)
		local task = env[1];
		return function(arg3)
			if arg3.ready then
				if arg3.alive then
					if arg3.pending then
						return;
					end;
				else
					return;
				end;
			else
				return;
			end;
			arg3.pending = true;
			task.delay(0.05, function()
				arg3.pending = false;
				if arg3.alive then
					arg3:apply();
				end;
			end);
		end;
	end

	local function fromOffset(arg, arg2, env, arg3)
		local math = env[1];
		local theTextBounds = env[2];
		local theTextBounds2 = env[3];
		local theSize = env[4];
		local thePosition = env[5];
		local thePosition2 = env[6];
		local theSize2 = env[7];
		local thePosition3 = env[8];
		local theMouseBehavior = env[9];
		return function()
			local v, flag = math.max(theTextBounds.TextBounds.X, 42), math.max(theTextBounds2.TextBounds.X, 45);
			local n = v + flag + 22;
			theSize.Size = UDim2.fromOffset(n, 31);
			theTextBounds.Size = UDim2.fromOffset(v, 14);
			theTextBounds.Position = UDim2.fromOffset(0, 1);
			thePosition.Position = UDim2.fromOffset(v + 8, 8);
			thePosition2.Position = thePosition.Position;
			theTextBounds2.Size = UDim2.fromOffset(flag, 14);
			theTextBounds2.Position = UDim2.fromOffset(v + 17, 1);
			theSize2.Size = UDim2.fromOffset(n + math.floor(n / 11), 14);
			thePosition3.Position = UDim2.new(0.5, 5, 0, 15);
			flag = theMouseBehavior.MouseBehavior ~= Enum.MouseBehavior.Default;
			theSize.Position = UDim2.new(0.5, flag and n / 2 + 5 or 0, 0.5, flag and 5 or 0);
		end;
	end

	local function diagnostics(env, arg)
		local callback = env[1];
		local slot2 = env[2];
		return function(arg2, lastJob, status)
			local v = arg2.jobs[lastJob];
			if v then
				v.status = status;
				callback(v.label, status);
			end;
			if lastJob then
				arg2.diagnostics.lastJob = lastJob;
			end;
			callback(slot2[5][slot2[4]], (lastJob or "Farming") .. ": " .. status);
		end;
	end

	local function health(env)
		local thePending = env[1];
		local getSetting = env[2];
		local getSetting2 = env[3];
		local vector3 = env[4];
		local convert = env[5];
		return function(arg)
			local v = thePending.pending[arg];
			thePending.pending[arg] = nil;
			if not(v) then
				return;
			end;
			arg = v.player and v.player.Character;
			local humanoid = arg and (arg:FindFirstChildOfClass("Humanoid"));
			v.health = humanoid and humanoid.Health or nil;
			if getSetting("HitLogsEnabled") then
				thePending.show(thePending.message(v), getSetting2("HitlogColor", vector3.new(1, 1, 1)));
			end;
			if arg then
				if getSetting("HitChamsEnabled") then
					thePending.chams(arg);
				end;
			end;
			for k, listener in convert(thePending.listeners) do
				pcall(listener, v);
			end;
		end;
	end

	local function distance(env, arg)
		local getSetting = env[1];
		local string = env[2];
		local math = env[3];
		local table = env[4];
		return function(arg2)
			local HitlogFormat, tbl = getSetting("HitlogFormat", {}), {};
			local function fn3(arg3, arg4)
				if HitlogFormat[arg3] then
					if arg4 then
						tbl[#tbl + 1] = arg4;
					end;
				end;
			end;
			fn3("Prefix", getSetting("HitlogPrefix", "[HIT]"));
			fn3("Player Name", arg2.name);
			fn3("Damage", arg2.damage and string.format("-%.0f", arg2.damage) .. (arg2.count > 1 and " x" .. arg2.count or ""));
			fn3("Body Part", arg2.part);
			fn3("Distance", arg2.distance and string.format("%.0f studs", arg2.distance));
			fn3("Health", arg2.health and string.format("%.0f HP left", math.max(arg2.health, 0)));
			arg2 = table.concat;
			return arg2(tbl, "  ");
		end;
	end

	local function getPivot(env, arg, arg2, arg3)
		local callback = env[1];
		local instance = env[2];
		local callback2 = env[3];
		local callback3 = env[4];
		local convert = env[5];
		local slot6 = env[6];
		local convert2 = env[7];
		local convert3 = env[8];
		local getSetting = env[9];
		local task = env[10];
		local callback4 = env[11];
		local callback5 = env[12];
		local convert4 = env[13];
		local math = env[14];
		local callback6 = env[15];
		return function(arg4, arg5)
			local v, n, health2 = callback(arg4.zone), callback(arg4.stand), instance:FindFirstChild(arg5);
			arg5 = health2 and health2.Character;
			if v then
				if n then
					if not arg5 then
						return;
					end;
				else
					return;
				end;
			else
				return;
			end;
			callback2();
			health2 = callback3();
			local v2;
			for k, v3 in convert(slot6) do
				k = health2 and health2:FindFirstChild(v3.space);
				v3 = k and k:GetChildren() or {};
				for k2, v4 in convert2(v3) do
					k = convert3(v4);
					v2 = if k then if k.Occupant then if k.Occupant:IsDescendantOf(arg5) then v4 else v2 else v2 else v2;
				end;
			end;
			if if v2 then (v2:GetPivot().Position - v).Magnitude > 45 else not v2 then
				getSetting("Waiting for the quest account at the repair zone");
				task.wait(0.3);
				return;
			end;
			arg5 = callback4();
			if not arg5 then
				getSetting("Needs an RPG Giver in this base");
				task.wait(2);
				return;
			end;
			callback5(n, v2:GetPivot().Position);
			health2, n = v2:FindFirstChild("Health"), convert4(arg4.minHealth) or 700;
			if (if health2 then health2.Value == math.huge else not health2) or health2.Value < n then
				getSetting("Letting " .. v2.Name .. " repair");
				task.wait(0.2);
				return;
			end;
			getSetting("Hitting " .. v2.Name .. " (" .. math.floor(health2.Value) .. ")");
			callback6(v2, arg5);
			task.wait(0.35);
		end;
	end

	local function amount(arg)
		return function(arg2)
			local attribute = arg2.weapon:GetAttribute("RocketsLeft");
			return if type(attribute) ~= "number" then arg2.amount or 1 else attribute;
		end;
	end

	local function parent(env)
		local slot1 = env[1];
		local theRecords = env[2];
		local task = env[3];
		local callback = env[4];
		return function(object)
			if object:IsA("ModuleScript") and object.Name == "Skins" and object.Parent == slot1 then
				if theRecords.records[slot1] then
					theRecords.records[slot1].revision = -1;
				end;
				theRecords:queue(false);
			elseif object:IsA("BasePart") then
				task.defer(function()
					local v = theRecords.records[slot1];
					if theRecords.alive then
						if v then
							if v.ctx then
								if object.Parent then
									callback(v, object);
								end;
							end;
						end;
					end;
				end);
			end;
		end;
	end

	local function parts(arg, env)
		local convert = env[1];
		local convert2 = env[2];
		return function(arg2, object)
			if arg2.parts[object] then
				return;
			elseif not(object:IsA("BasePart")) then
				return;
			end;
			local v = convert(object);
			if not(v) then
				return;
			end;
			arg2.parts[object] = {kind = v, material = object.Material, color = object.Color, transparency = object.Transparency};
			arg2:paintPart(object, arg2.parts[object], convert2(v));
		end;
	end

	local function floor(env, arg, arg2)
		local math = env[1];
		local string = env[2];
		return function(value)
			local v = math.floor(value / 60);
			local v2, n, n2 = math.floor(v / 60), value % 60, v % 60;
			if v2 >= 1 then
				value = string.format;
				return value("%d hr %d min", v2, n2);
			elseif v >= 1 then
				local format = string.format;
				return format("%d min %d sec", v, n);
			else
				local format = string.format;
				return format("%d sec", n);
			end;
		end;
	end

	local function apply(arg, env)
		local theFocused = env[1];
		return function()
			theFocused.focused = true;
			theFocused:apply();
		end;
	end

	local function token(env, arg)
		local slot1 = env[1];
		local slot2 = env[2];
		local instance = env[3];
		local slot4 = env[4];
		local theRagebotVehicleMagicBullet = env[5];
		local theToken = env[6];
		local v = env[7];
		local task = env[8];
		local player = env[9];
		return function(arg2, part)
			if slot1:isLoadingTarget(part) then
				return false;
			end;
			if arg2 and part then
				if part.Parent then
					if arg2.vehicle then
						if not(arg2.vehicle.Parent) then
							return false;
						end;
					else
						return false;
					end;
				else
					return false;
				end;
			else
				return false;
			end;
			if not slot2[5][slot2[4]] then
				local turretSystem = instance:FindFirstChild("TurretSystem");
				local gunfire = turretSystem and (turretSystem:FindFirstChild("Gunfire", true));
				if gunfire then
					if gunfire:IsA("ModuleScript") then
						local ok, result = pcall(slot4, gunfire);
						if ok then
							if type(result) == "table" then
								slot2[5][slot2[4]] = result;
							end;
						end;
					end;
				end;
			end;
			if slot2[5][slot2[4]] then
				if not(type(slot2[5][slot2[4]].FireGun) == "function") then
					return false;
				end;
			else
				return false;
			end;
			local position = arg2.smoke.Position;
			local n = part.Position - position;
			if n.Magnitude < 1 then
				return false;
			end;
			local ragebotVehicleMagicBullet = theRagebotVehicleMagicBullet.RagebotVehicleMagicBullet;
			local v2, v3, token2 = if ragebotVehicleMagicBullet then theRagebotVehicleMagicBullet.RagebotVehicleMagicBullet.Value else not ragebotVehicleMagicBullet;
			if v2 then
				theToken.Token = theToken.Token + 1;
				token2 = theToken.Token;
				theToken.Target = part;
				theToken.ExpiresAt = v.clock() + 0.6;
				theToken.Active = true;
				task.delay(0.6, function()
					if theToken.Token == token2 then
						theToken.Active = false;
						theToken.Target = nil;
						theToken.ExpiresAt = 0;
					end;
				end);
			else
				token2 = v3;
			end;
			ragebotVehicleMagicBullet, part = pcall(function()
				local fireGun, gun, settings, smoke, vehicle, unit, tbl, character2 = slot2[5][slot2[4]].FireGun, arg2.gun, arg2.settings, arg2.smoke, arg2.vehicle, n.Unit, {}, player.Character;
				H:Wm(tbl, 0, character2, arg2.vehicle);
				return fireGun(gun, settings, smoke, vehicle, unit, position, player, tbl);
			end);
			if ragebotVehicleMagicBullet then
			elseif token2 then
				if theToken.Token == token2 then
					theToken.Active = false;
					theToken.Target = nil;
					theToken.ExpiresAt = 0;
				end;
			end;
			return ragebotVehicleMagicBullet and part ~= false;
		end;
	end

	local function tycoon(env, arg, arg2)
		local instance = env[1];
		return function()
			local tycoon2 = instance:FindFirstChild("Tycoon");
			return tycoon2 and (tycoon2:FindFirstChild("Tycoons"));
		end;
	end

	local function fn3(env, arg, arg2)
		local callback = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local slot4 = env[4];
		return function()
			local v, v2, v3 = callback();
			slot2[5][slot2[4]], slot3[5][slot3[4]], slot4[5][slot4[4]] = v, v2, v3;
			return v, v2, v3;
		end;
	end

	local function gun(env2, arg, arg2, env, arg3, arg4)
		local convert = env[1];
		local slot2 = env[2];
		local convert2 = env[3];
		local convert3 = env[4];
		local callback = env[5];
		local convert4 = env[6];
		local callback2 = env[7];
		local callback3 = env[8];
		local theGravity = env[9];
		return function(arg5, arg6, arg7)
			local v = convert(arg7);
			if not(v) then
				return nil;
			end;
			local lookVector, settings = slot2[5][slot2[4]].CFrame.LookVector, convert5(convert3(v));
			local v2, v3;
			for k, v4 in convert2(env2:Zm(settings)) do
				k = v4.gun.Parent and callback(v4.gun);
				if k then
					if v4.gun:GetAttribute("SwappedOut") then
					else
						arg7 = k.CFrame.LookVector:Dot(lookVector);
						if v2 then
							if arg7 > v2 then
								v2, v3 = arg7, v4;
							else
							end;
						else
							v2, v3 = arg7, v4;
						end;
					end;
				else
				end;
			end;
			if not(v3) then
				return nil;
			end;
			settings, lookVector = v3.settings, callback(v3.gun).CFrame;
			lookVector = if convert4(settings.SmokePartOffset) == "CFrame" then lookVector * settings.SmokePartOffset else lookVector;
			arg7 = {origin = callback2(lookVector.Position, arg5, arg6, 0.015), speed = callback3(settings.BulletSpeed), gravity = theGravity.Gravity * (callback3(settings.BulletDrop) or 0), range = callback3(settings.Distance) or 10000, vehicle = v, name = v3.gun.Name, muzzle = lookVector.Position, aimDepth = 10000};
			return arg7;
		end;
	end

	local function autoRepairEnabled(arg, env, arg2)
		local theAutoRepairEnabled = env[1];
		return function()
			local flag = theAutoRepairEnabled.AutoRepairEnabled ~= nil and theAutoRepairEnabled.AutoRepairEnabled.Value == true;
			return flag;
		end;
	end

	local function carryOwner(arg, arg2, arg3, env, arg4)
		local convert = env[1];
		local slot2 = env[2];
		local theIsHolding = env[3];
		local theCarryOwner = env[4];
		local slot5 = env[5];
		return function()
			for k, v in convert(slot2) do
				if theIsHolding.isHolding(k) then
					local v2 = theCarryOwner.carryOwner[k];
					local v3 = v2 and slot5:_toggleOn(v2) and v2 or v;
					return v3;
				end;
			end;
			return nil;
		end;
	end

	local function prepare(env, arg, arg2, arg3)
		local thePrepare = env[1];
		local table = env[2];
		local theSent = env[3];
		return function(arg4, arg5)
			local prepare2 = thePrepare.prepare and thePrepare.prepare(arg4, arg5) or arg5;
			arg4.FireServer(arg4, table.unpack(prepare2, 1, prepare2.n));
			theSent.sent = theSent.sent + 1;
		end;
	end

	local function cash(env)
		local instance = env[1];
		return function()
			local leaderstats = instance:FindFirstChild("leaderstats");
			local cash2 = leaderstats and (leaderstats:FindFirstChild("Cash") or leaderstats:FindFirstChild("Money"));
			return cash2 and cash2.Value or 0;
		end;
	end

	local function refreshing(env, arg)
		local theAlive = env[1];
		local callback = env[2];
		local convert = env[4];
		local callback3 = env[5];
		local textLabel = env[6];
		local callback2 = env[3];
		return function()
			if theAlive.alive then
				if theAlive.refreshing then
					return;
				elseif theAlive.spawning then
					return;
				end;
			else
				return;
			end;
			theAlive.refreshing = true;
			callback();
			local ok, result = pcall(function()
				callback2();
				if theAlive.info.FinishedLoading then
					if not(theAlive.base:GetBase()) then
						return nil;
					end;
				else
					return nil;
				end;
				local listOfPlayerOwnedMounts = theAlive.service:GetListOfPlayerOwnedMounts();
				return listOfPlayerOwnedMounts:expect();
			end);
			if not(theAlive.alive) then
				return;
			end;
			theAlive.refreshing = false;
			if ok and type(result) == "table" then
				convert(result);
			else
				theAlive.owned = {};
				callback3();
				textLabel:SetText(ok and "Waiting for your base to load..." or "Could not refresh vehicles. Try Refresh Vehicles.");
			end;
			callback();
		end;
	end

	local function mouseBehavior(env, arg, arg2)
		local slot1 = env[1];
		local theAbsoluteSize = env[2];
		local theMouseBehavior = env[3];
		return function()
			local tweenInfo, v = TweenInfo.new, Enum;
			local circular, easingDirection = v.EasingStyle.Circular, Enum.EasingDirection;
			local v2, tbl = tweenInfo(0.12, circular, easingDirection.Out), {};
			tbl.Position = UDim2.new(0.5, theMouseBehavior.MouseBehavior ~= Enum.MouseBehavior.Default and theAbsoluteSize.AbsoluteSize.X / 2 + 5 or 0, 0.5, theMouseBehavior.MouseBehavior ~= Enum.MouseBehavior.Default and 5 or 0);
			slot1:Create(theAbsoluteSize, v2, tbl):Play();
		end;
	end

	local function fired(arg, env, arg2)
		local instance = env[1];
		local callback = env[2];
		local task = env[3];
		local theFired = env[5];
		local slot4 = env[4];
		return function(arg3, arg4, arg5)
			local bulletFireSystem = instance:FindFirstChild("BulletFireSystem");
			local bulletHit = bulletFireSystem and (bulletFireSystem:FindFirstChild("BulletHit"));
			local v = callback(arg3, arg4, arg5, bulletHit);
			if not v then
				return false;
			end;
			local n = #arg3;
			for i = 1, n, 1 do
				arg3[i] = v.unit;
			end;
			task.defer(function()
				for i = 1, n, 1 do
					pcall(slot4, bulletHit, v.packed);
				end;
			end);
			theFired.fired = theFired.fired + 1;
			return true;
		end;
	end
end

do
	local function getAttribute(arg)
		return function(object)
			if not(object) then
				return nil;
			end;
			local attribute = object:GetAttribute("Health");
			if attribute then
				return attribute, object:GetAttribute("MaxHealth");
			end;
			attribute = object.Parent and object.Parent:FindFirstChild("Health", true);
			if attribute then
				if attribute:IsA("ValueBase") then
					return attribute.Value;
				end;
			end;
			return nil;
		end;
	end

	local function expires(env, arg)
		local v = env[1];
		local slot2 = env[2];
		local theIsFriendsWith = env[3];
		return function(arg2)
			local v2, v3 = v.clock(), slot2[arg2];
			if v3 then
				if v2 < v3.expires then
					return v3.value;
				end;
			end;
			local ok, result = pcall(theIsFriendsWith.IsFriendsWith, theIsFriendsWith, arg2.UserId);
			result = ok and result == true;
			slot2[arg2] = {value = result, expires = v2 + (ok and 60 or 5)};
			return result;
		end;
	end

	local function httpGet(env2, env, arg, arg2, arg3)
		local slot1 = env[1];
		local callback = env[2];
		local httpService = env[3];
		local convert = env[4];
		local task = env[5];
		return function(arg4)
			local str, v = slot1 .. "&sortOrder=Asc&excludeFullGames=" .. callback(true);
			if arg4 then
				str ..= "&cursor=" .. httpService:UrlEncode(arg4);
				v = str;
			else
				v = str;
			end;
			arg4 = nil;
			for i = 1, 3, 1 do
				local ok, result = pcall(function()
					local v2 = convert2(game:HttpGet(v));
					return httpService:JSONDecode(env2:Zm(v2));
				end);
				if ok then
					if type(result) == "table" then
						if type(result.data) == "table" then
							convert(result);
							return result;
						end;
					end;
				end;
				arg4 = ok and "invalid server-list response" or callback(result);
				if i < 3 then
					task.wait(i * 2);
				end;
			end;
			error("Server list unavailable: " .. callback(arg4):sub(1, 180), 0);
		end;
	end

	local function createSound(env, arg, arg2, arg3)
		local slot1 = env[1];
		local theSounds = env[2];
		local slot3 = env[3];
		local math = env[4];
		return function(arg4, arg5)
			local v = slot1[arg4];
			if not(v) then
				return;
			end;
			local sound = theSounds.sounds[arg4];
			if sound then
			else
				sound = Instance.new("Sound");
				sound.Name = "nobulem_hitsound";
				sound.SoundId = v;
				sound.Parent = slot3;
				theSounds.sounds[arg4] = sound;
			end;
			sound.Volume = math.clamp(arg5, 0, 10);
			slot3:PlayLocalSound(sound);
		end;
	end

	local function activeShapes(env)
		local math = env[1];
		local slot2 = env[2];
		return function(arg, arg2, activeShapes2)
			local v = arg[arg2];
			if not(v) then
				return;
			end;
			activeShapes2 = math.min(math.floor(activeShapes2 or 0), #v.Shapes);
			arg2, arg = activeShapes2 + 1, v.ActiveShapes or 0;
			for i = arg2, arg, 1 do
				pcall(slot2, v.Shapes[i], false);
			end;
			v.ActiveShapes = activeShapes2;
		end;
	end

	local function imageRectOffset(env, arg, arg2, arg3)
		local theGetIcon = env[1];
		return function(arg4, arg5)
			local v = theGetIcon.GetIcon(arg5);
			if not(v) then
				return false;
			end;
			arg4.Image = v.Url;
			arg4.ImageRectOffset = v.ImageRectOffset;
			arg4.ImageRectSize = v.ImageRectSize;
			return true;
		end;
	end

	local function rank(arg, env, arg2)
		local callback = env[1];
		local callback2 = env[2];
		local convert = env[3];
		local math = env[4];
		return function(arg3, object, arg4, arg5, arg6, arg7)
			local tbl, tbl2 = {}, arg7 or {};
			local function fn4(arg8, arg9)
				if object:FindFirstChild(arg8) then
					return {};
				end;
				local v = arg3[arg8];
				if v then
					if arg9[arg8] then
						return nil;
					end;
				else
					return nil;
				end;
				arg9[arg8] = true;
				local tbl3, dependencies, flag = {}, v.dependencies, false;
				for k, dependency in callback(dependencies) do
					if object:FindFirstChild(dependency) then
					else
						k = fn4(tbl2[dependency] or dependency, arg9);
						if not k then
							arg9[arg8] = nil;
							return nil;
						end;
						for k2 in callback2(k) do
							tbl3[k2] = true;
						end;
						flag = true;
					end;
				end;
				arg9[arg8] = nil;
				if not(flag) then
					tbl3[arg8] = true;
				end;
				return tbl3;
			end;
			for k, v in callback2(arg3) do
				local names, flag, n = v.names or {k}, false, 0;
				for k2, name2 in callback(names) do
					flag, n = if arg6 ~= false then if convert(name2) then true else flag else flag, math.max(n, arg4[name2] or 0);
				end;
				if flag or n > 0 then
					v, names = nil;
					if arg5 then
						local n2;
						if n > 0 then
							n2 = -1;
							v, names = n2, n;
						else
							if flag then
								n2 = 0;
								local n3 = 0;
								v, names = n2, n3;
							else
								n2 = 1;
								v, names = n2, n;
							end;
						end;
					else
						local n2;
						if flag then
							n2 = 0;
							local n3 = 0;
							v, names = n2, n3;
						else
							n2 = 1;
							v, names = n2, n;
						end;
					end;
					local tbl3 = fn4(k, {}) or {};
					for k2 in callback2(tbl3) do
						local v2 = tbl[k2];
						if v2 then
							if v < v2.rank then
								tbl[k2] = {rank = v, reward = names};
							elseif v == v2.rank then
								if names > v2.reward then
									tbl[k2] = {rank = v, reward = names};
								end;
							end;
						else
							tbl[k2] = {rank = v, reward = names};
						end;
					end;
				end;
			end;
			return tbl;
		end;
	end

	local function abort(arg, env, arg2)
		local table = env[1];
		local callback = env[2];
		local v = env[3];
		local theManualCash = env[4];
		local task = env[5];
		local theCancelMovement = env[6];
		return function(arg3)
			local n = #arg3.queue;
			for i = n, 1, -1 do
				local v2 = arg3.queue[i];
				if not(arg3:_toggleOn(v2)) then
					arg3.queued[v2] = nil;
					table.remove(arg3.queue, i);
				end;
			end;
			n = arg3.activeLease;
			if n then
				if arg3:_toggleOn(n.name) then
					if coroutine.status(n.thread) == "dead" then
						arg3:Abort(n.name);
					elseif callback() then
						if v.clock() - n.heartbeat > 30 then
							arg3:Abort(n.name);
						end;
					else
						arg3:Abort(n.name);
					end;
				else
					arg3:Abort(n.name);
				end;
			end;
			n, arg3 = theManualCash.manualCash;
			if n then
				local manualThread = theManualCash.manualThread;
				arg3 = (if manualThread then coroutine.status(theManualCash.manualThread) == "dead" else not manualThread) or not callback() or v.clock() - (theManualCash.manualHeartbeat or 0) > 30;
			else
				arg3 = n;
			end;
			if arg3 then
				n = theManualCash.manualThread;
				theManualCash.manualCash = false;
				theManualCash.manualThread = nil;
				theManualCash.manualHeartbeat = nil;
				if n then
					pcall(task.cancel, n);
				end;
				pcall(theCancelMovement.cancelMovement);
				if theManualCash.prompt then
					pcall(function()
						theManualCash.prompt:InputHoldEnd();
					end);
					theManualCash.prompt = nil;
				end;
				if theManualCash.promptConnection then
					pcall(function()
						theManualCash.promptConnection:Disconnect();
					end);
					theManualCash.promptConnection = nil;
				end;
			end;
		end;
	end

	local function relayThread(arg, env)
		local theThread = env[1];
		local task = env[2];
		local callback = env[3];
		local callback2 = env[4];
		local convert = env[5];
		local callback3 = env[6];
		local getSetting = env[7];
		return function()
			if theThread.thread then
				pcall(task.cancel, theThread.thread);
				theThread.thread = nil;
			end;
			if theThread.relayThread then
				pcall(task.cancel, theThread.relayThread);
				theThread.relayThread = nil;
			end;
			callback();
			callback2();
			theThread.lastPublish = 0;
			convert({role = "off", partner = callback3(), task = "idle", status = "stopped"});
			theThread.outgoing = nil;
			theThread.relayed = nil;
			theThread.relaySent = nil;
			getSetting("Idle");
		end;
	end

	local function humanoid(arg, arg2)
		return function(arg3)
			local seatGuard = arg3.seatGuard;
			arg3.seatGuard = nil;
			if seatGuard then
				if seatGuard.humanoid.Parent then
					pcall(seatGuard.humanoid.SetStateEnabled, seatGuard.humanoid, Enum.HumanoidStateType.Seated, seatGuard.enabled);
				end;
			end;
		end;
	end

	local function color(env2, arg, arg2, arg3, env, arg4)
		local callback = env[2];
		local table = env[3];
		local slot1 = env[1];
		return function(instance, object, arg5)
			local humanoidModelFromDescription;
			local ok = pcall(function()
				humanoidModelFromDescription = slot1:CreateHumanoidModelFromDescription(arg5, object.RigType);
			end);
			if ok then
				if not humanoidModelFromDescription then
					return false;
				end;
			else
				return false;
			end;
			local tbl, tbl2 = {}, callback2(humanoidModelFromDescription:GetChildren());
			for k, v in callback(env2:Zm(tbl2)) do
				if v:IsA("Accessory") or v:IsA("Hat") or v:IsA("Shirt") or v:IsA("Pants") or v:IsA("ShirtGraphic") or v:IsA("BodyColors") or v:IsA("CharacterMesh") then
					ok, k = pcall(function()
						return v:Clone();
					end);
					if ok then
						if k then
							table.insert(tbl, k);
						end;
					end;
				end;
			end;
			for k, child in callback(instance:GetChildren()) do
				if child:IsA("Accessory") or child:IsA("Hat") or child:IsA("Shirt") or child:IsA("Pants") or child:IsA("ShirtGraphic") or child:IsA("BodyColors") or child:IsA("CharacterMesh") then
					pcall(function()
						child:Destroy();
					end);
				end;
			end;
			ok = false;
			for k, v in callback(tbl) do
				if v:IsA("Accessory") or v:IsA("Hat") then
					if pcall(function()
						object:AddAccessory(v);
					end) then
						if v.Parent ~= instance then
							v.Parent = instance;
						end;
					else
						v.Parent = instance;
					end;
				else
					v.Parent = instance;
				end;
				ok = true;
			end;
			tbl = callback2(humanoidModelFromDescription:GetChildren());
			for k, v in callback(env2:Zm(tbl)) do
				if v:IsA("MeshPart") then
					local v2 = instance:FindFirstChild(v.Name);
					if v2 and (v2:IsA("MeshPart")) then
						if pcall(function()
							v2:ApplyMesh(v);
						end) then
							pcall(function()
								v2.Color = v.Color;
								v2.Material = v.Material;
							end);
							ok = true;
						else
						end;
					else
					end;
				else
				end;
			end;
			local head = humanoidModelFromDescription:FindFirstChild("Head");
			local head2 = instance:FindFirstChild("Head");
			if head and head2 then
				for k, child in callback(head2:GetChildren()) do
					if child:IsA("Decal") or child:IsA("SpecialMesh") then
						pcall(function()
							child:Destroy();
						end);
					end;
				end;
				for k, child in callback(head:GetChildren()) do
					if child:IsA("Decal") or child:IsA("SpecialMesh") then
						pcall(function()
							child:Clone().Parent = head2;
						end);
						ok = true;
					else
					end;
				end;
				pcall(function()
					head2.Color = head.Color;
				end);
				else
				end;
				tbl, tbl2 = humanoidModelFromDescription:FindFirstChildOfClass("Humanoid"), {"BodyDepthScale", "BodyHeightScale", "BodyWidthScale", "HeadScale", "BodyProportionScale", "BodyTypeScale"};
				for k, v in callback(tbl2) do
					local v2 = tbl and (tbl:FindFirstChild(v));
					local v3 = object:FindFirstChild(v);
					if v2 and v3 then
						if v2:IsA("NumberValue") then
							if v3:IsA("NumberValue") then
								pcall(function()
									v3.Value = v2.Value;
								end);
							end;
						end;
					end;
				end;
				pcall(function()
					humanoidModelFromDescription:Destroy();
				end);
				return ok;
			end;
		end

	local function callback(arg, env)
		local callback = env[1];
		return function()
			local nobulemGiveUpBinding = callback().NobulemGiveUpBinding;
			if type(nobulemGiveUpBinding) == "table" then
				if type(nobulemGiveUpBinding.callback) == "function" then
					return nobulemGiveUpBinding;
				end;
			end;
			return nil;
		end;
	end

	local function findFirstChildOfClass(env, arg)
		local callback = env[1];
		local theRagebotAutoEquip = env[2];
		local callback2 = env[3];
		local convert = env[4];
		local v = env[5];
		local theLastEquipTry = env[6];
		return function()
			local v2 = callback();
			local humanoid2 = v2 and (v2:FindFirstChildOfClass("Humanoid"));
			if v2 then
				if humanoid2 then
					if not(humanoid2.Health > 0) then
						return nil, nil, nil;
					end;
				else
					return nil, nil, nil;
				end;
			else
				return nil, nil, nil;
			end;
			local v3, v4;
			if theRagebotAutoEquip.RagebotAutoEquip and theRagebotAutoEquip.RagebotAutoEquip.Value then
				v3, v4 = callback2();
			else
				local tool = v2:FindFirstChildOfClass("Tool");
				v4 = tool and convert(tool.Name);
				if v4 then
				else
					tool = nil;
				end;
				v3 = tool;
			end;
			if not v3 then
				return nil, nil, nil;
			end;
			if v3.Parent ~= v2 then
				if v.clock() - theLastEquipTry.LastEquipTry > 0.35 then
					theLastEquipTry.LastEquipTry = v.clock();
					pcall(function()
						humanoid2:EquipTool(v3);
					end);
				end;
				return nil, nil, nil;
			end;
			local v5 = v2:FindFirstChild("S" .. v3.Name);
			if not(v5) then
				return nil, nil, nil;
			end;
			return v3, v4, v5;
		end;
	end

	local function acos(env, arg, arg2)
		local theTeam = env[1];
		local convert = env[2];
		local thePlayers = env[3];
		local math = env[4];
		return function(arg3)
			local team2, players, v, v2, v3 = theTeam.Team, thePlayers.players;
			for k, player in convert(players) do
				if player ~= theTeam then
					if team2 and player.Team == team2 then
					else
						k = player.Character;
						local humanoidRootPart, humanoid2 = k and (k:FindFirstChild("HumanoidRootPart")), k and (k:FindFirstChildOfClass("Humanoid"));
						if humanoidRootPart then
							if humanoid2 then
								if humanoid2.Health > 0 then
									local n = arg3 - humanoidRootPart.Position;
									local magnitude = n.Magnitude;
									if magnitude > 1 then
										if magnitude <= 800 then
											local flag = humanoidRootPart.CFrame.LookVector:Dot(n.Unit);
											local v4 = math.deg(math.acos(math.clamp(flag, -1, 1)));
											if v4 <= 45 then
												flag = k:FindFirstChildOfClass("Tool") ~= nil;
												local n2 = v4 + magnitude / 40 + (flag and 0 or 30);
												if v then
													if n2 < v then
													v, v2, v3 = n2, player, magnitude;
													else
													end;
												else
													v, v2, v3 = n2, player, magnitude;
												end;
											else
											end;
										else
										end;
									else
									end;
								else
								end;
							else
							end;
						else
						end;
					end;
				else
				end;
			end;
			return v2, v3;
		end;
	end

	local function step(arg, arg2, arg3, env, arg4)
		local theAlive = env[1];
		local v = env[2];
		local textLabel = env[3];
		local convert = env[4];
		return function()
			if not(theAlive.alive) then
				return;
			end;
			local ok, result = pcall(theAlive.step, theAlive, v.clock());
			if not(ok) then
				theAlive.controller = nil;
				textLabel:SetText("Vehicle weapons error: " .. convert(result));
			end;
		end;
	end

	local function ragebotDrawFOV(arg, arg2, arg3, env)
		local theEnabled = env[1];
		local theRagebotLimitFOV = env[2];
		local slot3 = env[3];
		local theRadius = env[4];
		local theRagebotFOVRadius = env[5];
		local theScheme = env[6];
		return function()
			local value2 = theEnabled.Enabled and theRagebotLimitFOV.RagebotLimitFOV and theRagebotLimitFOV.RagebotLimitFOV.Value and theRagebotLimitFOV.RagebotDrawFOV and theRagebotLimitFOV.RagebotDrawFOV.Value and slot3[5][slot3[4]];
			theRadius.Visible = not not value2;
			if value2 then
				theRadius.Position = slot3[5][slot3[4]].ViewportSize / 2;
				theRadius.Radius = theRagebotFOVRadius.RagebotFOVRadius and theRagebotFOVRadius.RagebotFOVRadius.Value or 300;
				theRadius.Color = theRagebotFOVRadius.RagebotFOVColor and theRagebotFOVRadius.RagebotFOVColor.Value or theScheme.Scheme.AccentColor;
			end;
		end;
	end

	local function colorMode(env, arg, arg2)
		local theWhitelist = env[1];
		local theMaskName = env[2];
		local callback = env[3];
		local player = env[4];
		local theShow = env[5];
		local convert = env[6];
		local convert2 = env[7];
		local slot8 = env[8];
		local theESPVisibleOnly = env[9];
		local slot10 = env[10];
		local theFilterDescendantsInstances = env[11];
		local callback2 = env[12];
		local slot13 = env[13];
		local slot14 = env[14];
		local thePriorityHighlightColor = env[15];
		local theFromRGB = env[16];
		local math = env[17];
		local callback3 = env[18];
		local getSetting = env[19];
		local string = env[20];
		local convert3 = env[21];
		local callback4 = env[22];
		return function(player2, arg3)
			local character2 = player2.Character;
			local humanoidRootPart, humanoid2 = character2 and (character2:FindFirstChild("HumanoidRootPart")), character2 and (character2:FindFirstChildOfClass("Humanoid"));
			arg3.character = character2;
			arg3.root = humanoidRootPart;
			arg3.hum = humanoid2;
			arg3.ready = false;
			if humanoidRootPart then
				if humanoid2 then
					if humanoid2.Health <= 0 then
						return;
					elseif theWhitelist.whitelist[player2.Name] then
						return;
					end;
				else
					return;
				end;
			else
				return;
			end;
			if theMaskName:isPlayerLoading(player2, character2) then
				return;
			end;
			local seatPart, v = callback(player), callback(player2);
			local flag = player2.Team ~= nil and player2.Team == player.Team or seatPart ~= nil and seatPart == v;
			if not(theShow.Show[flag and "Teammates" or "Enemies"]) then
				return;
			end;
			seatPart = humanoid2.SeatPart;
			local tags = seatPart and convert(seatPart) or nil;
			if theShow.Show["Only In Vehicles"] then
				if not(tags) then
					return;
				end;
			end;
			for k, v2 in convert2(slot8) do
				arg3.parts[v2[1]] = character2:FindFirstChild(v2[1]);
			end;
			local head, flag2 = arg3.parts.Head or humanoidRootPart, true;
			if theESPVisibleOnly.ESPVisibleOnly or theShow.ColorMode == "Visibility" then
				seatPart = {character2, slot10[5][slot10[4]]};
				if player.Character then
					seatPart[#seatPart + 1] = player.Character;
				end;
				if tags then
					seatPart[#seatPart + 1] = tags;
				end;
				theFilterDescendantsInstances.FilterDescendantsInstances = seatPart;
				humanoidRootPart = slot10[5][slot10[4]].CFrame.Position;
				flag2 = callback2(slot13 or slot14, humanoidRootPart, head.Position - humanoidRootPart, theFilterDescendantsInstances) == nil;
			else
			end;
			if theESPVisibleOnly.ESPVisibleOnly then
				if not(flag2) then
					return;
				end;
			end;
			arg3.tint = nil;
			if player2.Name == theWhitelist.priority then
				arg3.tint = thePriorityHighlightColor.PriorityHighlightColor;
			elseif flag then
				arg3.tint = thePriorityHighlightColor.ESPTeammateColor;
			elseif theShow.ColorMode == "Visibility" then
				arg3.tint = flag2 and thePriorityHighlightColor.ESPVisibleColor or thePriorityHighlightColor.ESPHiddenColor;
			elseif theShow.ColorMode == "Team Color" then
				arg3.tint = player2.TeamColor.Color;
			elseif theShow.ColorMode == "Health" then
				arg3.tint = theFromRGB.fromRGB(255, 60, 60):Lerp(theFromRGB.fromRGB(80, 255, 100), math.clamp(humanoid2.Health / math.max(humanoid2.MaxHealth, 1), 0, 1));
			end;
			humanoidRootPart = player2.Name;
			humanoidRootPart = if theShow.NameMode == "Display Name" then player2.DisplayName else if theShow.NameMode == "Both" then if player2.DisplayName ~= player2.Name then player2.DisplayName .. " (@" .. player2.Name .. ")" else humanoidRootPart else humanoidRootPart;
			arg3.name = theMaskName.maskName and theMaskName.maskName(humanoidRootPart) or humanoidRootPart;
			head = character2:FindFirstChildOfClass("Tool");
			arg3.weapon = head and head.Name or nil;
			arg3.vehicle = tags and tags.Name or nil;
			head, tags = {}, theShow.Tags;
			if tags.Status then
				if character2:GetAttribute("Downed") then
					head[#head + 1] = "DOWNED";
				end;
				if character2:FindFirstChild("ForceFieldCustom") then
					head[#head + 1] = "PROTECTED";
				elseif character2:FindFirstChildOfClass("ForceField") then
					head[#head + 1] = "PROTECTED";
				end;
				if character2:GetAttribute("InDrone") then
					head[#head + 1] = "IN DRONE";
				end;
			end;
			if tags.Rebirths then
				head[#head + 1] = "R" .. callback3(getSetting(player2, "Rebirths"));
			end;
			if tags["K/D"] then
				head[#head + 1] = string.format("%d / %d", getSetting(player2, "Kills"), getSetting(player2, "Deaths"));
			end;
			if tags.Cash then
				head[#head + 1] = "$" .. callback3(getSetting(player2, "Cash"));
			end;
			if tags.Team then
				if player2.Team then
					head[#head + 1] = player2.Team.Name;
				end;
			end;
			if tags.Faction then
				if v then
					seatPart = convert3(v);
					if seatPart then
						head[#head + 1] = seatPart;
					end;
				end;
			end;
			humanoid2 = tags.Armor and character2:GetAttribute("Armor");
			if humanoid2 then
				if humanoid2 ~= "" then
					head[#head + 1] = callback4(humanoid2);
				end;
			end;
			humanoid2 = tags.Device and player2:GetAttribute("DeviceType");
			if humanoid2 then
				head[#head + 1] = callback4(humanoid2);
			end;
			arg3.tags = head;
			arg3.ready = true;
		end;
	end

	local function horizontalAlignment(env, arg)
		local getSetting = env[1];
		local theAnchorPoint = env[2];
		local vector3 = env[3];
		local theHorizontalAlignment = env[4];
		return function()
			local flag = getSetting("HitlogPosition", "Under Crosshair") == "Top Left";
			theAnchorPoint.AnchorPoint = flag and vector3.zero or vector3.new(0.5, 0);
			theAnchorPoint.Position = flag and UDim2.fromOffset(16, 120) or UDim2.new(0.5, 0, 0.5, 60);
			theHorizontalAlignment.HorizontalAlignment = flag and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Center;
		end;
	end

	local function base(arg, env, arg2)
		local theBase = env[1];
		return function()
			return theBase.Base;
		end;
	end

	local function folders(env, arg)
		local slot1 = env[1];
		local theAlive = env[2];
		local task = env[3];
		return function(arg2, instance)
			local v = arg2.folders[instance];
			if v then
				return v;
			end;
			local tbl = {keys = {}};
			arg2.folders[instance] = tbl;
			tbl.connection = slot1:connect(instance.AttributeChanged, function(arg3)
				local v2 = tbl.keys[arg3];
				if not v2 or not theAlive.alive then
					return;
				end;
				local attribute = instance:GetAttribute(arg3);
				if attribute == v2.value then
					return;
				end;
				v2.original = attribute;
				task.defer(function()
					if tbl.keys[arg3] == v2 then
						if instance.Parent then
							if instance:GetAttribute(arg3) ~= v2.value then
								instance:SetAttribute(arg3, v2.value);
								theAlive:queue();
							end;
						end;
					end;
				end);
			end);
			return tbl;
		end;
	end

	local function activeLease(env, arg)
		local theEnsureOnFoot = env[1];
		local callback = env[2];
		local theActiveLease = env[3];
		local ctx = env[4];
		local slot5 = env[5];
		local convert = env[6];
		local vector3 = env[7];
		local vector32 = env[8];
		return function(arg2, arg3, arg4, arg5, arg6, value)
			if not(theEnsureOnFoot.ensureOnFoot(arg3, value)) then
				return false;
			end;
			local v, v2, v3 = callback();
			local activeLease2 = theActiveLease.activeLease;
			local flag = v ~= arg4 or not ctx:valid(arg3, arg4, arg5) or arg3 and (if activeLease2 then activeLease2.name ~= arg3 else not activeLease2);
			if flag then
				return false;
			elseif v2 then
				if v2.Anchored then
					return false;
				elseif v3.SeatPart then
					return false;
				elseif arg2 then
					if arg2:IsDescendantOf(slot5) then
						if value then
							if not(value()) then
								return false;
							end;
						end;
					else
						return false;
					end;
				else
					return false;
				end;
			else
				return false;
			end;
			activeLease2 = convert(arg2);
			if not activeLease2 then
				return false;
			end;
			v2.AssemblyLinearVelocity, v2.AssemblyAngularVelocity = vector3.zero, vector3.zero;
			v2.CFrame = vector32.new(activeLease2 + vector3.new(0, arg6 or 2, 0)) * v2.CFrame.Rotation;
			theActiveLease:Touch(arg3);
			return true;
		end;
	end

	local function isPlayerLoading(env, arg)
		local math = env[1];
		local getSetting = env[2];
		local getSetting2 = env[3];
		local v = env[4];
		local convert = env[5];
		local thePlayers = env[6];
		local slot7 = env[7];
		local slot8 = env[8];
		local convert2 = env[9];
		local callback = env[10];
		local callback2 = env[11];
		local convert3 = env[12];
		local callback3 = env[13];
		local theRampageLeft = env[14];
		return function(arg2)
			local v2, TKRampageSkipProtected, TKRampageUnloaded, v3, huge2, players, rampageLeft = math.max(0, getSetting("TKRampageCooldown", 30)), getSetting2("TKRampageSkipProtected", true), getSetting2("TKRampageUnloaded", true), v.clock(), math.huge, thePlayers.players, 0;
			local v4;
			for k, player in convert(players) do
				k = slot7[player];
				local flag = k == nil or v2 > 0 and v3 - k > v2;
				if player ~= slot8 then
					if flag then
						if convert2(player) then
						else
							if thePlayers:isPlayerLoading(player) then
							else
								k = player.Character;
								local humanoid2, humanoidRootPart = k and (k:FindFirstChildOfClass("Humanoid")), k and (k:FindFirstChild("HumanoidRootPart"));
								local flag2, flag3 = k ~= nil and humanoid2 ~= nil and humanoidRootPart ~= nil;
								if flag2 then
									local v5 = TKRampageSkipProtected and (callback(player, k, humanoid2));
									v5 = if v5 == "Base Shield" then if callback2() then nil else v5 else v5;
									flag3 = humanoid2.Health > 0 and not v5;
								else
									flag3 = TKRampageUnloaded;
								end;
								if flag3 then
									local n, position = rampageLeft + 1, humanoidRootPart and humanoidRootPart.Position or convert3(player);
									local v5 = callback3(player, humanoid2, position, arg2);
									v5 = if flag2 then v5 else v5 + (position and 10000 or 1000000);
									if v5 < huge2 then
										huge2, v4 = v5, player;
									else
									end;
									rampageLeft = n;
								else
								end;
							end;
						end;
					else
					end;
				else
				end;
			end;
			theRampageLeft.RampageLeft = rampageLeft;
			return v4;
		end;
	end

	local function bDrop(arg, env, arg2)
		local callback = env[1];
		local theGunSettings = env[2];
		local callback2 = env[3];
		local theGravity = env[4];
		return function()
			local v = callback();
			local tool = v and (v:FindFirstChildOfClass("Tool"));
			v = tool and theGunSettings.GunSettings(tool);
			if not v then
				return nil;
			end;
			local v2 = callback2(v.BSpeed);
			if v2 then
				if v2 <= 0 then
					return nil;
				end;
			else
				return nil;
			end;
			local gravity, n = theGravity.Gravity, callback2(v.BDrop) or 0;
			return v2, gravity * n, tool;
		end;
	end

	local function text(arg, env, arg2)
		local theSpinDebug = env[1];
		local slot6 = env[6];
		local slot11 = env[11];
		local task = env[12];
		local theTime = env[13];
		local slot2 = env[2];
		local convert = env[3];
		local slot4 = env[4];
		local instance = env[5];
		local instance2 = env[7];
		local callback = env[8];
		local callback2 = env[9];
		local string = env[10];
		return function()
			local function fn4(arg3)
				if theSpinDebug.SpinDebug then
					if theSpinDebug.SpinDebug.Value == false then
						return;
					end;
				end;
				if slot2 and convert then
					convert(arg3);
				else
					slot4:SetCore("SendNotification", {Title = "Auto Spin", Text = arg3, Duration = 5});
				end;
				print("[Auto Spin]:", arg3);
			end;
			local ok, result = pcall(function()
				local packages = instance:WaitForChild("Packages", 10);
				return packages:WaitForChild("Knit", 10);
			end);
			if ok then
				if not(result) then
					warn("[Auto Spin]: Could not find Knit Package. Auto Spin will not work.");
					return;
				end;
			else
				warn("[Auto Spin]: Could not find Knit Package. Auto Spin will not work.");
				return;
			end;
			local ok2, result2 = pcall(slot6, result);
			if ok2 then
				if type(result2) ~= "table" then
					return;
				end;
			else
				return;
			end;
			local SpinnerService, PlayerDataController = result2.GetService("SpinnerService"), result2.GetController("PlayerDataController");
			local function fn5(arg3)
				if type(arg3) ~= "table" then
					return "Won: Unknown reward";
				end;
				local prizeType, prize, str = arg3.PrizeType, arg3.Prize;
				if prizeType == "Limited" then
					local playerGui, tbl = instance2:FindFirstChildOfClass("PlayerGui"), {"UI", "Container", "Screen", "Spinner", "Spin", "Body", "SpinFrames"};
					for k, v in callback(tbl) do
						playerGui = playerGui and (playerGui:FindFirstChild(v));
					end;
					tbl = result2.Enums and result2.Enums.SpinTypes;
					local dataFrame = playerGui and (playerGui:FindFirstChild(tbl and arg3.SpinType == tbl.Super and "SuperSpinList" or "NormalList"));
					tbl = dataFrame and arg3.PrizeSlot and dataFrame:FindFirstChild("Slot" .. callback2(arg3.PrizeSlot));
					dataFrame = tbl and (tbl:FindFirstChild("DataFrame"));
					tbl = dataFrame and (dataFrame:FindFirstChild("MainText"));
					str = if tbl then if tbl.Text ~= "" then if tbl.Text ~= "ERROR" then tbl.Text else str else str else str;
					if str then
					else
						tbl = prize == "Skin" and "Limited Skin" or prize == "VehicleOrWeapons" and "Limited Vehicle or Weapon";
						str = tbl or callback2(prize or "Limited reward");
					end;
				else
					local v = callback2(prize or "?");
					v = if type(prize) == "number" then if prize % 1 == 0 then string.format("%.0f", prize):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") else v else v;
					str = v .. (prizeType and " " .. callback2(prizeType) or " (reward type unavailable)");
				end;
				prize = ({Green = "Common", Blue = "Rare", Gold = "Legendary"})[arg3.PrizeRarity] or arg3.PrizeRarity or "Common";
				prizeType = str .. " (" .. callback2(prize) .. ")";
				return "Won: " .. prizeType;
			end;
			if SpinnerService.SpinWheel then
				local function fn6(arg3)
					for k, v in callback(arg3) do
						fn4(fn5(v));
					end;
				end;
				slot11:connect(SpinnerService.SpinWheel, fn6);
			end;
			while true do
				task.wait(1);
				if theSpinDebug.AutoSpinPlayer then
					if theSpinDebug.AutoSpinPlayer.Value then
						ok2, result = pcall(function()
							return PlayerDataController:Get("Spinner");
						end);
						if ok2 then
							if result then
								ok = theTime.time();
								local flag, flag2 = ok > result.NextFreeSpinTime, result.GiftedSpins > 0;
								if flag or flag2 then
									SpinnerService.RequestWheelSpin:Fire();
									task.wait(0.5);
									SpinnerService.CollectReward:Fire();
									task.wait(2);
								end;
							end;
						end;
					end;
				end;
			end;
		end;
	end

	local function getDescendants(env2, env)
		local theAlive = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local convert = env[4];
		local instance = env[5];
		local convert2 = env[6];
		local task = env[7];
		return function()
			while true do
				local flag = theAlive.alive and slot2 == slot3[5][slot3[4]];
				if not flag then
					break;
				end;
				flag = convert3(instance:GetDescendants());
				for k, v in convert(env2:Zm(flag)) do
					if v:IsA("ModuleScript") then
						if v.Name == "Settings" then
							convert2(v);
						end;
					end;
				end;
				task.wait(1);
			end;
		end;
	end

	local function leadController(env, arg)
		local callback = env[1];
		local theLeadController = env[2];
		local theController = env[3];
		local instance = env[4];
		local convert = env[5];
		return function()
			if callback(theLeadController.LeadController) then
				theController.controller = theLeadController.LeadController;
			end;
			if callback(theController.controller) then
				return;
			end;
			theController.controller = nil;
			if type(getgc) ~= "function" then
				if type(filtergc) ~= "function" then
					return;
				end;
			end;
			local character2 = instance.Character;
			local humanoid2 = character2 and (character2:FindFirstChildOfClass("Humanoid"));
			character2 = humanoid2 and humanoid2.SeatPart;
			if not character2 then
				return;
			end;
			humanoid2 = instance:FindFirstChildOfClass("PlayerGui");
			if humanoid2 then
				if not(humanoid2:FindFirstChild("TurretGui")) then
					return;
				end;
			else
				return;
			end;
			local ok, result;
			if type(filtergc) == "function" then
				ok, result = pcall(filtergc, "table", {Keys = {"vehicle", "turretGui"}}, false);
			else
				ok, result = pcall(getgc, true);
			end;
			if ok then
				if type(result) ~= "table" then
					return;
				end;
			else
				return;
			end;
			for k, v in convert(result) do
				if callback(v) then
					ok, k = rawget(v, "vehicle"), rawget(v, "turretGui");
					if character2 and (character2:IsDescendantOf(ok)) then
						theController.controller = v;
						return;
					elseif humanoid2 then
						if k:IsDescendantOf(humanoid2) then
							theController.controller = v;
							return;
						end;
					end;
				end;
			end;
		end;
	end

	local function fn4(env, arg, arg2)
		local task = env[1];
		local slot2 = env[2];
		local callback = env[3];
		local slot4 = env[4];
		local callback2 = env[5];
		local slot6 = env[6];
		local callback3 = env[7];
		return function()
			task.wait(0.5);
			if slot2[5][slot2[4]] then
				callback();
			end;
			if slot4[5][slot4[4]] then
				callback2();
			end;
			if slot6[5][slot6[4]] then
				callback3();
			end;
		end;
	end

	local function position(arg, env, arg2, arg3)
		local math = env[1];
		local convert = env[2];
		local thePlayers = env[3];
		local getSetting = env[4];
		local player = env[5];
		local slot6 = env[6];
		return function(arg4, arg5)
			local huge2, players = math.huge, thePlayers.players;
			local v, v2;
			for k, player2 in convert(players) do
				local v3, v4 = arg4:validTarget(player2, arg5);
				if v3 then
					if v4 < huge2 then
						if getSetting("CramAuraVisible") then
							k = arg5.params or RaycastParams.new();
							arg5.params = k;
							k.FilterType = Enum.RaycastFilterType.Exclude;
							local filterDescendantsInstances, vehicle = {}, arg5.vehicle;
							H:Wm(filterDescendantsInstances, 0, vehicle, player.Character);
							k.FilterDescendantsInstances = filterDescendantsInstances;
							k.IgnoreWater = true;
							vehicle = slot6:Raycast(arg5.smoke.Position, v3.Position - arg5.smoke.Position, k);
							if vehicle then
								if vehicle.Instance:IsDescendantOf(player2.Character) then
									huge2, v, v2 = v4, v3, player2;
								else
								end;
							else
								huge2, v, v2 = v4, v3, player2;
							end;
						else
							huge2, v, v2 = v4, v3, player2;
						end;
					else
					end;
				else
				end;
			end;
			arg5.target = v;
			arg5.player = v2;
		end;
	end

	local function description(env)
		local slot1 = env[1];
		local theDescription = env[2];
		local task = env[3];
		local callback = env[4];
		local callback2 = env[5];
		local player = env[6];
		return function(arg)
			if slot1[5][slot1[4]] then
				if not(theDescription.description) then
					return;
				end;
			else
				return;
			end;
			local generation2 = theDescription.generation;
			task.spawn(function()
				if not(callback(arg, 8)) then
					return;
				end;
				task.wait(0.15);
				callback2(arg, theDescription.description, generation2, false);
			end);
			task.delay(1.25, function()
				if slot1[5][slot1[4]] then
					if generation2 == theDescription.generation then
						if arg == player.Character then
							if theDescription.description then
								callback2(arg, theDescription.description, generation2, false);
							end;
						end;
					end;
				end;
			end);
		end;
	end

	local function bestWeapon(arg, env, arg2, arg3)
		local theBestWeapon = env[1];
		return function(value)
			if value == "Own Launcher" or value == "Vehicle Turret" then
				local bestWeapon2 = theBestWeapon.BestWeapon;
				return bestWeapon2(true, value);
			end;
			value = theBestWeapon.BestWeapon;
			return value();
		end;
	end

	local function farmBusy(env, arg)
		local theRestore = env[1];
		local theAlive = env[2];
		local v = env[3];
		local callback = env[4];
		local slot5 = env[5];
		local theFallenPartsDestroyHeight = env[6];
		local math = env[7];
		local vector3 = env[8];
		return function()
			theRestore.restore();
			theRestore.Protected = false;
			if theRestore.Enabled then
				if not(theAlive.alive) then
					return;
				end;
			else
				return;
			end;
			if v.clock() < theRestore.PausedUntil then
				return;
			end;
			if theAlive.farmBusy then
				if theAlive.farmBusy() then
					return;
				end;
			end;
			if theAlive.targetBusy then
				if theAlive.targetBusy() then
					return;
				end;
			end;
			if theAlive.ragebotBusy then
				if theAlive.ragebotBusy() then
					return;
				end;
			end;
			local n, v2, cFrame2 = callback();
			if n then
				local mouseButton12 = Enum.UserInputType.MouseButton1;
				if slot5:IsMouseButtonPressed(mouseButton12) then
					if n:FindFirstChildOfClass("Tool") then
						theRestore.pause(0.4);
						return;
					end;
				end;
			end;
			if v2 then
				if v2.Anchored then
					return;
				elseif cFrame2.SeatPart then
					return;
				elseif cFrame2.Sit then
					return;
				end;
			else
				return;
			end;
			cFrame2, n = v2.CFrame, theFallenPartsDestroyHeight.FallenPartsDestroyHeight + 80;
			local v3 = math.max(math.min(cFrame2.Position.Y - theRestore.Depth, theRestore.BelowWater), n);
			if cFrame2.Position.Y - v3 < 60 then
				return;
			end;
			n = vector3.new(cFrame2.Position.X, v3, cFrame2.Position.Z);
			theRestore.Saved = {root = v2, cframe = cFrame2, hidden = n, velocity = v2.AssemblyLinearVelocity, angular = v2.AssemblyAngularVelocity};
			v2.CFrame = cFrame2.Rotation + n;
			theRestore.Protected = true;
		end;
	end

	local function connect(env, arg, arg2, arg3)
		local slot1 = env[1];
		local table = env[2];
		return function(arg4, arg5, arg6)
			local v = slot1:connect(arg5, arg6);
			table.insert(arg4.connections, v);
			return v;
		end;
	end

	local function victimSpot(arg, arg2, env, arg3)
		local vector3 = env[1];
		local convert = env[2];
		local theVictimSpot = env[3];
		return function(arg4)
			local pivot = arg4:GetPivot();
			arg4 = vector3.new(pivot.LookVector.X, 0, pivot.LookVector.Z);
			arg4 = arg4.Magnitude > 0.1 and arg4.Unit or vector3.new(0, 0, 1);
			local victimSpot2 = convert(pivot.Position + arg4 * 25) + vector3.new(0, 3, 0);
			if theVictimSpot.victimSpot then
				if (theVictimSpot.victimSpot - victimSpot2).Magnitude > 8 then
					theVictimSpot.victimSpot = victimSpot2;
				end;
			else
				theVictimSpot.victimSpot = victimSpot2;
			end;
			return theVictimSpot.victimSpot;
		end;
	end

	local function head(arg, arg2, env, arg3)
		local convert = env[1];
		local theHead = env[2];
		local getSetting = env[3];
		return function(arg4)
			local v, v2, v3, v4 = convert(arg4);
			arg4 = v4 * theHead.Head * v2;
			if getSetting("TKWeaponPriority", "DPS") == "Per Shot" then
				return arg4;
			end;
			return arg4 * (v3 / 60);
		end;
	end

	local function partCrate(env, arg, arg2)
		local slot1 = env[1];
		return function(arg3)
			if arg3.Name == "PartCrate" then
				slot1[5][slot1[4]]("Crate Workspace");
			end;
		end;
	end

	local function streamRequest(arg, env)
		local task = env[1];
		local theCancelMovement = env[2];
		local callback = env[3];
		local task2 = env[4];
		local theActiveLease = env[5];
		return function(arg2)
			if not(arg2.alive) then
				return;
			end;
			arg2:releaseSeatGuard();
			arg2:finishArmorTrip();
			arg2.alive = false;
			arg2.generation = arg2.generation + 1;
			if arg2.streamRequest then
				if arg2.streamRequest.thread then
					pcall(task.cancel, arg2.streamRequest.thread);
				end;
			end;
			arg2.streamRequest = nil;
			theCancelMovement.cancelMovement();
			if arg2.prompt then
				pcall(function()
					arg2.prompt:InputHoldEnd();
				end);
				arg2.prompt = nil;
			end;
			if arg2.promptConnection then
				arg2.promptConnection:Disconnect();
				arg2.promptConnection = nil;
			end;
			local threads = arg2.threads;
			for k in callback(threads) do
				if k ~= coroutine.running() then
					pcall(task2.cancel, k);
				end;
			end;
			arg2.threads = {};
			arg2.workers = {};
			for k in callback(arg2.connections) do
				k:Disconnect();
			end;
			arg2.connections = {};
			theActiveLease.activeLease = nil;
			theActiveLease.side = nil;
		end;
	end

	local function seen(arg, arg2, env, arg3, arg4, arg5)
		local getSetting = env[1];
		local slot2 = env[2];
		local math = env[3];
		local getSetting2 = env[4];
		local v = env[5];
		return function(arg6, arg7)
			if not(getSetting("TKStreamLoad", true)) then
				return false;
			end;
			local v2 = slot2[arg6];
			if v2 then
				if v2.Seen then
					if arg7 then
						arg6 = math.max(50, getSetting2("TKStreamNear", 150));
						if v.clock() - v2.SeenAt < 3 then
							if (v2.Seen - arg7).Magnitude < arg6 then
								return false;
							end;
						end;
					end;
				end;
			end;
			return true;
		end;
	end

	local function fn5(env)
		local v = env[1];
		return function(arg)
			local v2, n = v.clock(), 0;
			for i = #arg, 1, -1 do
				if v2 - arg[i][1] > 10 then
					break;
				end;
				n += arg[i][2];
			end;
			return n / 10;
		end;
	end

	local function transparency(arg, arg2)
		return function(arg3, arg4, arg5, arg6)
			if arg6 and arg6.style ~= "Glow" then
				if arg4.Material ~= arg6.material then
					arg4.Material = arg6.material;
				end;
				if arg4.Color ~= arg6.color then
					arg4.Color = arg6.color;
				end;
				if arg4.Transparency < 1 then
					if arg4.Transparency ~= arg6.transparency then
						arg4.Transparency = arg6.transparency;
					end;
				end;
				arg5.painted = true;
			elseif arg5.painted then
				arg5.painted = nil;
				arg4.Material, arg4.Color, arg4.Transparency = arg5.material, arg5.color, arg5.transparency;
			end;
		end;
	end

	local function isLoadingTarget(env)
		local theTarget = env[1];
		local callback = env[2];
		local slot3 = env[3];
		local convert = env[4];
		local convert2 = env[5];
		local convert3 = env[6];
		return function(arg)
			local target = theTarget.Target;
			if callback(target) ~= "Instance" then
				return nil;
			elseif target:IsA("BasePart") then
				if not(target.Parent) then
					return nil;
				end;
			else
				return nil;
			end;
			if slot3:isLoadingTarget(target) then
				return nil;
			end;
			local v = convert(target);
			local v2 = v and convert2(v) or convert3(target);
			if callback(v2) ~= "Instance" then
				return nil;
			elseif v2:IsA("BasePart") then
				if not(v2.Parent) then
					return nil;
				end;
			else
				return nil;
			end;
			if callback(arg) == "Instance" then
				if v2:IsDescendantOf(arg) then
					return nil;
				end;
			end;
			return v2;
		end;
	end

	local function model(arg, env)
		local callback = env[1];
		local string = env[3];
		local getSetting = env[4];
		local getSetting2 = env[5];
		local math = env[6];
		local callback2 = env[7];
		local getSetting3 = env[8];
		local callback3 = env[9];
		local callback4 = env[10];
		local callback5 = env[11];
		local callback6 = env[12];
		local callback7 = env[13];
		local slot14 = env[14];
		local convert = env[15];
		local callback8 = env[16];
		local slot17 = env[17];
		local slot18 = env[18];
		local slot19 = env[19];
		local callback9 = env[20];
		local convert2 = env[21];
		local convert3 = env[22];
		local textLabel = env[2];
		return function()
			local str, v, v2 = callback();
			pcall(function()
				textLabel:SetText(string.format("Broken: %d | Damaged: %d", v or 0, v2 or 0));
			end);
			if str == nil then
				getSetting("Waiting for your tycoon");
				return;
			end;
			if#str == 0 then
				getSetting(v > 0 and "Broken objects are filtered out" or "Nothing to repair");
				return;
			end;
			local AutoRepairReserve, AutoRepairMaxCost, AutoRepairSpacing = getSetting2("AutoRepairReserve", 0), getSetting2("AutoRepairMaxCost", 50000), getSetting2("AutoRepairSpacing", 10);
			local n, AutoRepairBatch, tbl, tbl2, str2 = math.max(0, callback2() - AutoRepairReserve), getSetting3("AutoRepairBatch", false), {}, {};
			AutoRepairReserve = 0;
			for k, v3 in callback3(str) do
				k = v3.prompt;
				if k == nil then
					str2 = str2 or "has no repair prompt yet";
				else
					if k.Parent == nil then
						str2 = str2 or "has no repair prompt yet";
					else
						local v4 = callback4(v3);
						if v4 > AutoRepairMaxCost then
							str2 = str2 or "is over the cost limit";
						else
							if AutoRepairReserve + v4 > n then
								str2 = str2 or "costs more than you can spend";
							else
								tbl[#tbl + 1] = v3;
								tbl2[#tbl2 + 1] = k;
								local n2 = AutoRepairReserve + v4;
								if not(AutoRepairBatch) then
									AutoRepairReserve = n2;
									break;
								end;
								AutoRepairReserve = n2;
							end;
						end;
					end;
				end;
			end;
			if#tbl == 0 then
				getSetting(string.format("%s %s ($%s spendable)", callback5(str[1].model.Name), str2 or "cannot be repaired", callback6(n)));
				return;
			end;
			n = callback7() - slot14[5][slot14[4]];
			if n < AutoRepairSpacing then
				getSetting(string.format("Cooling down (%ds)", math.ceil(AutoRepairSpacing - n)));
				return;
			end;
			str = #tbl == 1 and callback5(tbl[1].model.Name) or #tbl .. " objects";
			getSetting(string.format("Repairing %s ($%s)", str, callback6(AutoRepairReserve)));
			AutoRepairMaxCost = convert(AutoRepairBatch and tbl2 or tbl2[1]);
			AutoRepairBatch, AutoRepairReserve, tbl2 = AutoRepairMaxCost and callback8(tbl, 4) or 0, {}, 0;
			for k, v3 in callback3(tbl) do
				AutoRepairMaxCost = v3.broken;
				if AutoRepairMaxCost ~= nil and AutoRepairMaxCost.Parent ~= nil and AutoRepairMaxCost.Value then
					AutoRepairReserve[#AutoRepairReserve + 1] = v3;
				else
					tbl2 += callback4(v3);
					slot17[v3.model] = nil;
				end;
			end;
			if AutoRepairBatch > 0 then
				slot18[5][slot18[4]] += AutoRepairBatch;
				slot19[5][slot19[4]] += tbl2;
				callback9();
				getSetting(string.format("Repaired %s", str));
				if getSetting3("AutoRepairNotify", true) then
					convert2({Title = "Auto Repair", Description = string.format("Repaired %s for $%s", str, callback6(tbl2)), Time = 3});
				end;
			end;
			for k, v3 in callback3(AutoRepairReserve) do
				k = v3.model;
				slot17[k] = (slot17[k] or 0) + 1;
				if slot17[k] >= 2 then
					if getSetting3("AutoRepairWalk", true) then
						if convert3(v3) then
							slot17[k] = nil;
							slot18[5][slot18[4]] += 1;
							slot19[5][slot19[4]] += callback4(v3);
							callback9();
						end;
					end;
				end;
			end;
			if AutoRepairBatch == 0 then
				if#AutoRepairReserve > 0 then
					getSetting(string.format("Server refused %s; retrying", str));
				end;
			end;
		end;
	end

	local function cancel(env)
		local theThreads = env[1];
		local task = env[2];
		return function(arg)
			if arg then
				theThreads.threads[arg] = nil;
			end;
			local cancel2 = task.cancel;
			return cancel2(arg);
		end;
	end

	local function isTargeting(env)
		local callback = env[1];
		local v = env[2];
		local theList = env[3];
		local table = env[4];
		local theIsTargeting = env[5];
		return function(arg)
			if callback(arg) ~= "Vector3" then
				return;
			elseif arg.Magnitude < 1.0E-6 then
				return;
			end;
			local v2, list = v.clock(), theList.list;
			while list[1] and list[1].expires < v2 do
				table.remove(list, 1);
			end;
			if#list > 300 then
				table.remove(list, 1);
			end;
			local target = theIsTargeting.Enabled and theIsTargeting.IsTargeting and theIsTargeting.Target;
			local parent2 = callback(target) == "Instance" and target.Parent and theList.owner(target) or false;
			table.insert(list, {dir = arg.Unit, owner = parent2, expires = v2 + 15});
		end;
	end

	local function onClientEvent(env, arg, arg2)
		local instance = env[1];
		local slot2 = env[2];
		local theRegister = env[3];
		local getSetting = env[4];
		local convert = env[5];
		local getSetting2 = env[6];
		local getSetting3 = env[7];
		return function()
			local bulletFireSystem = instance:WaitForChild("BulletFireSystem", 15);
			local bulletHit = bulletFireSystem and (bulletFireSystem:WaitForChild("BulletHit", 15));
			if bulletHit then
				local function fn6(arg3, arg4, arg5)
					if arg3 then
						theRegister.register(arg4, arg5);
					end;
				end;
				slot2:connect(bulletHit.OnClientEvent, fn6);
			end;
			bulletHit = bulletFireSystem and (bulletFireSystem:FindFirstChild("TurretBulletHit"));
			if bulletHit then
				local function fn6(arg3, arg4, ...)
					if not(arg3) then
						return;
					end;
					arg3 = getSetting("#", ...);
					local v, v2;
					for i = 1, arg3, 1 do
						arg4 = getSetting(i, ...);
						if type(arg4) == "number" then
							v = v or arg4;
						else
							v2 = if convert(arg4) == "Vector3" then v2 or arg4 else v2;
						end;
					end;
					theRegister.register(v, v2);
				end;
				slot2:connect(bulletHit.OnClientEvent, fn6);
			end;
			bulletFireSystem = instance:WaitForChild("KillMoney", 15);
			if bulletFireSystem then
				if bulletFireSystem:IsA("RemoteEvent") then
					local function fn6()
						if getSetting2("KillSoundEnabled") then
							theRegister.play(getSetting3("KillSoundSelect", "Call of Duty"), getSetting3("HitSoundVolume", 5));
						end;
						theRegister.marker("kill");
					end;
					slot2:connect(bulletFireSystem.OnClientEvent, fn6);
				end;
			end;
		end;
	end

	local function backpack(env, arg, arg2)
		local callback = env[1];
		local instance = env[2];
		local callback2 = env[3];
		return function()
			local tbl, tbl2, character2 = {}, {}, instance.Character;
			H:Wm(tbl2, 0, character2, instance:FindFirstChildOfClass("Backpack"));
			for k, v in callback(tbl2) do
				k = v and v:GetChildren() or {};
				for k2, v2 in callback(k) do
					if v2:IsA("Tool") then
						k2 = callback2(v2, v2, true);
						if k2 then
							tbl[#tbl + 1] = k2;
						end;
					end;
				end;
			end;
			return tbl;
		end;
	end

	local function queued(arg, arg2)
		return function(arg3)
			arg3:Abort(nil, true);
			arg3.queue = {};
			arg3.queued = {};
		end;
	end

	local function active(arg, arg2, env)
		local slot1 = env[1];
		return function()
			if slot1:active() then
				slot1:start();
			end;
			slot1:refresh();
		end;
	end

	local function childAdded(arg, env)
		local convert = env[1];
		local table = env[2];
		local theFolderConnections = env[3];
		local slot4 = env[4];
		return function(arg2)
			if not(arg2.Name:match(" Workspace$")) then
				return;
			end;
			local tbl = {arg2.ChildAdded, arg2.ChildRemoved};
			for k, v in convert(tbl) do
				table.insert(theFolderConnections.folderConnections, slot4:connect(v, function()
					theFolderConnections:queue(false);
				end));
			end;
		end;
	end

	local function dist(env, arg)
		local v = env[1];
		local thePlayer = env[2];
		local callback = env[3];
		local table = env[4];
		local slot5 = env[5];
		local convert = env[6];
		local callback2 = env[7];
		local convert2 = env[8];
		local getSetting = env[9];
		local callback3 = env[10];
		local slot11 = env[11];
		return function(player)
			local v2 = v.clock();
			if thePlayer.Player == player then
				if v2 - thePlayer.At < 0.25 then
					return thePlayer.List;
				end;
			end;
			local list = {};
			local function fn6(arg2, arg3, arg4, arg5, arg6)
				for k, v3 in callback(list) do
					if v3.Name == arg3 then
						return;
					end;
					if (v3.Wide or false) == (arg5 or false) then
						if (v3.Pos - arg2).Magnitude < (arg6 or 75) then
							return;
						end;
					end;
				end;
				table.insert(list, {Pos = arg2, Name = arg3, Live = arg4, Wide = arg5});
			end;
			local tbl, v3 = slot5[player], convert(player);
			local v4, v5, v6, v7 = v3 and callback2(v3) or nil, convert2(player);
			if v4 then
				if tbl then
					if tbl.DiedAt then
						if tbl.HintAt then
							if tbl.DiedAt >= tbl.HintAt then
								fn6(v4, "Base");
							end;
						else
							fn6(v4, "Base");
						end;
					end;
				end;
			end;
			if v5 then
				tbl = if v7 then v7 < 10 else not v7;
				fn6(v5, v6, tbl);
				if not tbl then
					fn6(v5, "Around " .. v6, false, true);
				end;
			end;
			if v4 then
				fn6(v4, "Base");
			end;
			if getSetting("TKStreamSweep", true) then
				v7, tbl, v6 = v5 or v4, {}, callback3();
				local children = v6 and v6:GetChildren() or {};
				for k, child in callback(children) do
					if child ~= v3 then
						k = callback2(child);
						if k then
							local insert, tbl2 = table.insert, {Pos = k};
							tbl2.Name = "Sweep " .. child.Name;
							insert(tbl, tbl2);
						end;
					end;
				end;
				for k, v8 in callback(slot11) do
					table.insert(tbl, {Pos = v8, Name = "Sweep Grid " .. k});
				end;
				for k, v8 in callback(tbl) do
					v8.Dist = v7 and (v8.Pos - v7).Magnitude or v8.Pos.Magnitude;
				end;
				table.sort(tbl, function(arg2, arg3)
					return arg2.Dist < arg3.Dist;
				end);
				for k, v8 in callback(tbl) do
					fn6(v8.Pos, v8.Name, false, true, 1400);
				end;
			end;
			thePlayer.Player = player;
			thePlayer.At = v2;
			thePlayer.List = list;
			return list;
		end;
	end

	local function clear(env, arg)
		local convert = env[1];
		local slot2 = env[2];
		local table = env[3];
		local slot4 = env[4];
		return function()
			for k, v in convert(slot2) do
				if k then
					if k.Parent then
						k.CanCollide = v;
					end;
				end;
			end;
			table.clear(slot2);
			slot4[5][slot4[4]] = 0;
		end;
	end

	local function isKeyDown(env)
		local slot1 = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local theFreecamSensitivity = env[4];
		local slot5 = env[5];
		local math = env[6];
		local slot7 = env[7];
		local vector3 = env[8];
		local vector32 = env[9];
		local theCFrame = env[10];
		return function(arg)
			if slot1[5][slot1[4]] then
				if not slot2[5][slot2[4]] then
					return;
				end;
			else
				return;
			end;
			local mouseDelta, n = slot3:GetMouseDelta(), (theFreecamSensitivity.FreecamSensitivity.Value or 5) * 0.002;
			slot5[5][slot5[4]] -= mouseDelta.X * n;
			slot7[5][slot7[4]] = math.clamp(slot7[5][slot7[4]] - mouseDelta.Y * n, -math.pi * 0.49, math.pi * 0.49);
			mouseDelta, n = vector3.Angles(0, slot5[5][slot5[4]], 0) * vector3.Angles(slot7[5][slot7[4]], 0, 0), vector32.zero;
			local lookVector, rightVector = mouseDelta.LookVector, mouseDelta.RightVector;
			n = if slot3:IsKeyDown(Enum.KeyCode.W) then n + lookVector else n;
			n = if slot3:IsKeyDown(Enum.KeyCode.S) then n - lookVector else n;
			n = if slot3:IsKeyDown(Enum.KeyCode.A) then n - rightVector else n;
			n = if slot3:IsKeyDown(Enum.KeyCode.D) then n + rightVector else n;
			n = if slot3:IsKeyDown(Enum.KeyCode.Space) then n + vector32.yAxis else n;
			n = if slot3:IsKeyDown(Enum.KeyCode.LeftControl) then n - vector32.yAxis else n;
			n = if slot3:IsKeyDown(Enum.KeyCode.E) then n + vector32.yAxis else n;
			n = if slot3:IsKeyDown(Enum.KeyCode.Q) then n - vector32.yAxis else n;
			lookVector = theFreecamSensitivity.FreecamSpeed.Value or 40;
			lookVector = if slot3:IsKeyDown(Enum.KeyCode.LeftShift) then lookVector * 2 else lookVector;
			lookVector, n = if slot3:IsKeyDown(Enum.KeyCode.LeftAlt) then lookVector * 0.3 else lookVector, if n.Magnitude > 0 then n.Unit else n;
			rightVector = slot2[5][slot2[4]].Position + n * lookVector * arg;
			slot2[5][slot2[4]].CFrame = vector3.new(rightVector) * mouseDelta;
			theCFrame.CFrame = slot2[5][slot2[4]].CFrame;
		end;
	end

	local function died(arg, env, arg2, arg3)
		local task = env[1];
		local slot2 = env[2];
		local callback = env[3];
		local slot4 = env[4];
		return function(arg4)
			task.spawn(function()
				local humanoid2 = arg4:WaitForChild("Humanoid", 10);
				if not(humanoid2) then
					return;
				end;
				local health2 = humanoid2.Health;
				slot2:connect(humanoid2.HealthChanged, function(arg5)
					local n = health2 - arg5;
					health2 = arg5;
					if n >= 0.5 then
						callback(n, arg5);
					end;
				end);
				slot2:connect(humanoid2.Died, slot4);
			end);
		end;
	end

	local function toggleOn()
		return function(arg, arg2)
			if arg:_toggleOn(arg2) then
				if not(arg.queued[arg2]) then
					arg.queued[arg2] = true;
					arg.queue[#arg.queue + 1] = arg2;
				end;
			end;
		end;
	end

	local function aimOffset(arg, env)
		local theAlive = env[1];
		local theIsTargeting = env[2];
		local callback = env[3];
		local convert = env[4];
		local convert2 = env[5];
		local theSilentBallistics = env[6];
		local theSolve = env[7];
		local theSilentLead = env[8];
		return function(arg2)
			if theAlive.alive then
				if theIsTargeting.Enabled then
					if not(theIsTargeting.IsTargeting) then
						return nil;
					end;
				else
					return nil;
				end;
			else
				return nil;
			end;
			local target = theIsTargeting.Target;
			if callback(target) ~= "Instance" then
				return nil;
			elseif target:IsA("BasePart") then
				if not(target.Parent) then
					return nil;
				end;
			else
				return nil;
			end;
			if theAlive:isLoadingTarget(target) then
				return nil;
			end;
			if convert(target) then
				target = convert2(target);
				if callback(target) ~= "Instance" then
					return nil;
				elseif target:IsA("BasePart") then
					if not(target.Parent) then
						return nil;
					end;
				else
					return nil;
				end;
			else
			end;
			local position2 = target.Position;
			local v = if theIsTargeting.AimOffset then if theIsTargeting.AimOffsetPart == target then target.CFrame:PointToWorldSpace(theIsTargeting.AimOffset) else position2 else position2;
			if theSilentBallistics.SilentBallistics then
				if theSilentBallistics.SilentBallistics.Value then
					local v2 = theSolve.Solve(target, arg2, theSilentLead.SilentLead and theSilentLead.SilentLead.Value or 0);
					if v2 then
						return v2 + (v - position2);
					end;
				end;
			end;
			return v;
		end;
	end

	local function fn6(env2, arg, env, arg2)
		local slot1 = env[1];
		return function(arg3, arg4)
			local v = arg3[13];
			for i = 1, arg4, 2 do
				for i2 = 1, 32, 4 do
					i = i2 - 1;
					local v2, n = env2:Km(slot1, i), i2 + 1 - 1;
					local v3, n2 = env2:Km(slot1, n), i2 + 2 - 1;
					local v4, n3 = env2:Km(slot1, n2), i2 + 3 - 1;
					local v5, n4, n5, n6 = env2:Km(slot1, n3), arg3[v2], arg3[v3], arg3[v4];
					i2 = arg3[v5];
					n4 = (n4 + n5) % 4294967296;
					n = callback(i2, n4);
					i2 = callback3(callback2(n, 16), (callback4(n, 16))) % 4294967296;
					n6 = (n6 + i2) % 4294967296;
					n = callback(n5, n6);
					n5 = callback3(callback2(n, 12), (callback4(n, 20))) % 4294967296;
					n4 = callback5(n4 + n5, 4294967295);
					n = callback(i2, n4);
					i2 = callback3(callback2(n, 8), (callback4(n, 24))) % 4294967296;
					n6 = (n6 + i2) % 4294967296;
					n = callback(n5, n6);
					n5 = callback3(callback2(n, 7), (callback4(n, 25))) % 4294967296;
					arg3[v2] = n4;
					arg3[v3] = n5;
					arg3[v4] = n6;
					arg3[v5] = i2;
				end;
			end;
		end;
	end

	local function objects(arg, env, arg2, arg3)
		local theObjects = env[1];
		local convert = env[2];
		return function(arg4)
			local v = theObjects.objects[arg4];
			if v then
				for k, v2 in convert(v) do
					pcall(function()
						v2:Remove();
					end);
				end;
				theObjects.objects[arg4] = nil;
			end;
		end;
	end

	local function allTycoons(env2, env)
		local convert = env[1];
		local theAllTycoons = env[2];
		local slot3 = env[3];
		return function(arg)
			local v = convert2(theAllTycoons.allTycoons());
			for k, v2 in convert(env2:Zm(v)) do
				if theAllTycoons.owner(v2) == slot3 then
					return v2;
				end;
			end;
		end;
	end

	local function applied(arg, env, arg2)
		local theCamera = env[1];
		local convert = env[2];
		local callback = env[3];
		return function()
			local camera = theCamera.Camera;
			if not(camera) then
				return;
			end;
			local v = convert(theCamera.Base);
			theCamera.Applied = v;
			callback(camera, v);
		end;
	end

	local function best(env2, arg, arg2, env, arg3, arg4)
		local theSpendCache = env[1];
		local v = env[2];
		local slot3 = env[3];
		local convert = env[4];
		local callback = env[5];
		local convert2 = env[6];
		return function(arg5)
			local v2 = theSpendCache.spendCache[arg5];
			if v2 then
				if v.clock() - v2.at < 3 then
					return v2.best, v2.cheapest;
				end;
			end;
			v2 = slot3[arg5];
			local folder, remote2 = v2.folder, v2.remote;
			v2 = convert3(callback(folder, remote2 == "UAV"));
			folder, remote2 = nil;
			for k, v3 in convert(env2:Zm(v2)) do
				if v3.cost > 0 then
					folder, remote2 = folder or v3, if convert2(v3.resource) >= v3.cost then v3 else remote2;
				else
				end;
			end;
			local spendCache, tbl = theSpendCache.spendCache, {};
			tbl.at, tbl.best, tbl.cheapest, spendCache[arg5] = v.clock(), remote2, folder, tbl;
			return remote2, folder;
		end;
	end

	local function origin(arg, env, arg2)
		local theAlive = env[1];
		local theIsTargeting = env[2];
		local theSilentSecondary = env[3];
		local theArtilleryEnabled = env[4];
		local callback = env[5];
		local convert = env[6];
		local convert2 = env[7];
		local convert3 = env[8];
		local callback2 = env[9];
		local math = env[10];
		local vector3 = env[11];
		return function(arg3)
			if theAlive.alive then
				if theIsTargeting.Enabled then
					if not(theIsTargeting.IsTargeting) then
						return;
					end;
				else
					return;
				end;
			else
				return;
			end;
			if type(arg3) ~= "table" then
				return;
			elseif arg3.Owner ~= nil then
				return;
			end;
			if theSilentSecondary.SilentSecondary then
				if not(theSilentSecondary.SilentSecondary.Value) then
					if theArtilleryEnabled.ArtilleryEnabled() then
						if not(theArtilleryEnabled.IsArtillery(arg3.Settings, arg3.RocketName, arg3.Vehicle, arg3.Weapon)) then
							return;
						end;
					else
						return;
					end;
				end;
			end;
			local weapon = arg3.Weapon;
			if callback(weapon) ~= "Instance" then
				return;
			elseif type(arg3.Settings) ~= "table" then
				return;
			end;
			local flag = weapon:FindFirstChild("Seeker") ~= nil;
			if callback(arg3.Origin) ~= "Vector3" then
				return;
			end;
			local target = arg3.Target;
			if flag then
				if callback(target) == "Instance" then
					if target.Parent then
						return;
					end;
				end;
			end;
			target = theIsTargeting.Target;
			if callback(target) ~= "Instance" then
				return;
			elseif target:IsA("BasePart") then
				if not(target.Parent) then
					return;
				end;
			else
				return;
			end;
			if theAlive:isLoadingTarget(target) then
				return;
			end;
			local position2 = convert(target);
			local target2 = position2 and convert2(position2) or convert3(target);
			if callback(target2) ~= "Instance" then
				return;
			elseif target2:IsA("BasePart") then
				if not(target2.Parent) then
					return;
				end;
			else
				return;
			end;
			if callback(arg3.Vehicle) == "Instance" then
				if target2:IsDescendantOf(arg3.Vehicle) then
					return;
				end;
			end;
			position2 = target2.Position;
			if flag then
				target = position2 - arg3.Origin;
				if target.Magnitude < 1.0E-6 then
					return;
				end;
				arg3.Target = target2;
				arg3.Direction = target.Unit;
				return;
			end;
			flag = arg3.Settings;
			local function fn7(arg4)
				if callback(arg4) == "Vector3" then
					return arg4.Magnitude;
				end;
				return callback2(arg4);
			end;
			local v = fn7(arg3.Velocity) or fn7(flag.velocity) or callback2(flag.Speed) or callback2(flag.RocketSpeed) or callback2(flag.StartSpeed) or callback2(flag.MaxSpeed);
			if not v or v <= 1 then
				target = position2 - arg3.Origin;
				if target.Magnitude < 1.0E-6 then
					return;
				end;
				arg3.Direction = target.Unit;
				return;
			end;
			local n, v2 = callback2(flag.Acceleration) or 0;
			if flag.ManualAcceleration == true then
				n = 0;
				v2 = n;
			else
				v2 = n;
			end;
			local huge2 = fn7(flag.MotionMaxSpeed) or fn7(flag.MaxVelocity) or math.huge;
			local function fn8(arg4)
				if v2 <= 0 then
					return arg4 / v;
				end;
				local huge3 = huge2 < math.huge and math.max(0, (huge2 - v) / v2) or math.huge;
				local n2 = v * huge3 + 0.5 * v2 * huge3 * huge3;
				if arg4 <= n2 then
					local n3 = -v + math.sqrt(v * v + 2 * v2 * arg4);
					return n3 / v2;
				end;
				return huge3 + (arg4 - n2) / huge2;
			end;
			fn7, target = callback(flag.gravity) == "Vector3" and flag.gravity or vector3.zero, theArtilleryEnabled and theArtilleryEnabled.PartVelocity and theArtilleryEnabled.PartVelocity(target2) or target2.AssemblyLinearVelocity;
			if fn7.Y < 0 then
				if theArtilleryEnabled.ArtilleryEnabled() then
					if theArtilleryEnabled.IsArtillery(flag, arg3.RocketName, arg3.Vehicle, weapon) then
						target2 = theArtilleryEnabled.HighArc(arg3.Origin, position2, target, v, -fn7.Y, v2, huge2, false, flag.Distance);
						if target2 then
							arg3.Direction = target2;
							return;
						end;
					end;
				end;
			end;
			target2 = position2;
			for i = 1, 4, 1 do
				weapon = fn8((target2 - arg3.Origin).Magnitude);
				target2 = position2 + target * weapon - fn7 * (0.5 * weapon * weapon);
			end;
			fn7 = target2 - arg3.Origin;
			if fn7.Magnitude < 1.0E-6 then
				return;
			end;
			arg3.Direction = fn7.Unit;
		end;
	end

	local function space(arg, env, arg2)
		local thePlane = env[1];
		return function(object)
			local flag = object.Parent ~= nil and (object.Parent.Name == thePlane.Plane.space or object.Parent.Name == thePlane.Boat.space);
			return flag;
		end;
	end

	local function fn7(arg, env, arg2, arg3)
		local slot1 = env[1];
		local slot2 = env[2];
		return function(arg4)
			slot1[arg4] = slot2;
		end;
	end

	local function cameraMaxZoomDistance(env)
		local theCameraMode = env[1];
		local theMouseBehavior = env[2];
		return function()
			theCameraMode.CameraMode = Enum.CameraMode.Classic;
			theCameraMode.CameraMinZoomDistance = 0.5;
			theCameraMode.CameraMaxZoomDistance = 128;
			theMouseBehavior.MouseBehavior = Enum.MouseBehavior.Default;
		end;
	end

	local function fn8(arg, env, arg2, arg3)
		local slot1 = env[1];
		return function(arg4)
			local v = slot1[arg4];
			return v ~= nil and v.Value == true;
		end;
	end

	local function operations(arg, env, arg2, arg3)
		local callback = env[1];
		return function(arg4)
			local op = callback().Op;
			local ok, result = pcall(function()
				return op.Operations:Get();
			end);
			return ok and type(result) == "table" and result[arg4] or nil;
		end;
	end

	local function magnitude(env, arg, arg2)
		local callback = env[1];
		local callback2 = env[2];
		local convert = env[3];
		local player = env[4];
		local vector3 = env[5];
		local callback3 = env[6];
		local math = env[7];
		local theSilentMagicRange = env[8];
		local theOutOfRange = env[9];
		local callback4 = env[10];
		return function(camera, arg3, arg4, object)
			local v = callback();
			if not(v) then
				return nil;
			end;
			if type(camera) ~= "table" then
				return nil;
			elseif#camera == 0 then
				return nil;
			elseif callback2(arg3) ~= "Instance" then
				return nil;
			elseif callback2(arg4) ~= "Vector3" then
				return nil;
			end;
			camera = convert(arg3);
			if camera then
				if not(object) then
					return nil;
				end;
			else
				return nil;
			end;
			object = player.Character;
			local humanoidRootPart = object and (object:FindFirstChild("HumanoidRootPart"));
			object = humanoidRootPart and humanoidRootPart.AssemblyLinearVelocity or vector3.zero;
			local n, huge2 = arg4 + object * 0.035, callback3(arg3:GetAttribute("Distance")) or callback3(camera.Distance) or math.huge;
			if (v.Position - n).Magnitude > huge2 then
				if not(theSilentMagicRange.SilentMagicRange and theSilentMagicRange.SilentMagicRange.Value) then
					theOutOfRange.outOfRange = theOutOfRange.outOfRange + 1;
					return nil;
				end;
			end;
			humanoidRootPart = {FireRate = camera.FireRate, BSpeed = camera.BSpeed, Magnitude = camera.Magnitude, Distance = camera.Distance, MaxSpread = camera.MaxSpread, MaxRecoilPower = camera.MaxRecoilPower, Mode = camera.Mode};
			local v2, v3 = callback4(arg3, v, n, humanoidRootPart);
			if not(v2) then
				return nil;
			end;
			return {target = v, packed = v2, unit = v3, settings = camera, range = huge2, velocity = object, origin = n};
		end;
	end

	local function rpgBusy(arg, arg2, env, arg3, arg4)
		local task = env[2];
		local theOwned = env[3];
		local v = env[4];
		local player = env[1];
		local callback = env[5];
		return function()
			local function fn9(object)
				local character2 = player.Character;
				local humanoid2 = character2 and (character2:FindFirstChildOfClass("Humanoid"));
				if object and humanoid2 then
					if object.Parent ~= character2 then
						pcall(function()
							humanoid2:EquipTool(object);
						end);
						task.wait(0.12);
					end;
				end;
				return character2 and character2:FindFirstChild("RPG") or object;
			end;
			local rpg = theOwned.owned("RPG");
			if rpg then
				return (fn9(rpg));
			end;
			if theOwned.rpgBusy then
				local n = v.clock() + 3;
				while true do
					task.wait(0.05);
					rpg = theOwned.owned("RPG");
					local flag = rpg or not theOwned.rpgBusy or v.clock() >= n;
					if flag then
						break;
					end;
				end;
				return rpg;
			end;
			theOwned.rpgBusy = true;
			local ok, result = pcall(function()
				local v2, v3, rpg2 = callback();
				if not(rpg2) then
					return nil;
				end;
				for i = 1, 3, 1 do
					rpg2 = theOwned.owned("RPG");
					if rpg2 then
						return fn9(rpg2);
					end;
					i = theOwned.findGiver("RPG");
					if i then
						theOwned.takeFromGiver(i, v3 and v3.CFrame);
					end;
					task.wait(0.08);
				end;
				rpg2 = theOwned.owned;
				return rpg2("RPG");
			end);
			theOwned.rpgBusy = false;
			return ok and result or nil;
		end;
	end

	local function jSON(arg, arg2, arg3, arg4)
		return function(arg5)
			arg5.gameId = game.PlaceId;
			if type(writefile) == "function" then
				pcall(function()
					writefile("Servers.JSON", arg[1]:JSONEncode(arg5));
				end);
			end;
		end;
	end

	local function defer(env, arg, arg2)
		local slot1 = env[1];
		local task = env[2];
		local slot3 = env[3];
		return function(arg3)
			slot1[5][slot1[4]] = false;
			task.defer(slot3, arg3);
		end;
	end

	local function fn9(env, arg)
		local math = env[1];
		local table = env[2];
		local slot3 = env[3];
		return function(arg2, arg3, arg4)
			while true do
				local flag = #arg2 > 1 and math.abs(arg2[#arg2]) < 1.0E-12;
				if not flag then
					break;
				end;
				table.remove(arg2);
			end;
			if#arg2 == 1 then
				return {};
			end;
			if#arg2 == 2 then
				local n = -arg2[1] / arg2[2];
				return n >= arg3 and n <= arg4 and {n} or {};
			end;
			local tbl = {};
			for i = 2, #arg2, 1 do
				tbl[i - 1] = (i - 1) * arg2[i];
			end;
			local v = slot3[5][slot3[4]](tbl, arg3, arg4);
			table.insert(v, 1, arg3);
			table.insert(v, arg4);
			local function fn10(arg5)
				local n = arg2[#arg2];
				for i = #arg2 - 1, 1, -1 do
					n = n * arg5 + arg2[i];
				end;
				return n;
			end;
			arg3, tbl = {}, #v - 1;
			for i = 1, tbl, 1 do
				local v2, v3 = v[i], v[i + 1];
				local v4, v5 = fn10(v2), fn10(v3);
				if math.abs(v4) < 1.0E-7 then
					table.insert(arg3, v2);
				end;
				if v4 * v5 < 0 then
					for i2 = 1, 40, 1 do
						i2 = (v2 + v3) * 0.5;
						i = fn10(i2);
						if v4 * i <= 0 then
							v3 = i2;
						else
							v2, v4 = i2, i;
						end;
					end;
					table.insert(arg3, (v2 + v3) * 0.5);
				end;
			end;
			if math.abs((fn10(arg4))) < 1.0E-7 then
				table.insert(arg3, arg4);
			end;
			return arg3;
		end;
	end

	local function fn10(arg, env)
		local slot1 = env[1];
		return function(arg2, arg3)
			local v = slot1[arg2];
			if v then
				if v.Value ~= nil then
					return v.Value;
				end;
			end;
			return arg3;
		end;
	end

	local function mouseHeld(env, arg)
		local theMouseHeld = env[1];
		return function(arg2)
			if arg2.UserInputType == Enum.UserInputType.MouseButton1 then
				theMouseHeld.mouseHeld = true;
			end;
		end;
	end

	local function nuke(env, arg)
		local theBusy = env[1];
		local theNukeLaunchBase = env[2];
		local textLabel = env[3];
		local callback = env[4];
		local callback2 = env[5];
		local string = env[6];
		local math = env[7];
		local callback3 = env[8];
		local theNukeLaunchDropShield = env[9];
		local getSetting = env[10];
		local callback4 = env[11];
		local getSetting2 = env[12];
		local convert = env[13];
		return function()
			if theBusy.busy then
				return false;
			end;
			local value2 = theNukeLaunchBase.NukeLaunchBase and theNukeLaunchBase.NukeLaunchBase.Value;
			local match = type(value2) == "string" and value2:match("^(%S+)");
			if not(match) then
				textLabel:SetText("Nuke: Pick a base");
				return false;
			end;
			value2 = callback();
			if not value2 then
				textLabel:SetText("Nuke: Claim a base first");
				return false;
			end;
			if value2:GetAttribute("MissileLaunching") == true then
				textLabel:SetText("Nuke: Already launching");
				return false;
			end;
			local flag = callback2();
			if flag > 0 then
				textLabel:SetText(string.format("Nuke: Cooldown %dm %ds", flag // 60, math.floor(flag % 60)));
				return false;
			end;
			flag = callback3();
			if flag < 200 then
				textLabel:SetText("Nuke: Need 200 munitions (have " .. flag .. ")");
				return false;
			end;
			flag = theNukeLaunchDropShield.NukeLaunchDropShield and theNukeLaunchDropShield.NukeLaunchDropShield.Value == true;
			if value2:GetAttribute("ShieldActive") == true then
				if not flag then
					textLabel:SetText("Nuke: Your shield is up");
					return false;
				end;
			end;
			value2 = getSetting("MissileSiloService");
			if not value2 then
				textLabel:SetText("Nuke: Unavailable");
				return false;
			end;
			theBusy.busy = true;
			local v, v2 = callback4(value2:LaunchStrike(match, flag), 10);
			theBusy.busy = false;
			if v then
				if v2 ~= false then
					textLabel:SetText("Nuke: Launched at " .. match);
					getSetting2("Nuke", "Launched at " .. match, 5, nil, "success");
					return true;
				end;
			end;
			textLabel:SetText("Nuke: Refused (" .. convert(v and v2 or v2) .. ")");
			return false;
		end;
	end

	local function shield(env2, env, arg, arg2)
		local v = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local instance = env[4];
		local callback = env[5];
		local table = env[6];
		return function()
			local tycoon2 = v.clock();
			if tycoon2 - slot2[5][slot2[4]] < 3 then
				local v2 = slot3[5][slot3[4]];
				return v2;
			end;
			slot2[5][slot2[4]] = tycoon2;
			slot3[5][slot3[4]] = {};
			tycoon2 = instance:FindFirstChild("Tycoon");
			local tycoons = tycoon2 and (tycoon2:FindFirstChild("Tycoons"));
			if not(tycoons) then
				tycoon2 = slot3[5][slot3[4]];
				return tycoon2;
			end;
			tycoon2 = callback2(tycoons:GetChildren());
			for k, v2 in callback(env2:Zm(tycoon2)) do
				k = v2:FindFirstChild("Essentials");
				tycoons = k and (k:FindFirstChild("Shield"));
				k = tycoons and (tycoons:FindFirstChild("Dome"));
				if k then
					if k:IsA("BasePart") then
						if k:GetAttribute("Active") ~= false then
							if k:GetAttribute("Broken") ~= true then
								local attribute = k:GetAttribute("Health");
								if attribute then
									if attribute > 0 then
										table.insert(slot3[5][slot3[4]], k);
									end;
								else
									table.insert(slot3[5][slot3[4]], k);
								end;
							end;
						end;
					end;
				end;
				k = v2:FindFirstChild("PurchasedObjects");
				local baseShield, tbl = k and (k:FindFirstChild("Base Shield")), {};
				if baseShield then
					table.insert(tbl, baseShield);
					v2 = callback2(baseShield:GetChildren());
					for k2, v3 in callback(env2:Zm(v2)) do
						if v3:IsA("Model") then
							if v3.Name == "Base Shield" then
								table.insert(tbl, v3);
							end;
						end;
					end;
				end;
				for k2, v3 in callback(tbl) do
					k2, k, v2 = v3:FindFirstChild("Shield") or v3:FindFirstChild("Shield", true), v3:FindFirstChild("Health") or v3:FindFirstChild("Health", true), v3:FindFirstChild("Broken") or v3:FindFirstChild("Broken", true);
					baseShield = k and (k:IsA("NumberValue") or k:IsA("IntValue")) and k.Value <= 0 or v2 and v2:IsA("BoolValue") and v2.Value;
					if k2 then
						if k2:IsA("BasePart") then
							if not baseShield then
								table.insert(slot3[5][slot3[4]], k2);
							end;
						end;
					end;
				end;
			end;
			tycoons = slot3[5][slot3[4]];
			return tycoons;
		end;
	end

	local function currentCamera()
		return function(arg)
			return arg.CurrentCamera;
		end;
	end

	local function collectiblesInventory(arg, env, arg2)
		local theController = env[1];
		return function(arg3)
			local v = theController.controller();
			local collectiblesInventory2 = v and v.CollectiblesInventory;
			return collectiblesInventory2 and collectiblesInventory2[arg3];
		end;
	end

	local function fire(env)
		local v = env[1];
		local slot2 = env[2];
		local getSetting = env[3];
		local convert = env[4];
		return function(arg)
			if v.clock() - (slot2[arg] or 0) < 1 then
				return;
			end;
			slot2[arg] = v.clock();
			local firesignal_ = getSetting("firesignal");
			if type(firesignal_) == "function" then
				pcall(firesignal_, arg.Activated);
				return;
			end;
			firesignal_ = getSetting("getconnections");
			if type(firesignal_) == "function" then
				local activated2 = arg.Activated;
				for k, v2 in convert(firesignal_(activated2)) do
					pcall(function()
						v2:Fire();
					end);
				end;
			end;
		end;
	end

	local function fireRate(arg, arg2, env, arg3, arg4)
		local convert = env[1];
		local string = env[2];
		local convert2 = env[3];
		return function(object, weapon, arg5)
			if convert(object) == "Instance" then
				if object.Parent then
					if not(type(weapon) == "table") then
						return nil;
					end;
				else
					return nil;
				end;
			else
				return nil;
			end;
			local smokePart = object:FindFirstChild("SmokePart", true) or object:FindFirstChild("SmokePart1", true);
			if smokePart then
				if not(smokePart:IsA("BasePart")) then
					return nil;
				end;
			else
				return nil;
			end;
			local v, n = string.lower(object.Name), convert2(weapon.FireRate) or 1;
			n = if string.find(v, "machine", 1, true) or string.find(v, "minigun", 1, true) then n + 1000000 else if string.find(v, "coax", 1, true) then n + 1000000 else if string.find(v, "12.7", 1, true) then n + 1000000 else if string.find(v, "7.62", 1, true) then n + 1000000 else if string.find(v, "50 cal", 1, true) then n + 1000000 else if string.match(v, "^mg") then n + 1000000 else n;
			n = if string.find(v, "125", 1, true) then n - 100000 else if string.find(v, "120", 1, true) then n - 100000 else if string.find(v, "cannon", 1, true) then n - 100000 else if string.find(v, "main gun", 1, true) then n - 100000 else n;
			return if object == arg5 then n + 10 else n, smokePart;
		end;
	end

	local function material(env)
		local callback = env[1];
		local getSetting = env[2];
		local vector3 = env[3];
		local v = env[4];
		local convert = env[5];
		return function(arg)
			local str = arg == "Arms" and "WC_Arms" or "WC_Gun";
			if not(callback(str)) then
				return nil;
			end;
			arg = getSetting(str .. "Color", vector3.new(1, 1, 1));
			arg = if callback(str .. "Rainbow") then vector3.fromHSV(v.clock() * 0.2 % 1, 0.85, 1) else arg;
			local tbl = {style = getSetting(str .. "Style", "Material"), material = Enum.Material[getSetting(str .. "Material", "ForceField")] or Enum.Material.ForceField, color = arg, transparency = convert(getSetting(str .. "Transparency", 0.4)) or 0.4};
			return tbl;
		end;
	end

	local function applySettings(arg, arg2, env)
		local instance = env[1];
		local callback = env[2];
		local callback2 = env[3];
		local convert = env[4];
		return function(arg3)
			local tbl, character2, backpack2, v = {}, instance.Character, instance:FindFirstChildOfClass("Backpack"), callback();
			if v then
				local tbl2 = {character2 or false, backpack2 or false};
				for k, v2 in callback2(tbl2) do
					if v2 then
						for k2, child in callback2(v2:GetChildren()) do
							k2 = child:IsA("Tool") and arg3:config(child.Name);
							if k2 then
								if not(tbl[k2]) then
									tbl[k2] = true;
									arg3:applySettings(k2, true);
								end;
							end;
						end;
					end;
				end;
			end;
			for k, config in convert(arg3.configs) do
				if config then
					if not(tbl[config]) then
						arg3:applySettings(config, false);
					end;
				end;
			end;
		end;
	end

	local function targetPart(env, arg)
		local theTargetPart = env[1];
		local slot2 = env[2];
		local theAimbotPart = env[3];
		local slot4 = env[4];
		return function()
			if theTargetPart.Enabled then
				if theTargetPart.TargetPart then
					if theTargetPart.TargetPart.Parent then
						local targetPart2 = theTargetPart.TargetPart;
						if not(slot2:isLoadingTarget(targetPart2)) then
							local target = theTargetPart.Target;
							return target, theTargetPart.TargetPart;
						end;
					end;
				end;
			end;
			local aimbotPart = theAimbotPart.AimbotPart or theAimbotPart.SilentPart;
			if aimbotPart then
				if aimbotPart.Parent then
					if not(slot2:isLoadingTarget(aimbotPart)) then
						local parent2 = aimbotPart.Parent;
						return slot4:GetPlayerFromCharacter(parent2), aimbotPart;
					end;
				end;
			end;
			return nil, nil;
		end;
	end

	local function getPlayerFromCharacter(env2, arg, env, arg2, arg3)
		local math = env[1];
		local player = env[3];
		local slot4 = env[4];
		local vector3 = env[5];
		local instance = env[6];
		local thePlayers = env[7];
		local callback = env[10];
		local convert3 = env[20];
		local callback3 = env[21];
		local callback4 = env[22];
		local string = env[23];
		local theFilterDescendantsInstances = env[24];
		local slot25 = env[25];
		local slot26 = env[26];
		local callback5 = env[27];
		local callback6 = env[28];
		local callback7 = env[29];
		local callback8 = env[30];
		local convert = env[2];
		local slot8 = env[8];
		local slot9 = env[9];
		local slot11 = env[11];
		local slot12 = env[12];
		local slot13 = env[13];
		local callback2 = env[14];
		local slot15 = env[15];
		local table = env[16];
		local slot17 = env[17];
		local convert2 = env[18];
		local instance2 = env[19];
		return function(instance3, arg4, arg5, arg6, arg7, arg8, arg9, player2, arg10, arg11)
			local v, v2;
			local v3 = instance3;
			local str = player2 or "Crosshair";
			local huge2 = math.huge;
			local function fn11(arg12, arg13, arg14, humanoid, arg15)
				local v4 = if str == "Distance" then arg14 or math.huge else if str == "Low Health" then humanoid and math.max(humanoid.Health, 0) or 10000 else if str == "Best Bone" then-convert(arg12) * 100000 + (arg13 or 0) else arg13 or math.huge;
				if v4 < huge2 then
					huge2, v, v2 = v4, arg12, arg15;
					if str == "Crosshair" then
						v3 = arg13;
					end;
					return true;
				end;
				return false;
			end;
			arg9 = arg9 or {Players = true, Vehicles = true, APCs = true, Drones = true};
			local flag, flag2, flag3, flag4 = arg9.Players and true or false, arg9.Vehicles and true or false, arg9.APCs and true or false, arg9.Drones and true or false;
			if flag then
			elseif flag2 then
			elseif flag3 then
			elseif flag4 then
			else
				return nil;
			end;
			local name2, position2, v4, gameSystems, tbl = player.Name, slot4[5][slot4[4]].CFrame.Position, vector3.new(arg7.X, arg7.Y), instance:FindFirstChild("Game Systems"), {};
			if flag and flag2 then
				instance3 = thePlayers.players;
				arg7 = #instance3;
				for i = 1, arg7, 1 do
					player2 = instance3[i];
					if player2 ~= player then
						i = player2.Character;
						local humanoid2 = i and (i:FindFirstChild("Humanoid"));
						if humanoid2 then
							if humanoid2.SeatPart then
								if humanoid2.Sit then
									tbl[player2] = true;
								end;
							end;
						end;
					end;
				end;
			end;
			if (flag2 or flag3 or flag4) and gameSystems then
				player2 = {};
				if flag2 or flag3 then
					player2.Cars = {gameSystems:FindFirstChild("Vehicle Workspace"), gameSystems:FindFirstChild("Hovercraft Workspace")};
					player2.Tanks = {gameSystems:FindFirstChild("Tank Workspace")};
					player2.Helicopters = {gameSystems:FindFirstChild("Helicopter Workspace")};
					player2.Planes = {gameSystems:FindFirstChild("Plane Workspace"), gameSystems:FindFirstChild("Gunship Workspace")};
					player2.Boats = {gameSystems:FindFirstChild("Boat Workspace"), gameSystems:FindFirstChild("Submarine Workspace")};
				end;
				if flag4 then
					player2.Drones = {gameSystems:FindFirstChild("Drone Workspace")};
				end;
				local function fn12(instance4)
					local engine = slot8[instance4];
					if engine then
						if engine.Parent then
							return engine;
						end;
					end;
					engine = instance4:FindFirstChild("Engine");
					local primaryPart;
					if engine and (engine:IsA("BasePart")) then
						primaryPart = engine;
					else
						if engine and engine.PrimaryPart then
							primaryPart = engine.PrimaryPart;
						else
							local primaryPart2 = instance4.PrimaryPart;
							primaryPart = if primaryPart2 then if slot9[primaryPart2.Name] then primaryPart else primaryPart2 else primaryPart;
						end;
					end;
					if primaryPart then
					else
						for k, v5 in callback(slot11) do
							engine = instance4:FindFirstChild(v5);
							if engine then
								v5 = callback9(engine:GetChildren());
								for k2, v6 in callback(env2:Zm(v5)) do
									if v6:IsA("BasePart") then
										if not(slot9[v6.Name]) then
											primaryPart = v6;
											break;
										end;
									end;
								end;
							else
							end;
							if primaryPart then
								break;
							end;
						end;
					end;
					if primaryPart then
					else
						engine = callback9(instance4:GetDescendants());
						for k, v5 in callback(env2:Zm(engine)) do
							if v5:IsA("BasePart") then
								if not(slot9[v5.Name]) then
									primaryPart = v5;
									break;
								end;
							end;
						end;
					end;
					if primaryPart then
						slot8[instance4] = primaryPart;
					end;
					return primaryPart;
				end;
				instance3 = player.Team and player.Team.Name or nil;
				local function fn13(instance5)
					local tbl2 = slot12[instance5];
					if tbl2 ~= nil then
						return tbl2;
					end;
					local isStringValue, playerFromCharacter = slot13[instance5], callback2();
					if isStringValue then
						if playerFromCharacter < isStringValue then
							return nil;
						end;
					end;
					slot13[instance5] = playerFromCharacter + 2;
					tbl2 = {};
					for k, v5 in callback(slot15) do
						k = instance5:GetAttribute(v5);
						if k ~= nil then
							table.insert(tbl2, k);
						end;
					end;
					for k, v5 in callback(slot17) do
						k = instance5:FindFirstChild(v5);
						if k then
							if k:IsA("ObjectValue") then
								table.insert(tbl2, k.Value);
							end;
						end;
						isStringValue = k and (k:IsA("StringValue") or k:IsA("IntValue") or k:IsA("NumberValue"));
						if isStringValue then
							table.insert(tbl2, k.Value);
						end;
					end;
					isStringValue = nil;
					for k, v5 in callback(tbl2) do
						if convert2(v5) == "Instance" then
							if v5:IsA("Player") then
								isStringValue = v5;
								break;
							end;
							playerFromCharacter = instance2:GetPlayerFromCharacter(v5);
							if playerFromCharacter then
								isStringValue = playerFromCharacter;
								break;
							end;
						elseif type(v5) == "number" then
							local ok, result = pcall(function()
								return instance2:GetPlayerByUserId(v5);
							end);
							if ok then
								if result then
									isStringValue = result;
									break;
								end;
							end;
						elseif type(v5) == "string" and v5 ~= "" then
							k = instance2:FindFirstChild(v5);
							if k then
								isStringValue = k;
								break;
							end;
						end;
					end;
					if isStringValue then
					else
						playerFromCharacter = callback9(instance5:GetDescendants());
						for k, v5 in callback(env2:Zm(playerFromCharacter)) do
							if v5:IsA("VehicleSeat") or v5:IsA("Seat") then
								tbl2 = v5.Occupant;
								k = tbl2 and instance2:GetPlayerFromCharacter(tbl2.Parent);
								if k then
									isStringValue = k;
									break;
								end;
							end;
						end;
					end;
					slot12[instance5] = isStringValue;
					return isStringValue;
				end;
				local vehicleSeatCache, v5 = thePlayers.vehicleSeatCache;
				if vehicleSeatCache then
					v5 = vehicleSeatCache;
				else
					local v6, tbl2 = setmetatable, {__mode = "k"};
					vehicleSeatCache = v6({}, tbl2);
					thePlayers.vehicleSeatCache = vehicleSeatCache;
					v5 = vehicleSeatCache;
				end;
				local function fn14(arg12)
					local tbl2 = v5[arg12];
					local v6 = if tbl2 then#tbl2 == 0 and callback2() > (tbl2.retryAt or 0) else not tbl2;
					if v6 then
						tbl2 = {retryAt = callback2() + 2};
						for k, descendant in callback(arg12:GetDescendants()) do
							if descendant:IsA("VehicleSeat") then
								tbl2[#tbl2 + 1] = descendant;
							elseif descendant:IsA("Seat") then
								tbl2[#tbl2 + 1] = descendant;
							end;
						end;
						v5[arg12] = tbl2;
						else
						end;
						arg12 = #tbl2;
						for i = 1, arg12, 1 do
							v6 = tbl2[i];
							i = v6.Parent and v6.Occupant;
							local playerFromCharacter = i and instance2:GetPlayerFromCharacter(i.Parent);
							if playerFromCharacter then
								return playerFromCharacter;
							end;
						end;
						return nil;
					end;
					for k, v6 in convert3(player2) do
						for k2, v7 in callback(v6) do
							if v7 then
								arg7 = callback9(v7:GetChildren());
								for k3, v8 in callback(env2:Zm(arg7)) do
									if v8:IsA("Model") then
										k2, k3 = v8:GetAttribute("Owner"), v8:GetAttribute("Team");
										local flag5, v9, flag6, flag7 = k2 and k2 == name2 or k3 and instance3 and k3 == instance3, fn13(v8), fn14(v8), false;
										if flag6 then
											if flag6 ~= player then
												local friends = player.Team and flag6.Team == player.Team or arg5.Friends and callback3(flag6);
												if friends then
												else
													if arg5.Faction then
													if callback4(flag6) then
													else
													local flag8, flag9 = true, false;
													flag5, v9, flag7 = flag9, flag6, flag8;
													end;
													else
													local flag8, flag9 = true, false;
													flag5, v9, flag7 = flag9, flag6, flag8;
													end;
												end;
											else
											end;
										else
										end;
										if flag5 then
										else
											if v9 then
												if flag7 then
												else
													flag6 = v9 == player or player.Team and v9.Team == player.Team;
													flag5 = if flag6 then true else if arg5.Friends and callback3(v9) then true else if arg5.Faction then if callback4(v9) then true else flag5 else flag5;
												end;
											else
											end;
										end;
										flag5 = flag5 or (if k ~= "Drones" then if flag2 then flag5 else if string.find(string.upper(v8.Name), "APC", 1, true) then flag5 else true else flag5);
										flag5 = flag5 or (if flag2 then if k ~= "Drones" then if arg10 then if arg10[k] then flag5 else if flag3 then if string.find(string.upper(v8.Name), "APC", 1, true) then flag5 else true else true else flag5 else flag5 else flag5);
										if not(flag5) then
											flag6 = fn12(v8);
											if flag6 then
												local v10, v11 = slot4[5][slot4[4]]:WorldToViewportPoint(flag6.Position);
												if v11 then
													local magnitude2 = (vector3.new(v10.X, v10.Y) - v4).Magnitude;
													if magnitude2 < v3 then
													local flag8 = true;
													if arg6 then
													local n, character2 = flag6.Position - position2, player.Character;
													if slot25[5][slot25[4]] ~= character2 or slot26[5][slot26[4]] ~= slot4[5][slot4[4]] then
													slot25[5][slot25[4]], slot26[5][slot26[4]] = character2, slot4[5][slot4[4]];
													local filterDescendantsInstances = {slot4[5][slot4[4]]};
													if character2 then
													filterDescendantsInstances[2] = character2;
													end;
													theFilterDescendantsInstances.FilterDescendantsInstances = filterDescendantsInstances;
													end;
													character2 = instance:Raycast(position2, n, theFilterDescendantsInstances);
													flag8 = character2 == nil or character2.Instance:IsDescendantOf(v8);
													else
													end;
													if flag8 then
													fn11(flag6, magnitude2, (flag6.Position - position2).Magnitude, nil);
													end;
													end;
												end;
											end;
										end;
									end;
								end;
							end;
						end;
					end;
				end;
				if flag then
					name2 = thePlayers.players;
					arg10 = #name2;
					for i = 1, arg10, 1 do
						gameSystems = name2[i];
						if gameSystems ~= player and not callback5(gameSystems, arg5) then
							i = flag2 and tbl[gameSystems];
							if not i then
								instance3 = gameSystems.Character;
								if instance3 then
									player2 = instance3:FindFirstChild("HumanoidRootPart");
									if player2 then
										flag4, arg7 = slot4[5][slot4[4]]:WorldToViewportPoint(player2.Position);
										if arg7 then
											flag3 = instance3:FindFirstChildOfClass("Humanoid");
											local tbl2;
											if arg8 then
												tbl2 = {};
												for k, child in callback(instance3:GetChildren()) do
													if child:IsA("BasePart") then
													tbl2[#tbl2 + 1] = child;
													end;
												end;
											else
												tbl2 = (callback6(instance3, arg4));
											end;
											local n, flag5, flag6 = #tbl2, false, false;
											for i2 = 1, n, 1 do
												local v5 = tbl2[i2];
												local v6, v7 = callback7(v5.Position);
												if v7 then
													i2 = (v4 - v6).Magnitude;
													if i2 < v3 then
													local v8, v9 = callback8(instance3, v5, arg6);
													if v8 then
													fn11(v5, i2, (v5.Position - position2).Magnitude, flag3, v9);
													flag5 = true;
													else
													flag6 = true;
													end;
													else
													end;
												else
												end;
											end;
											if arg6 and arg11 and flag6 and not flag5 and not arg8 then
												n = {};
												for i2 = 1, #tbl2, 1 do
													n[tbl2[i2]] = true;
												end;
												local v5 = callback9(instance3:GetChildren());
												for k, v6 in callback(env2:Zm(v5)) do
													if v6:IsA("BasePart") then
													if not(n[v6]) then
													if v6.Name ~= "HumanoidRootPart" then
													local v7, v8 = callback7(v6.Position);
													if v8 then
													k = (v4 - v7).Magnitude;
													if k < v3 then
													local v9, v10 = callback8(instance3, v6, true);
													if v9 then
													fn11(v6, k, (v6.Position - position2).Magnitude, flag3, v10);
													end;
													end;
													end;
													end;
													end;
													end;
												end;
											end;
										end;
									end;
								end;
							end;
						end;
					end;
				end;
				fn11, flag = v, v2;
				return fn11, flag;
			end;
		end

	local function downed()
		return function(player)
			local character2 = player.Character;
			if not(character2) then
				return false;
			end;
			if character2:GetAttribute("Downed") == true then
				return true;
			end;
			return false;
		end;
	end

	local function overrideAim(env)
		local theAimLock = env[1];
		return function(arg, arg2, position2)
			local crosshairs = arg.controller.crosshairs and arg.controller.crosshairs[arg2];
			if crosshairs then
				if crosshairs.aimPart then
					if not(crosshairs.crosshairPart) then
						return;
					end;
				else
					return;
				end;
			else
				return;
			end;
			if type(arg.controller.overrideAim) ~= "table" then
				arg.controller.overrideAim = {};
			end;
			arg.controller.overrideAim[arg2] = true;
			theAimLock.aimLock = {controller = arg.controller, gun = arg2};
			crosshairs.aimPart.Position, crosshairs.crosshairPart.Position = position2, position2;
		end;
	end

	local function localPartStorage(env, arg)
		local slot1 = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local convert = env[4];
		return function()
			local v = slot1[5][slot1[4]];
			if v then
				if v.Parent then
					return v;
				end;
			end;
			slot1[5][slot1[4]] = nil;
			v = slot2 or slot3;
			if not v then
				return nil;
			end;
			local ok, result = pcall(v.FindFirstChild, v, "LocalPartStorage");
			if ok then
				if convert(result) ~= "Instance" then
					return nil;
				end;
			else
				return nil;
			end;
			slot1[5][slot1[4]] = result;
			return result;
		end;
	end

	local function bullets(arg, env)
		local convert = env[1];
		local convert2 = env[2];
		local slot3 = env[3];
		local math = env[4];
		return function(arg2, weapon)
			local name2 = convert(arg2) == "Instance" and arg2.Name or convert2(arg2);
			arg2 = slot3[name2];
			local humanoidDamageMultiplier, bullets2, fireRate2 = weapon and weapon.HumanoidDamageMultiplier or arg2 and arg2.h or 1, weapon and weapon.Bullets or arg2 and arg2.b or 1, weapon and weapon.FireRate or arg2 and arg2.r or 600;
			weapon = {name = name2, hdm = humanoidDamageMultiplier, pellets = math.max(1, math.floor(bullets2)), rpm = fireRate2, class = arg2 and arg2.c or "?", perBullet = 10 * humanoidDamageMultiplier};
			return weapon;
		end;
	end

	local function cannon(env, arg)
		local getSetting = env[1];
		return function()
			local VL_Cannon = getSetting("VL_Cannon") or getSetting("VL_InstantCharge") or getSetting("VL_MGOverdrive") or getSetting("VL_FastTraverse") or getSetting("VL_MissileInstantLock") or getSetting("VL_MissileLockAny");
			return VL_Cannon;
		end;
	end

	local function size(env)
		local convert = env[1];
		local table = env[2];
		local math = env[3];
		return function(instance, arg)
			local tbl, tbl2 = {}, {};
			local function fn11(instance2)
				if instance2:IsA("BasePart") then
					if not(instance2.CanTouch) then
						return;
					end;
				else
					return;
				end;
				if instance2:FindFirstChildOfClass("TouchTransmitter") then
					tbl[#tbl + 1] = instance2;
				else
					tbl2[#tbl2 + 1] = instance2;
				end;
			end;
			if instance:IsA("BasePart") then
				fn11(instance);
			end;
			for k, descendant in convert(instance:GetDescendants()) do
				fn11(descendant);
			end;
			fn11 = #tbl > 0 and tbl or tbl2;
			if#fn11 == 0 then
				return nil;
			end;
			table.sort(fn11, function(arg2, arg3)
				local n, n2 = arg2.Size.X * arg2.Size.Z / math.max(arg2.Size.Y, 0.05), arg3.Size.X * arg3.Size.Z / math.max(arg3.Size.Y, 0.05);
				if n == n2 then
					return arg2:GetFullName() < arg3:GetFullName();
				end;
				return n > n2;
			end);
			return fn11[(arg or 0) % #fn11 + 1];
		end;
	end

	local function incoming(arg, arg2, env, arg3)
		local theIncoming = env[1];
		return function(arg4, arg5)
			theIncoming.incoming = arg4 and arg5 or false;
			theIncoming.locked = arg4 and true or false;
		end;
	end

	local function message(arg, arg2, env, arg3)
		local textLabel = env[1];
		return function(arg4, status)
			if arg4.message ~= status then
				arg4.message = status;
				textLabel:SetText("Status: " .. status);
			end;
		end;
	end
end

do
	local function aiming(arg, env, arg2, arg3)
		local instance = env[1];
		return function()
			if instance:GetAttribute("Scoped") then
				return true;
			elseif instance:GetAttribute("Zoomed") then
				return true;
			end;
			local character2 = instance.Character;
			local tool = character2 and (character2:FindFirstChildOfClass("Tool"));
			return tool and tool:GetAttribute("Aiming") and true or false;
		end;
	end

	local function blend(env, arg)
		local theFOVEnabled = env[1];
		local theBlend = env[2];
		local math = env[3];
		return function(arg2)
			if not(theFOVEnabled.FOVEnabled) then
				return arg2;
			end;
			local v, clamp2 = if theFOVEnabled.FOVMode == "Scale Zoom" then arg2 * (1 + (theFOVEnabled.FOVValue / 70 - 1) * theBlend.Blend) else arg2 + (theFOVEnabled.FOVValue - 70) * theBlend.Blend, math.clamp;
			return clamp2(v, 1, 120);
		end;
	end

	local function addCamo(env, arg, arg2, arg3)
		local theAddCamo = env[1];
		local convert = env[2];
		local slot3 = env[3];
		return function(arg4, object, arg5, arg6)
			if theAddCamo then
				if object then
					if not(object.Parent) then
						return;
					end;
				else
					return;
				end;
			else
				return;
			end;
			arg4:strip(object, arg5);
			arg4 = arg6 and convert(arg5) or slot3;
			if arg4 then
				pcall(theAddCamo.AddCamo, arg4, object);
			end;
		end;
	end

	local function characterFindFirstChildOfClass(arg, arg2, arg3, env, arg4)
		local player = env[1];
		return function()
			local character2 = player.Character;
			return character2 and (character2:FindFirstChildOfClass("Humanoid"));
		end;
	end

	local function assemblyAngularVelocity(env, arg)
		local slot1 = env[1];
		local vector3 = env[2];
		local v = env[3];
		local math = env[4];
		local theHeartbeat = env[5];
		return function(part, humanoid, arg2)
			if part then
				if part.Parent then
					if humanoid then
						if humanoid.Health <= 0 then
							return false;
						elseif humanoid.SeatPart then
							return false;
						end;
					else
						return false;
					end;
				else
					return false;
				end;
			else
				return false;
			end;
			local raycastParams = RaycastParams.new();
			raycastParams.FilterType = Enum.RaycastFilterType.Exclude;
			raycastParams.FilterDescendantsInstances = {part.Parent};
			local x, z = part.Position.X, part.Position.Z;
			local hit = slot1:Raycast(vector3.new(x, 2500, z), vector3.new(0, -5000, 0), raycastParams);
			if hit then
				if hit.Position.Y <= part.Position.Y + 3 then
					return false;
				end;
			else
				return false;
			end;
			local n, rotation = hit.Position + vector3.new(0, 3.5, 0), part.CFrame.Rotation;
			raycastParams = v.clock() + (n.Y - part.Position.Y) / math.max(arg2, 8) + 5;
			while true do
				hit = part.Parent and humanoid.Health > 0 and v.clock() < raycastParams;
				if not hit then
					break;
				end;
				local result, position2 = theHeartbeat.Heartbeat:Wait(), part.Position;
				local n2 = n.Y - position2.Y;
				if n2 <= 0.5 then
					break;
				end;
				part.CFrame = rotation + vector3.new(x, position2.Y + math.min(n2, arg2 * result), z);
				part.AssemblyLinearVelocity, part.AssemblyAngularVelocity = vector3.zero, vector3.zero;
			end;
			if part.Parent then
				if humanoid.Health > 0 then
					part.CFrame = rotation + n;
					part.AssemblyLinearVelocity, part.AssemblyAngularVelocity = vector3.zero, vector3.zero;
				end;
			end;
			return true;
		end;
	end

	local function fn11(env)
		local convert = env[1];
		return function(arg)
			local tbl = {};
			if arg and type(arg.Parts) == "table" then
				for k, part in convert(arg.Parts) do
					if type(k) == "string" then
						if part == true then
							tbl[k] = true;
						end;
					end;
					if type(part) == "string" then
						tbl[part] = true;
					end;
				end;
			end;
			return tbl;
		end;
	end

	local function autoRespawnDelay(env, arg)
		local slot1 = env[1];
		local callback = env[2];
		local task = env[3];
		local convert = env[4];
		local theAutoRespawnDelay = env[5];
		local v = env[6];
		local callback2 = env[7];
		local callback3 = env[8];
		return function()
			if slot1[5][slot1[4]] then
				return;
			elseif not(callback()) then
				return;
			end;
			slot1[5][slot1[4]] = true;
			task.spawn(function()
				local n, n2 = convert(theAutoRespawnDelay.AutoRespawnDelay and theAutoRespawnDelay.AutoRespawnDelay.Value) or 1, v.clock();
				while true do
					local clock2 = v.clock;
					if not(clock2() - n2 < n) then
						break;
					end;
					if not(callback()) then
						slot1[5][slot1[4]] = false;
						return;
					end;
					task.wait(0.1);
				end;
				n2 = 0;
				while true do
					n = callback();
					if not(n and n2 < 40) then
						break;
					end;
					if not(callback2()) then
						break;
					end;
					callback3();
					n2 += 1;
					task.wait(0.75);
				end;
				slot1[5][slot1[4]] = false;
			end);
		end;
	end

	local function mount(arg, arg2, env, arg3)
		local callback = env[1];
		local math = env[2];
		local callback2 = env[3];
		local convert = env[4];
		local table = env[5];
		local convert2 = env[6];
		return function(arg4)
			local tbl = {range = 45, mount = arg4.FromVehicleId};
			if callback(arg4.Distance) then
				tbl.range = math.max(tbl.range, arg4.Distance + 25);
			end;
			if callback(arg4.WithinDistance) then
				tbl.range = math.max(arg4.WithinDistance * 0.5, 8);
				tbl.close = true;
			end;
			if arg4.FromWeaponSubtype then
				local str = callback2(arg4.FromWeaponSubtype) .. " by hand";
				return nil, "needs a " .. str;
			end;
			local v = convert(arg4.FromWeaponType);
			if#v > 0 then
				if table.find(v, "Rocket") then
					tbl.weapon = "rpg";
				elseif table.find(v, "Gun") then
					tbl.weapon = "gun";
				else
					arg4 = table.concat(v, "/") .. " by hand";
					return nil, "needs a " .. arg4;
				end;
			end;
			if tbl.mount then
				if not(convert2(tbl.mount)) then
					arg4 = callback2(tbl.mount);
					return nil, "unknown vehicle " .. arg4;
				end;
			end;
			return tbl;
		end;
	end

	local function connection(env)
		local theConnection = env[1];
		local slot2 = env[2];
		local theFOVEnabled = env[3];
		local callback = env[6];
		local math = env[4];
		local v = env[5];
		return function(setting)
			if theConnection.Connection then
				theConnection.Connection:Disconnect();
				theConnection.Connection = nil;
			end;
			theConnection.Camera = setting;
			theConnection.Applied = nil;
			if not setting then
				return;
			end;
			theConnection.Base = setting.FieldOfView;
			theConnection.Connection = slot2:connect(setting:GetPropertyChangedSignal("FieldOfView"), function()
				if theConnection.Writing then
					return;
				end;
				local fieldOfView = setting.FieldOfView;
				if not(theFOVEnabled.FOVEnabled) then
					theConnection.Base = fieldOfView;
					theConnection.Applied = nil;
					return;
				end;
				if theConnection.Applied then
					if math.abs(fieldOfView - theConnection.Applied) < 0.01 then
						return;
					end;
				end;
				theConnection.Base = fieldOfView;
				theConnection.LastGameWrite = v.clock();
				if theConnection.Hooked then
					if not(theConnection.Aiming) then
						callback();
					end;
				end;
			end);
			if theFOVEnabled.FOVEnabled then
				callback();
			end;
		end;
	end

	local function taken(arg, arg2, arg3, env)
		local theLogTaken = env[1];
		local player = env[2];
		local convert = env[3];
		local v = env[4];
		local slot5 = env[5];
		local slot6 = env[6];
		local callback = env[7];
		local slot8 = env[8];
		local string = env[9];
		local math = env[10];
		local table = env[11];
		local callback2 = env[12];
		local callback3 = env[13];
		local callback4 = env[14];
		local theTime = env[15];
		local slot16 = env[16];
		return function(bestTaken, arg4)
			if theLogTaken.Enabled then
				if theLogTaken.LogTaken then
					if bestTaken < theLogTaken.MinDamage then
						return;
					end;
				else
					return;
				end;
			else
				return;
			end;
			local humanoidRootPart, v2, v3 = player.Character and player.Character:FindFirstChild("HumanoidRootPart");
			if humanoidRootPart then
				v2, v3 = convert(humanoidRootPart.Position);
			else
			end;
			local name2 = v2 and v2.Name or "Unknown";
			if v2 then
				theLogTaken.LastAttacker, theLogTaken.LastAttackerAt = name2, v.clock();
			end;
			slot5[5][slot5[4]].Taken = slot5[5][slot5[4]].Taken + bestTaken;
			slot5[5][slot5[4]].HitsTaken = slot5[5][slot5[4]].HitsTaken + 1;
			if bestTaken > slot5[5][slot5[4]].BestTaken then
				slot5[5][slot5[4]].BestTaken = bestTaken;
			end;
			slot6[5][slot6[4]][name2] = (slot6[5][slot6[4]][name2] or 0) + bestTaken;
			callback(slot8[5][slot8[4]].taken, bestTaken);
			humanoidRootPart = {};
			humanoidRootPart[#humanoidRootPart + 1] = v2 and "likely" or "env/vehicle/explosive?";
			if v3 then
				humanoidRootPart[#humanoidRootPart + 1] = string.format("%.0f studs", v3);
			end;
			humanoidRootPart[#humanoidRootPart + 1] = string.format("HP %.0f", math.max(arg4, 0));
			arg4 = " \194\183 " .. table.concat(humanoidRootPart, " \194\183 ");
			callback2(string.format("[%s] TAKEN -%.0f from %s%s", callback3(), bestTaken, name2, arg4), string.format("%s  %s  %s%s", callback4(theTime.time, callback3()), callback4(theTime.taken, string.format("\226\150\188 -%.0f", bestTaken)), name2, callback4(theTime.dim, arg4)));
			if theLogTaken.NotifyTaken then
				pcall(function()
					slot16:Notify({Title = "Hit Taken", Description = string.format("-%.0f from %s", bestTaken, name2), Time = 2});
				end);
			end;
		end;
	end

	local function targets(arg, env, arg2)
		local convert3 = env[5];
		local convert4 = env[6];
		local callback = env[7];
		local math = env[8];
		local getSetting = env[9];
		local task = env[10];
		local convert5 = env[11];
		local slot12 = env[12];
		local callback2 = env[13];
		local theVictimSpot = env[1];
		local convert = env[2];
		local convert2 = env[3];
		local vector3 = env[4];
		return function(arg3, arg4)
			local function fn12()
				if theVictimSpot.victimSpot then
					convert({role = "quest", partner = arg4, task = "target", types = arg3.targets, park = convert2(theVictimSpot.victimSpot + vector3.new(0, 2, 0))});
				end;
			end;
			fn12();
			local v, v2, v3, health2 = convert3(arg3.remote);
			if not(v) then
				return health2;
			end;
			health2 = convert4(v);
			fn12();
			fn12 = callback(arg3.targets, arg4, health2, 35);
			health2 = fn12 and (fn12:FindFirstChild("Health"));
			if if health2 then health2.Value == math.huge else not health2 then
				getSetting("Waiting for the helper's vehicle next to the " .. v.Name);
				task.wait(0.2);
				return;
			end;
			local raycastParams = RaycastParams.new();
			raycastParams.FilterType = Enum.RaycastFilterType.Include;
			raycastParams.FilterDescendantsInstances = {fn12};
			local position2 = convert5(v3) or v:GetPivot().Position;
			local hit = slot12:Raycast(position2, (fn12:GetPivot().Position - position2).Unit * 600, raycastParams);
			position2 = hit and hit.Instance or fn12.PrimaryPart or fn12:FindFirstChildWhichIsA("BasePart", true);
			if not position2 then
				getSetting("Target has no parts yet");
				task.wait(0.2);
				return;
			end;
			getSetting("Rocketing " .. fn12.Name .. " (" .. math.floor(health2.Value) .. ") from the " .. v.Name);
			callback2(v, v2, v3, position2);
			task.wait(0.4);
		end;
	end

	local function waitForChild(env2, env)
		local slot1 = env[1];
		local convert = env[2];
		local instance = env[3];
		return function()
			if slot1[5][slot1[4]] then
				local v = slot1[5][slot1[4]];
				return v;
			end;
			local ok, result = pcall(function()
				local v = convert2(instance:WaitForChild("Modules", 5):WaitForChild("Tables", 5));
				return convert(env2:Zm(v));
			end);
			if ok then
				if type(result) == "table" then
					slot1[5][slot1[4]] = result;
				end;
			end;
			ok = slot1[5][slot1[4]];
			return ok;
		end;
	end

	local function worldEnabled(arg, env)
		local theWorldEnabled = env[1];
		local theAmbient = env[2];
		local theWorldAmbient = env[3];
		local theBrightness = env[4];
		return function()
			if theWorldEnabled.WorldEnabled then
				if not(theWorldEnabled.WorldEnabled.Value) then
					return;
				end;
			else
				return;
			end;
			theAmbient.Ambient = theWorldAmbient.WorldAmbient.Value;
			theAmbient.OutdoorAmbient = theWorldAmbient.WorldOutdoor.Value;
			theAmbient.ClockTime = theWorldAmbient.WorldTime.Value;
			theAmbient.FogColor = theWorldAmbient.WorldFogColor.Value;
			theAmbient.FogStart = theWorldAmbient.WorldFogStart.Value;
			theAmbient.FogEnd = theWorldAmbient.WorldFogEnd.Value;
			theAmbient.ExposureCompensation = theWorldAmbient.WorldExposure.Value;
			theBrightness.Brightness = theWorldAmbient.WorldBrightness.Value;
			theBrightness.Contrast = theWorldAmbient.WorldContrast.Value;
			theBrightness.Saturation = theWorldAmbient.WorldSaturation.Value;
			theBrightness.TintColor = theWorldAmbient.WorldTint.Value;
		end;
	end

	local function fn12(arg, arg2, env, arg3, arg4)
		local slot1 = env[1];
		local slot2 = env[2];
		return function()
			local n, n2, n3 = 2;
			while true do
				if n <= 1 then
					if n <= 0 then
						slot1[5][slot1[4]] = (n2 * n3 + 132181071) % 268435456;
						slot2[5][slot2[4]] = (1 * slot2[5][slot2[4]] + 58297348) % 268435456;
						slot1[5][slot1[4]] = (782747 * slot1[5][slot1[4]] + 190833415) % 268435456;
						n, n2, n3 = 3, 1011553 * slot1[5][slot1[4]], 111584553;
					else
						slot1[5][slot1[4]] = n2 % n3;
						slot1[5][slot1[4]] = (929027 * slot1[5][slot1[4]] + 51573355) % 268435456;
						slot1[5][slot1[4]] = (854933 * slot1[5][slot1[4]] + 225764733) % 268435456;
						slot1[5][slot1[4]], n = (319547 * slot1[5][slot1[4]] + 221608077) % 268435456, 4;
					end;
				elseif n <= 2 then
					slot1[5][slot1[4]] = (601075 * slot1[5][slot1[4]] + 181416201) % 268435456;
					slot1[5][slot1[4]] = (849597 * slot1[5][slot1[4]] + 254582047) % 268435456;
					slot1[5][slot1[4]] = (175873 * slot1[5][slot1[4]] + 215182095) % 268435456;
					n, n2, n3 = 0, 606461, slot1[5][slot1[4]];
				elseif n <= 3 then
					slot1[5][slot1[4]] = (n2 + n3) % 268435456;
					slot1[5][slot1[4]] = (515177 * slot1[5][slot1[4]] + 254426551) % 268435456;
					slot1[5][slot1[4]] = (654193 * slot1[5][slot1[4]] + 248530069) % 268435456;
					n, n2, n3 = 1, 151213 * slot1[5][slot1[4]] + 263269071, 268435456;
				else
					return;
				end;
			end;
		end;
	end

	local function busy(arg, env, arg2)
		local theBusy = env[1];
		local theVehicleAirdropName = env[2];
		local textLabel = env[3];
		local v = env[4];
		local string = env[5];
		local math = env[6];
		local callback = env[7];
		local convert = env[8];
		local callback2 = env[9];
		local slot10 = env[10];
		local callback3 = env[11];
		local getSetting = env[12];
		local callback4 = env[13];
		local callback5 = env[14];
		return function()
			if theBusy.busy then
				return;
			end;
			local value2 = theVehicleAirdropName.VehicleAirdropName and theVehicleAirdropName.VehicleAirdropName.Value;
			if not(value2) then
				textLabel:SetText("Airdrop: Pick a vehicle");
				return;
			end;
			local n = theBusy.readyAt - v.clock();
			if n > 0 then
				textLabel:SetText(string.format("Airdrop: Cooldown %ds", math.ceil(n)));
				return;
			end;
			if callback() < 10 then
				textLabel:SetText("Airdrop: Need 10 munitions");
				return;
			end;
			local str, position2 = theVehicleAirdropName.VehicleAirdropAt and theVehicleAirdropName.VehicleAirdropAt.Value or "Me";
			if str == "Airstrike Target" then
				n = convert(false);
				position2 = n and callback2(n) and callback2(n).Position;
			else
				if str == "Mouse" then
					local mouse = slot10:GetMouse();
					position2 = mouse and mouse.Hit and mouse.Hit.Position;
				else
					local v2 = callback3();
					position2 = v2 and v2.Position;
				end;
			end;
			if not(position2) then
				textLabel:SetText("Airdrop: No drop point");
				return;
			end;
			str = getSetting("AirdropVehicleService");
			if not str then
				textLabel:SetText("Airdrop: Unavailable");
				return;
			end;
			theBusy.busy = true;
			local v2, v3 = callback4(str:GetDropPointRefusal(position2), 6);
			if v2 then
				if v3 ~= nil then
					theBusy.busy = false;
					textLabel:SetText("Airdrop: " .. callback5(v3));
					return;
				end;
			end;
			v2, v3 = callback4(str:AirdropVehicle(value2, position2, false), 10);
			theBusy.busy = false;
			if v2 and v3 ~= false then
				theBusy.readyAt = v.clock() + 90;
				textLabel:SetText("Airdrop: " .. value2 .. " incoming");
			else
				textLabel:SetText("Airdrop: Refused (" .. callback5(v3) .. ")");
			end;
		end;
	end

	local function dot(arg, env, arg2, arg3)
		local math = env[1];
		local vector3 = env[2];
		local callback = env[3];
		return function(arg4, arg5, arg6, arg7, arg8, arg9)
			if arg7 then
				if arg7 <= 0 then
					return nil;
				elseif arg7 ~= arg7 then
					return nil;
				elseif arg7 == math.huge then
					return nil;
				end;
			else
				return nil;
			end;
			if arg9 then
				if arg9 <= 0 then
					return nil;
				end;
			else
				return nil;
			end;
			local n, v = arg5 - arg4, vector3.new(0, arg8 * 0.5, 0);
			arg5 = callback({n:Dot(n), 2 * n:Dot(arg6), arg6:Dot(arg6) + 2 * n:Dot(v) - arg7 * arg7, 2 * arg6:Dot(v), v:Dot(v)}, 1.0E-4, 20)[1];
			if not arg5 then
				return nil;
			end;
			arg8 = n + arg6 * arg5 + v * (arg5 * arg5);
			if arg8.Magnitude < 0.001 then
				return nil;
			end;
			n, arg6 = arg8 / arg5, 0;
			for i = 0, 8, 1 do
				arg6 += ((i == 0 or i == 8) and 1 or (i % 2 == 0 and 2 or 4)) * (n - v * (2 * arg5 * i / 8)).Magnitude;
			end;
			if arg6 * arg5 / 24 > arg9 then
				return nil;
			end;
			return arg4 + arg8, arg5;
		end;
	end

	local function owner(arg, env)
		local convert = env[1];
		local instance = env[2];
		local convert2 = env[3];
		return function(instance2)
			local attribute = instance2 and (instance2:GetAttribute("Owner") or instance2:FindFirstChild("Owner") and instance2.Owner.Value);
			if convert(attribute) == "Instance" then
				if attribute:IsA("Player") then
					return attribute;
				end;
				return instance:GetPlayerFromCharacter(attribute);
			end;
			instance2 = attribute and instance:FindFirstChild(convert2(attribute)) or nil;
			return instance2;
		end;
	end

	local function camo(arg, arg2, env)
		local getSetting = env[1];
		local convert = env[2];
		local convert2 = env[3];
		local slot4 = env[4];
		local slot5 = env[5];
		return function(arg3)
			local tbl = {};
			if not(getSetting("SK_Enable")) then
				return tbl;
			end;
			local SK_Animated, tbl2, tbl3 = getSetting("SK_Animated"), {arg3:slots()}, {"Primary", "Secondary"};
			for k, v in convert(tbl3) do
				arg3 = tbl2[k];
				if arg3 then
					tbl["Camo" .. k] = arg3;
					tbl["Camo" .. k .. "Color"] = getSetting("SK_" .. v .. "Tint") and convert2("SK_" .. v .. "Color") or slot4;
					tbl["Camo" .. k .. "Animated"] = SK_Animated;
				end;
			end;
			if getSetting("SK_VFX") then
				for i = 1, 2, 1 do
					SK_Animated = tbl2[i] and slot5[tbl2[i]];
					if SK_Animated then
						if SK_Animated.CustomVFX then
							tbl.VFXUsing = i;
							break;
						end;
					end;
				end;
			end;
			return tbl;
		end;
	end

	local function findFirstChildCharacter(env, arg)
		local instance = env[1];
		return function(arg2)
			local character2, backpack2 = instance.Character, instance:FindFirstChildOfClass("Backpack");
			return character2 and character2:FindFirstChild(arg2) or backpack2 and backpack2:FindFirstChild(arg2);
		end;
	end

	local function camera(arg, env, arg2, arg3)
		local theAspectFrame = env[1];
		local math = env[2];
		local vector3 = env[3];
		return function()
			local aspectFrame = theAspectFrame.AspectFrame;
			theAspectFrame.AspectFrame = nil;
			if not aspectFrame or not aspectFrame.Camera then
				return;
			elseif not(aspectFrame.Camera.Parent) then
				return;
			end;
			pcall(function()
				local cFrame2 = aspectFrame.Camera.CFrame;
				if cFrame2 == aspectFrame.Applied then
					aspectFrame.Camera.CFrame = aspectFrame.Raw;
				else
					local ratio = aspectFrame.Ratio or 1;
					if math.abs(ratio - 1) > 1.0E-4 then
						aspectFrame.Camera.CFrame = cFrame2 * vector3.new(0, 0, 0, 1, 0, 0, 0, 1 / ratio, 0, 0, 0, 1);
					end;
				end;
			end);
		end;
	end

	local function textureID(env2, env, arg)
		local instance = env[1];
		local callback = env[2];
		local callback2 = env[3];
		return function(arg2, arg3, arg4)
			local v, v2 = instance and (instance:FindFirstChild(arg4)), convert(arg3:GetDescendants());
			for k, v3 in callback(env2:Zm(v2)) do
				arg4 = v3:IsA("Texture") and (v3.Name == "PrimaryCamo" or v3.Name == "SecondaryCamo");
				if arg4 then
					v3:Destroy();
				elseif v and v3:IsA("BasePart") and v3:GetAttribute("ColorGroup") then
					k = callback2(arg3, v3);
					local tbl, v4 = k or {}, v;
					for k2, v5 in callback(tbl) do
						v4 = v4 and (v4:FindFirstChild(v5));
					end;
					if v4 then
						if v4:IsA("BasePart") then
							if v4 ~= v then
								if v3:IsA("MeshPart") then
									if v4:IsA("MeshPart") then
										if v3.TextureID ~= v4.TextureID then
											v3.TextureID = v4.TextureID;
										end;
									end;
								end;
								if v3.Material ~= v4.Material then
									v3.Material = v4.Material;
								end;
							end;
						end;
					end;
				end;
			end;
		end;
	end

	local function spawning(env)
		local slot1 = env[1];
		local theAlive = env[2];
		local callback = env[3];
		local task = env[4];
		local convert = env[5];
		local textLabel = env[6];
		return function()
			local value2 = slot1[5][slot1[4]].Value;
			if theAlive.alive then
				if theAlive.spawning then
					return;
				elseif theAlive.refreshing then
					return;
				elseif not(theAlive.owned[value2]) then
					return;
				end;
			else
				return;
			end;
			theAlive.spawning = true;
			callback();
			task.spawn(function()
				local ok, result = pcall(function()
					if not(theAlive.base:GetBase()) then
						return "Claim a base before spawning vehicles.";
					end;
					local v = theAlive.service:GetListOfPlayerOwnedMounts():expect();
					if not(theAlive.alive) then
						return;
					end;
					convert(v);
					if not(theAlive.owned[value2]) then
						return "This vehicle is no longer unlocked.";
					end;
					if not(theAlive.service:HasEnoughParts(value2):expect()) then
						return "Not enough parts to spawn " .. value2 .. ".";
					end;
					if not(theAlive.alive) then
						return;
					end;
					theAlive.mounts.SpawnMount:Fire(value2);
					return "Spawn requested: " .. value2 .. ". Check your base spawn pad and game notifications.";
				end);
				if not(theAlive.alive) then
					return;
				end;
				local str = ok and (result or "Spawn cancelled.");
				textLabel:SetText(str or "Spawn failed. Refresh vehicles and try again.");
				task.wait(2);
				theAlive.spawning = false;
				if theAlive.alive then
					callback();
				end;
			end);
		end;
	end

	local function fn13(arg, env, arg2)
		local convert = env[1];
		local convert2 = env[2];
		return function(arg3, arg4)
			local v = convert(arg3);
			arg3 = convert2(v) == "Color3" and v or arg4;
			return arg3;
		end;
	end

	local function pack(arg, arg2, env, arg3)
		local table = env[1];
		local task = env[2];
		local task2 = env[3];
		local theAlive = env[4];
		return function(arg4, value, ...)
			local v = table.pack(...);
			local spawn = task.spawn;
			local function fn14()
				task2.wait(arg4);
				if theAlive.alive then
					value(table.unpack(v, 1, v.n));
				end;
			end;
			return spawn(fn14);
		end;
	end

	local function canTouch(arg, arg2, arg3, env, arg4, arg5, arg6)
		local convert = env[1];
		local table = env[2];
		local slot3 = env[3];
		return function(arg7, setting)
			if arg7.records[setting] then
				return;
			end;
			local v = arg7:isHazard(setting);
			if not v or not arg7.enabled[v] then
				return;
			end;
			local tbl = {kind = v};
			tbl.CanTouch = setting.CanTouch;
			tbl.CanCollide = setting.CanCollide;
			tbl.connections = {};
			arg7.records[setting] = tbl;
			local tbl2 = {"CanTouch", "CanCollide"};
			for k, v2 in convert(tbl2) do
				table.insert(tbl.connections, slot3:connect(setting:GetPropertyChangedSignal(v2), function()
					if arg7.enabled[v] then
						if arg7.records[setting] == tbl then
							if setting[v2] then
								setting[v2] = false;
							end;
						end;
					end;
				end));
				setting[v2] = false;
			end;
		end;
	end

	local function collectibles(env, arg)
		local slot1 = env[1];
		local instance = env[2];
		local slot3 = env[3];
		return function()
			if slot1[5][slot1[4]] then
				if slot1[5][slot1[4]].Parent then
					local v = slot1[5][slot1[4]];
					return v;
				end;
			end;
			slot3[5][slot3[4]] = instance:FindFirstChild("Game Systems");
			slot1[5][slot1[4]] = slot3[5][slot3[4]] and slot3[5][slot3[4]]:FindFirstChild("Collectibles Workspace");
			local v = slot1[5][slot1[4]];
			return v;
		end;
	end

	local function getRocketModel(env)
		local slot1 = env[1];
		local instance = env[2];
		local slot3 = env[3];
		local callback = env[4];
		return function(setting, arg)
			if not(setting) then
				return nil;
			end;
			if slot1[5][slot1[4]] == nil then
				local turretSystem = instance:FindFirstChild("TurretSystem");
				local turretController = turretSystem and (turretSystem:FindFirstChild("TurretController"));
				turretSystem = turretController and (turretController:FindFirstChild("CustomGuns"));
				turretController = turretSystem and (turretSystem:FindFirstChild("SharedUtil"));
				local ok, result = pcall(slot3, turretController);
				slot1[5][slot1[4]] = ok and type(result) == "table" and type(result.GetRocketModel) == "function" and result or false;
			end;
			if slot1[5][slot1[4]] then
				local ok, result = pcall(slot1[5][slot1[4]].GetRocketModel, setting, arg);
				if ok then
					if callback(result) == "Instance" then
						return result.Name;
					end;
				end;
			end;
			setting = if setting:IsA("ObjectValue") then setting.Value else setting;
			arg = callback(setting) == "Instance" and setting.Name or nil;
			return arg;
		end;
	end

	local function silentAimDebug(env)
		local theAlive = env[1];
		local getSetting = env[2];
		local slot3 = env[3];
		local textLabel = env[4];
		local convert = env[5];
		local task = env[6];
		return function()
			while theAlive.alive do
				if getSetting("KillAllRPG") then
					local ok, result = pcall(slot3);
					if not(ok) then
						textLabel:SetText("Kill All: Recovering");
						if _G.SilentAimDebug then
							warn("[Kill All] " .. convert(result));
						end;
					end;
					task.wait(ok and 0.03 or 0.25);
				else
					task.wait(0.1);
				end;
			end;
		end;
	end

	local function visible(env, arg)
		local callback = env[1];
		local theObjects = env[2];
		return function()
			local objects2 = theObjects.objects;
			for k, v in callback(objects2) do
				for k2, v2 in callback(v) do
					v2.Visible = false;
				end;
			end;
		end;
	end

	local function started(arg, env, arg2, arg3, arg4)
		local convert = env[1];
		local v = env[2];
		local theStreaming = env[3];
		local table = env[4];
		local slot5 = env[5];
		local callback = env[6];
		local getSetting = env[7];
		local math = env[8];
		local convert2 = env[9];
		local callback2 = env[10];
		local thePlayer = env[11];
		local vector3 = env[12];
		local vector32 = env[13];
		return function(arg5, part)
			local v2 = convert(arg5);
			if#v2 == 0 then
				return false;
			end;
			arg5 = v.clock();
			if not(theStreaming.Streaming) then
				theStreaming.Streaming = true;
				theStreaming.StreamRound = 1;
				table.clear(slot5);
			end;
			if theStreaming.Voided then
				callback();
			end;
			local TKStreamMode, n, v3, flag, v4 = getSetting("TKStreamMode", "Smart"), math.clamp(math.floor(getSetting("TKStreamParallel", 4)), 1, 8), math.clamp(getSetting("TKStreamTimeout", 2.5), 0.5, 5), false;
			local n2, v5 = 0;
			for k, v6 in convert2(v2) do
				local wide, v7 = part ~= nil and (TKStreamMode == "Teleport" or TKStreamMode == "Smart" and v6.Wide), slot5[v6.Name];
				v7 = if v7 and v6.Live and (v7.Done or arg5 - v7.Started > 3) then if (v7.Pos - v6.Pos).Magnitude > 120 then nil else if arg5 - v7.Started > 2.5 then nil else v7 else v7;
				if v7 then
					k = nil;
					if v7.Hop then
						k = arg5 - v7.Started < v3;
					else
						local flag2 = arg5 - v7.Started < 3;
						if flag2 then
							local done2 = v7.Done;
							k = if done2 then arg5 - v7.DoneAt < 0.3 else not done2;
						else
							k = flag2;
						end;
					end;
					if k then
						if v7.Hop then
							flag, v4 = true, v6;
						else
							n2 = n2 + 1;
						end;
						v5 = v5 or v6;
					else
					end;
				else
					if wide then
						if flag then
						else
							if n2 == 0 then
								local flag2 = callback2(v6.Pos, v3);
								flag2.Hop = true;
								slot5[v6.Name] = flag2;
								flag2 = true;
								flag, v4, v5 = flag2, v6, v5 or v6;
							else
							end;
						end;
					else
						if n2 < n then
							slot5[v6.Name] = callback2(v6.Pos, 3);
							n2, v5 = n2 + 1, v5 or v6;
						else
						end;
					end;
				end;
			end;
			if not(v5) then
				theStreaming.StreamRound = theStreaming.StreamRound + 1;
				table.clear(slot5);
				thePlayer.Player = nil;
				return true;
			end;
			n = n2 + (flag and 1 or 0);
			theStreaming.StreamPlace = v5.Name;
			theStreaming.State = "Loading: " .. v5.Name .. (n > 1 and " +" .. n - 1 or "");
			if v4 then
				if not(theStreaming.StreamOrigin) then
					theStreaming.StreamOrigin = part.CFrame;
				end;
				n = math.clamp(getSetting("TKStreamHeight", 60), 0, 500);
				theStreaming.StreamHold = vector3.new(v4.Pos + vector32.new(0, n, 0));
			end;
			if theStreaming.StreamHold then
				if part then
					part.CFrame = theStreaming.StreamHold;
					part.AssemblyLinearVelocity = vector32.zero;
				end;
			end;
			return true;
		end;
	end

	local function cooldownTime(env, arg)
		local math = env[1];
		return function(weapon)
			local overheatCount, fireRate2, cooldownTime2 = weapon and weapon.OverheatCount, weapon and weapon.FireRate, weapon and weapon.CooldownTime;
			weapon = type(overheatCount) == "number" and overheatCount > 0 and overheatCount <= 1 and type(fireRate2) == "number" and fireRate2 > 0 and fireRate2 < math.huge and type(cooldownTime2) == "number" and cooldownTime2 > 0;
			return weapon;
		end;
	end

	local function batteryPercent(env, arg)
		local callback = env[1];
		local slot2 = env[2];
		local convert = env[3];
		local theName = env[4];
		local convert2 = env[5];
		return function(arg2)
			local health2 = callback() and callback():FindFirstChild(slot2[arg2].space);
			local children = health2 and health2:GetChildren() or {};
			for k, child in convert(children) do
				health2 = child:FindFirstChild("Health");
				if child:GetAttribute("Owner") == theName.Name then
					if child:GetAttribute("Destroyed") then
					elseif health2 then
						if health2.Value > 0 then
							if arg2 ~= "UAV" then
								return child;
							elseif child:GetAttribute("LargeDrone") then
								k = convert2(child:GetAttribute("BatteryPercent"));
								if k then
									if k > 0 then
										return child;
									end;
								else
									return child;
								end;
							end;
						end;
					end;
				end;
			end;
		end;
	end

	local function hidden(arg, env)
		local slot1 = env[1];
		return function(arg2, arg3)
			local v = arg2[arg3];
			if v then
				if v.Hidden then
					return;
				end;
			else
				return;
			end;
			v.Hidden = true;
			if v.Main then
				pcall(slot1, v.Main, false);
			end;
			arg2:ClearShapes(arg3);
		end;
	end

	local function fn14(arg, env)
		local callback = env[1];
		return function(arg2, arg3)
			local n = #arg2;
			for i = 1, n, 1 do
				local v = arg2[i];
				if callback(v) == "Instance" then
					if v == arg3 then
						return true;
					elseif arg3 then
						if arg3:IsDescendantOf(v) then
							return true;
						end;
					end;
				elseif type(v) == "table" then
					i = #v;
					for i2 = 1, i, 1 do
						local v2 = v[i2];
						if callback(v2) == "Instance" then
							if v2 == arg3 then
								return true;
							elseif arg3 then
								if arg3:IsDescendantOf(v2) then
									return true;
								end;
							end;
						end;
					end;
				end;
			end;
			return false;
		end;
	end

	local function humanoidRootPart(arg, arg2, arg3, env, arg4)
		local player = env[1];
		return function()
			local character2 = player.Character;
			if not(character2) then
				return nil, nil, nil;
			end;
			local humanoidRootPart2, humanoid2 = character2:FindFirstChild("HumanoidRootPart"), character2:FindFirstChild("Humanoid");
			if humanoidRootPart2 then
				if not(humanoid2) then
					return nil, nil, nil;
				end;
			else
				return nil, nil, nil;
			end;
			if humanoid2.Health <= 0 then
				return nil, nil, nil;
			end;
			return character2, humanoidRootPart2, humanoid2;
		end;
	end

	local function notify(env, arg, arg2)
		local callback = env[1];
		local task = env[2];
		return function(arg3)
			arg3:Notify("Waiting for tycoon...");
			local v;
			repeat
				v = callback();
				if not(v) then
					task.wait(0.5);
				end;
			until v;
			arg3.Loaded = true;
			arg3:Notify("Found tycoon: " .. v.Name);
			return true;
		end;
	end

	local function allSettings(arg, arg2, arg3, env, arg4, arg5)
		local convert = env[1];
		local convert2 = env[2];
		local convert3 = env[3];
		return function(arg6)
			local allSettings2, v, v2 = arg6.allSettings or {};
			for k, v3 in convert(allSettings2) do
				arg6 = type(v3) == "table" and convert2(v3.FireRate);
				if arg6 then
					if v3.RocketAmount then
					else
						if convert3(k) then
							if v then
								if arg6 > v then
									v, v2 = arg6, k;
								else
								end;
							else
								v, v2 = arg6, k;
							end;
						else
						end;
					end;
				else
				end;
			end;
			return v2;
		end;
	end

	local function price(env2, arg, arg2, env, arg3, arg4)
		local theHeldJob = env[1];
		local getSetting = env[2];
		local instance = env[3];
		local getSetting2 = env[4];
		local callback = env[5];
		local callback2 = env[6];
		local math = env[7];
		local convert = env[8];
		local v = env[9];
		local callback3 = env[10];
		local callback4 = env[11];
		local table = env[12];
		local callback5 = env[13];
		local callback6 = env[14];
		local callback7 = env[15];
		local callback8 = env[17];
		local convert2 = env[18];
		local callback9 = env[19];
		local callback10 = env[20];
		local getSetting3 = env[22];
		local instance2 = env[16];
		local callback11 = env[21];
		return function(ctx, arg5)
			ctx.padAffordable = false;
			if theHeldJob.heldJob() then
				return nil;
			end;
			if not(arg5) then
				if getSetting("TutorialCashRun", true) then
					if ctx:tutorialCashStep() then
						return true;
					end;
				end;
			end;
			local v2, v3, v4, leaderstats = ctx:tycoonObjects(arg5);
			if if v3 then not v4 else not v3 then
				if arg5 then
					ctx.padAffordable = ctx.nextPadPrice ~= nil and theHeldJob.cashValue() >= ctx.nextPadPrice;
				else
					ctx.nextPadPrice = nil;
				end;
				return leaderstats;
			end;
			leaderstats = instance:FindFirstChild("leaderstats");
			local rebirths, tbl, tbl2, tbl3 = leaderstats and (leaderstats:FindFirstChild("Rebirths")), {}, {}, {};
			local ItemPriority, flag = getSetting2("ItemPriority", "Economy Boosts First"), false;
			if getSetting("BuffsFirstWhileFarming", true) then
				leaderstats = {"BarrelAutofarm", "CrateStealerToggle", "CrashedDroneAutofarm", "AirDropAutofarm"};
				for k, leaderstat in callback(leaderstats) do
					if getSetting(leaderstat) then
						flag = true;
						break;
					end;
				end;
			else
			end;
			local flag2, n = callback12(v3:GetChildren()), 0;
			for k, v5 in callback(env2:Zm(flag2)) do
				leaderstats, v3, k = v5:GetAttribute("ButtonType") or "Cash", callback2(v5:GetAttribute("Price")), callback2(v5:GetAttribute("RebirthRequirement")) or 0;
				local flag3, tbl4, flag4, attribute = leaderstats == "Cash" and v3 ~= nil and v3 >= 0 and v3 < math.huge or leaderstats == "Rebirth" and getSetting("AutoBuyRebirthPads", true) and rebirths and rebirths.Value >= k, {}, true, v5:GetAttribute("Dependencies");
				if type(attribute) == "string" then
					for match in attribute:gmatch("[^,]+") do
						match = match:match("^%s*(.-)%s*$");
						if match ~= "" then
							tbl4[#tbl4 + 1] = match;
							flag4 = if v4:FindFirstChild(match) then flag4 else false;
						else
						end;
					end;
					else
					end;
					attribute = convert(v5.Name) or v5:GetAttribute("MoneyGiver") == true;
					flag3 = if k > (rebirths and rebirths.Value or 0) then false else flag3;
					flag3 = if v5:GetAttribute("Gamepass") then false else if v5:GetAttribute("Clothing") then false else flag3;
					flag3 = if ItemPriority == "Skip Oil Extractors" then if attribute then false else flag3 else flag3;
					k = v.clock() < (ctx.failures[v5] or 0);
					n, flag3 = if flag3 then if k then if flag4 then if callback3(v5, v4) then n else n + 1 else n else n else n, if k then false else flag3;
					if flag3 and not callback3(v5, v4) then
						k = {v5.Name};
						tbl3[v5.Name] = tbl3[v5.Name] or v5.Name;
						local attribute2 = v5:GetAttribute("Objects");
						if type(attribute2) == "string" then
							for match in attribute2:gmatch("[^,]+") do
								match = match:match("^%s*(.-)%s*$");
								if match ~= "" then
									k[#k + 1] = match;
									tbl3[match] = tbl3[match] or v5.Name;
								end;
							end;
						end;
						tbl2[v5.Name] = {dependencies = tbl4, names = k};
						if flag4 then
							tbl[#tbl + 1] = {object = v5, price = leaderstats == "Rebirth" and 0 or v3, rank = ItemPriority == "Oil Extractors First" and (attribute and 0 or 1) or 2, reward = 0, random = math.random()};
						end;
					end;
				end;
				flag2 = ItemPriority == "Economy Boosts First";
				if flag2 or flag then
					ItemPriority = callback4(tbl2, v4, ctx:exchangeRewardValues(), flag, flag2, tbl3);
					for k, v5 in callback(tbl) do
						leaderstats = ItemPriority[v5.object.Name];
						if leaderstats then
							v5.rank, v5.reward = leaderstats.rank, leaderstats.reward;
						end;
					end;
				end;
				local ItemPurchasePriority = getSetting2("ItemPurchasePriority", "Lowest Cash First");
				table.sort(tbl, function(arg6, arg7)
					if arg6.rank ~= arg7.rank then
						return arg6.rank < arg7.rank;
					end;
					if arg6.reward ~= arg7.reward then
						return arg6.reward > arg7.reward;
					end;
					if ItemPurchasePriority == "Random Order" then
						return arg6.random < arg7.random;
					end;
					if arg6.price == arg7.price then
						return arg6.object.Name < arg7.object.Name;
					end;
					return ItemPurchasePriority == "Highest Cash First" and arg6.price > arg7.price or ItemPurchasePriority ~= "Highest Cash First" and arg6.price < arg7.price;
				end);
				local v5 = tbl[1];
				ctx.padAffordable = v5 ~= nil and theHeldJob.cashValue() >= v5.price;
				ctx.nextPadPrice = v5 and v5.price or nil;
				if arg5 then
					if v5 and theHeldJob.cashValue() >= v5.price then
						leaderstats = callback6(v5.object) or v5.object;
						return callback5(leaderstats);
					end;
					tbl = callback12(ctx:cashCollector());
					return callback5(env2:Zm(tbl));
				end;
				if not v5 then
					if n > 0 then
						ctx:status("tycoon", ("Retrying purchase pads (%d cooling down)"):format(n));
						return;
					end;
					ctx:status("tycoon", "No eligible purchase pads");
					if v.clock() >= (ctx.tycoonStreamAt or 0) then
						ctx.tycoonStreamAt = v.clock() + 10;
						ItemPriority = callback5(v2);
						if ItemPriority then
							theHeldJob.requestStream(ItemPriority);
						end;
					end;
					local v6, flag3 = theHeldJob.knit(), false;
					pcall(function()
						local v7 = ctx:baseService();
						local completionPercentage = v7 and v7.CompletionPercentage;
						v7 = callback2(completionPercentage and completionPercentage:Get());
						completionPercentage = v7 ~= nil and (v7 >= 99.9 or v7 >= 0.999 and v7 <= 1.001);
						flag3 = completionPercentage;
					end);
					if flag3 and ctx.completionBase ~= v2 then
						ctx.completionBase = v2;
						if getSetting("NotifyOnFarmingCompletion", true) then
							callback7({Title = "Tycoon", Description = "Tycoon complete", Time = 4});
						end;
					end;
					if getSetting("AutoRebirth", true) and rebirths and flag3 then
						leaderstats = rebirths.Value == 0 and 0 or 500000;
						if theHeldJob.cashValue() < leaderstats then
							return ctx:collectCash("tycoon");
						end;
						local value2 = rebirths.Value;
						if pcall(function()
							local rebirthEVT = instance2:FindFirstChild("RebirthEVT");
							if rebirthEVT then
								rebirthEVT:FireServer();
							end;
							v6.GetService("BaseService"):RequestRebirth();
						end) then
							ctx:waitFor(function()
								return rebirths.Value > value2;
							end, 8, "tycoon");
						end;
						if rebirths.Value > value2 then
							ctx.completionBase = nil;
						end;
						ctx.jobs.tycoon.nextRun = v.clock() + 5;
					elseif getSetting("CollectWhileWaiting", true) then
						return ctx:collectCash("tycoon");
					end;
					return;
				end;
				callback8(nextBuyLabel, "Next Buy: " .. v5.object.Name .. " | $" .. convert2(v5.price));
				if theHeldJob.cashValue() < v5.price then
					if getSetting("TutorialCashFarm", false) then
						if ctx:tutorialCashStep(true) then
							return true;
						end;
					end;
					ItemPriority = (callback2(instance:GetAttribute("BaseIncome")) or 0) < 8;
					if ItemPriority then
						if theHeldJob.cashValue() + ctx:pendingCash() < v5.price then
							tbl3 = v5.price;
							if ctx:handPump("tycoon", tbl3) then
								return ctx:collectCash("tycoon");
							end;
						end;
					end;
					ctx:status("tycoon", "Collecting cash for " .. v5.object.Name);
					return ctx:collectCash("tycoon");
				end;
				local object = v5.object;
				flag2, ItemPriority = ctx.padAttempts;
				if flag2 then
					ItemPriority = flag2;
				else
					v3, tbl2 = setmetatable, {__mode = "k"};
					ItemPriority = v3({}, tbl2);
				end;
				ctx.padAttempts = ItemPriority;
				v3 = callback6(object, ctx.padAttempts[object]);
				if not v3 then
					ctx.failures[object] = v.clock() + 2;
					ctx:status("tycoon", "Waiting for purchase pad to load: " .. object.Name);
					return;
				end;
				flag2, leaderstats, tbl = callback9();
				if not leaderstats then
					return;
				end;
				if not(theHeldJob.ensureOnFoot("tycoon")) then
					ctx:status("tycoon", "Leaving seat; retrying purchase");
					return;
				end;
				tbl2 = callback10(object, v3, flag2, leaderstats, tbl);
				ctx:baseService();
				local v6 = v.clock();
				local v7 = theHeldJob.cashValue();
				if not(theHeldJob.travelTo(tbl2, {owner = "tycoon", snap = true, direct = true, loadedTarget = v3})) then
					return;
				end;
				tbl = ctx:touchUntil(v3, tbl2, function()
					if callback11() ~= v2 then
						return false;
					end;
					local padReceipts = ctx.padReceipts and ctx.padReceipts[object.Name];
					local flag3 = padReceipts ~= nil and padReceipts >= v6 or callback3(object, v4) or object.Parent == nil or v5.price > 0 and v7 - theHeldJob.cashValue() >= v5.price;
					return flag3;
				end, math.max(getSetting3("PurchaseTimeout", 2, 0.25, 10), 1.5), "tycoon", true);
				if tbl then
					ctx.padAttempts[object] = nil;
					ctx.stats.purchases = ctx.stats.purchases + 1;
					ctx.stats.spent = ctx.stats.spent + v5.price;
					ctx:status("tycoon", "Purchased " .. object.Name);
					if getSetting("NotifyOnSuccessfulPurchase", true) then
						callback7({Title = "Purchased", Description = object.Name, Time = 2});
					end;
					if ctx.stats.purchases % 25 == 0 then
						if getSetting("NotifyOnMilestone", true) then
							callback7({Title = "Farming milestone", Description = ctx.stats.purchases .. " confirmed purchases", Time = 3});
						end;
					end;
				else
					ctx.padAttempts[object] = (ctx.padAttempts[object] or 0) + 1;
					ctx.failures[object] = v.clock() + 2.5;
					ctx:status("tycoon", "Purchase unconfirmed; retrying pad");
				end;
				return tbl;
			end;
		end

	local function setAttribute(arg, arg2, arg3, env, arg4)
		local convert = env[1];
		local slot2 = env[2];
		return function(instance)
			if convert(instance) ~= "Instance" then
				return;
			elseif not(instance.Parent) then
				return;
			end;
			pcall(function()
				local attribute = instance:GetAttribute("BulletCount");
				if attribute then
					if attribute > 0 then
						instance:SetAttribute("BulletCount", 0);
						slot2[5][slot2[4]] += 1;
					end;
				end;
				if instance:GetAttribute("Cooling") == true then
					instance:SetAttribute("Cooling", false);
				end;
			end);
		end;
	end

	local function exclude(env)
		local callback = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local slot4 = env[4];
		local player = env[5];
		local convert = env[6];
		local callback2 = env[7];
		local slot8 = env[8];
		local callback3 = env[9];
		local callback4 = env[10];
		return function(arg, arg2)
			if callback(arg2) ~= "Vector3" then
				return false;
			end;
			if callback(arg) ~= "RaycastParams" then
				return false;
			end;
			local magnitude2 = arg2.Magnitude;
			if magnitude2 < 1.0E-6 then
				return false;
			end;
			local ok, result = pcall(slot2, arg);
			if ok then
				if result == true then
					return false;
				end;
			end;
			ok, result = pcall(slot3, arg);
			if ok then
				if result ~= Enum.RaycastFilterType.Exclude then
					return false;
				end;
			else
				return false;
			end;
			ok, result = pcall(slot4, arg);
			if ok then
				if type(result) ~= "table" then
					return magnitude2 >= 250000;
				end;
			else
				return magnitude2 >= 250000;
			end;
			arg = player.Character;
			if convert(result) then
				if callback2(result, arg) then
					return true;
				end;
			end;
			ok = magnitude2 >= 10000;
			if not ok then
				local x, z = arg2.X, arg2.Z;
				if x * x + z * z <= 1.0E-6 then
					return false;
				end;
			end;
			arg2 = #result;
			local ok2, result2, result3, result4 = pcall(slot8, result, arg2, callback3(), callback4(), arg);
			if not(ok2) then
				return false;
			end;
			if result3 then
				return false;
			end;
			if magnitude2 >= 250000 then
				return true;
			end;
			if ok then
				if callback2(result, arg) then
					return true;
				end;
			end;
			if not(result2) then
				return false;
			end;
			if arg then
				if not(result4) then
					return false;
				end;
			else
				return false;
			end;
			return true;
		end;
	end

	local function limb(env, arg, arg2, arg3)
		local theLimb = env[1];
		local slot2 = env[2];
		return function(arg4)
			if not(arg4) then
				return theLimb.Limb;
			end;
			local v = slot2[arg4.Name];
			arg4 = v and theLimb[v] or theLimb.Limb;
			return arg4;
		end;
	end

	local function cameraGeneration(env, arg, arg2)
		local theCameraBound = env[1];
		local slot2 = env[2];
		local callback = env[3];
		local callback2 = env[4];
		local theCameraMode = env[5];
		local theMouseBehavior = env[6];
		local callback3 = env[7];
		local math = env[8];
		local slot9 = env[9];
		local slot12 = env[12];
		local slot13 = env[13];
		local slot15 = env[15];
		local slot10 = env[10];
		local slot11 = env[11];
		local convert = env[14];
		local task = env[16];
		local callback4 = env[17];
		local vector3 = env[18];
		local vector32 = env[19];
		local callback5 = env[20];
		local slot21 = env[21];
		return function()
			if theCameraBound.CameraBound then
				return;
			elseif not slot2[5][slot2[4]] then
				return;
			end;
			local humanoidRootPart2 = callback();
			local character2 = callback2(humanoidRootPart2) == "Instance" and humanoidRootPart2.Character;
			humanoidRootPart2 = character2 and (character2:FindFirstChild("HumanoidRootPart") or character2:FindFirstChild("UpperTorso") or character2:FindFirstChild("Torso"));
			if not humanoidRootPart2 then
				return;
			end;
			theCameraBound.CameraState = {Mode = theCameraMode.CameraMode, MinZoom = theCameraMode.CameraMinZoomDistance, MaxZoom = theCameraMode.CameraMaxZoomDistance, MouseBehavior = theMouseBehavior.MouseBehavior, FOV = callback3().NobulemGetBaseFOV and callback3().NobulemGetBaseFOV() or slot2[5][slot2[4]].FieldOfView};
			character2 = humanoidRootPart2.CFrame.LookVector;
			theCameraBound.CameraYaw = math.atan2(character2.X, character2.Z);
			theCameraBound.CameraPitch = -0.22;
			theCameraBound.CameraDistance = 22;
			theCameraBound.CameraInitialized = false;
			theCameraBound.CameraGeneration = theCameraBound.CameraGeneration + 1;
			local cameraGeneration2 = theCameraBound.CameraGeneration;
			theCameraBound.CameraBound = true;
			slot12[5][slot12[4]] = slot9:connect(theMouseBehavior.InputBegan, function(part, arg3)
				if arg3 then
					return;
				elseif cameraGeneration2 ~= theCameraBound.CameraGeneration then
					return;
				elseif not(theCameraBound.CameraBound) then
					return;
				end;
				if part.UserInputType == Enum.UserInputType.Touch then
					slot10[5][slot10[4]][part] = part.Position;
					slot11[5][slot11[4]] = nil;
				end;
			end);
			slot13[5][slot13[4]] = slot9:connect(theMouseBehavior.InputEnded, function(arg3)
				if arg3.UserInputType == Enum.UserInputType.Touch then
					slot10[5][slot10[4]][arg3] = nil;
					slot11[5][slot11[4]] = nil;
				end;
			end);
			slot15[5][slot15[4]] = slot9:connect(theMouseBehavior.InputChanged, function(part2, arg3)
				if arg3 then
					return;
				elseif cameraGeneration2 ~= theCameraBound.CameraGeneration then
					return;
				elseif not(theCameraBound.CameraBound) then
					return;
				end;
				if part2.UserInputType == Enum.UserInputType.MouseMovement then
					theCameraBound.CameraYaw = theCameraBound.CameraYaw - part2.Delta.X * 0.004;
					theCameraBound.CameraPitch = math.clamp(theCameraBound.CameraPitch - part2.Delta.Y * 0.004, -1.15, 1.05);
				elseif part2.UserInputType == Enum.UserInputType.MouseWheel then
					theCameraBound.CameraDistance = math.clamp(theCameraBound.CameraDistance - part2.Position.Z * 3, 10, 45);
				elseif part2.UserInputType == Enum.UserInputType.Touch then
					arg3 = slot10[5][slot10[4]][part2];
					slot10[5][slot10[4]][part2] = part2.Position;
					local tbl, magnitude2 = {}, slot10[5][slot10[4]];
					for k, v in convert(magnitude2) do
						if k.UserInputState ~= Enum.UserInputState.End then
							tbl[#tbl + 1] = v;
						end;
					end;
					if#tbl >= 2 then
						magnitude2 = (tbl[1] - tbl[2]).Magnitude;
						if slot11[5][slot11[4]] then
							theCameraBound.CameraDistance = math.clamp(theCameraBound.CameraDistance - (magnitude2 - slot11[5][slot11[4]]) * 0.055, 10, 45);
						end;
						slot11[5][slot11[4]] = magnitude2;
					elseif arg3 then
						local n = part2.Position - arg3;
						theCameraBound.CameraYaw = theCameraBound.CameraYaw - n.X * 0.006;
						theCameraBound.CameraPitch = math.clamp(theCameraBound.CameraPitch - n.Y * 0.006, -1.15, 1.05);
						slot11[5][slot11[4]] = nil;
					end;
				end;
			end);
			slot9:bindRenderStep("NobulemStrafeThirdPerson", 9999, function()
				if cameraGeneration2 ~= theCameraBound.CameraGeneration then
					return;
				elseif theCameraBound.Spectating then
					if not slot2[5][slot2[4]] then
						return;
					end;
				else
					return;
				end;
				local n = callback();
				local character3 = callback2(n) == "Instance" and n.Character;
				local humanoid2, humanoidRootPart3 = character3 and (character3:FindFirstChildOfClass("Humanoid")), character3 and (character3:FindFirstChild("HumanoidRootPart") or character3:FindFirstChild("UpperTorso") or character3:FindFirstChild("Torso"));
				if not(humanoid2 and humanoid2.Health > 0 and humanoidRootPart3) then
					task.defer(function()
						if cameraGeneration2 == theCameraBound.CameraGeneration then
							callback4();
						end;
					end);
					return;
				end;
				theCameraMode.CameraMode = Enum.CameraMode.Classic;
				theCameraMode.CameraMinZoomDistance = 0.5;
				theCameraMode.CameraMaxZoomDistance = 128;
				theMouseBehavior.MouseBehavior = Enum.MouseBehavior.Default;
				n = humanoidRootPart3.Position + vector3.new(0, 2.4, 0);
				local n2, cameraParams = n - vector32.fromOrientation(theCameraBound.CameraPitch, theCameraBound.CameraYaw, 0).LookVector * theCameraBound.CameraDistance, theCameraBound.CameraParams;
				if cameraParams then
				else
					cameraParams = RaycastParams.new();
					cameraParams.FilterType = Enum.RaycastFilterType.Exclude;
					cameraParams.IgnoreWater = true;
					theCameraBound.CameraParams = cameraParams;
				end;
				local v = callback5();
				if theCameraBound.CameraFilterTarget ~= character3 or theCameraBound.CameraFilterLocal ~= v then
					theCameraBound.CameraFilterTarget = character3;
					theCameraBound.CameraFilterLocal = v;
					cameraParams.FilterDescendantsInstances = v and {character3, v} or {character3};
				end;
				character3 = slot21:Raycast(n, n2 - n, cameraParams);
				n2 = if character3 then character3.Position + character3.Normal * 0.75 else n2;
				character3 = n2 - n;
				n2 = if character3.Magnitude < 10 then if character3.Magnitude > 0.01 then n + character3.Unit * 10 else n2 else n2;
				v = vector32.lookAt(n2, n);
				slot2[5][slot2[4]].CameraType = Enum.CameraType.Scriptable;
				slot2[5][slot2[4]].CameraSubject = humanoid2;
				if theCameraBound.CameraInitialized then
					slot2[5][slot2[4]].CFrame = slot2[5][slot2[4]].CFrame:Lerp(v, 0.42);
				else
					slot2[5][slot2[4]].CFrame = v;
					theCameraBound.CameraInitialized = true;
				end;
				slot2[5][slot2[4]].Focus = vector32.new(n);
			end);
		end;
	end

	local function basePart(env2, arg, env, arg2, arg3)
		local slot1 = env[1];
		local callback = env[2];
		return function(instance)
			local engine = instance:FindFirstChild("Engine");
			if engine then
				if engine:IsA("BasePart") then
					return engine;
				end;
			end;
			engine = instance.PrimaryPart;
			if engine then
				if not(slot1[engine.Name]) then
					return engine;
				end;
			end;
			engine = {"Body", "Parts", "Misc"};
			for k, v in callback(engine) do
				k = instance:FindFirstChild(v);
				if k then
					v = callback2(k:GetChildren());
					for k2, v2 in callback(env2:Zm(v)) do
						if v2:IsA("BasePart") then
							if not(slot1[v2.Name]) then
								return v2;
							end;
						end;
					end;
				end;
			end;
			engine = callback2(instance:GetDescendants());
			for k, v in callback(env2:Zm(engine)) do
				if v:IsA("BasePart") then
					if not(slot1[v.Name]) then
						return v;
					end;
				end;
			end;
			return nil;
		end;
	end

	local function fn15(arg, arg2, env, arg3)
		local slot1 = env[1];
		local slot2 = env[2];
		return function()
			local n = 0;
			while true do
				if n <= 0 then
					slot1[5][slot1[4]](slot2[5][slot2[4]]);
					n = 1;
				else
					return;
				end;
			end;
		end;
	end

	local function rPG(arg, arg2, env, arg3)
		local callback = env[1];
		local theBackpack = env[2];
		local convert = env[3];
		local vector3 = env[5];
		local vector32 = env[6];
		local task = env[7];
		local callback2 = env[4];
		return function()
			local v, v2, v3 = callback();
			if not(v) then
				return nil;
			end;
			local rpg = v:FindFirstChild("RPG");
			if rpg then
				return rpg;
			end;
			if not(theBackpack.Backpack:FindFirstChild("RPG")) then
				rpg = convert(function(arg4)
					local rpgGiver = arg4:FindFirstAncestor("RPG Giver");
					arg4 = rpgGiver ~= nil and rpgGiver.Parent == callback2().PurchasedObjects;
					return arg4;
				end);
				if not rpg then
					return nil;
				end;
				local v4, v5 = callback();
				v5.CFrame = vector3.new(rpg.Parent.Position + vector32.new(0, 3, 0));
				task.wait(0.6);
				fireproximityprompt(rpg);
				task.wait(1);
			end;
			local rpg2 = theBackpack.Backpack:FindFirstChild("RPG");
			if rpg2 then
				v3:EquipTool(rpg2);
				task.wait(0.5);
			end;
			return v:FindFirstChild("RPG");
		end;
	end

	local function autoRepairTargets(arg, env, arg2)
		local theAutoRepairTargets = env[1];
		local convert = env[2];
		return function(arg3)
			local value2 = theAutoRepairTargets.AutoRepairTargets and theAutoRepairTargets.AutoRepairTargets.Value;
			if type(value2) ~= "table" then
				return true;
			end;
			local v = value2[convert(arg3)];
			return v == true;
		end;
	end

	local function damageMult(arg, arg2, env, arg3)
		local instance = env[1];
		local slot2 = env[2];
		local table = env[3];
		local theCleanups = env[4];
		local theEnabled = env[5];
		local theDisableFallDamage = env[6];
		local task = env[7];
		return function()
			local acsEngine = instance:WaitForChild("ACS_Engine", 30);
			local serverConfigs = acsEngine and (acsEngine:WaitForChild("ServerConfigs", 30));
			local config, flag, result = serverConfigs and (serverConfigs:WaitForChild("Config", 30)), false;
			if config then
				flag, result = pcall(slot2, config, true);
			else
			end;
			local v;
			if if flag then type(result) ~= "table" else not flag then
				result = nil;
				v = result;
			else
				v = result;
			end;
			local damageMult2, v2 = v and v.DamageMult;
			serverConfigs = instance:FindFirstChild("Packages");
			local knit, flag2, result2 = serverConfigs and (serverConfigs:FindFirstChild("Knit")), false;
			if knit then
				flag2, result2 = pcall(slot2, knit, true);
			else
			end;
			local function fn16()
			end;
			local function fn17()
				if v then
					if v.DamageMult == 0 then
						if damageMult2 ~= 0 then
							v.DamageMult = damageMult2;
						end;
					end;
				end;
				if v2 then
					if rawget(v2, "Fire") == fn16 then
						rawset(v2, "Fire", nil);
					end;
				end;
			end;
			table.insert(theCleanups.cleanups, fn17);
			serverConfigs = flag2;
			while theCleanups.alive do
				if v then
					config = theEnabled.Enabled or (theDisableFallDamage.DisableFallDamage and theDisableFallDamage.DisableFallDamage.Value) == true;
					if config and v.DamageMult ~= 0 then
						v.DamageMult = 0;
					elseif config then
					elseif v.DamageMult == 0 then
						if damageMult2 ~= 0 then
							v.DamageMult = damageMult2;
						end;
					end;
				end;
				if not v2 and serverConfigs and type(result2) == "table" then
					knit, acsEngine = pcall(result2.GetService, "OxygenService");
					local suffocatePlayer = knit and type(acsEngine) == "table" and acsEngine.SuffocatePlayer;
					if type(suffocatePlayer) == "table" then
						v2 = suffocatePlayer;
					else
					end;
				else
				end;
				if v2 then
					local flag3, value2 = (theDisableFallDamage.AntiDrown and theDisableFallDamage.AntiDrown.Value) == true, rawget(v2, "Fire");
					if flag3 and value2 ~= fn16 then
						rawset(v2, "Fire", fn16);
					elseif flag3 then
					elseif value2 == fn16 then
						rawset(v2, "Fire", nil);
					end;
				end;
				task.wait(0.5);
			end;
			fn17();
		end;
	end

	local function write(arg, env)
		local theIsfrozen = env[1];
		local getSetting = env[2];
		local getSetting2 = env[3];
		return function(arg2, arg3, arg4)
			local settings = arg3.settings;
			if theIsfrozen.isfrozen(settings) then
				return;
			end;
			local RG_FullAuto = arg2:stock(settings, "Mode");
			local flag = arg4 and ((settings.GunType == nil or settings.GunType == 0) and RG_FullAuto ~= "RPG" and RG_FullAuto ~= "Javelin" and RG_FullAuto ~= "Explosive");
			RG_FullAuto = flag and (getSetting("RG_FullAuto"));
			arg2:write(settings, "Mode", "Auto", RG_FullAuto);
			if type(settings.FireModes) == "table" then
				arg2:write(settings.FireModes, "Auto", true, RG_FullAuto);
				arg2:write(settings.FireModes, "ChangeFiremode", true, RG_FullAuto);
			end;
			RG_FullAuto = arg4 and getSetting("RG_NoSpread") and getSetting2("RG_SpreadPct", 0, 0, 100) / 100 or nil;
			arg2:scaled(settings, "AimInaccuracyStepAmount", RG_FullAuto);
			arg2:scaled(settings, "WalkMultiplier", RG_FullAuto);
			RG_FullAuto = arg4 and getSetting("RG_NoRecoil") and getSetting2("RG_RecoilPct", 0, 0, 100) / 100 or nil;
			arg2:scaled(settings, "RecoilPowerStepAmount", RG_FullAuto);
			arg2:scaled(settings, "RecoilPunch", RG_FullAuto);
			arg2:scaled(settings, "SwayBase", arg4 and getSetting("RG_NoSway") and 0 or nil);
			arg2:write(settings, "Cooldown", false, arg4 and getSetting("RG_NoCooldown") and arg2:stock(settings, "Cooldown") ~= nil);
			arg2:write(settings, "EquipDelay", 0, arg4 and getSetting("RG_InstantEquip") and type(arg2:stock(settings, "EquipDelay")) == "number");
			settings = (arg4 and getSetting("RG_FastReload") or arg3.animations) and arg2:animations(arg3);
			if settings then
				arg2:write(settings, "ReloadAnim", arg3.instantReload, arg4 and getSetting("RG_FastReload"));
			end;
		end;
	end

	local function personalFaction(arg, arg2, env)
		local convert = env[1];
		return function(setting)
			local personalFactionData = setting:FindFirstChild("PersonalFactionData");
			setting = personalFactionData and (personalFactionData:FindFirstChild("PersonalFaction"));
			personalFactionData = setting and setting.Value ~= "" and convert(setting.Value) or nil;
			return personalFactionData;
		end;
	end

	local function toggle(arg, arg2, env)
		local theAlive = env[1];
		local theUnloaded = env[2];
		local convert = env[3];
		local slot4 = env[4];
		local slot5 = env[5];
		local v = env[6];
		local convert2 = env[7];
		local task = env[8];
		return function()
			while true do
				local flag = theAlive.alive and not theUnloaded.Unloaded;
				if not flag then
					break;
				end;
				for k, v2 in convert(slot4) do
					if slot5[v2.toggle] then
						if slot5[v2.toggle].Value then
							if v.clock() >= v2.nextAt then
								convert2(k);
							end;
						end;
					end;
				end;
				task.wait(0.5);
			end;
		end;
	end

	local function tKStreamGunfire(env, arg, arg2, arg3)
		local getSetting = env[1];
		local getSetting2 = env[2];
		local getSetting3 = env[3];
		return function(arg4, ...)
			if not(getSetting("TKStreamGunfire", true)) then
				return;
			end;
			local v = getSetting2("#", ...);
			getSetting3(arg4, v > 0 and getSetting2(v, ...) or nil, "Turret");
		end;
	end

	local function fn16(env)
		local theCurrentCamera = env[1];
		local slot2 = env[2];
		return function()
			slot2[5][slot2[4]] = theCurrentCamera.CurrentCamera;
			local v = slot2[5][slot2[4]];
			return v;
		end;
	end

	local function ctl(env, arg, arg2)
		local theCountermeasureTypes = env[1];
		local callback = env[2];
		local convert = env[3];
		local theHandlers = env[4];
		local slot5 = env[5];
		local callback2 = env[6];
		local v = env[7];
		local table = env[8];
		local task = env[9];
		local textLabel = env[10];
		return function(arg3)
			local tbl, v2, vehicle = theCountermeasureTypes.CountermeasureTypes and theCountermeasureTypes.CountermeasureTypes.Value or {}, callback();
			local seatPart, tbl2, handlers = vehicle and vehicle.SeatPart, {}, theHandlers.handlers;
			for k, handler in convert(handlers) do
				vehicle = type(handler.ctl) == "table" and handler.ctl.vehicle;
				if k.Parent then
					if handler.ctl.disabled then
						theHandlers.handlers[k] = nil;
					elseif seatPart then
						if vehicle then
							if seatPart:IsDescendantOf(vehicle) then
								if tbl[slot5[handler.kind]] then
									if not(callback2(vehicle, handler.kind)) then
										if v.clock() - (theHandlers.last[k] or 0) > 1 then
											theHandlers.last[k] = v.clock();
											table.insert(tbl2, slot5[handler.kind]);
											task.spawn(pcall, handler.fn, nil, Enum.UserInputState.Begin);
										end;
									end;
								end;
							end;
						end;
					end;
				else
					theHandlers.handlers[k] = nil;
				end;
			end;
			if#tbl2 > 0 then
				textLabel:SetText("Countermeasures: " .. arg3 .. " - " .. table.concat(tbl2, ", "));
			end;
		end;
	end

	local function writing(arg, arg2, env, arg3)
		local theWriting = env[1];
		local slot2 = env[2];
		return function(arg4, arg5)
			theWriting.Writing = true;
			pcall(slot2, arg4, arg5);
			theWriting.Writing = false;
		end;
	end

	local function attachments(arg, env, arg2)
		local callback = env[1];
		local instance = env[2];
		return function(arg3)
			local v = callback();
			local v2 = v and (v:FindFirstChild(arg3));
			if not v2 then
				return nil;
			end;
			local tbl = {FindFirstChild = function(arg4, arg5)
				if arg5 == arg3 then
					return v2;
				elseif arg5 == "S" .. arg3 then
					return v2;
				end;
				return v:FindFirstChild(arg5);
			end};
			local tbl2 = {WaitForChild = function(arg4, arg5)
				arg4 = arg5 == "Attachments" and tbl or instance:WaitForChild(arg5);
				return arg4;
			end};
			return tbl2;
		end;
	end

	local function fields(env)
		local convert = env[1];
		local slot2 = env[2];
		local theHistory = env[3];
		local slot4 = env[4];
		return function(arg, arg2)
			local v = convert(arg2);
			if not(v) then
				return false;
			end;
			if arg == slot2 then
				arg2 = theHistory.history[v];
				return arg2 ~= nil;
			end;
			if arg == slot4 then
				arg2 = theHistory.fields[v] ~= nil or type(v.FireModes) == "table" and theHistory.fields[v.FireModes] ~= nil;
				return arg2;
			end;
			return false;
		end;
	end

	local function filled(arg, env, arg2)
		local getSetting = env[1];
		local theBoxStyle = env[2];
		local getSetting2 = env[3];
		local slot4 = env[4];
		local vector3 = env[5];
		local math = env[6];
		local callback = env[7];
		return function(arg3, arg4, arg5, arg6, arg7)
			local enemyBoxColor = getSetting(arg3, "EnemyBoxColor");
			if theBoxStyle.BoxStyle ~= "Corner" then
				local v = getSetting2(arg3, "boxOutline", "Square");
				v.Filled = false;
				v.Thickness = 3;
				v.Color = slot4;
				v.Position, v.Size = vector3.new(arg4, arg5), vector3.new(arg6, arg7);
				v = getSetting2(arg3, "box", "Square");
				v.Filled = false;
				v.Thickness = 1;
				v.Color = enemyBoxColor;
				v.Position, v.Size = vector3.new(arg4, arg5), vector3.new(arg6, arg7);
				return;
			end;
			local v, n = math.max(arg6 * 0.28, 2), 0;
			for i = 0, 1, 1 do
				for i2 = 0, 1, 1 do
					n += 1;
					local v2 = vector3.new(arg4 + i * arg6, arg5 + i2 * arg7);
					local n2, n3 = v2 + vector3.new(i == 0 and v or -v, 0), v2 + vector3.new(0, i2 == 0 and v or -v);
					callback(arg3, "cornerA" .. n, v2, n2, slot4, 3);
					callback(arg3, "cornerB" .. n, v2, n3, slot4, 3);
					callback(arg3, "cornerC" .. n, v2, n2, enemyBoxColor, 1);
					callback(arg3, "cornerD" .. n, v2, n3, enemyBoxColor, 1);
				end;
			end;
		end;
	end

	local function dim(env, arg)
		local theLogKillFeed = env[1];
		local getSetting = env[2];
		local convert = env[3];
		local convert2 = env[4];
		local table = env[5];
		local callback = env[6];
		local string = env[7];
		local callback2 = env[8];
		local getSetting2 = env[9];
		local theTime = env[10];
		return function(...)
			if theLogKillFeed.Enabled then
				if not(theLogKillFeed.LogKillFeed) then
					return;
				end;
			else
				return;
			end;
			local tbl, v = {}, getSetting("#", ...);
			for i = 1, v, 1 do
				local v2 = getSetting(i, ...);
				v2 = if convert(v2) == "Instance" then v2.Name else v2;
				if type(v2) == "string" or type(v2) == "number" then
					tbl[#tbl + 1] = convert2(v2);
				end;
			end;
			if#tbl == 0 then
				return;
			end;
			v = table.concat(tbl, " \194\183 ");
			callback(string.format("[%s] FEED %s", callback2(), v), string.format("%s  %s  %s", getSetting2(theTime.time, callback2()), getSetting2(theTime.dim, "\226\152\176 feed"), v));
		end;
	end

	local function distancePosition(arg, env, arg2)
		local callback = env[1];
		local convert = env[2];
		local table = env[3];
		return function(arg3)
			local v, v2 = callback();
			if not(v2) then
				return arg3;
			end;
			local position2 = v2.Position;
			for k, v3 in convert(arg3) do
				v3.distance = (v3.position - position2).Magnitude;
			end;
			table.sort(arg3, function(arg4, arg5)
				return arg4.distance > arg5.distance;
			end);
			return arg3;
		end;
	end

	local function previous(env)
		local slot1 = env[1];
		local callback = env[2];
		return function(arg, arg2, arg3, arg4)
			if not(arg2) then
				return;
			end;
			if arg4 and not slot1[arg] then
				local tbl = {};
				for k, v in callback(arg3) do
					tbl[k] = arg2[k];
					arg2[k] = v;
				end;
				slot1[arg] = {root = arg2, previous = tbl};
			elseif if arg4 then not arg4 else slot1[arg] then
				local previous2 = slot1[arg].previous;
				for k, v in callback(previous2) do
					slot1[arg].root[k] = v;
				end;
				slot1[arg] = nil;
			end;
		end;
	end

	local function fn17(arg, arg2, env, arg3)
		local convert = env[1];
		local convert2 = env[2];
		local slot3 = env[3];
		local callback = env[4];
		local slot5 = env[5];
		return function(arg4, arg5, arg6)
			local v = convert(arg5);
			if v then
				if convert2(arg4) ~= "Instance" then
					return v;
				end;
			else
				return v;
			end;
			slot3[arg4] = v;
			arg5 = callback(arg4, arg6);
			if arg5 then
				slot5[arg5] = v;
			end;
			return v;
		end;
	end

	local function cameraConnection(arg, env, arg2)
		local theCurrentCamera = env[1];
		local slot2 = env[2];
		local convert = env[4];
		local slot3 = env[3];
		return function(arg3)
			local currentCamera2 = theCurrentCamera.CurrentCamera;
			if not(currentCamera2) then
				return;
			end;
			if arg3.camera ~= currentCamera2 then
				if arg3.cameraConnection then
					arg3.cameraConnection:Disconnect();
				end;
				arg3.camera = currentCamera2;
				arg3.cameraConnection = slot2:connect(currentCamera2.ChildAdded, function(arg4)
					if slot3:active() then
						slot3:watch(arg4);
					end;
				end);
			end;
			for k, child in convert(currentCamera2:GetChildren()) do
				arg3:watch(child);
			end;
		end;
	end

	local function lastInfoAt(env, arg, arg2)
		local theUnloaded = env[1];
		local theHeartbeat = env[2];
		local slot3 = env[3];
		local callback = env[4];
		local convert = env[5];
		local v = env[6];
		local theLastStatusAt = env[7];
		local slot8 = env[8];
		local slot9 = env[9];
		return function()
			while true do
				local unloaded = theUnloaded.Unloaded;
				if unloaded then
					break;
				end;
				theHeartbeat.Heartbeat:Wait();
				if theUnloaded.Unloaded then
					break;
				end;
				local ok, lastStatusAt = pcall(slot3);
				if not(ok) then
					if callback().NobulemDebug then
						warn("[Targets] " .. convert(lastStatusAt));
					end;
				end;
				lastStatusAt = v.clock();
				if lastStatusAt - theLastStatusAt.LastStatusAt > 0.25 then
					theLastStatusAt.LastStatusAt = lastStatusAt;
					pcall(slot8);
				end;
				if lastStatusAt - theLastStatusAt.LastInfoAt > 0.1 then
					theLastStatusAt.LastInfoAt = lastStatusAt;
					pcall(slot9);
				end;
			end;
			pcall(function()
				theHeartbeat:UnbindFromRenderStep("NobulemTargetSpectate");
			end);
			theLastStatusAt.CameraBound = false;
		end;
	end

	local function setVehicle(arg, env, arg2, arg3)
		local slot1 = env[1];
		return function()
			slot1:setVehicle(nil);
		end;
	end

	local function escapedFor(env, arg)
		local theAlive = env[1];
		local theUnloaded = env[2];
		local slot3 = env[3];
		local theConnections = env[4];
		local callback = env[5];
		local callback2 = env[6];
		local convert = env[7];
		local convert2 = env[8];
		local math = env[9];
		local vector3 = env[10];
		local theNukeESP = env[11];
		local convert3 = env[12];
		local string = env[13];
		local callback3 = env[14];
		local theNukeEscapeRadius = env[15];
		local callback4 = env[16];
		local getSetting = env[17];
		local convert4 = env[18];
		local textLabel = env[19];
		local convert5 = env[20];
		local instance = env[21];
		local convert6 = env[22];
		local task = env[23];
		return function()
			local flag = false;
			while true do
				local flag2 = theAlive.alive and not theUnloaded.Unloaded;
				if not flag2 then
					break;
				end;
				flag = flag or pcall(slot3) and #theConnections.connections > 0;
				local v, visuals, tbl = callback(), callback2(), {};
				for k, v2 in convert(v) do
					tbl[v2] = true;
					flag2 = convert2(v2);
					k = visuals and math.floor((vector3.new(visuals.Position.X, 0, visuals.Position.Z) - vector3.new(flag2.X, 0, flag2.Z)).Magnitude) or 0;
					if theNukeESP.NukeESP then
						if theNukeESP.NukeESP.Value then
							convert3(v2).text.Text = string.format("NUKE [%d studs from impact]", k);
						else
							callback3(v2);
						end;
					else
						callback3(v2);
					end;
					local n = theNukeEscapeRadius.NukeEscapeRadius and theNukeEscapeRadius.NukeEscapeRadius.Value or 2000;
					if theNukeESP.NukeAutoEscape then
						if theNukeESP.NukeAutoEscape.Value then
							if visuals then
								if k < n then
									if theConnections.escapedFor ~= v2 then
										if callback4(flag2, n) then
											theConnections.escapedFor = v2;
											getSetting("Nuke", "Escaped the blast radius", 4, nil, "success");
										end;
									end;
								end;
							end;
						end;
					end;
				end;
				visuals = theConnections.visuals;
				for k in convert4(visuals) do
					if tbl[k] then
						if not(k.Parent) then
							callback3(k);
						end;
					else
						callback3(k);
					end;
				end;
				if#v > 0 then
					textLabel:SetText("Nuke: Missile in flight");
				elseif theConnections.warning then
					textLabel:SetText("Nuke: Launched by " .. convert5(theConnections.warning));
				else
					flag2 = instance and (instance:GetAttribute("NukeCooldown"));
					tbl = convert6(flag2) == "number" and flag2 - workspace:GetServerTimeNow() or 0;
					textLabel:SetText(tbl > 0 and string.format("Nuke: Silo cooldown %dm %ds", tbl // 60, math.floor(tbl % 60)) or "Nuke: Silo ready");
				end;
				task.wait(#v > 0 and 0.1 or 1);
			end;
		end;
	end

	local function paint(arg, env, arg2, arg3)
		local player = env[1];
		local theCurrentCamera = env[2];
		return function(arg4)
			local character2 = player.Character;
			local tool = character2 and (character2:FindFirstChildOfClass("Tool"));
			if not(tool) then
				return;
			end;
			local currentCamera2 = theCurrentCamera.CurrentCamera;
			local v = currentCamera2 and currentCamera2:FindFirstChild(tool.Name);
			currentCamera2 = v and v:FindFirstChild(tool.Name);
			if currentCamera2 then
				if currentCamera2:FindFirstChild("Handle") then
					arg4:paint(currentCamera2, tool.Name, false);
				end;
			end;
			v = character2:FindFirstChild("S" .. tool.Name);
			if v then
				arg4:paintWorld(v);
			end;
		end;
	end

	local function staff(env)
		local convert = env[1];
		local theStaff = env[2];
		local table = env[3];
		local textLabel = env[4];
		return function()
			local tbl = {};
			for k, v in convert(theStaff.staff) do
				if k.Parent then
					tbl[#tbl + 1] = ("%s (%s)"):format(k.Name, v.role);
				end;
			end;
			table.sort(tbl);
			textLabel:SetText(#tbl == 0 and "Staff in server: none" or "Staff in server: " .. table.concat(tbl, ", "));
		end;
	end

	local function object(arg, arg2, env, arg3)
		local vector3 = env[1];
		local theFrame = env[2];
		return function(arg4, arg5, arg6)
			local tbl = arg4.drawings[arg5];
			if tbl then
			else
				tbl = {object = vector3.new(arg6), visible = false};
				tbl.object.Visible = false;
				tbl.object.Transparency = 1;
				tbl.object.ZIndex = (arg5 == "fill" or arg5 == "boxOutline" or arg5 == "barBack" or arg5:sub(1, 7) == "cornerA" or arg5:sub(1, 7) == "cornerB") and 1 or 2;
				if arg6 == "Text" then
					tbl.object.Outline = true;
					tbl.object.Font = 2;
				end;
				arg4.drawings[arg5] = tbl;
			end;
			tbl.frame = theFrame.frame;
			if not(tbl.visible) then
				tbl.visible = true;
				tbl.object.Visible = true;
			end;
			return tbl.object, tbl;
		end;
	end

	local function getController(env, arg, arg2)
		local theGetController = env[1];
		return function()
			local MunitionController = theGetController and theGetController.GetController("MunitionController");
			return MunitionController;
		end;
	end

	local function keepAt(arg, env, arg2)
		local v = env[1];
		local theKeepAt = env[2];
		local callback = env[3];
		local callback2 = env[4];
		return function(part)
			local v2 = v.clock();
			if v2 - theKeepAt.KeepAt < 2 then
				return;
			end;
			local v3, v4 = callback();
			if v4 then
				if not(theKeepAt.HardVoided) then
					if (v4.Position - part.Position).Magnitude < 300 then
						return;
					end;
				end;
			end;
			theKeepAt.KeepAt = v2;
			callback2(part.Position, 2);
		end;
	end

	local function holdDuration(env, arg)
		local slot1 = env[1];
		local thePause = env[2];
		return function(arg2, arg3)
			if arg3 == slot1 then
				if thePause.Enabled then
					thePause.pause(arg2.HoldDuration + 1);
				end;
			end;
		end;
	end

	local function fn18(env, arg)
		local slot1 = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local convert = env[4];
		return function()
			local v = slot1 or slot2;
			if not(v) then
				return nil;
			end;
			local ok, result = pcall(slot3, v);
			if ok then
				if convert(result) ~= "Instance" then
					return nil;
				end;
			else
				return nil;
			end;
			return result;
		end;
	end

	local function lastScan(env, arg, arg2, arg3)
		local theEnabled = env[1];
		local slot2 = env[2];
		local v = env[3];
		local slot4 = env[4];
		local callback = env[5];
		local callback2 = env[6];
		return function(arg4)
			if not(theEnabled.enabled) then
				return;
			end;
			slot2[5][slot2[4]] += arg4;
			if slot2[5][slot2[4]] < 0.1 then
				return;
			end;
			slot2[5][slot2[4]] = 0;
			if v.clock() - slot4[5][slot4[4]] >= 1.5 then
				slot4[5][slot4[4]] = v.clock();
				callback();
			end;
			if v.clock() - theEnabled.lastScan >= 0.3 then
				theEnabled.lastScan = v.clock();
				callback2();
			end;
		end;
	end

	local function characterHealth(env)
		local player = env[1];
		return function()
			local character2 = player.Character;
			if character2 then
				if not(character2.Parent) then
					return true;
				end;
			else
				return true;
			end;
			local humanoid2 = character2:FindFirstChildOfClass("Humanoid");
			if not(humanoid2) then
				return true;
			end;
			return humanoid2.Health <= 0;
		end;
	end

	local function delegate(env, arg, arg2)
		local slot1 = env[1];
		local callback = env[2];
		local theDelegated = env[3];
		local convert = env[4];
		local task = env[5];
		return function(arg3)
			local toggle2 = arg3.delegate.toggle;
			if not(slot1[toggle2]) then
				return "the " .. arg3.delegate.box .. " box is missing";
			end;
			callback();
			if not(slot1[toggle2].Value) then
				pcall(function()
					slot1[toggle2]:SetValue(true);
				end);
			end;
			theDelegated.delegated[toggle2] = true;
			convert("Running the " .. arg3.delegate.box .. " farm for this objective");
			task.wait(2);
		end;
	end

	local function vtype(env, arg, arg2)
		local convert = env[1];
		local callback = env[2];
		local convert2 = env[3];
		local task = env[4];
		local slot5 = env[5];
		local callback2 = env[6];
		local theSpendCache = env[7];
		return function(arg3)
			local v, v2 = convert(arg3.vtype);
			if not(v2) then
				return "owns no " .. arg3.vtype .. " that costs Parts";
			end;
			if not(v) then
				callback(("Waiting for %s Parts (%d of %d for the cheapest %s)"):format(v2.resource, convert2(v2.resource), v2.cost, v2.name));
				task.wait(2);
				return;
			end;
			v2 = slot5[arg3.vtype];
			local v3, v4 = callback2(v2.remote and arg3.vtype or v2.folder, true, v.name);
			theSpendCache.spendCache = {};
			if not(v3) then
				return v4;
			end;
			callback(("Spent %d Parts spawning %s"):format(v.cost, v.name));
			task.wait(1.5);
		end;
	end

	local function promptPart(arg)
		return function(object)
			local promptPart2 = object and (object:FindFirstChild("PromptPart"));
			return promptPart2 and (promptPart2:FindFirstChildWhichIsA("ProximityPrompt"));
		end;
	end

	local function boatPivot(arg, arg2, arg3)
		return function(object)
			local body, functionality, seats = object:FindFirstChild("Body"), object:FindFirstChild("Functionality"), object:FindFirstChild("Seats");
			return body and body:FindFirstChild("TargetPart") or functionality and (functionality:FindFirstChild("TargetPart") or functionality:FindFirstChild("Engine")) or seats and (seats:FindFirstChild("DriversSeat")) or object:FindFirstChild("MainPart") or object:FindFirstChild("TargetPart") or object:FindFirstChild("BoatPivot");
		end;
	end

	local function cashCollector(env)
		local theHeldJob = env[1];
		local callback = env[2];
		local callback2 = env[3];
		local vector3 = env[4];
		return function(ctx, arg)
			if theHeldJob.heldJob() then
				return false;
			end;
			local v = ctx:cashCollector();
			local v2 = callback(v);
			if v2 then
			else
				local v3 = callback2();
				local v4 = callback(v3);
				if v4 then
					ctx:status(arg, "Loading cash collector");
					if theHeldJob.travelTo(v4 + vector3.new(0, 5, 0), {owner = arg, snap = true, direct = true}) then
						ctx:waitFor(function()
							v = ctx:cashCollector();
							local v5 = v;
							return v5 ~= nil;
						end, 3, arg);
						v2 = callback(v);
					else
					end;
				else
				end;
				if not(v2) then
					ctx:status(arg, "Waiting for cash collector");
					return false;
				end;
			end;
			local v3 = theHeldJob.cashValue();
			v2 = if v:IsA("BasePart") then v2 + vector3.new(0, v.Size.Y / 2 + 3, 0) else v2;
			if not(theHeldJob.travelTo(v2, {owner = arg, snap = true, loadedTarget = v})) then
				return false;
			end;
			local v4 = v;
			local function fn19()
				local v5 = theHeldJob.cashValue();
				return v5 > v3;
			end;
			return (ctx:touchUntil(v4, v2, fn19, 2, arg, true));
		end;
	end

	local function jobs(env)
		local v = env[1];
		local theSide = env[2];
		local callback = env[3];
		local callback2 = env[4];
		local callback3 = env[5];
		local callback4 = env[6];
		local math = env[7];
		local callback5 = env[8];
		local slot9 = env[9];
		local convert = env[10];
		local slot11 = env[11];
		local player = env[12];
		local convert2 = env[13];
		local table = env[14];
		local thePickupPrompt = env[15];
		local string = env[16];
		return function(arg)
			local labels, v2, side = arg.diagnostics.labels, v.clock(), theSide.side or arg.manualCash and "cash";
			local v3, v4, str = side and arg.diagnostics.jobs[side], callback();
			callback2(labels.active, "Active: " .. (side and callback3(side) or "Idle"));
			local target = v3 and v3.target;
			local held, target2 = target and (callback4(target)), "None";
			if target then
				target2 = ((v3.kind or "Travel") .. " - " .. target.Name:sub(1, 42)) .. (held and str and " | " .. math.floor((str.Position - held).Magnitude) .. " studs" or " | no longer loaded");
				target2 = if v3.attempt then target2 .. " | attempt " .. v3.attempt else target2;
			else
				target2 = if arg.move then "Travelling to position" else target2;
			end;
			callback2(labels.target, "Target: " .. target2);
			local collectiblesInventory2, tbl, n = arg.controller and arg.controller.CollectiblesInventory, {}, 0;
			for k in callback5(slot9) do
				held = collectiblesInventory2 and collectiblesInventory2[k];
				if type(held) == "table" then
					for k2, v5 in callback5(held) do
						local instance, flag = type(v5) == "table" and v5.Instance, false;
						if str then
							if convert(instance) == "Instance" then
								if instance:IsDescendantOf(slot11) then
									if instance:GetAttribute("Claimed") == true then
										k2 = instance:GetAttribute("LastClaimedPlayer");
										local flag2, v6, v7 = k2 == nil or k2 == player.Name or k2 == player.UserId or k2 == convert2(player.UserId), callback4(instance), arg.carryEvidence[v5];
										flag = flag2 and v6 ~= nil and ((v6 - str.Position).Magnitude <= 16 or v7 and v7.character == player.Character and v2 - v7.seen <= 0.75);
									else
									end;
								else
								end;
							else
							end;
						else
						end;
						if flag then
							tbl[#tbl + 1] = k;
						else
							n += 1;
						end;
					end;
				else
				end;
			end;
			table.sort(tbl);
			held = #tbl > 0 and table.concat(tbl, ", ") or "None";
			held = if collectiblesInventory2 then if n > 0 then held .. " | " .. n .. " stale/unverified entries" else held else "Inventory not loaded";
			callback2(labels.held, "Held: " .. held);
			held = arg.prompt;
			if held then
			else
				if target then
					collectiblesInventory2 = target:FindFirstChild("DepositPrompt") or thePickupPrompt.pickupPrompt(target);
					held = collectiblesInventory2 or (if target:IsA("ProximityPrompt") then target else collectiblesInventory2) or (target:FindFirstChildWhichIsA("ProximityPrompt"));
				else
				end;
			end;
			collectiblesInventory2 = "None";
			if held then
				if held.Parent then
					target = callback4(held.Parent);
					local magnitude2, str2 = str and target and (str.Position - target).Magnitude, (held.Enabled and "Enabled" or "Disabled") .. " | hold " .. held.HoldDuration .. "s";
					collectiblesInventory2 = if magnitude2 then str2 .. " | " .. string.format("%.1f", magnitude2) .. "/" .. held.MaxActivationDistance .. " studs" else str2;
				else
				end;
			else
			end;
			callback2(labels.prompt, "Prompt: " .. collectiblesInventory2);
			collectiblesInventory2 = side or arg.diagnostics.lastJob;
			target, tbl, held = collectiblesInventory2 and arg.jobs[collectiblesInventory2], labels.state, side and "Status: ";
			str, side = held or "Last status: ", target and target.status or v3 and v3.kind;
			callback2(tbl, str .. (side or "Idle"));
			str = collectiblesInventory2 and arg.diagnostics.jobs[collectiblesInventory2] and arg.diagnostics.jobs[collectiblesInventory2].target;
			side = math.max(target and target.nextRun or 0, arg.carryRetryAt[collectiblesInventory2] or 0, str and arg.failures[str] or 0);
			callback2(labels.retry, "Retry: " .. (side > v2 and math.ceil(side - v2) .. "s" or "None"));
			collectiblesInventory2 = arg.diagnostics.lastFailure;
			callback2(labels.failure, "Last issue: " .. (collectiblesInventory2 and callback3(collectiblesInventory2.job) .. ": " .. collectiblesInventory2.reason .. " | " .. math.floor(v2 - collectiblesInventory2.time) .. "s ago" or "None"));
		end;
	end

	local function aCS(env, arg, arg2, arg3)
		local instance = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		return function(object)
			local configurations = instance:FindFirstChild("Configurations");
			local acsGuns = configurations and (configurations:FindFirstChild("ACS_Guns"));
			configurations = acsGuns and acsGuns:FindFirstChild(object.Name);
			object = configurations and (configurations:FindFirstChild("Settings"));
			if object then
				if not(object:IsA("ModuleScript")) then
					return nil;
				end;
			else
				return nil;
			end;
			configurations = slot2[object];
			if configurations then
				return configurations;
			end;
			acsGuns, configurations = pcall(slot3, object);
			if acsGuns then
				if type(configurations) ~= "table" then
					return nil;
				end;
			else
				return nil;
			end;
			slot2[object] = configurations;
			return configurations;
		end;
	end

	local function fn19(env, arg, arg2)
		local slot1 = env[1];
		return function(arg3)
			local v = slot1[arg3];
			return v ~= nil and v.Value == true;
		end;
	end

	local function findFirstAncestorOfClass(arg, arg2, arg3, env, arg4, arg5)
		local convert = env[1];
		local slot2 = env[2];
		return function(arg6, object)
			if convert(object) ~= "Instance" then
				return false;
			elseif not(object.Parent) then
				return false;
			end;
			local model2 = (object:FindFirstAncestorOfClass("Model"));
			while model2 do
				object = slot2:GetPlayerFromCharacter(model2);
				if object then
					return arg6:isPlayerLoading(object, model2);
				end;
				model2 = (model2:FindFirstAncestorOfClass("Model"));
			end;
			return false;
		end;
	end

	local function manualCash(env, arg)
		local theActiveLease = env[1];
		local theManualCash = env[2];
		return function()
			local flag = theActiveLease.activeLease ~= nil or theManualCash.manualCash == true or theManualCash.move ~= nil;
			return flag;
		end;
	end

	local function lockOnTime(env2, arg, arg2, arg3, env, arg4)
		local getSetting = env[1];
		local callback = env[2];
		local callback2 = env[3];
		local table = env[4];
		local instance = env[5];
		local slot6 = env[6];
		local convert = env[7];
		return function(arg5, arg6)
			local VL_MissileInstantLock, VL_MissileLockAny = getSetting("VL_MissileInstantLock"), getSetting("VL_MissileLockAny");
			for k, lock in callback(arg5.locks) do
				k = rawget(lock, "settings");
				if type(k) == "table" then
					if arg5.lockStock[k] == nil then
						arg5.lockStock[k] = k.LockOnTime or false;
					end;
					lock = arg5.lockStock[k] or nil;
					lock = VL_MissileInstantLock and 0.05 or lock;
					if k.LockOnTime ~= lock then
						k.LockOnTime = lock;
					end;
				end;
			end;
			if arg6 < arg5.nextLockSync then
				return;
			end;
			arg5.nextLockSync = arg6 + 1;
			arg6 = arg5.locks;
			for k, v in callback(arg6) do
				VL_MissileInstantLock, k = rawget(v, "TargetList"), arg5.lockAdded[v];
				if type(VL_MissileInstantLock) == "table" then
					if k then
						for k2 in callback2(k) do
							if if VL_MissileLockAny then not k2.Parent else not VL_MissileLockAny then
								local v2 = table.find(VL_MissileInstantLock, k2);
								if v2 then
									table.remove(VL_MissileInstantLock, v2);
								end;
								k[k2] = nil;
							end;
						end;
					end;
					if VL_MissileLockAny and instance then
						k = k or {};
						arg5.lockAdded[v] = k;
						local tbl = {};
						for k2, v2 in callback(VL_MissileInstantLock) do
							tbl[v2] = true;
						end;
						for k2, v2 in callback2(slot6) do
							k2 = instance:FindFirstChild(v2);
							if k2 then
								v2 = convert2(k2:GetChildren());
								for k3, v3 in callback(env2:Zm(v2)) do
									if not(tbl[v3]) then
										if v3 ~= arg5.vehicle then
											if v3.Name ~= "Delorean" then
												if convert(v3) then
													tbl[v3] = true;
													table.insert(VL_MissileInstantLock, v3);
													k[v3] = true;
												end;
											end;
										end;
									end;
								end;
							end;
						end;
					end;
				end;
			end;
			arg6 = arg5.targetLists;
			for k, v in callback(arg6) do
				VL_MissileInstantLock = arg5.targetListAdded[v];
				if VL_MissileLockAny and instance then
					VL_MissileInstantLock = VL_MissileInstantLock or {};
					arg5.targetListAdded[v] = VL_MissileInstantLock;
					for k2, v2 in callback2(slot6) do
						k = instance:FindFirstChild(v2);
						if k then
							if not(table.find(v, k)) then
								table.insert(v, k);
								VL_MissileInstantLock[k] = true;
							end;
						end;
					end;
				elseif VL_MissileInstantLock then
					for k2 in callback2(VL_MissileInstantLock) do
						local v2 = table.find(v, k2);
						if v2 then
							table.remove(v, v2);
						end;
					end;
					arg5.targetListAdded[v] = nil;
				end;
			end;
		end;
	end

	local function fn20(arg, arg2, arg3, env, arg4, arg5)
		local convert = env[1];
		local callback = env[2];
		local math = env[3];
		return function(value, arg6, arg7, arg8)
			local v = convert(callback(value, arg6)) or arg6;
			v = if v ~= v then arg6 else v;
			value = math.clamp;
			return value(v, arg7, arg8);
		end;
	end

	local function descendantAdded(env, arg, arg2)
		local callback = env[1];
		local slot2 = env[2];
		local table = env[3];
		local convert = env[4];
		local slot5 = env[5];
		local slot6 = env[6];
		local slot7 = env[7];
		local slot8 = env[8];
		return function(arg3)
			for k, v in callback(slot2) do
				v:Disconnect();
			end;
			table.clear(slot2);
			for k, v in convert(slot5) do
				if k.Parent then
					k.CanCollide = v;
				end;
			end;
			table.clear(slot5);
			table.clear(slot6);
			slot7[5][slot7[4]] = arg3;
			if not(arg3) then
				return;
			end;
			local function fn21(object)
				if object:IsA("BasePart") then
					slot6[object] = true;
					if slot5[object] == nil then
						slot5[object] = object.CanCollide;
					end;
				end;
			end;
			slot2[#slot2 + 1] = slot8:connect(arg3.DescendantAdded, fn21);
			slot2[#slot2 + 1] = slot8:connect(arg3.DescendantRemoving, function(arg4)
				if slot6[arg4] then
					arg4.CanCollide = slot5[arg4];
					slot6[arg4] = nil;
					slot5[arg4] = nil;
				end;
			end);
			for k, descendant in callback(arg3:GetDescendants()) do
				fn21(descendant);
			end;
		end;
	end

	local function fn21(arg, env, arg2)
		local slot1 = env[1];
		return function(arg3, arg4)
			local v = arg3 and slot1[arg3];
			if v == nil then
				return arg4;
			elseif v.Value == nil then
				return arg4;
			end;
			return v.Value;
		end;
	end

	local function fn22(arg, env, arg2)
		local task = env[1];
		local slot2 = env[2];
		return function()
			task.defer(slot2);
		end;
	end

	local function requestStreamAroundAsync(arg, env, arg2)
		local callback = env[1];
		local v = env[2];
		local convert = env[3];
		local theRequestStreamAroundAsync = env[4];
		local task = env[5];
		return function(value)
			local v2 = callback();
			local purchasedObjects = v2 and (v2:FindFirstChild("PurchasedObjects"));
			if not(purchasedObjects) then
				return nil;
			end;
			local n = v.clock() + 8;
			while true do
				for k, descendant in convert(purchasedObjects:GetDescendants()) do
					if descendant:IsA("ProximityPrompt") then
						if value(descendant) then
							return descendant;
						end;
					end;
				end;
				pcall(theRequestStreamAroundAsync.RequestStreamAroundAsync, theRequestStreamAroundAsync, v2:GetPivot().Position, 5);
				task.wait(0.4);
				local v3 = v.clock();
				if v3 > n then
					break;
				end;
			end;
		end;
	end
end

do
	local function clampValue(arg, env, arg2)
		local slot1 = env[1];
		local convert = env[2];
		local math = env[3];
		return function(value, arg3, arg4, arg5)
			local v = slot1[value] and convert(slot1[value].Value) or arg3;
			v = if v then if v ~= v then arg3 else v else arg3;
			value = math.clamp;
			return value(v, arg4, arg5);
		end;
	end

	local function folder(env, arg)
		local task = env[1];
		local callback = env[2];
		local slot3 = env[3];
		return function(object)
			if object:IsA("Model") then
				if object.Parent then
					if object.Parent:IsA("Folder") then
						task.wait(0.05);
						callback(object, slot3);
					end;
				end;
			end;
		end;
	end

	local function kind(env, arg, arg2)
		local theDuoOperation = env[1];
		local callback = env[2];
		local getSetting = env[3];
		local task = env[4];
		local theOpName = env[5];
		local callback2 = env[6];
		local callback3 = env[7];
		local callback4 = env[8];
		local convert = env[9];
		local callback5 = env[10];
		local convert2 = env[11];
		local callback6 = env[12];
		local callback7 = env[13];
		local getSetting2 = env[14];
		local theDuoEnabled = env[15];
		local callback8 = env[16];
		local callback9 = env[17];
		local callback10 = env[18];
		local slot19 = env[19];
		local callback11 = env[20];
		local convert3 = env[21];
		local convert4 = env[22];
		local v = env[23];
		local convert5 = env[24];
		local callback12 = env[25];
		local callback13 = env[26];
		local callback14 = env[27];
		local slot28 = env[28];
		local slot29 = env[29];
		local slot30 = env[30];
		local slot31 = env[31];
		local slot32 = env[32];
		local slot33 = env[33];
		local slot34 = env[34];
		local slot35 = env[35];
		local slot36 = env[36];
		local slot37 = env[37];
		local slot38 = env[38];
		return function()
			local opName = theDuoOperation.DuoOperation and theDuoOperation.DuoOperation.Value;
			local flag = type(opName) == "string" and callback()[opName];
			if not flag then
				getSetting("Pick an operation");
				task.wait(1);
				return;
			end;
			theOpName.opName = opName;
			if not(callback2()) then
				callback3();
				getSetting("Waiting for respawn");
				task.wait(0.5);
				return;
			end;
			local op = callback4().Op;
			local ok, result = pcall(function()
				return op.SelectedOperations:Get();
			end);
			if ok then
				if type(result) == "table" then
					if result[flag.category] ~= opName then
						pcall(function()
							op:SelectOperation(flag.category, opName);
						end);
					end;
				end;
			end;
			ok = convert(opName);
			callback5(opName, ok);
			if ok then
				if ok.Completed then
					convert2();
					callback6();
					callback7();
					getSetting("Operation complete");
					getSetting2("Operations", opName .. " is complete.", 6);
					theDuoEnabled.DuoEnabled:SetValue(false);
					return;
				end;
			end;
			local v2, v3 = callback8(), callback9();
			callback10(slot19, "Partner: " .. (v3 and callback11(v3.name) .. " (" .. callback11(v3.status or "online") .. ")" or "offline"));
			local requirements, tbl, v4, v5 = flag.def.Requirements;
			for k, requirement in convert3(requirements) do
				result = ok and type(ok.Progress) == "table" and convert4(ok.Progress[k]) or 0;
				if result < requirement.Requirement then
					if v.clock() >= (theOpName.blockedUntil[k] or 0) then
						local v6, v7 = convert5(requirement);
						if v6 and v6.duo and not v3 then
							theOpName.reasons[k] = "waiting for helper";
						else
							if v6 and v6.kind == "spend" and not callback12(v6.vtype) and callback13(2, callback12(v6.vtype)) then
								theOpName.reasons[k] = "waiting for Parts";
								tbl = tbl or {k, v6};
							else
								if v6 then
									theOpName.reasons[k] = nil;
									v4, v5 = k, v6;
									break;
								else
									theOpName.reasons[k] = v7;
								end;
							end;
						end;
					else
					end;
				else
				end;
			end;
			if v5 then
			else
				if tbl then
					requirements, ok = tbl[1], tbl[2];
					v4, v5 = requirements, ok;
				else
				end;
			end;
			if not(v5) then
				convert2();
				callback6();
				callback14({role = "quest", partner = v2, task = "idle"});
				getSetting(v3 and "Remaining objectives need to be done by hand" or "Waiting for the helper account");
				task.wait(1);
				return;
			end;
			if v5.kind ~= "delegate" then
				convert2();
			else
				convert2(v5.delegate.toggle);
			end;
			if v5.kind ~= "frag" then
				if v5.kind ~= "kill" then
					callback6();
				end;
			end;
			if not(v5.duo) then
				callback14({role = "quest", partner = v2, task = "idle"});
			end;
			ok = v5.kind == "kill" and (v5.remote and slot28 or slot29);
			result = ok or v5.kind == "soak" and slot30;
			requirements = result or v5.kind == "knock" and slot31;
			ok = requirements or v5.kind == "time" and slot32;
			result = ok or v5.kind == "frag" and (v5.remote and slot33 or slot34);
			requirements = result or v5.kind == "revive" and slot35;
			result = requirements or v5.kind == "spend" and slot36;
			requirements = result or v5.kind == "hold" and slot37;
			ok = requirements or slot38;
			v3 = ok(v5, v2);
			if v3 then
				theOpName.reasons[v4] = v3;
				theOpName.blockedUntil[v4] = v.clock() + 20;
				getSetting("Objective " .. v4 .. ": " .. v3);
			end;
		end;
	end

	local function connections(env)
		local table = env[1];
		local theConnections = env[2];
		local slot3 = env[3];
		local slot4 = env[4];
		return function(arg)
			if not(arg) then
				return;
			end;
			table.insert(theConnections.connections, slot3:connect(arg.ChildAdded, slot4));
			table.insert(theConnections.connections, slot3:connect(arg.ChildRemoved, slot4));
		end;
	end

	local function liveUntil(env)
		local v = env[1];
		local theLiveUntil = env[2];
		local convert = env[3];
		local table = env[4];
		return function(arg)
			local v2 = v.clock();
			if theLiveUntil.liveUntil < v2 then
				return false;
			end;
			local flag = arg[4];
			arg = type(flag) == "table" and flag[1];
			flag = type(arg) == "table" and arg[1];
			if convert(flag) ~= "Vector3" then
				return false;
			end;
			arg = theLiveUntil.shots;
			local n = #arg;
			for i = n, 1, -1 do
				local v3 = arg[i];
				if v3.expires < v2 then
					table.remove(arg, i);
				elseif (v3.muzzle - flag).Magnitude <= v3.slack then
					return true;
				end;
			end;
			return false;
		end;
	end

	local function appliedBase(env, arg)
		local theCamera = env[1];
		local callback = env[2];
		return function()
			local camera2 = theCamera.Camera;
			theCamera.Applied = nil;
			if camera2 then
				callback(camera2, theCamera.Base);
			end;
		end;
	end

	local function forceFieldCustom(arg)
		return function(object)
			return object:FindFirstChild("ForceFieldCustom") and object:FindFirstChild("Torso") or object;
		end;
	end

	local function running(arg, arg2, env, arg3, arg4)
		local theRunning = env[1];
		local slot2 = env[2];
		local callback = env[3];
		local task = env[4];
		local slot5 = env[5];
		return function()
			theRunning.running = true;
			while theRunning.enabled do
				slot2:workerTouch("research");
				callback();
				slot2:workerTouch("research");
				task.wait(slot5[5][slot5[4]]);
			end;
			theRunning.running = false;
		end;
	end

	local function sqrt(env, arg, arg2)
		local callback = env[1];
		local callback2 = env[2];
		local vector3 = env[3];
		local theX = env[4];
		local math = env[5];
		return function(arg3)
			local v = callback();
			local v2 = callback2(vector3.new(theX.X, 70, theX.Z - 100), v);
			local n = theX.Position.Y - v2.Y;
			local v3 = math.max(math.sqrt(math.max(arg3 * arg3 - n * n, 0)), 120);
			arg3 = vector3.new(theX.X, v2.Y, theX.Z - v3);
			return callback2(arg3, v);
		end;
	end

	local function respectCanCollide(arg, arg2)
		return function(arg3)
			return arg3.RespectCanCollide;
		end;
	end

	local function skipped(env, arg)
		local theGuns = env[1];
		local callback = env[2];
		local callback2 = env[3];
		local v = env[4];
		return function(...)
			local v2 = theGuns.guns[callback(2, ...)];
			if v2 then
				if callback(8, ...) ~= true then
					return false;
				elseif not(callback2()) then
					return false;
				end;
			else
				return false;
			end;
			v2.owned, v2.t0 = true, v.clock();
			theGuns.skipped = theGuns.skipped + 1;
			return true;
		end;
	end

	local function sync(arg, env)
		local task = env[1];
		return function(arg2)
			if arg2.pending then
				return;
			elseif not(arg2.alive) then
				return;
			end;
			arg2.pending = true;
			task.defer(function()
				arg2.pending = false;
				arg2:sync();
			end);
		end;
	end

	local function numSides(arg, env, arg2, arg3)
		local theObjects = env[1];
		local vector3 = env[2];
		local convert = env[3];
		local theFind = env[4];
		local vector32 = env[5];
		return function(arg4)
			if theObjects.objects[arg4] then
				local objects2 = theObjects.objects;
				return objects2[arg4];
			end;
			local tbl = {ringOutline = vector3.new("Circle"), ring = vector3.new("Circle"), lineOutline = vector3.new("Line"), line = vector3.new("Line")};
			for k, v in convert(tbl) do
				local flag = theFind.find(k, "Outline", 1, true) ~= nil;
				v.Visible = false;
				v.Transparency = 1;
				v.Thickness = flag and 4 or 2;
				v.Color = flag and vector32.new(0, 0, 0) or theObjects.color;
				v.ZIndex = flag and 7 or 8;
				if theFind.find(k, "ring", 1, true) then
					v.Filled = false;
					v.NumSides = 40;
				end;
			end;
			theObjects.objects[arg4] = tbl;
			return tbl;
		end;
	end

	local function fn23(arg, env)
		local slot1 = env[1];
		return function(arg2)
			slot1[arg2] = nil;
		end;
	end

	local function min(env, arg, arg2)
		local math = env[1];
		return function(arg3, arg4)
			local min2, n, max2 = math.min, arg3 * arg4, math.max;
			return min2(n, max2(arg3 * 2, 1200));
		end;
	end

	local function diagnosticFailure(env, arg)
		local slot1 = env[1];
		local player = env[2];
		local theHeldModel = env[3];
		local callback = env[4];
		local convert = env[5];
		local math = env[6];
		local vector3 = env[7];
		local callback2 = env[8];
		local v = env[9];
		return function(ctx, arg2, arg3, object)
			local v2 = slot1[arg2];
			ctx:diagnosticTarget(arg2, object, "Pickup " .. arg3);
			local character2 = player.Character;
			local generation2 = ctx.generation;
			local function fn24()
				local v3 = theHeldModel.heldModel(arg3);
				return v3 == object;
			end;
			local function fn25()
				local flag = object.Parent ~= nil and not object:GetAttribute("Claimed") and theHeldModel.heldJob() == nil;
				return flag;
			end;
			local function fn26()
				local flag = object.Parent ~= nil and theHeldModel.heldJob() == nil;
				return flag;
			end;
			local v3 = callback(v2 and v2.attempts or "AirDropMaxAttempts", 3, 1, 10);
			for i = 1, v3, 1 do
				ctx:diagnosticTarget(arg2, object, "Pickup " .. arg3, i);
				if fn24() then
					ctx.carryOwner[arg3] = arg2;
					return true;
				end;
				if ctx:valid(arg2, character2, generation2) then
					if not(fn25()) then
						return false;
					end;
				else
					return false;
				end;
				local v4 = theHeldModel.pickupPrompt(object);
				v2 = v4 and convert(v4.Parent);
				if not v4 or not v2 then
					ctx:diagnosticFailure(arg2, "Pickup prompt missing or target unloaded");
					return false;
				end;
				ctx:status(arg2, "Collecting " .. arg3 .. " (" .. i .. ")");
				local v5 = math.min(3, v4.MaxActivationDistance * 0.5);
				if not(theHeldModel.travelTo(v2 + vector3.new(0, v5, 0), {owner = arg2, loadedTarget = object, shouldRun = fn25})) then
					if fn24() then
						ctx.carryOwner[arg3] = arg2;
						return true;
					end;
					ctx:diagnosticFailure(arg2, "Pickup travel interrupted; item not confirmed");
					break;
				end;
				local v6, v7, v8 = callback2();
				if v8 then
					v8:UnequipTools();
				end;
				local function fn27()
					v4 = theHeldModel.pickupPrompt(object);
					local flag = v4 and theHeldModel.alignTarget(v4.Parent, arg2, character2, generation2, v5, fn26) or false;
					return flag;
				end;
				local function fn28()
					v4 = theHeldModel.pickupPrompt(object);
					local enabled2 = fn24() or v4 ~= nil and v4.Parent ~= nil and v4.Enabled;
					return enabled2;
				end;
				if not(ctx:waitFor(fn28, 1.5, arg2, fn27)) then
					ctx:diagnosticFailure(arg2, "Pickup prompt did not become ready");
					continue;
				end;
				if fn24() then
					ctx.carryOwner[arg3] = arg2;
					ctx.selectionCache = nil;
					return true;
				elseif theHeldModel.fire(v4, arg2, fn24, {shouldRun = fn26}) then
					ctx.carryOwner[arg3] = arg2;
					ctx.selectionCache = nil;
					return true;
				end;
				ctx:diagnosticFailure(arg2, "Pickup not confirmed in carried inventory");
			end;
			ctx.failures[object] = v.clock() + 20;
			ctx:status(arg2, "Pickup unconfirmed; target cooling down");
			return false;
		end;
	end

	local function line(env, arg)
		local slot1 = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local convert = env[4];
		return function(arg2)
			local v = slot1[arg2];
			slot1[arg2] = slot1[#slot1];
			slot1[#slot1] = nil;
			if v.kind == "Line" then
				v.line.Visible = false;
				v.outline.Visible = false;
			else
				v.beam.Enabled = false;
			end;
			arg2 = slot2[v.kind];
			if#arg2 < slot3 then
				arg2[#arg2 + 1] = v;
			else
				convert(v);
			end;
		end;
	end

	local function bulletSpeed(arg, env, arg2)
		local callback = env[1];
		local slot2 = env[2];
		local callback2 = env[3];
		local theLeadController = env[4];
		local theController = env[5];
		local convert = env[6];
		local callback3 = env[7];
		local callback4 = env[8];
		local callback5 = env[9];
		local theGravity = env[10];
		local callback6 = env[11];
		local vector3 = env[12];
		return function()
			local v, v2, z = callback();
			if v then
				if not slot2[5][slot2[4]] then
					return nil;
				end;
			else
				return nil;
			end;
			if callback2(theLeadController.LeadController) then
				theController.controller = theLeadController.LeadController;
			end;
			local controller2 = theController.controller;
			if callback2(controller2) then
				local currentGun = controller2.currentGun;
				local v3 = currentGun and controller2.allSettings[currentGun];
				if v3 then
					if v3.Trigger then
						if v3.BulletSpeed then
						else
							local trigger, v4, v5 = v3.Trigger, currentGun, v3;
							for k, v6 in convert(trigger) do
								k = controller2.allSettings[v6];
								if k then
									if k.BulletSpeed then
										if controller2.activeGuns[v6] ~= false then
											v4, v5 = v6, k;
											break;
										end;
									end;
								end;
							end;
							currentGun, v3 = v4, v5;
						end;
					else
					end;
				else
				end;
				if currentGun then
				else
					if controller2.mainTurret then
						local mainTurret = controller2.mainTurret;
						local v4 = controller2.allSettings[mainTurret];
						currentGun, v3 = mainTurret, v4;
					else
					end;
				end;
				if callback3(currentGun) ~= "Instance" or not currentGun.Parent then
					return nil;
				elseif type(v3) ~= "table" then
					return nil;
				elseif controller2.activeGuns[currentGun] == false then
					return nil;
				elseif v3.BeamFire then
					return nil;
				elseif v3.FlamethrowerSettings then
					return nil;
				elseif currentGun:FindFirstChild("RocketSettings") then
					return nil;
				elseif callback4(v3.BulletSpeed) then
					if currentGun:GetAttribute("SwappedOut") then
						return nil;
					elseif currentGun:GetAttribute("Swapping") then
						return nil;
					end;
				else
					return nil;
				end;
				local v4;
				if v3.SmokePartSequence then
					local v5 = v3.SmokePartSequence[currentGun:GetAttribute("SequenceNum") or 1];
					v4 = v5 and v5[1];
				else
					v4 = if v3.Sequential then currentGun:FindFirstChild("SmokePart" .. (currentGun:GetAttribute("SequenceNum") or 1) + 1) or currentGun:FindFirstChild("SmokePart1") else currentGun:FindFirstChild("SmokePart") or currentGun:FindFirstChild("SmokePart1");
				end;
				if v4 then
					if not(v4:IsA("BasePart")) then
						return nil;
					end;
				else
					return nil;
				end;
				local cFrame2 = v4.CFrame;
				cFrame2 = if callback3(v3.SmokePartOffset) == "CFrame" then cFrame2 * v3.SmokePartOffset else cFrame2;
				local v5, n, flag = callback5(cFrame2.Position, v, v2, 0.015), 10000, type(controller2.crosshairs) == "table" and controller2.crosshairs[currentGun];
				local crosshairPart = type(flag) == "table" and flag.crosshairPart;
				if callback3(crosshairPart) == "Instance" then
					if crosshairPart:IsA("BasePart") then
						flag = (crosshairPart.Position - slot2[5][slot2[4]].CFrame.Position).Magnitude;
						n = if flag > 1000 then flag else n;
					else
					end;
				else
				end;
				flag = {origin = v5, speed = callback4(v3.BulletSpeed), gravity = theGravity.Gravity * (callback4(v3.BulletDrop) or 0), range = callback4(v3.Distance) or 10000, vehicle = controller2.vehicle, name = currentGun.Name, muzzle = cFrame2.Position, aimDepth = n};
				return flag;
			end;
			if z.SeatPart then
				controller2 = z.SeatPart;
				return callback6(v, v2, controller2);
			end;
			controller2 = v:FindFirstChildOfClass("Tool");
			local v3, smokePart = controller2 and theLeadController.GunSettings(controller2), controller2 and slot2[5][slot2[4]]:FindFirstChild(controller2.Name);
			z = smokePart and smokePart:FindFirstChild(controller2.Name);
			smokePart = z and (z:FindFirstChild("SmokePart"));
			if v3 then
				if smokePart then
					if not(smokePart:IsA("BasePart")) then
						return nil;
					end;
				else
					return nil;
				end;
			else
				return nil;
			end;
			z = smokePart.CFrame:ToObjectSpace(v2.CFrame).Z;
			local position2 = (smokePart.CFrame * vector3.new(0, 0, z + 0.5)).Position;
			smokePart = {origin = callback5(position2, v, v2, 0.035), speed = callback4(v3.BSpeed), gravity = theGravity.Gravity * (callback4(v3.BDrop) or 0), range = callback4(controller2:GetAttribute("Distance")) or callback4(v3.Distance) or 10000, name = controller2.Name};
			return smokePart;
		end;
	end

	local function clickablePrompt(env)
		local thePause = env[1];
		local callback = env[2];
		local convert = env[3];
		local vector3 = env[4];
		local vector32 = env[5];
		local v = env[6];
		local player = env[7];
		local convert2 = env[8];
		local task = env[9];
		local theHeartbeat = env[10];
		local callback2 = env[11];
		local convert3 = env[12];
		return function(arg, arg2, value)
			thePause.pause(3);
			local v2, v3 = callback();
			local v4 = convert(arg);
			if v2 then
				if v3 then
					if not(v4) then
						return false;
					end;
				else
					return false;
				end;
			else
				return false;
			end;
			local cFrame2 = arg2 or v3.CFrame;
			v3.CFrame = vector3.new(v4 + vector32.new(0, 3, 0));
			local v5;
			arg2 = v.clock();
			while true do
				local clock2 = v.clock;
				if not(clock2() - arg2 < 3) then
					break;
				end;
				if value then
					if not(value()) then
						if v3.Parent then
							if player.Character == v2 then
								v3.CFrame = cFrame2;
							end;
						end;
						return false;
					end;
				end;
				v5 = convert2(arg);
				if v5 then
					break;
				end;
				task.wait(0.1);
			end;
			if not v5 then
				v3.CFrame = cFrame2;
				return false;
			end;
			arg2 = v5.Parent and v5.Parent:IsA("BasePart") and v5.Parent.Position or v4;
			v3.CFrame = vector3.new(arg2 + vector32.new(0, 2, 0));
			theHeartbeat.Heartbeat:Wait();
			local tbl = {};
			H:Wm(tbl, 0, v5.HoldDuration, v5.Enabled, v5.MaxActivationDistance, v5.ClickablePrompt);
			pcall(function()
				v5.HoldDuration, v5.Enabled, v5.MaxActivationDistance, v5.ClickablePrompt = 0, true, 1000, true;
			end);
			v4 = callback2(v5, convert3(arg), 15, value);
			pcall(function()
				v5.HoldDuration, v5.Enabled, v5.MaxActivationDistance, v5.ClickablePrompt = tbl[1], tbl[2], tbl[3], tbl[4];
			end);
			task.wait(0.1);
			if v3.Parent then
				if player.Character == v2 then
					v3.CFrame = cFrame2;
				end;
			end;
			return v4;
		end;
	end

	local function cameraBound(env, arg, arg2)
		local getSetting = env[1];
		local callback = env[2];
		local slot3 = env[3];
		local slot4 = env[4];
		local callback2 = env[5];
		local theCameraBound = env[6];
		local callback3 = env[7];
		local callback4 = env[8];
		return function()
			if not(getSetting("TKPlayerSpectate", false)) then
				return false;
			end;
			local v, v2, v3 = callback();
			if v and v ~= slot3 and not slot4:isPlayerLoading(v, v2) and v3 and v3.Health > 0 and callback2() then
				if not(theCameraBound.CameraBound) then
					callback3();
				end;
				theCameraBound.State = "Spectating";
			else
				if theCameraBound.CameraBound then
					callback4();
				end;
				theCameraBound.State = v and "Waiting for player to load or respawn" or "Select a player to spectate";
			end;
			return true;
		end;
	end

	local function friends(env2, env, arg, arg2)
		local callback = env[1];
		local instance = env[2];
		local callback2 = env[3];
		local getSetting = env[4];
		local convert = env[5];
		local instance2 = env[6];
		local theTeam = env[7];
		local v = env[8];
		local getSetting2 = env[9];
		local convert2 = env[10];
		local callback3 = env[11];
		local table = env[12];
		return function(arg3)
			local tbl, v2, v3 = {}, callback();
			local tycoon2 = instance:FindFirstChild("Tycoon");
			local tycoons = tycoon2 and (tycoon2:FindFirstChild("Tycoons"));
			if tycoons then
				if not(v3) then
					return tbl;
				end;
			else
				return tbl;
			end;
			local v4, MunitionExcludePlayers, v5 = callback2(), getSetting("MunitionExcludePlayers", {}), convert3(tycoons:GetChildren());
			for k, v6 in convert(env2:Zm(v5)) do
				k = v6:GetAttribute("Owner");
				tycoons, tycoon2 = type(k) == "string" and instance2:FindFirstChild(k), v6:FindFirstChild("PurchasedObjects");
				k = tycoon2 and (tycoon2:FindFirstChild("Munition Factory"));
				if tycoons then
					if tycoons ~= theTeam then
						if v6 ~= v4 then
							if k then
								if v.clock() >= (arg3.failures[k] or 0) then
									if not(getSetting2("MunitionSkipShielded", true) and v6:GetAttribute("ShieldActive") == true) then
										if not(getSetting2("MunitionSkipTeammates", true) and tycoons.Team ~= nil and tycoons.Team == theTeam.Team) then
											if not(MunitionExcludePlayers[tycoons.Name]) then
												local flag = false;
												if getSetting2("MunitionSkipFriends", true) then
													arg3.friends = arg3.friends or {};
													if arg3.friends[tycoons.UserId] == nil then
													local ok, result = pcall(theTeam.IsFriendsWith, theTeam, tycoons.UserId);
													if ok then
													arg3.friends[tycoons.UserId] = result;
													end;
													end;
													flag = arg3.friends[tycoons.UserId] == true;
												else
												end;
												local v7 = convert2(k);
												local v8 = v7 and callback3(v7.Parent) or callback3(k);
												if flag then
												elseif v8 then
													local n, tbl2 = #tbl + 1, {base = v6, factory = k, owner = tycoons, position = v8};
													tbl2.distance, tbl[n] = (v3.Position - v8).Magnitude, tbl2;
												end;
											end;
										end;
									end;
								end;
							end;
						end;
					end;
				end;
			end;
			table.sort(tbl, function(arg4, arg5)
				return arg4.distance < arg5.distance;
			end);
			return tbl;
		end;
	end

	local function cannons(arg, arg2)
		return function(arg3, arg4, object)
			local allSettings2 = arg3.cannons[object];
			if allSettings2 ~= nil then
				return allSettings2 or nil;
			end;
			allSettings2 = arg4.allSettings and arg4.allSettings[object];
			arg4 = type(allSettings2) == "table" and not allSettings2.BeamFire and not object:FindFirstChild("RocketSettings") and type(allSettings2.BulletSpeed) == "number" and type(allSettings2.OverheatCount) == "number" and allSettings2.OverheatCount <= 3;
			arg3.cannons[object] = arg4 and {gun = object, settings = allSettings2, charged = allSettings2.Charged == true} or false;
			return arg3.cannons[object] or nil;
		end;
	end

	local function streamBusy(env, arg)
		local v = env[1];
		local theStreamBusy = env[2];
		local player = env[3];
		local slot4 = env[4];
		local callback = env[5];
		local callback2 = env[6];
		local theHeartbeat = env[7];
		local convert = env[8];
		local getSetting = env[9];
		local string = env[10];
		return function()
			local v2, flag = v.clock(), false;
			while true do
				local clock2 = v.clock;
				if not(clock2() - v2 < 60) then
					break;
				end;
				if not(theStreamBusy.StreamBusy) then
					return;
				end;
				if player.Parent then
					if slot4:isPlayerLoading(player) then
						break;
					end;
				else
					break;
				end;
				local character2, v3 = player.Character, flag;
				if character2 and character2:FindFirstChild("HumanoidRootPart") and character2:FindFirstChildOfClass("Humanoid") then
					flag = true;
					break;
				end;
				character2, clock2 = callback();
				if callback2(player, clock2) then
					if theStreamBusy.StreamRound > 1 then
						flag = v3;
						break;
					end;
				else
					flag = v3;
					break;
				end;
				theHeartbeat.Heartbeat:Wait();
			end;
			if not(theStreamBusy.StreamBusy) then
				return;
			end;
			convert(false);
			theStreamBusy.StreamBusy = false;
			if flag then
				getSetting("Streaming", string.format("%s loaded in %.1fs", player.DisplayName, v.clock() - v2), 3);
			else
				getSetting("Streaming", "Could not find " .. player.DisplayName, 3, nil, "error");
			end;
		end;
	end

	local function getService(arg, env)
		local theOp = env[1];
		local convert = env[2];
		local instance = env[3];
		return function()
			if theOp.Op then
				return theOp;
			end;
			pcall(function()
				local v = convert(instance:WaitForChild("Packages", 5):WaitForChild("Knit", 5));
				theOp.Mount, theOp.Parts = v.GetService("MountService"), v.GetService("PartsService");
				theOp.MountInfo = v.GetController("MountInfoController");
				theOp.Op = v.GetService("OperationService");
			end);
			return theOp;
		end;
	end

	local function acted(arg, env, arg2)
		local convert = env[1];
		local getSetting = env[2];
		local slot3 = env[3];
		local theModDetectorAction = env[4];
		local theActed = env[5];
		local callback = env[6];
		local slot7 = env[7];
		local theUnloadAll = env[8];
		local task = env[9];
		return function(arg3, arg4, arg5)
			local modDetector = ("%s (@%s) \194\183 %s%s"):format(arg3.DisplayName, arg3.Name, arg4.role, arg4.rank and arg4.rank > 0 and (" [rank %d]"):format(arg4.rank) or "");
			convert({Title = arg5 and "Staff joined" or "Staff in server", Description = modDetector, Time = 12});
			if getSetting("ModDetectorSound") then
				pcall(slot3);
			end;
			arg3 = theModDetectorAction.ModDetectorAction and theModDetectorAction.ModDetectorAction.Value or "Notify Only";
			if arg3 == "Notify Only" then
				return;
			elseif theActed.acted then
				return;
			elseif arg5 then
			elseif not(getSetting("ModDetectorActOnLoad")) then
				return;
			end;
			theActed.acted = true;
			if arg3 == "Server Hop" then
				callback();
			elseif arg3 == "Leave Game" then
				slot7:Kick("Mod Detector: " .. modDetector);
			elseif arg3 == "Unload Script" then
				if type(theUnloadAll.unloadAll) == "function" then
					task.defer(theUnloadAll.unloadAll);
				end;
			end;
		end;
	end

	local function adornee(arg, arg2, arg3, env, arg4)
		local getSetting = env[1];
		local getSetting2 = env[2];
		local theAdornee = env[3];
		local vector3 = env[4];
		local theRad = env[5];
		return function(adornee2)
			local TKStrafeVisualizer = getSetting("TKStrafeVisualizer", true);
			if (if TKStrafeVisualizer then getSetting2("TKStrafeMode", "Orbit") ~= "Orbit" else not TKStrafeVisualizer) or not adornee2 then
				theAdornee.Visible = false;
				theAdornee.Adornee = nil;
				return;
			end;
			theAdornee.Adornee = adornee2;
			theAdornee.Radius = getSetting2("TKStrafeDistance", 45);
			theAdornee.CFrame = vector3.new(0, getSetting2("TKStrafeHeight", 25), 0) * vector3.Angles(theRad.rad(90), 0, 0);
			theAdornee.Visible = true;
		end;
	end

	local function forceField(env, arg, arg2)
		local slot1 = env[1];
		local getSetting = env[2];
		local convert = env[3];
		local convert2 = env[4];
		local theTeam = env[5];
		local callback = env[6];
		local callback2 = env[7];
		local convert3 = env[8];
		return function(part, instance, arg3)
			if slot1:isPlayerLoading(part, instance) then
				return "Loading";
			end;
			if getSetting("Friends") then
				if convert(part) then
					return "Friend";
				end;
			end;
			if getSetting("Faction") then
				if convert2(part) then
					return "Faction";
				end;
			end;
			if getSetting("Team") then
				if theTeam.Team then
					if part.Team == theTeam.Team then
						return "Team";
					end;
				end;
			end;
			part = instance:FindFirstChild("HumanoidRootPart");
			if part then
				if callback(part.Position) then
					if getSetting("Base Shield") then
						return "Base Shield";
					elseif callback2() then
						return "Base Shield";
					end;
				end;
			end;
			if getSetting("ForceField") then
				if instance:FindFirstChildOfClass("ForceField") then
					return "ForceField";
				end;
			end;
			if getSetting("Riot Shield") then
				if convert3(instance) then
					return "Riot Shield";
				end;
			end;
			if getSetting("Vehicle") then
				if arg3.SeatPart then
					return "In Vehicle";
				end;
			end;
			if getSetting("Void") then
				if part then
					if part.Position.Magnitude > 900000000 then
						return "In Void";
					end;
				end;
			end;
			if getSetting("Base Shield") then
				if part then
					if callback(part.Position) then
						return "Base Shield";
					end;
				end;
			end;
			return nil;
		end;
	end

	local function farming(env, arg, arg2)
		local slot1 = env[1];
		return function(arg3)
			local str = slot1[arg3] or arg3 or "Farming";
			return str;
		end;
	end

	local function spawner(env, arg, arg2)
		local slot1 = env[1];
		local callback = env[2];
		local callback2 = env[3];
		local convert = env[4];
		local callback3 = env[5];
		local callback4 = env[6];
		local vector3 = env[7];
		local vector32 = env[8];
		local task = env[9];
		local callback5 = env[10];
		local v = env[11];
		local callback6 = env[12];
		local theName = env[13];
		local theSeatSince = env[14];
		local convert2 = env[15];
		return function(arg3, object, part)
			if slot1[arg3] then
				if slot1[arg3].remote then
					local remote2 = slot1[arg3].remote;
					return callback(remote2, part);
				end;
			end;
			local v2, v3 = callback2(arg3, object, part);
			if not(v2) then
				return nil, v3;
			end;
			local v4 = slot1[arg3];
			object, v3, part = convert(function(arg4)
				return arg4.ActionText == "Spawn" and arg4.ObjectText == v4.spawner;
			end), callback3();
			if not object then
				return nil, "no " .. v4.spawner .. " spawner in your base";
			end;
			if not part then
				return nil, "no character";
			end;
			callback4();
			part = nil;
			part, part = callback3();
			if not part then
				return nil, "no character";
			end;
			part.CFrame = vector3.new(object.Parent.Position + vector32.new(0, 3, 0));
			task.wait(0.4);
			fireproximityprompt(object);
			task.wait(0.4);
			callback5().Mount.SpawnMount:Fire(v2.name);
			object = v.clock() + 5;
			while true do
				task.wait(0.1);
				part = callback6({arg3}, theName.Name);
				if part then
					task.wait(0.3);
					theSeatSince.seatSince = convert2(part) and v.clock() or nil;
					return part;
				end;
				local v5 = v.clock();
				if v5 > object then
					break;
				end;
			end;
			return nil, "spawn of " .. v2.name .. " was not confirmed";
		end;
	end

	local function rampageDone(env, arg)
		local slot1 = env[1];
		local theRampageDone = env[2];
		return function(arg2, arg3)
			if slot1[arg2] == nil then
				theRampageDone.RampageDone = theRampageDone.RampageDone + 1;
			end;
			slot1[arg2] = arg3;
		end;
	end

	local function failures(env2, env, arg, arg2)
		local convert = env[1];
		local theModels = env[2];
		local theUserId = env[3];
		local v = env[4];
		return function(arg3)
			local tbl, v2 = {}, convert2(theModels.models("CashPile"));
			for k, v3 in convert(env2:Zm(v2)) do
				if v3:GetAttribute("OwnerUserId") == theUserId.UserId then
					if not(v3:GetAttribute("Claimed")) then
						if not(v3:GetAttribute("Disabled")) then
							if v.clock() >= (arg3.failures[v3] or 0) then
								tbl[#tbl + 1] = v3;
							end;
						end;
					end;
				end;
			end;
			return tbl;
		end;
	end

	local function helper(arg, arg2, env, arg3, arg4)
		local instance = env[1];
		local theTeam = env[2];
		local theVictimSpot = env[3];
		local convert3 = env[6];
		local convert4 = env[7];
		local callback = env[8];
		local task = env[9];
		local callback2 = env[10];
		local convert = env[4];
		local convert2 = env[5];
		return function(instance2, arg5)
			local humanoid2 = instance:FindFirstChild(arg5);
			if humanoid2 then
				if humanoid2.Team ~= nil then
					if humanoid2.Team == theTeam.Team then
						return "the helper is on your team";
					end;
				end;
			end;
			local function fn24()
				if theVictimSpot.victimSpot then
					convert({role = "quest", partner = arg5, task = "victim", stand = convert2(theVictimSpot.victimSpot), keepDowned = true});
				end;
			end;
			fn24();
			local v, v2, v3, flag = convert3(instance2.remote);
			if not(v) then
				return flag;
			end;
			convert4(v);
			fn24();
			instance2 = humanoid2 and humanoid2.Character;
			fn24, humanoid2 = instance2 and (instance2:FindFirstChild("UpperTorso") or instance2:FindFirstChild("Torso") or instance2:FindFirstChild("HumanoidRootPart")), instance2 and (instance2:FindFirstChildOfClass("Humanoid"));
			flag = fn24 and humanoid2 and humanoid2.Health > 0 and not instance2:FindFirstChildOfClass("ForceField") and (fn24.Position - theVictimSpot.victimSpot).Magnitude <= 15;
			if not flag then
				callback("Waiting for the helper next to the " .. v.Name);
				task.wait(0.2);
				return;
			end;
			humanoid2 = instance2:GetAttribute("Downed");
			callback((humanoid2 and "Finishing " or "Rocketing ") .. arg5 .. " from the " .. v.Name);
			callback2(v, v2, v3, fn24);
			task.wait(humanoid2 and 0.8 or 0.4);
		end;
	end

	local function activeGuns(arg, arg2, env, arg3)
		local callback = env[1];
		return function(arg4)
			if type(arg4) ~= "table" then
				return false;
			elseif rawget(arg4, "disabled") then
				return false;
			end;
			local value2, value3 = rawget(arg4, "vehicle"), rawget(arg4, "turretGui");
			local flag = callback(value2) == "Instance" and value2.Parent ~= nil and callback(value3) == "Instance" and value3.Parent ~= nil and type(rawget(arg4, "allSettings")) == "table" and type(rawget(arg4, "activeGuns")) == "table";
			return flag;
		end;
	end

	local function applyFolder(env)
		local callback = env[1];
		local convert = env[2];
		local convert2 = env[3];
		local instance = env[4];
		local getSetting = env[5];
		return function(arg)
			local v, settingsFolder = arg:desired(), callback();
			if settingsFolder then
				for k, child in convert(settingsFolder:GetChildren()) do
					arg:applyFolder(child, v);
				end;
			end;
			for k in convert2(arg.folders) do
				if k.Parent then
					if k.Parent ~= settingsFolder then
						arg:applyFolder(k, {});
					end;
				else
					arg:applyFolder(k, {});
				end;
			end;
			settingsFolder = instance:FindFirstChild("SettingsFolder");
			local animatedGunSkins = settingsFolder and (settingsFolder:FindFirstChild("animatedGunSkins"));
			if animatedGunSkins then
				if animatedGunSkins:IsA("BoolValue") then
					settingsFolder = getSetting("SK_Enable") and getSetting("SK_Animated");
					if settingsFolder and not animatedGunSkins.Value then
						arg.forcedAnimation = true;
						animatedGunSkins.Value = true;
					elseif settingsFolder then
					elseif arg.forcedAnimation then
						arg.forcedAnimation = nil;
						animatedGunSkins.Value = false;
					end;
				end;
			end;
			return v;
		end;
	end

	local function setStatus(env, arg)
		local convert = env[1];
		local thePlayers = env[2];
		local slot3 = env[3];
		local callback = env[4];
		local slot5 = env[5];
		local slot6 = env[6];
		local convert2 = env[7];
		local convert3 = env[8];
		local callback2 = env[9];
		local string = env[10];
		local slot11 = env[11];
		local slot12 = env[12];
		local theTarget = env[13];
		local slot14 = env[14];
		local math = env[15];
		return function()
			local players = thePlayers.players;
			for k, player in convert(players) do
				if player ~= slot3 then
					k = player.Character;
					local humanoid2 = k and (k:FindFirstChildOfClass("Humanoid"));
					if humanoid2 then
						if humanoid2.Health > 0 then
							callback(player, k);
						end;
					end;
					if thePlayers:isPlayerLoading(player, k) then
						slot5:SetStatus(player, "loading", slot6);
					elseif k and humanoid2 then
						if humanoid2.Health <= 0 then
							convert3(player);
							slot5:SetStatus(player, "dead", slot6);
						else
							local v = callback2(player, k, humanoid2);
							if v then
								slot5:SetStatus(player, string.lower(v), slot11);
							else
								local v2 = if player == theTarget.Target then slot14 else slot12;
								slot5:SetStatus(player, math.floor(humanoid2.Health) .. " hp", v2);
							end;
						end;
					else
						slot5:SetStatus(player, convert2(player), slot6);
					end;
				end;
			end;
		end;
	end

	local function launch(arg, env, arg2)
		local slot1 = env[1];
		return function(arg3, arg4, ...)
			return slot1:launch("delay", arg3, arg4, ...);
		end;
	end

	local function sub(env, arg, arg2)
		local slot1 = env[1];
		local string = env[2];
		return function(arg3)
			local v = arg3;
			while true do
				arg3 = v and v.Parent and v.Parent ~= slot1;
				if not arg3 then
					break;
				end;
				local parent2 = v.Parent;
				if parent2.Parent then
					if parent2.Parent.Name == "Game Systems" then
						if string.sub(parent2.Name, -9) == "Workspace" then
							return v;
						end;
					end;
				end;
				v = parent2;
			end;
			return nil;
		end;
	end

	local function autoGiveUp(arg, arg2, env, arg3, arg4)
		local theAutoGiveUp = env[1];
		return function()
			local flag = theAutoGiveUp.AutoGiveUp and theAutoGiveUp.AutoGiveUp.Value == true;
			return flag;
		end;
	end

	local function keyCode(arg, env, arg2)
		local callback = env[1];
		local slot2 = env[2];
		local theCws = env[3];
		local vector3 = env[4];
		local slot5 = env[5];
		local slot6 = env[6];
		local slot7 = env[7];
		local theHeartbeat = env[8];
		local slot9 = env[9];
		local slot10 = env[10];
		local callback2 = env[11];
		local theCWalkspeedValue = env[12];
		local slot13 = env[13];
		local slot14 = env[14];
		local task = env[15];
		local slot16 = env[16];
		return function()
			local v, v2, v3 = callback();
			if v2 then
				if not(v3) then
					return;
				end;
			else
				return;
			end;
			slot2[5][slot2[4]] = true;
			theCws.cws = true;
			slot5[5][slot5[4]] = vector3.zero;
			if slot6[5][slot6[4]] then
				slot6[5][slot6[4]]:Disconnect();
			end;
			slot6[5][slot6[4]] = slot7:connect(theHeartbeat.Heartbeat, function(arg3)
				if not slot2[5][slot2[4]] then
					return;
				end;
				local v4, v5 = slot9[5][slot9[4]], slot10[5][slot10[4]];
				if not v4 or not v4.Parent then
					callback2();
					return;
				elseif not v5 then
					callback2();
					return;
				elseif v5.Health <= 0 then
					callback2();
					return;
				end;
				arg3 = if arg3 > 0.03333333333333333 then 0.03333333333333333 else arg3;
				local moveDirection, n, running2, jumping = v5.MoveDirection, theCWalkspeedValue.CWalkspeedValue.Value or 50, Enum.HumanoidStateType.Running, Enum.HumanoidStateType.Jumping;
				if slot14[5][slot14[4]] == "normal" then
					v4.CFrame = v4.CFrame + vector3.new(moveDirection.X, 0, moveDirection.Z) * arg3 * n;
				elseif slot14[5][slot14[4]] == "bhop" then
					v4.CFrame = v4.CFrame + vector3.new(moveDirection.X, 0, moveDirection.Z) * arg3 * n;
					if v5:GetState() == running2 then
						if slot13:IsKeyDown(Enum.KeyCode.W) or slot13:IsKeyDown(Enum.KeyCode.S) then
							v5:ChangeState(jumping);
						else
							local a = Enum.KeyCode.A;
							if slot13:IsKeyDown(a) then
								v5:ChangeState(jumping);
							else
								local d = Enum.KeyCode.D;
								if slot13:IsKeyDown(d) then
									v5:ChangeState(jumping);
								end;
							end;
						end;
					end;
				elseif slot14[5][slot14[4]] == "minecraft" then
					v4.CFrame = v4.CFrame + vector3.new(moveDirection.X, 0, moveDirection.Z) * arg3 * n;
					local flag = v5:GetState() == running2 and (slot13:IsKeyDown(Enum.KeyCode.W) or slot13:IsKeyDown(Enum.KeyCode.S) or slot13:IsKeyDown(Enum.KeyCode.A) or slot13:IsKeyDown(Enum.KeyCode.D));
					if flag then
						v5:ChangeState(jumping);
						v4.Velocity = v4.Velocity * vector3.new(1, 1.5, 1);
						task.spawn(function()
							task.wait(v5.JumpPower / 500);
							if v4 then
								if v4.Parent then
									v4.Velocity = v4.Velocity * vector3.new(1, -1.1, 1);
								end;
							end;
						end);
					end;
				else
					local velocity, v6, n2 = v4.Velocity, if slot16[5][slot16[4]] then v5:GetState() == running2 else not slot16[5][slot16[4]], 0.35 * (1 - 2 ^ (-10 * arg3));
					if moveDirection.Magnitude > 0 then
						if v6 then
							slot5[5][slot5[4]] = slot5[5][slot5[4]]:Lerp(moveDirection * arg3 * n * 150, n2) * (1 + arg3);
						elseif v6 then
						else
							slot5[5][slot5[4]] *= 1 - arg3 * 4;
						end;
					elseif v6 then
					else
						slot5[5][slot5[4]] *= 1 - arg3 * 4;
					end;
					v4.Velocity = vector3.new(slot5[5][slot5[4]].X, velocity.Y, slot5[5][slot5[4]].Z);
				end;
			end);
		end;
	end

	local function unloaded(env, arg)
		local theAlive = env[1];
		local theUnloaded = env[2];
		local slot3 = env[3];
		local task = env[4];
		return function()
			while true do
				local flag = theAlive.alive and not theUnloaded.Unloaded;
				if not flag then
					break;
				end;
				pcall(slot3);
				task.wait(5);
			end;
		end;
	end

	local function aliveCharacter(arg, arg2, env)
		local callback = env[1];
		local player = env[2];
		local slot3 = env[3];
		return function(arg3, arg4, arg5, arg6)
			local v, v2, v3 = callback();
			local flag = v3 ~= nil and arg3.alive and arg3.generation == arg6 and player.Character == arg5 and (arg4 == nil or slot3:_toggleOn(arg4));
			return flag;
		end;
	end

	local function aspectFrame(arg, env, arg2, arg3)
		local theAspectRatioEnabled = env[1];
		local callback = env[2];
		local math = env[3];
		local vector3 = env[4];
		return function()
			if not(theAspectRatioEnabled.AspectRatioEnabled) then
				return;
			end;
			local v, v2 = callback(), math.clamp(theAspectRatioEnabled.CurrentRatio or 1, 0.1, 1.2);
			if v then
				if math.abs(v2 - 1) < 1.0E-4 then
					return;
				end;
			else
				return;
			end;
			local cFrame2 = v.CFrame;
			local cFrame3 = cFrame2 * vector3.new(0, 0, 0, 1, 0, 0, 0, v2, 0, 0, 0, 1);
			theAspectRatioEnabled.AspectFrame = {Camera = v, Raw = cFrame2, Applied = cFrame3, Ratio = v2};
			v.CFrame = cFrame3;
		end;
	end

	local function ragebotInfiniteDistance(arg, env, arg2, arg3)
		local theRagebotInfiniteDistance = env[1];
		local math = env[2];
		local theRagebotMaxDistance = env[3];
		return function()
			if theRagebotInfiniteDistance.RagebotInfiniteDistance then
				if theRagebotInfiniteDistance.RagebotInfiniteDistance.Value then
					return math.huge;
				end;
			end;
			local n = theRagebotMaxDistance.RagebotMaxDistance and theRagebotMaxDistance.RagebotMaxDistance.Value or 750;
			return n;
		end;
	end

	local function ceil(env, arg)
		local math = env[1];
		local getSetting = env[2];
		local callback = env[3];
		local callback2 = env[4];
		return function(arg2, arg3, arg4, arg5, humanoid)
			local flag, TKKillMethod, n = math.max(1, math.floor(getSetting("TKMaxShots", 4))), getSetting("TKKillMethod", "Until Dead"), callback(arg3, arg5);
			if n <= 0 then
				return false, 0;
			end;
			local n2;
			if TKKillMethod == "Single" then
				n2 = 1;
			else
				if TKKillMethod == "Until Dead" then
					local health2 = humanoid and humanoid.Health or 100;
					n2 = math.min(flag, math.max(1, math.ceil(health2 / n)));
				else
					n2 = flag;
				end;
			end;
			flag, n = false, 0;
			for i = 1, n2, 1 do
				if humanoid then
					if humanoid.Health <= 0 then
						if TKKillMethod ~= "Overkill" then
							break;
						end;
					end;
				end;
				if arg5 then
					if not(arg5.Parent) then
						break;
					end;
				else
					break;
				end;
				local v, v2 = callback2(arg2, arg3, arg4, arg5);
				flag, n = if v then true else flag, n + (v2 or 0);
			end;
			return flag, n;
		end;
	end

	local function layout(env, arg)
		local slot1 = env[1];
		local slot2 = env[2];
		return function(arg2, arg3, arg4, arg5)
			local v = arg3.layout[arg4];
			if v then
				if type(arg5) ~= "number" then
					return;
				end;
			else
				return;
			end;
			local ok, result = pcall(slot1, arg3.setup, v);
			if ok then
				if result ~= arg5 then
					pcall(slot2, arg3.setup, v, arg5);
				end;
			end;
		end;
	end

	local function drawings(env, arg)
		local getSetting = env[1];
		local vector3 = env[2];
		local slot3 = env[3];
		local callback = env[4];
		local callback2 = env[5];
		return function(arg2, arg3)
			local tbl, tbl2 = {model = arg2, typeKey = arg3, drawings = {}, box3dLines = {}}, {fill = 1, outline = 2, main = 3, box3d = 4, text = 5, arrow = 6};
			tbl.drawings.boxFill = getSetting("Square", {Filled = true, Visible = false, ZIndex = tbl2.fill});
			tbl.drawings.boxOutline = getSetting("Square", {Thickness = 3, Filled = false, Visible = false, ZIndex = tbl2.outline});
			tbl.drawings.box = getSetting("Square", {Thickness = 1, Filled = false, Visible = false, ZIndex = tbl2.main});
			tbl.drawings.healthBarBg = getSetting("Line", {Thickness = 3, Visible = false, ZIndex = tbl2.outline});
			tbl.drawings.healthBar = getSetting("Line", {Thickness = 1, Visible = false, ZIndex = tbl2.main});
			tbl.drawings.healthText = getSetting("Text", {Center = true, Visible = false, Outline = true, OutlineColor = vector3.new(0, 0, 0), ZIndex = tbl2.text});
			tbl.drawings.name = getSetting("Text", {Center = true, Visible = false, Outline = true, OutlineColor = vector3.new(0, 0, 0), ZIndex = tbl2.text});
			tbl.drawings.distance = getSetting("Text", {Center = true, Visible = false, Outline = true, OutlineColor = vector3.new(0, 0, 0), ZIndex = tbl2.text});
			tbl.drawings.tracerOutline = getSetting("Line", {Thickness = 3, Visible = false, ZIndex = tbl2.outline});
			tbl.drawings.tracer = getSetting("Line", {Thickness = 1, Visible = false, ZIndex = tbl2.main});
			tbl.drawings.arrowOutline = getSetting("Triangle", {Thickness = 3, Filled = false, Visible = false, ZIndex = tbl2.outline});
			tbl.drawings.arrow = getSetting("Triangle", {Filled = true, Visible = false, ZIndex = tbl2.arrow});
			for i = 1, 4, 1 do
				local tbl3, Line, Line2, tbl4 = {}, getSetting("Line", {Thickness = 1, Visible = false, ZIndex = tbl2.box3d}), getSetting("Line", {Thickness = 1, Visible = false, ZIndex = tbl2.box3d}), {Thickness = 1, Visible = false, ZIndex = tbl2.box3d};
				H:Wm(tbl3, 0, Line, Line2, getSetting("Line", tbl4));
				tbl.box3dLines[i] = tbl3;
			end;
			tbl.highlight = Instance.new("Highlight");
			tbl.highlight.Enabled = false;
			tbl.highlight.Parent = slot3;
			tbl.hideAll = function(arg4)
				for k, drawing in callback(tbl.drawings) do
					drawing.Visible = false;
				end;
				arg4 = tbl.box3dLines;
				for k, v in callback2(arg4) do
					for k2, v2 in callback2(v) do
						v2.Visible = false;
					end;
				end;
				tbl.highlight.Enabled = false;
			end;
			tbl.destroy = function(arg4)
				for k, drawing in callback(tbl.drawings) do
					pcall(function()
						drawing:Remove();
					end);
				end;
				arg4 = tbl.box3dLines;
				for k, v in callback2(arg4) do
					for k2, v2 in callback2(v) do
						pcall(function()
							v2:Remove();
						end);
					end;
				end;
				pcall(function()
					tbl.highlight:Destroy();
				end);
			end;
			return tbl;
		end;
	end

	local function explosionSettings(arg, env, arg2)
		local slot1 = env[1];
		local slot2 = env[2];
		local convert = env[3];
		local callback = env[4];
		return function(object)
			if slot1[object] ~= nil then
				local v = slot1[object] or nil;
				return v;
			end;
			local rocketSettings = object:FindFirstChild("RocketSettings") or object:FindFirstChild("Settings");
			if rocketSettings then
				if not(rocketSettings:IsA("ModuleScript")) then
					slot1[object] = false;
					return nil;
				end;
			else
				slot1[object] = false;
				return nil;
			end;
			local ok, result = pcall(slot2, rocketSettings);
			if ok then
				if type(result) ~= "table" then
					slot1[object] = false;
					return nil;
				end;
			else
				slot1[object] = false;
				return nil;
			end;
			rocketSettings = type(result.ExplosionSettings) == "table" and result.ExplosionSettings or {};
			local impact, damageSettings2, n = type(rocketSettings.Impact) == "table" and rocketSettings.Impact or {}, type(result.DamageSettings) == "table" and result.DamageSettings or {}, 0;
			for k, v in convert(damageSettings2) do
				n = if type(v) == "number" then if v > n then v else n else n;
			end;
			ok = {settings = result, radius = callback(impact.Radius) or 0, damage = n, hdm = callback(result.HumanoidDamageMultiplier) or 1, amount = callback(result.RocketAmount) or 1};
			ok.score = ok.damage * 100 + ok.radius;
			slot1[object] = ok;
			return ok;
		end;
	end

	local function heartbeat(env, arg)
		local callback = env[1];
		local ctx = env[2];
		local v = env[3];
		local slot4 = env[4];
		local theHeartbeat = env[5];
		return function(arg2, value)
			local v2 = callback();
			if not(v2) then
				return false;
			end;
			local generation2, n = ctx.generation, v.clock() + 2;
			while true do
				if ctx:valid(arg2, v2, generation2) then
					if value then
						if not(value()) then
							return false;
						end;
					end;
				else
					return false;
				end;
				if ctx:updateSeatGuard(true) then
					return true;
				end;
				slot4:Touch(arg2);
				theHeartbeat.Heartbeat:Wait();
				local v3 = v.clock();
				if v3 >= n then
					break;
				end;
			end;
			return false;
		end;
	end

	local function holding(env, arg, arg2, arg3)
		local theHolding = env[1];
		local getSetting = env[2];
		local slot3 = env[3];
		return function()
			if not(theHolding.Holding) then
				return;
			end;
			theHolding.Holding = false;
			local mouse1release = getSetting("mouse1release");
			if type(mouse1release) == "function" then
				pcall(mouse1release);
			else
				pcall(function()
					local VirtualInputManager, mouseLocation = game:GetService("VirtualInputManager"), slot3:GetMouseLocation();
					local x, v = mouseLocation.X, game;
					VirtualInputManager:SendMouseButtonEvent(x, mouseLocation.Y, 0, false, v, 0);
				end);
			end;
		end;
	end

	local function raycastFilterType(env, arg)
		local callback = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local slot4 = env[4];
		return function(arg2, arg3)
			if callback(arg2) ~= "RaycastParams" then
				return false;
			elseif callback(arg3) ~= "Instance" then
				return false;
			end;
			local ok, result = pcall(slot2, arg2);
			if ok then
				if result ~= Enum.RaycastFilterType.Exclude then
					return false;
				end;
			else
				return false;
			end;
			ok, result = pcall(slot3, arg2);
			if ok then
				if type(result) ~= "table" then
					return false;
				end;
			else
				return false;
			end;
			arg2, ok = pcall(slot4, result, arg3);
			return arg2 and ok == true;
		end;
	end

	local function seatPart(arg, arg2, arg3, env)
		local callback = env[1];
		local convert = env[2];
		local callback2 = env[3];
		local callback3 = env[4];
		local vector3 = env[5];
		local task = env[6];
		local theSeatSince = env[7];
		local v = env[8];
		return function(arg4)
			if callback(arg4) then
				return true;
			end;
			local v2 = convert(arg4);
			local proximityPrompt, v3, v4, v5 = v2 and (v2:FindFirstChildWhichIsA("ProximityPrompt")), callback2();
			if proximityPrompt then
				if not(v4) then
					return false;
				end;
			else
				return false;
			end;
			if v5.SeatPart then
				callback3();
			end;
			v4.CFrame = v2.CFrame * vector3.new(4, 2, 0);
			task.wait(0.4);
			fireproximityprompt(proximityPrompt);
			task.wait(0.7);
			if callback(arg4) then
				theSeatSince.seatSince = v.clock();
				return true;
			end;
			return false;
		end;
	end

	local function modWatchlist(env)
		local theModWatchlist = env[1];
		local convert = env[2];
		return function()
			local tbl, modWatchlist2 = {}, theModWatchlist.ModWatchlist and convert(theModWatchlist.ModWatchlist.Value or "") or "";
			for match in modWatchlist2:gmatch("[^,%s]+") do
				tbl[match:lower()] = true;
			end;
			return tbl;
		end;
	end

	local function autoClaimQuestRewards(arg, env, arg2)
		local theAlive = env[1];
		local theUnloaded = env[2];
		local theAutoClaimQuestRewards = env[3];
		local v = env[4];
		local theNextQuest = env[5];
		local task = env[6];
		local slot7 = env[7];
		local slot8 = env[8];
		return function()
			while true do
				local flag = theAlive.alive and not theUnloaded.Unloaded;
				if not flag then
					break;
				end;
				if theAutoClaimQuestRewards.AutoClaimQuestRewards then
					if theAutoClaimQuestRewards.AutoClaimQuestRewards.Value then
						if v.clock() >= theNextQuest.nextQuest then
							task.spawn(slot7, false);
						end;
					end;
				end;
				if theAutoClaimQuestRewards.AutoFreeCamoSpins then
					if theAutoClaimQuestRewards.AutoFreeCamoSpins.Value then
						if v.clock() >= theNextQuest.nextCamo then
							task.spawn(slot8, false);
						end;
					end;
				end;
				task.wait(1);
			end;
		end;
	end

	local function createWeld(arg, env)
		local convert = env[1];
		return function(object, arg2, object2)
			local handle = object2:FindFirstChild("Handle");
			if handle then
				if not(handle:IsA("BasePart")) then
					object2.Parent = object;
					return false;
				end;
			else
				object2.Parent = object;
				return false;
			end;
			handle.CanCollide = false;
			handle.CanTouch = false;
			handle.Massless = true;
			local ok = pcall(function()
				arg2:AddAccessory(object2);
			end);
			if object2.Parent ~= object then
				object2.Parent = object;
			end;
			local accessoryWeld = handle:FindFirstChild("AccessoryWeld");
			if accessoryWeld then
				if accessoryWeld:IsA("JointInstance") then
					return true;
				end;
			end;
			accessoryWeld = handle:FindFirstChildOfClass("Attachment");
			if not accessoryWeld then
				return ok;
			end;
			local v = object:FindFirstChild(accessoryWeld.Name, true);
			if v then
				if not(v:IsA("Attachment")) then
					return ok;
				end;
			else
				return ok;
			end;
			for k, child in convert(handle:GetChildren()) do
				if child:IsA("Weld") or child:IsA("Motor6D") or child:IsA("WeldConstraint") then
					pcall(function()
						child:Destroy();
					end);
				end;
			end;
			handle.CFrame = v.WorldCFrame * accessoryWeld.CFrame:Inverse();
			ok = Instance.new("Weld");
			ok.Name = "AccessoryWeld";
			ok.Part0 = handle;
			ok.Part1 = v.Parent;
			ok.C0 = accessoryWeld.CFrame;
			ok.C1 = v.CFrame;
			ok.Parent = handle;
			return true;
		end;
	end

	local function tutorialCashTries(env2, arg, arg2, arg3, env, arg4, arg5)
		local slot2 = env[2];
		local theKnit = env[3];
		local instance = env[4];
		local v = env[5];
		local convert2 = env[6];
		local convert3 = env[7];
		local callback = env[8];
		local math = env[9];
		local callback2 = env[10];
		local vector3 = env[11];
		local convert = env[1];
		return function(ctx, arg6)
			local function fn24()
				local v2 = ctx:tutorialPiles();
				for k, v3 in convert(v2) do
					if not(slot2:_toggleOn("tycoon")) then
						break;
					end;
					ctx:grabTutorialPile(v3);
				end;
				return#v2 > 0;
			end;
			if arg6 then
				local v2 = theKnit.knit();
				local character2, generation2, nextPadPrice, n, flag = instance.Character, ctx.generation, ctx.nextPadPrice, v.clock() + 30, false;
				while true do
					flag = if fn24() then true else flag;
					if nextPadPrice then
						if theKnit.cashValue() >= nextPadPrice then
							break;
						end;
					end;
					if v.clock() < (ctx.tutorialRequestAt or 0) then
						break;
					end;
					local ok, result = pcall(function()
						return v2.GetService("TutorialService"):RequestStartTutorial("BuggyCashRun"):expect();
					end);
					if if ok then not result else not ok then
						ctx.tutorialRequestAt = v.clock() + 15;
						break;
					end;
					ctx:status("tycoon", "Restarting tutorial cash run");
					ctx:waitFor(function()
						return#ctx:tutorialPiles() >= 2;
					end, 1.5, "tycoon", function()
						return true;
					end);
					flag = true;
					ok = v.clock() >= n or not slot2:_toggleOn("tycoon");
					if ok or not ctx:valid("tycoon", character2, generation2) then
						break;
					end;
				end;
				return flag;
			elseif fn24() then
				return true;
			end;
			ctx.tutorialCashTries = ctx.tutorialCashTries or {};
			fn24 = convert4(instance:GetAttributes());
			for k, v2 in convert2(env2:Zm(fn24)) do
				if convert3(v2) == "Vector3" then
					if callback(k):match("^TutorialCash%d+$") then
						arg6 = callback(k) .. math.floor(v2.X) .. math.floor(v2.Z);
						local n, v3, v4 = ctx.tutorialCashTries[arg6] or 0, callback2();
						if v4 then
							if (v4.Position - v2).Magnitude < 150 then
								ctx.tutorialCashTries[arg6] = 99;
								n = 99;
							else
							end;
						else
						end;
						if n < 3 then
							if v.clock() >= (ctx.failures[arg6] or 0) then
								ctx.tutorialCashTries[arg6] = n + 1;
								ctx.failures[arg6] = v.clock() + 4;
								ctx:status("tycoon", "Loading tutorial cash pile");
								theKnit.requestStream(v2);
								theKnit.travelTo(v2 + vector3.new(0, 4, 0), {owner = "tycoon", snap = true, direct = true});
								return true;
							end;
						end;
					end;
				end;
			end;
			return false;
		end;
	end

	local function silentArtilleryArc(arg, arg2, arg3)
		return function()
			local silentArtilleryArc2 = Toggles and Toggles.SilentArtilleryArc;
			return silentArtilleryArc2 == nil or silentArtilleryArc2.Value == true;
		end;
	end

	local function seatHint(arg, env, arg2, arg3)
		local player = env[1];
		return function(arg4)
			local character2 = player.Character;
			local humanoid2 = character2 and (character2:FindFirstChildOfClass("Humanoid"));
			character2 = humanoid2 and humanoid2.SeatPart;
			return arg4:findVehicle(character2 or (if arg4.seatHint then if arg4.seatHint.Parent then if arg4.seatHint.Occupant == humanoid2 then arg4.seatHint else character2 else character2 else character2)) or arg4:remoteVehicle();
		end;
	end

	local function fn24(env, arg, arg2)
		local slot1 = env[1];
		local slot2 = env[2];
		local callback = env[3];
		local callback2 = env[4];
		local callback3 = env[5];
		local slot6 = env[6];
		local callback4 = env[7];
		local task = env[8];
		local slot9 = env[9];
		local callback5 = env[10];
		return function()
			local v, tbl = setmetatable, {__mode = "k"};
			local v2, n = v({}, tbl), 0;
			while true do
				v = slot1[5][slot1[4]];
				if not v then
					break;
				end;
				if slot2[5][slot2[4]] then
				else
					if callback() then
					else
						tbl = false;
						if callback2() - n > 2 then
							local v3 = callback2();
							tbl, n = true, v3;
						else
						end;
						local v3 = callback3(slot6[5][slot6[4]], tbl);
						if v3 then
							local v4, v5 = callback2(), v2[v3];
							if v5 then
								if v4 - v5 > 3 then
									v2[v3] = v4;
									callback4(v3);
								end;
							else
								v2[v3] = v4;
								callback4(v3);
							end;
						end;
					end;
				end;
				task.wait(0.35);
			end;
			slot9[5][slot9[4]], slot2[5][slot2[4]] = nil, false;
			callback5();
		end;
	end

	local function clientValues(arg, env, arg2)
		local callback = env[1];
		local callback2 = env[2];
		local callback3 = env[3];
		local slot4 = env[4];
		return function(arg3, arg4, arg5)
			local v = callback();
			if not(v) then
				return false;
			end;
			local v2 = callback2(arg3, arg4);
			arg3 = v2 and v[v2];
			if type(arg3) ~= "table" then
				return false;
			end;
			if callback3(rawget(arg3, "ClientValues"), arg5) then
				slot4[5][slot4[4]] += 1;
				return true;
			end;
			return false;
		end;
	end

	local function fn25(arg, env, arg2)
		local callback = env[1];
		return function(arg3, ...)
			local tbl, tbl2 = {...}, {};
			for i, v in ipairs(tbl) do
				local ok, result = pcall(game.GetService, game, v);
				tbl2[i] = ok and result or nil;
			end;
			local n = #tbl;
			return callback(tbl2, 1, n);
		end;
	end

	local function getAsset(env, arg)
		local slot1 = env[1];
		local theGetAsset = env[2];
		return function(arg2)
			if slot1 then
				if type(theGetAsset) ~= "table" then
					return nil;
				end;
			else
				return nil;
			end;
			local ok, result = pcall(theGetAsset.GetAsset, arg2);
			if not(ok) then
				return nil;
			end;
			return result;
		end;
	end

	local function requestStream(env, arg)
		local callback = env[1];
		local callback2 = env[2];
		local theRequestStream = env[3];
		local callback3 = env[4];
		local vector3 = env[5];
		local v = env[6];
		return function(ctx, arg2)
			local v2 = callback();
			local unpurchasedButtons = v2 and (v2:FindFirstChild("UnpurchasedButtons"));
			local purchasedObjects = v2 and (v2:FindFirstChild("PurchasedObjects"));
			if unpurchasedButtons and purchasedObjects then
				local v3, v4, v5 = v2, unpurchasedButtons, purchasedObjects;
				return v3, v4, v5;
			end;
			local essentials = v2 and (v2:FindFirstChild("Essentials"));
			local oilCollector = essentials and (essentials:FindFirstChild("Oil Collector"));
			local persistant = oilCollector and (oilCollector:FindFirstChild("Persistant") or oilCollector:FindFirstChild("Persistent"));
			oilCollector = persistant and persistant:FindFirstChild("CratePromptPart") or essentials and essentials:FindFirstChild("BaseSpawn");
			essentials = callback2(oilCollector) or callback2(v2);
			if arg2 then
				if essentials then
					theRequestStream.requestStream(essentials);
				end;
				local v3 = v2;
				return v3, nil, nil, essentials;
			end;
			if not essentials then
				ctx:status("tycoon", "Waiting for your base to load");
				return v2;
			end;
			ctx:diagnosticTarget("tycoon", oilCollector or v2, "Load base");
			ctx:status("tycoon", "Loading your base and purchase pads");
			theRequestStream.requestStream(essentials);
			local v3, v4 = callback3();
			if v4 then
				if (v4.Position - essentials).Magnitude > 100 then
					if not(theRequestStream.travelTo(essentials + vector3.new(0, 3, 0), {owner = "tycoon", snap = true, direct = true, loadedTarget = oilCollector})) then
						ctx:diagnosticFailure("tycoon", "Could not return to your base to load purchase pads");
						return v2;
					end;
				end;
			end;
			ctx:waitFor(function()
				v2 = callback();
				unpurchasedButtons = v2 and v2:FindFirstChild("UnpurchasedButtons");
				purchasedObjects = v2 and v2:FindFirstChild("PurchasedObjects");
				local flag = unpurchasedButtons ~= nil and purchasedObjects ~= nil;
				return flag;
			end, 4, "tycoon");
			if not unpurchasedButtons or not purchasedObjects then
				ctx:status("tycoon", "Base purchase pads still loading; retrying");
				ctx:diagnosticFailure("tycoon", "Purchase pads are streamed out; requested base loading");
				ctx.jobs.tycoon.nextRun = v.clock() + 2;
			end;
			ctx, v4, oilCollector = v2, unpurchasedButtons, purchasedObjects;
			return ctx, v4, oilCollector;
		end;
	end

	local function queueQueued(arg, arg2, env)
		local table = env[1];
		return function(arg3, arg4)
			arg3.queued[arg4] = nil;
			local n = #arg3.queue;
			for i = n, 1, -1 do
				if arg3.queue[i] == arg4 then
					table.remove(arg3.queue, i);
				end;
			end;
		end;
	end

	local function console(env, arg)
		local callback = env[1];
		local callback2 = env[2];
		local slot3 = env[3];
		local convert = env[4];
		local callback3 = env[5];
		local vector3 = env[6];
		local vector32 = env[7];
		local task = env[8];
		local callback4 = env[9];
		local v = env[10];
		local convert2 = env[11];
		return function(arg2, arg3)
			local v2, n = callback(arg2, arg3);
			if not(v2) then
				return nil, n;
			end;
			callback2();
			local v3 = slot3[arg2];
			if v3.console then
				local v4, v5, v6 = convert(function(arg4)
					return arg4.ActionText == "Spawn" and arg4.ObjectText == v3.spawner and arg4:FindFirstAncestor(v3.console) ~= nil;
				end), callback3();
				if not(v4) then
					return nil, "no UAV Control Center in your base";
				end;
				if not(v6) then
					return nil, "no character";
				end;
				v6.CFrame = vector3.new(v4.Parent.Position + vector32.new(0, 3, 0));
				task.wait(0.5);
				task.spawn(fireproximityprompt, v4);
				task.wait(1);
			end;
			callback4().Mount.SpawnMount:Fire(v2.name);
			n = v.clock() + 8;
			while true do
				task.wait(0.2);
				arg3 = convert2(arg2);
				if arg3 then
					task.wait(0.5);
					return arg3;
				end;
				local v4 = v.clock();
				if v4 > n then
					break;
				end;
			end;
			return nil, "spawn of " .. v2.name .. " was not confirmed";
		end;
	end

	local function characterFindFirstChild(env)
		local slot1 = env[1];
		local slot2 = env[2];
		return function(player)
			local flag = player ~= slot1 and not slot2:isPlayerLoading(player) and player.Character ~= nil and player.Character:FindFirstChild("HumanoidRootPart") ~= nil;
			return flag;
		end;
	end

	local function failed(env, arg)
		local callback = env[1];
		local slot2 = env[2];
		local callback2 = env[3];
		local slot4 = env[4];
		local slot5 = env[5];
		local theRecovered = env[11];
		local convert2 = env[12];
		local callback3 = env[13];
		local convert = env[6];
		local task = env[7];
		local theAlive = env[8];
		local player = env[9];
		local v = env[10];
		return function(object)
			if callback(object) then
				if slot2[object] then
					return;
				elseif callback2(object) ~= false then
					return;
				end;
			else
				return;
			end;
			if type(slot4) == "function" then
				local ok, result = pcall(slot4, object);
				if ok then
					if type(result) ~= "thread" then
						return;
					elseif coroutine.status(result) ~= "dead" then
						return;
					end;
				else
					return;
				end;
			end;
			local fireModuleClient = object:FindFirstChild("FireModuleClient");
			if not fireModuleClient or not fireModuleClient:IsA("ModuleScript") then
				return;
			end;
			slot2[object] = true;
			local tbl;
			local ok, result = pcall(function()
				local clone = fireModuleClient:Clone();
				assert(clone, "FireModuleClient clone unavailable");
				clone.Name = "NobulemACSFireModule";
				clone.Parent = object;
				tbl = {acs = object, original = fireModuleClient, replacement = clone};
				slot5[object] = tbl;
				assert(type((convert(clone))) == "table", "FireModuleClient returned no weapon module");
				if not(callback(object)) then
					error("character changed during ACS recovery");
				end;
				tbl.disabled = true;
				object.Enabled = false;
				task.wait(0.2);
				if theAlive.alive then
					if object.Parent ~= player.Character then
						error("ACS recovery cancelled");
					end;
				else
					error("ACS recovery cancelled");
				end;
				fireModuleClient.Parent = nil;
				tbl.swapped = true;
				clone.Name = "FireModuleClient";
				object.Enabled = true;
				tbl.disabled = false;
				clone = v.clock() + 10;
				while true do
					task.wait(0.1);
					local flag = callback2(object) == true or not callback(object) or v.clock() >= clone;
					if flag then
						break;
					end;
				end;
				assert(callback(object) and callback2(object) == true, "ACS did not finish restarting");
				tbl.committed = true;
				theRecovered.Recovered = theRecovered.Recovered + 1;
			end);
			if not(ok) then
				if tbl then
					convert2(tbl);
				end;
				theRecovered.Failed = theRecovered.Failed + 1;
				theRecovered.LastError = callback3(result);
				warn("[War Tycoon] Delta weapon recovery failed: " .. callback3(result));
			end;
			slot5[object] = nil;
		end;
	end

	local function nameParent(env, arg)
		local table = env[1];
		return function(arg2, arg3)
			local tbl, parent2 = {}, arg3;
			while parent2 and parent2 ~= arg2 do
				table.insert(tbl, 1, parent2.Name);
				parent2 = parent2.Parent;
			end;
			return parent2 == arg2 and tbl or nil;
		end;
	end

	local function fn26(arg, env, arg2)
		local slot1 = env[1];
		return function(arg3)
			local flag = slot1[arg3] ~= nil and slot1[arg3].Value == true;
			return flag;
		end;
	end

	local function duoOperation(env, arg, arg2)
		local callback = env[1];
		local convert = env[2];
		local theDuoOperation = env[3];
		local table = env[4];
		local slot5 = env[5];
		local callback2 = env[6];
		local callback3 = env[7];
		local slot8 = env[8];
		local callback4 = env[9];
		return function()
			local v, tbl = callback(), {};
			for k, v2 in convert(v) do
				tbl[#tbl + 1] = v2.name;
			end;
			local value2 = theDuoOperation.DuoOperation and theDuoOperation.DuoOperation.Value;
			if type(value2) == "string" then
				if value2 ~= "" then
					if not(table.find(tbl, value2)) then
						table.insert(tbl, 1, value2);
					end;
				end;
			end;
			if theDuoOperation.DuoOperation then
				if type(theDuoOperation.DuoOperation.SetValues) == "function" then
					pcall(function()
						theDuoOperation.DuoOperation:SetValues(tbl);
					end);
				end;
			end;
			if slot5[5][slot5[4]] then
				callback2(slot5[5][slot5[4]], ("Matches: %d / %d"):format(#v, #callback3()));
			end;
			value2 = #slot8;
			for i = 1, value2, 1 do
				local v2 = v[i];
				if v2 then
					callback2(slot8[i], ("%s  [%s]  %s %s%s"):format(v2.name, v2.category, callback4(v2.req.Type), callback4(v2.req.Requirement), v2.done and "  (done)" or ""));
				else
					callback2(slot8[i], i == 1 and #v == 0 and "No operations match" or "");
				end;
			end;
		end;
	end

	local function category(arg, env, arg2, arg3)
		local callback = env[1];
		local task = env[2];
		local theAutoQuestEnabled = env[3];
		return function(arg4, arg5, arg6)
			if (arg4.SelectedOperations:Get() or {})[arg5.category] ~= arg5.id then
				if not(pcall(function()
					arg4:SelectOperation(arg5.category, arg5.id):expect();
				end)) then
					return false;
				end;
			end;
			local n = callback() + (arg6 or 8);
			while true do
				if (arg4.SelectedOperations:Get() or {})[arg5.category] == arg5.id then
					return true;
				end;
				task.wait(0.1);
				arg6 = callback() >= n or not(theAutoQuestEnabled.AutoQuestEnabled and theAutoQuestEnabled.AutoQuestEnabled.Value);
				if arg6 then
					break;
				end;
			end;
			return false;
		end;
	end

	local function def(arg, arg2, env, arg3)
		local callback = env[1];
		local getSetting = env[2];
		local slot3 = env[3];
		local slot4 = env[4];
		local convert = env[5];
		local convert2 = env[6];
		local convert3 = env[7];
		local theReasons = env[8];
		local convert4 = env[9];
		local math = env[10];
		return function(arg4, arg5)
			local v = callback()[arg4];
			if not(v) then
				getSetting(slot3, "Operation: None");
				for i = 1, 4, 1 do
					getSetting(slot4[i], "");
				end;
				return;
			end;
			getSetting(slot3, "Operation: " .. arg4 .. " -> " .. convert(v.def.RewardId) .. (arg5 and arg5.Completed and " (done)" or ""));
			for i = 1, 4, 1 do
				arg4 = v.def.Requirements[i];
				if arg4 then
					local n, v2, v3 = arg5 and type(arg5.Progress) == "table" and convert2(arg5.Progress[i]) or 0, convert3(arg4);
					local str = n >= arg4.Requirement and "done" or theReasons.reasons[i] or (v2 and (v2.duo and "duo" or "solo") or v3);
					getSetting(slot4[i], ("%d. %s: %d/%d [%s]"):format(i, convert4(arg4), math.floor(n), arg4.Requirement, str));
				else
					getSetting(slot4[i], "");
				end;
			end;
		end;
	end

	local function findFirstChildBackpack(arg, env, arg2)
		local instance = env[1];
		return function(arg3)
			if not(arg3) then
				return false;
			end;
			local character2, backpack2 = instance.Character, instance:FindFirstChildOfClass("Backpack");
			return character2 and character2:FindFirstChild(arg3) ~= nil or backpack2 and backpack2:FindFirstChild(arg3) ~= nil;
		end;
	end

	local function loading(env, arg)
		local slot1 = env[1];
		local convert = env[2];
		local table = env[3];
		return function(arg2)
			local value2, tbl = slot1[arg2] and slot1[arg2].Value, {};
			if type(value2) == "table" then
				for k, v in convert(value2) do
					if v then
						if k ~= "(none)" then
							if k ~= "(loading)" then
								tbl[#tbl + 1] = k;
							end;
						end;
					end;
				end;
			elseif type(value2) == "string" then
				if value2 ~= "" then
					if value2 ~= "(none)" then
						if value2 ~= "(loading)" then
							tbl[1] = value2;
						end;
					end;
				end;
			end;
			table.sort(tbl);
			return tbl;
		end;
	end

	local function personalFactionData(arg, env, arg2)
		local instance = env[1];
		return function(object)
			local personalFactionData2, personalFactionData3 = instance:FindFirstChild("PersonalFactionData"), object:FindFirstChild("PersonalFactionData");
			personalFactionData2, personalFactionData3 = personalFactionData2 and (personalFactionData2:FindFirstChild("PersonalFaction")), personalFactionData3 and (personalFactionData3:FindFirstChild("PersonalFaction"));
			if personalFactionData2 then
				if not(personalFactionData3) then
					return false;
				end;
			else
				return false;
			end;
			return personalFactionData2.Value ~= "" and personalFactionData2.Value == personalFactionData3.Value;
		end;
	end

	local function fn27(env, arg, arg2)
		local theStaff = env[1];
		local callback = env[2];
		local convert = env[3];
		return function()
			theStaff.staff = {};
			callback();
			convert(false);
		end;
	end

	local function fn28(env, arg)
		local convert = env[1];
		local slot2 = env[2];
		local convert2 = env[3];
		return function()
			for k, v in convert(slot2) do
				if convert2(v) then
					return true;
				end;
			end;
			return false;
		end;
	end

	local function number(arg, env, arg2, arg3)
		local math = env[1];
		return function(arg4, arg5)
			local flag = type(arg4) == "number" and type(arg5) == "number" and math.abs(arg4 - arg5) <= 1.0E-6 * math.max(1, math.abs(arg5));
			return flag;
		end;
	end

	local function filterDescendantsInstances(env, arg, arg2, arg3)
		local vector3 = env[1];
		local callback = env[2];
		local callback2 = env[3];
		local slot4 = env[4];
		local math = env[5];
		local theAngles = env[6];
		local slot7 = env[7];
		return function(arg4, part, arg5)
			local lookVector = part.CFrame.LookVector;
			local unit, raycastParams = vector3.new(lookVector.X, 0, lookVector.Z).Unit, RaycastParams.new();
			raycastParams.FilterDescendantsInstances = callback();
			local raycastParams2, filterDescendantsInstances2 = RaycastParams.new(), {};
			for k, player in callback2(slot4:GetPlayers()) do
				if player.Character then
					filterDescendantsInstances2[#filterDescendantsInstances2 + 1] = player.Character;
				end;
			end;
			raycastParams2.FilterDescendantsInstances = filterDescendantsInstances2;
			arg5 = math.max(arg5, 60);
			lookVector = {arg5, arg5 + 30, arg5 + 70, arg5 + 120};
			for k, v in callback2(lookVector) do
				k = {0, 15, -15, 30, -30, 45, -45, 60, -60};
				for k2, v2 in callback2(k) do
					k2 = theAngles.Angles(0, math.rad(v2), 0):VectorToWorldSpace(unit);
					v2 = part.Position + k2 * v;
					k2 = slot7:Raycast(vector3.new(v2.X, part.Position.Y + 40, v2.Z), vector3.new(0, -120, 0), raycastParams);
					if k2 then
						if k2.Material ~= Enum.Material.Water then
							v2 = k2.Position + vector3.new(0, 3, 0);
							filterDescendantsInstances2 = slot7:Raycast(part.Position, v2 - part.Position, raycastParams2);
							if filterDescendantsInstances2 then
								if (filterDescendantsInstances2.Position - v2).Magnitude < 4 then
									if not(filterDescendantsInstances2.Instance:IsDescendantOf(arg4)) then
										return k2.Position;
									end;
								end;
							else
								return k2.Position;
							end;
						end;
					end;
				end;
			end;
		end;
	end

	local function cost(arg, arg2, env, arg3, arg4, arg5)
		local callback = env[1];
		local callback2 = env[2];
		local slot3 = env[3];
		local convert = env[4];
		local getSetting = env[5];
		local convert2 = env[6];
		return function(arg6, arg7)
			if arg6 == "Drone" then
				local v = callback();
				for k, v2 in callback2(slot3) do
					local ok, result = pcall(function()
						return v.MountInfo:PlayerOwnsMount(v2);
					end);
					if ok then
						if convert(result):match("Owned$") then
							return {name = v2, cost = 0};
						end;
					end;
				end;
				local v2 = slot3[1];
				return nil, "needs a " .. v2;
			end;
			arg6 = getSetting("Plane", true);
			if#arg6 == 0 then
				return nil, "owns no UAV";
			end;
			for k, v in callback2(arg6) do
				if if arg7 then v.name == arg7 else not arg7 then
					if v.cost <= 0 then
						return v;
					elseif convert2(v.resource) >= v.cost then
						return v;
					end;
				end;
			end;
			return nil, "waiting for Air Parts";
		end;
	end

	local function nextEnforce(arg, arg2, env, arg3)
		local theAlive = env[1];
		local v = env[2];
		local getSetting = env[3];
		return function()
			if theAlive.alive then
				if not(theAlive:active()) then
					return;
				end;
			else
				return;
			end;
			local v2 = v.clock();
			if getSetting("WC_GunRainbow") or getSetting("WC_ArmsRainbow") or v2 >= theAlive.nextEnforce then
				theAlive.nextEnforce = v2 + 0.25;
				theAlive:refresh();
			end;
		end;
	end

	local function hits(env, arg)
		local theGun = env[1];
		local theRagebotHUD = env[2];
		local theEnabled = env[3];
		local convert = env[4];
		local textLabel = env[5];
		local textLabel2 = env[6];
		local string = env[7];
		local theSize = env[8];
		local theImageColor3 = env[9];
		local theScheme = env[10];
		local math = env[11];
		local vector3 = env[12];
		local callback = env[13];
		local callback2 = env[14];
		local theRagebotDamageMode = env[15];
		local theBestWeapon = env[16];
		local textLabel3 = env[17];
		local table = env[18];
		local slot19 = env[19];
		local vector32 = env[20];
		local theSetIcon = env[21];
		local task = env[22];
		local slot23 = env[23];
		return function(arg2, humanoid, arg3, arg4)
			local enabled2 = arg2 ~= nil and theGun.Enabled and theRagebotHUD.RagebotHUD and theRagebotHUD.RagebotHUD.Value;
			theEnabled.Enabled = enabled2;
			if not(enabled2) then
				return;
			end;
			enabled2 = convert(arg2) == "table" and arg2.IsVehicle;
			if enabled2 then
				textLabel.Text = arg2.Name;
				textLabel2.Text = string.format("%.0f studs  |  %s  |  %s", arg4 or 0, string.lower(arg2.TargetType or "vehicle"), arg3 or "no gun");
				theSize.Size = UDim2.new(1, 0, 1, 0);
				theImageColor3.ImageColor3 = theScheme.Scheme.FontColor;
			else
				textLabel.Text = arg2.DisplayName .. " (@" .. arg2.Name .. ")";
				textLabel2.Text = string.format("%.0f studs  |  %.0f hp  |  %s", arg4 or 0, humanoid and math.max(humanoid.Health, 0) or 0, arg3 or "no gun");
				theImageColor3.ImageColor3 = vector3.new(1, 1, 1);
				local n, n2 = 0, 100;
				if humanoid then
					n, n2 = (math.max(humanoid.Health, 0)), math.max(humanoid.MaxHealth, 1);
				else
				end;
				local v = math.clamp(n / n2, 0, 1);
				theSize.Size = UDim2.new(v, 0, 1, 0);
			end;
			arg4, arg3 = theGun.Gun and callback(theGun.Gun, theGun.GunSettings), {};
			if arg4 then
				if theGun.TargetPart then
					local v, n = callback2(arg4, theGun.TargetPart), humanoid and math.max(humanoid.Health, 1) or 100;
					arg3[#arg3 + 1] = string.format("%.0f dmg/shot", v);
					if v > 0 then
						arg3[#arg3 + 1] = string.format("%d to kill", math.ceil(n / v));
					end;
					if arg4.pellets > 1 then
						arg3[#arg3 + 1] = arg4.pellets .. "x pellet";
					end;
				end;
			end;
			humanoid = theRagebotDamageMode.RagebotDamageMode and theRagebotDamageMode.RagebotDamageMode.Value;
			if humanoid then
				if humanoid ~= "Bullets" then
					arg4 = theBestWeapon.BestWeapon();
					if arg4 then
						arg3[#arg3 + 1] = string.format("%s %.0f/%.0fr", arg4.name, arg4.damage, arg4.radius);
					else
						arg3[#arg3 + 1] = "no rocket source";
					end;
				end;
			end;
			if theGun.Hits > 0 then
				arg3[#arg3 + 1] = theGun.Hits .. " hits";
			end;
			textLabel3.Text = table.concat(arg3, "  |  ");
			humanoid = enabled2 and arg2.Model or arg2;
			if slot19[5][slot19[4]] ~= humanoid then
				slot19[5][slot19[4]] = humanoid;
				theImageColor3.Image = "";
				theImageColor3.ImageRectOffset = vector32.zero;
				theImageColor3.ImageRectSize = vector32.zero;
				if enabled2 then
					arg3 = {Plane = "plane", Drone = "drone", APC = "plane", Vehicle = "car"};
					theSetIcon.SetIcon(theImageColor3, arg3[arg2.TargetType] or "plane");
					return;
				end;
				task.spawn(function()
					local ok, image = pcall(function()
						local userId, headShot, size100x100 = arg2.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100;
						return slot23:GetUserThumbnailAsync(userId, headShot, size100x100);
					end);
					if ok then
						if image then
							if slot19[5][slot19[4]] == arg2 then
								theImageColor3.Image = image;
								theImageColor3.ImageRectOffset = vector32.zero;
								theImageColor3.ImageRectSize = vector32.zero;
							end;
						end;
					end;
				end);
			end;
		end;
	end

	local function gmatch(env, arg, arg2)
		local callback = env[3];
		local convert = env[1];
		local table = env[2];
		local convert2 = env[4];
		return function(arg3)
			local tbl, tbl2 = {}, {};
			local function fn29(arg4)
				local v = convert(arg4);
				if v then
					if v > 0 then
						if not(tbl2[v]) then
							tbl2[v] = true;
							table.insert(tbl, v);
						end;
					end;
				end;
			end;
			pcall(function()
				for k, v in callback(arg3:GetAccessories(true)) do
					fn29(v.AssetId);
				end;
			end);
			local tbl3 = {"BackAccessory", "FaceAccessory", "FrontAccessory", "HairAccessory", "HatAccessory", "NeckAccessory", "ShouldersAccessory", "WaistAccessory"};
			for k, v in callback(tbl3) do
				pcall(function()
					local str = arg3[v] or "";
					for match in convert2(str):gmatch("%d+") do
						fn29(match);
					end;
				end);
			end;
			return tbl;
		end;
	end

	local function lastPublish(arg, arg2, arg3, env)
		local callback = env[1];
		local v = env[2];
		local theLastPublish = env[3];
		local theName = env[4];
		local slot5 = env[5];
		local callback2 = env[6];
		local httpService = env[7];
		return function(outgoing)
			if callback() then
				if v.clock() - theLastPublish.lastPublish < 0.25 then
					return;
				end;
			else
				return;
			end;
			theLastPublish.lastPublish = v.clock();
			outgoing.name, outgoing.job, outgoing.time = theName.Name, game.JobId, slot5:GetServerTimeNow();
			outgoing.status, outgoing.op = outgoing.status or theLastPublish.status, outgoing.op or theLastPublish.opName;
			theLastPublish.outgoing = outgoing;
			if callback2() then
				pcall(function()
					writefile("nobulem/duo" .. "/" .. theName.Name .. ".json", httpService:JSONEncode(outgoing));
				end);
			end;
		end;
	end

	local function part(arg, arg2, env, arg3, arg4)
		local theBestWeapon = env[1];
		local convert = env[2];
		local slot3 = env[3];
		local math = env[4];
		local theRagebotRocketSalvo = env[5];
		return function(arg5, arg6)
			local v = arg6 and theBestWeapon.BestWeapon(true, "Vehicle Turret") or theBestWeapon.BestWeapon();
			if not(v) then
				return 0, 0;
			end;
			arg6 = {};
			for k, v2 in convert(arg5) do
				if v2.part then
					if v2.part.Parent then
						if not(slot3:isLoadingTarget(v2.part)) then
							local n, tbl = #arg6 + 1, {part = v2.part};
							tbl.position, arg6[n] = v2.part.Position, tbl;
						end;
					end;
				end;
			end;
			if#arg6 == 0 then
				return 0, 0;
			end;
			local v2, n = math.max(1, math.floor(theRagebotRocketSalvo.RagebotRocketSalvo and theRagebotRocketSalvo.RagebotRocketSalvo.Value or 1)), 0;
			for i = 1, v2, 1 do
				n += theBestWeapon.DetonateCluster(arg6, v.radius, v.weapon, v.vehicle);
			end;
			return n, n * v.damage;
		end;
	end

	local function userInputState(env, arg)
		local callback = env[1];
		local callback2 = env[2];
		local convert = env[4];
		local table = env[3];
		return function(arg2, touchController)
			local touchConnections = arg2.touchConnections or {};
			for k, touchConnection in callback(touchConnections) do
				touchConnection:Disconnect();
			end;
			arg2.touchConnections = {};
			arg2.touched = {};
			arg2.touchFire = false;
			arg2.touchController = touchController;
			local function fn29(object, value, value2)
				if callback2(object) ~= "Instance" then
					return;
				elseif not(object:IsA("GuiObject")) then
					return;
				end;
				table.insert(arg2.touchConnections, object.InputBegan:Connect(function(setting)
					if setting.UserInputType ~= Enum.UserInputType.Touch then
						return;
					end;
					value();
					local connection2;
					local function fn30()
						if setting.UserInputState == Enum.UserInputState.End or setting.UserInputState == Enum.UserInputState.Cancel then
							connection2:Disconnect();
							value2();
						end;
					end;
					connection2 = setting:GetPropertyChangedSignal("UserInputState"):Connect(fn30);
					table.insert(arg2.touchConnections, connection2);
				end));
			end;
			touchConnections = touchController.gunGuis or {};
			for k, touchConnection in convert(touchConnections) do
				if callback2(k) == "Instance" and callback2(touchConnection) == "Instance" then
					local tbl = {touchConnection};
					for k2, descendant in callback(touchConnection:GetDescendants()) do
						if descendant:IsA("GuiButton") then
							tbl[#tbl + 1] = descendant;
						end;
					end;
					for k2, v in callback(tbl) do
						fn29(v, function()
							arg2.touched[k] = true;
						end, function()
							arg2.touched[k] = nil;
						end);
					end;
				end;
			end;
			local mobileControls, tbl = touchController.turretGui and touchController.turretGui:FindFirstChild("MobileControls", true), {"Fire", "Fire2"};
			for k, v in callback(tbl) do
				fn29(mobileControls and mobileControls:FindFirstChild(v), function()
					arg2.touchFire = true;
				end, function()
					arg2.touchFire = false;
				end);
			end;
		end;
	end

	local function entities(arg, env, arg2)
		local theEntities = env[1];
		local convert = env[2];
		return function(arg3)
			local v = theEntities.entities[arg3];
			if not(v) then
				return;
			end;
			theEntities.entities[arg3] = nil;
			for k, drawing in convert(v.drawings) do
				pcall(function()
					drawing.object:Remove();
				end);
			end;
			if v.highlight then
				v.highlight:Destroy();
			end;
		end;
	end

	local function aimbotKeybind(arg, arg2, env, arg3, arg4)
		local slot1 = env[1];
		local theAimbotKeybind = env[2];
		return function()
			if slot1[5][slot1[4]] then
				return true;
			end;
			if theAimbotKeybind.AimbotKeybind then
				local aimbotKeybind2 = theAimbotKeybind.AimbotKeybind;
				return aimbotKeybind2:GetState();
			end;
			return false;
		end;
	end

	local function fn29(env)
		local slot1 = env[1];
		local callback = env[2];
		return function(arg, arg2, arg3, arg4, arg5)
			if arg ~= slot1 then
				callback(arg2, arg5, false);
			end;
		end;
	end

	local function sequence(arg, arg2, env)
		local theGeneration = env[1];
		local v = env[2];
		local callback = env[3];
		return function(arg3, name2)
			local generation2 = theGeneration.generation;
			arg3:Enqueue(name2);
			if not(arg3:CanStart(name2)) then
				return nil;
			end;
			local v2 = theGeneration.jobs[name2];
			local manualCash2 = theGeneration.generation ~= generation2 or theGeneration.manualCash or arg3.activeLease or not arg3:_toggleOn(name2) or arg3:OnCooldown(name2) or v2 and v.clock() < v2.nextRun;
			if manualCash2 then
				return nil;
			elseif not(callback()) then
				return nil;
			end;
			arg3:_removeQueued(name2);
			arg3.sequence = arg3.sequence + 1;
			local activeLease2 = {};
			activeLease2.id = arg3.sequence;
			activeLease2.name = name2;
			activeLease2.thread = coroutine.running();
			activeLease2.heartbeat = v.clock();
			arg3.activeLease = activeLease2;
			arg3.side = name2;
			local function fn30(arg4)
				if arg3.activeLease ~= activeLease2 then
					return;
				end;
				arg3.activeLease = nil;
				arg3.side = nil;
				arg3.phase = "idle";
				theGeneration.selectionCache = nil;
				if not(arg4) then
					arg3._endTime[name2] = v.clock();
				end;
			end;
			return fn30;
		end;
	end

	local function metro(env2, arg, env, arg2)
		local theBusy = env[1];
		local convert = env[2];
		local theMetroDestination = env[3];
		local getSetting = env[4];
		local task = env[5];
		local callback = env[6];
		local callback2 = env[7];
		local textLabel = env[8];
		local math = env[9];
		local convert2 = env[10];
		local callback3 = env[11];
		local callback4 = env[12];
		local slot13 = env[13];
		local string = env[14];
		local callback5 = env[15];
		local convert3 = env[16];
		local v = env[17];
		local theAlive = env[18];
		local convert4 = env[19];
		local vector3 = env[20];
		return function()
			if theBusy.busy then
				return;
			end;
			local v2 = convert(theMetroDestination.MetroDestination and theMetroDestination.MetroDestination.Value);
			if not v2 then
				getSetting("Metro", "Pick a station first", 3, nil, "error");
				return;
			end;
			theBusy.busy = true;
			task.spawn(function()
				local ok, result = pcall(function()
					local v3, trips = callback();
					local metro2 = callback2();
					if (if v3 then not trips else not v3) or not metro2 then
						textLabel:SetText("Metro: Unavailable");
						return;
					end;
					local huge2, record = math.huge, convert5(callback3());
					local v4;
					for k, v5 in convert2(env2:Zm(record)) do
						local v6, flag = callback4(v5), true;
						pcall(function()
							flag = v5:CanRideTo(slot13);
						end);
						if v5 ~= v2 then
							if v6 then
								if flag then
									if v5:IsBusy() then
									else
										if v5:GetCooldownRemaining() <= 0 then
											k = (v6 - metro2.Position).Magnitude;
											if k < huge2 then
												huge2, v4 = k, v5;
											else
											end;
										else
										end;
									end;
								else
								end;
							else
							end;
						else
						end;
					end;
					if not(v4) then
						textLabel:SetText("Metro: No free station");
						return;
					end;
					if v2:GetCooldownRemaining() > 0 then
						textLabel:SetText(string.format("Metro: %s cooldown %ds", callback5(v2.DisplayName), math.ceil(v2:GetCooldownRemaining())));
						return;
					end;
					textLabel:SetText("Metro: Going to " .. callback5(v4.DisplayName));
					if huge2 > 25 then
						convert3(callback4(v4));
						task.wait(0.6);
					end;
					record = trips.GetService("MetroService"):RequestTrain(v4.Id, v2.Id, false):expect();
					if record ~= nil then
						metro2 = trips.Data and trips.Data.Metro;
						local refusals = metro2 and metro2.Refusals and metro2.Refusals[record] or record;
						textLabel:SetText("Metro: " .. callback5(refusals));
						return;
					end;
					textLabel:SetText("Metro: Train called");
					local n, v5 = v.clock() + 40;
					while true do
						metro2 = v.clock() < n and theAlive.alive;
						if not metro2 then
							break;
						end;
						trips = v3.Trips;
						for k, trip in convert4(trips) do
							record = trip.Record;
							trip = record and record.Stops and record.Stops[1];
							if trip and trip.StationId == v4.Id and not record.Cancelled then
								v5 = trip;
								break;
							end;
						end;
						if v5 then
							break;
						end;
						task.wait(0.2);
					end;
					if not v5 or not v5.RiderVolumeCFrame then
						textLabel:SetText("Metro: Train not seen");
						return;
					end;
					while true do
						metro2, trips = workspace:GetServerTimeNow(), v5.DepartAt;
						n = metro2 < (trips or 0) and theAlive.alive;
						if not n then
							break;
						end;
						local v6 = callback2();
						if v6 and v3.Ride == nil then
							local flag = false;
							pcall(function()
								local v7, n2 = v5.RiderVolumeCFrame:PointToObjectSpace(v6.Position), v5.RiderVolumeSize / 2;
								flag = math.abs(v7.X) <= n2.X and math.abs(v7.Y) <= n2.Y and math.abs(v7.Z) <= n2.Z;
							end);
							if not flag then
								v6.AssemblyLinearVelocity = vector3.zero;
								v6.CFrame = v5.RiderVolumeCFrame;
							end;
						end;
						textLabel:SetText(string.format("Metro: Boarding %ds", math.max(0, math.ceil((v5.DepartAt or 0) - workspace:GetServerTimeNow()))));
						task.wait(0.1);
					end;
					task.wait(0.5);
					textLabel:SetText(v3.Ride and "Metro: Riding to " .. callback5(v2.DisplayName) or "Metro: Missed the train");
				end);
				if not(ok) then
					textLabel:SetText("Metro: Error");
					warn("[Metro] " .. callback5(result));
				end;
				theBusy.busy = false;
			end);
		end;
	end
end

do
	local function fn30(env, arg, arg2)
		local slot1 = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local slot4 = env[4];
		local slot5 = env[5];
		local slot6 = env[6];
		local slot7 = env[7];
		local slot8 = env[8];
		return function()
			while true do
				local v = slot1[24](function()
					local v = slot1[1][slot1[2]][slot1[3]][slot1[4]][slot1[5]][slot1[6]][slot1[7]];
					local v2, v3 = v[slot1[8]](v), slot1[9];
					for k, v4 in v3(v2) do
						if v4[slot1[10]](v4, slot1[11]) then
							if v4[slot1[12]](v4, slot1[20]) then
								v = v4[slot1[20]][slot1[13]];
								if slot1[16](slot2, v[slot1[14]](v, 3)) then
									slot3[5][slot3[4]] = v4;
									break;
								end;
							end;
						end;
					end;
					if slot3[5][slot3[4]] then
						v = slot3[5][slot3[4]][slot1[20]][slot1[13]];
						slot3[5][slot3[4]][slot1[20]][slot1[13]] = v[slot1[14]](v, 1, 2) .. slot2[1][slot1[14]](slot2[1], 1, 10) .. slot4 .. slot5[5][slot5[4]] .. slot6[5][slot6[4]];
						slot3[5][slot3[4]][slot1[17]][slot1[18]] = slot7[5][slot7[4]];
						slot3[5][slot3[4]][slot1[20]][slot1[19]] = slot8[5][slot8[4]];
					end;
				end);
				if v then
					slot1[21](slot1[23]);
				else
					slot1[21](slot1[22]);
				end;
			end;
		end;
	end

	local function factory(env)
		local callback = env[1];
		local theIsHolding = env[2];
		local getSetting = env[3];
		local table = env[4];
		local v = env[5];
		local convert = env[6];
		local vector3 = env[8];
		local math = env[10];
		local task = env[11];
		local slot12 = env[12];
		local getSetting2 = env[7];
		local convert2 = env[9];
		return function(ctx)
			local v2, v3, n = callback();
			if not(v2) then
				return;
			end;
			local n2, n3, n4 = ctx:munitionBag();
			if not(n2) then
				ctx:status("munition", "Waiting for munition data");
				return;
			end;
			local MunitionBackpack, n5 = theIsHolding.isHolding("MunitionBackpack"), ctx:munitionTargets();
			if MunitionBackpack then
				local MunitionCarryHop, n6 = getSetting("MunitionCarryHop", 1500, 200, 8000), #n5;
				for i = n6, 1, -1 do
					if n5[i].distance > MunitionCarryHop then
						table.remove(n5, i);
					end;
				end;
			end;
			local MunitionStoreAt = getSetting("MunitionStoreAt", 25, 5, 25);
			local flag = MunitionBackpack and (n4 or (n3 or 0) >= MunitionStoreAt or #n5 == 0 and (n3 or 0) > 0);
			if flag then
				if not(theIsHolding.depositEntry("MunitionBackpack")) then
					ctx:status("munition", "Buy the Munition Factory to store munitions");
					ctx.jobs.munition.nextRun = v.clock() + 10;
					return;
				end;
				n4 = n3 or 0;
				ctx:deposit("munition", "MunitionBackpack");
				if not(theIsHolding.isHolding("MunitionBackpack")) then
					ctx.munitionStored = (ctx.munitionStored or 0) + n4;
					ctx:status("munition", "Stored " .. n4 .. " | Session: " .. ctx.munitionStored .. " | Total: " .. convert(n2.Munitions or "?"));
				end;
				return;
			end;
			local v4 = n5[1];
			if not v4 then
				ctx:status("munition", "Waiting for an unshielded enemy Munition Factory");
				return;
			end;
			local function fn31()
				return getSetting2("MunitionStealer");
			end;
			ctx:diagnosticTarget("munition", v4.factory, "Steal Munitions");
			ctx:status("munition", "Travelling to " .. v4.base.Name .. " (" .. v4.owner.Name .. ")");
			if not(theIsHolding.travelTo(v4.position + vector3.new(0, 2, 0), {owner = "munition", loadedTarget = v4.factory, carrying = MunitionBackpack, shouldRun = fn31})) then
				ctx.failures[v4.factory] = v.clock() + 15;
				ctx:diagnosticFailure("munition", "Factory travel interrupted");
				return;
			end;
			local generation2, v5 = ctx.generation;
			ctx:waitFor(function()
				v5 = convert2(v4.factory);
				local v6 = v5;
				return v6 ~= nil;
			end, 3, "munition");
			if not v5 then
				ctx.failures[v4.factory] = v.clock() + 30;
				ctx:diagnosticFailure("munition", "Steal prompt did not load");
				return;
			end;
			local v6 = theIsHolding.knit();
			local ok, result = pcall(function()
				return v6 and v6.GetService("MunitionService");
			end);
			if if ok then not result else not ok then
				ctx:status("munition", "Munition service unavailable");
				return;
			end;
			if n then
				n:UnequipTools();
			end;
			MunitionBackpack = getSetting("MunitionStealInterval", 1.05, 0.1, 3);
			flag, n2 = math.max(3, math.ceil(2.5 / MunitionBackpack)), n3 or 0;
			pcall(function()
				v5:InputHoldBegin();
			end);
			ctx:status("munition", "Stealing from " .. v4.owner.Name);
			ok = math.ceil(20 / MunitionBackpack);
			n, n3 = 0, 0;
			for i = 1, ok, 1 do
				if not(theIsHolding.alignTarget(v5.Parent, "munition", v2, generation2, 2, fn31)) then
					break;
				end;
				task.spawn(pcall, function()
					result:RequestSteal(v4.owner);
				end);
				task.wait(MunitionBackpack);
				slot12:Touch("munition");
				i, n5, n4 = ctx:munitionBag();
				n5 = n5 or 0;
				if n5 > n2 then
					n, n3 = n + (n5 - n2), 0;
				else
					n3 = n3 + 1;
				end;
				ctx:status("munition", "Stealing from " .. v4.owner.Name .. " | Backpack: " .. n5 .. "/25");
				if n4 then
					n2 = n5;
					break;
				elseif n5 >= MunitionStoreAt then
					n2 = n5;
					break;
				end;
				if n3 >= flag then
					ctx.failures[v4.factory] = v.clock() + 120;
					n2 = n5;
					break;
				end;
				n2 = n5;
			end;
			pcall(function()
				v5:InputHoldEnd();
			end);
			if n <= 0 then
				ctx.failures[v4.factory] = v.clock() + 120;
				ctx:diagnosticFailure("munition", "Factory gave no munitions; trying another");
			end;
		end;
	end

	local function fn31(env, arg, arg2)
		local slot1 = env[1];
		return function()
			slot1[5][slot1[4]] = nil;
		end;
	end

	local function support(arg, env, arg2, arg3, arg4)
		local callback = env[1];
		local callback2 = env[2];
		local theSide = env[3];
		local theEnsureOnFoot = env[4];
		local ctx = env[5];
		local getSetting = env[6];
		local getSetting2 = env[7];
		local math = env[8];
		local convert = env[9];
		local theFallenPartsDestroyHeight = env[10];
		local vector3 = env[11];
		local callback3 = env[16];
		local vector32 = env[12];
		local theHeartbeat = env[13];
		local convert2 = env[14];
		local v = env[15];
		return function(arg5, arg6)
			local tbl = arg6 or {};
			local v2, v3, v4 = callback();
			if not v2 or callback2(arg5) ~= "Vector3" then
				return false;
			end;
			local owner2 = tbl.owner or theSide.side;
			if theEnsureOnFoot.ensureOnFoot(owner2, tbl.shouldRun) then
				if v3.Anchored then
					return false;
				end;
			else
				return false;
			end;
			local UnderMapDepth = ctx.diagnostics.jobs[owner2 or "cash"];
			local flag = callback2(tbl.loadedTarget) == "Instance" and (if UnderMapDepth then UnderMapDepth.target ~= tbl.loadedTarget else not UnderMapDepth);
			if flag then
				ctx:diagnosticTarget(owner2, tbl.loadedTarget, "Travel");
			end;
			theEnsureOnFoot.recoverMovement();
			if ctx.move then
				return false;
			end;
			theEnsureOnFoot.cancelMovement(owner2);
			local generation2, move = ctx.generation, {owner = owner2};
			move.thread = coroutine.running();
			move.root = v3;
			move.character = v2;
			move.humanoid = v4;
			move.origin = v3.CFrame;
			move.cancelled = false;
			ctx.move = move;
			local function fn32()
				local cancelled = move.cancelled;
				local flag2, v5 = (if cancelled then not cancelled else ctx.move == move) and v3.Parent ~= nil and v4.Health > 0 and not v4.SeatPart and not v4.Sit and ctx:valid(owner2, v2, generation2);
				if flag2 then
					cancelled = tbl.shouldRun;
					v5 = if cancelled then tbl.shouldRun() else not cancelled;
				else
					v5 = flag2;
				end;
				return v5;
			end;
			local flag2 = tbl.carrying == true or theEnsureOnFoot.heldJob() ~= nil;
			flag = owner2 == "quest" and getSetting("AutoQuestInstantTravel", true);
			local flag3 = flag or tbl.direct == true and tbl.snap == true and not flag2;
			local CollectCarrySpeed, v5 = flag2 and getSetting2("CollectCarrySpeed", 40, 8, 200) or getSetting2("CollectTweenSpeed", 600, 40, 2000);
			if tbl.speed then
				CollectCarrySpeed = math.clamp(convert(tbl.speed) or CollectCarrySpeed, 8, 2000);
				v5 = CollectCarrySpeed;
			else
				v5 = CollectCarrySpeed;
			end;
			if callback2(tbl.loadedTarget) == "Instance" then
				if not(tbl.loadedTarget.Parent) then
					theEnsureOnFoot.requestStream(arg5);
				end;
			else
				theEnsureOnFoot.requestStream(arg5);
			end;
			local tbl2, v6 = {arg5};
			if not flag3 and (arg5 - v3.Position).Magnitude > 2 then
				UnderMapDepth, flag = getSetting2("UnderMapDepth", -90, -400, -20), theFallenPartsDestroyHeight.FallenPartsDestroyHeight + 60;
				local v7 = flag2 and math.max(flag, math.min(arg5.Y, v3.Position.Y) - 20) or math.max(flag, math.min(UnderMapDepth, arg5.Y - 25, v3.Position.Y - 25));
				tbl2 = {};
				local v8, new2 = vector3.new(v3.Position.X, v7, v3.Position.Z), vector3.new;
				H:Wm(tbl2, 0, v8, new2(arg5.X, v7, arg5.Z), arg5);
				v6 = tbl2;
			else
				v6 = tbl2;
			end;
			local flag4 = true;
			flag, UnderMapDepth = xpcall(function()
				if flag3 then
					if fn32() then
						if v4.SeatPart then
							flag4 = false;
							return;
						end;
					else
						flag4 = false;
						return;
					end;
					local v7, v8 = v3.CFrame:ToOrientation();
					v3.AssemblyLinearVelocity, v3.AssemblyAngularVelocity = vector3.zero, vector3.zero;
					v3.CFrame = tbl.finalCF or vector32.new(arg5) * vector32.Angles(0, v8, 0);
					theSide:Touch(owner2);
					theHeartbeat.Heartbeat:Wait();
					flag4 = fn32() and (v3.Position - arg5).Magnitude <= 4;
					return;
				end;
				move.attachment = Instance.new("Attachment");
				move.attachment.Name = "FarmTravelAttachment";
				move.attachment.Parent = v3;
				move.support = Instance.new("LinearVelocity");
				move.support.Name = "FarmTravelSupport";
				move.support.Attachment0 = move.attachment;
				move.support.RelativeTo = Enum.ActuatorRelativeTo.World;
				move.support.VelocityConstraintMode = Enum.VelocityConstraintMode.Line;
				move.support.LineDirection = vector3.new(0, 1, 0);
				move.support.LineVelocity = 0;
				move.support.ForceLimitsEnabled = false;
				move.support.Parent = v3;
				for k, v7 in convert2(v6) do
					if not(fn32()) then
						flag4 = false;
						break;
					end;
					local magnitude2, cFrame2 = (v7 - v3.Position).Magnitude, vector32.new(v7) * v3.CFrame.Rotation;
					if magnitude2 > 2 then
						v3.AssemblyLinearVelocity, v3.AssemblyAngularVelocity = vector3.zero, vector3.zero;
						local v8 = if flag2 then not flag2 else tbl.snap or not getSetting("TweenTravel", true);
						if v8 then
							local n = v.clock() + 0.15;
							while true do
								if not(fn32()) then
									flag4 = false;
									break;
								end;
								v3.AssemblyLinearVelocity, v3.AssemblyAngularVelocity = vector3.zero, vector3.zero;
								v3.CFrame = cFrame2;
								theSide:Touch(owner2);
								theHeartbeat.Heartbeat:Wait();
								local v9 = v.clock();
								if v9 >= n then
									break;
								end;
							end;
						else
							local flag5 = #v6 > 1 and k == 1;
							local CollectTweenSpeed = flag5 and not flag2 and getSetting2("CollectTweenSpeed", 600, 40, 2000) or v5;
							local v9 = math.max(magnitude2 / CollectTweenSpeed, 0.05);
							if v9 > (flag2 and 900 or 150) then
								flag4 = false;
								break;
							end;
							local position2 = v3.Position;
							local rotation = v3.CFrame.Rotation;
							local n, n2, flag6 = v7 - position2, 0, false;
							local v10 = v.clock();
							local n3 = n / v9;
							local function fn33(arg7)
								if move.cancelled then
									return;
								elseif flag6 then
									return;
								elseif not(v3.Parent) then
									return;
								end;
								n2 += arg7;
								arg7 = math.min(n2 / v9, 1);
								v3.CFrame = rotation + (position2 + n * arg7);
								v3.AssemblyLinearVelocity = arg7 < 1 and n3 or vector3.zero;
								v3.AssemblyAngularVelocity = vector3.zero;
								if arg7 >= 1 then
									flag6 = true;
								end;
							end;
							move.glide = "FarmTravelGlide" .. callback3(v.clock());
							theHeartbeat:BindToRenderStep(move.glide, Enum.RenderPriority.Camera.Value - 1, function(arg7)
								v10 = v.clock();
								fn33(arg7);
							end);
							move.glideBeat = theHeartbeat.Heartbeat:Connect(function(deltaTime)
								if v.clock() - v10 > 0.1 then
									fn33(deltaTime);
								end;
							end);
							flag5, CollectTweenSpeed = v.clock() + v9 + 2, 0;
							while true do
								local flag7 = fn32() and not flag6 and v.clock() < flag5;
								if not flag7 then
									break;
								end;
								if v.clock() >= CollectTweenSpeed then
									CollectTweenSpeed = v.clock() + 0.1;
									theSide:Touch(owner2);
									if tbl.onStep then
										tbl.onStep();
									end;
								else
								end;
								theHeartbeat.Heartbeat:Wait();
							end;
							if move.glide then
								pcall(theHeartbeat.UnbindFromRenderStep, theHeartbeat, move.glide);
								move.glide = nil;
							end;
							if move.glideBeat then
								move.glideBeat:Disconnect();
								move.glideBeat = nil;
							end;
							if fn32() then
								if not flag6 then
									flag4 = false;
									break;
								end;
							else
								flag4 = false;
								break;
							end;
						end;
						if fn32() then
							if (v3.Position - v7).Magnitude > 4 then
								flag4 = false;
								break;
							end;
						else
							flag4 = false;
							break;
						end;
					end;
				end;
				if flag4 then
					if fn32() then
						v3.AssemblyLinearVelocity, v3.AssemblyAngularVelocity = vector3.zero, vector3.zero;
						if tbl.finalCF then
							v3.CFrame = tbl.finalCF;
						end;
					end;
				end;
			end, debug.traceback);
			local v7 = fn32();
			move.completed = flag and flag4 and v7;
			theEnsureOnFoot.cancelMovement(owner2, false);
			if not flag then
				warn("[Farming movement] " .. callback3(UnderMapDepth));
			end;
			if not(move.completed) then
				pcall(theEnsureOnFoot.surface, v3, v4, flag2 and v5 or getSetting2("CollectTweenSpeed", 600, 40, 2000));
			end;
			UnderMapDepth = flag and flag4 and v7;
			return UnderMapDepth;
		end;
	end

	local function handPumpModel(arg, env, arg2)
		local callback = env[1];
		local convert = env[2];
		return function(arg3)
			local oil1 = callback();
			local purchasedObjects = oil1 and (oil1:FindFirstChild("PurchasedObjects"));
			oil1 = purchasedObjects and (purchasedObjects:FindFirstChild("Oil 1"));
			local cB1 = oil1 and (oil1:FindFirstChild("CB1"));
			oil1 = cB1 and (cB1:FindFirstChildWhichIsA("ProximityPrompt"));
			if oil1 then
				return cB1, oil1;
			end;
			oil1 = arg3:handPumpModel() or purchasedObjects and purchasedObjects:FindFirstChild("Pump1");
			arg3 = oil1 and oil1:GetDescendants() or {};
			for k, v in convert(arg3) do
				if v:IsA("ProximityPrompt") then
					if v.Parent:IsA("BasePart") then
						return v.Parent, v, oil1;
					elseif v.Parent:IsA("Attachment") then
						return v.Parent, v, oil1;
					end;
				end;
			end;
			return nil, nil;
		end;
	end

	local function rampageAt(arg, arg2, arg3, env, arg4, arg5)
		local v = env[1];
		local theRampageAt = env[2];
		local slot3 = env[3];
		local math = env[4];
		local getSetting = env[5];
		local convert = env[6];
		local getSetting2 = env[7];
		local callback = env[8];
		local callback2 = env[9];
		local convert2 = env[10];
		local slot11 = env[11];
		local table = env[12];
		local slot13 = env[13];
		return function(arg6)
			local v2 = v.clock();
			if v2 - theRampageAt.RampageAt < 0.25 then
				return;
			end;
			theRampageAt.RampageAt = v2;
			local target = theRampageAt.Target;
			if target then
				if target.Parent then
					local character2 = target.Character;
					local humanoid2, n = character2 and (character2:FindFirstChildOfClass("Humanoid")), v2 - theRampageAt.RampageSince;
					if not(humanoid2 ~= nil and humanoid2.Health <= 0) then
						if not(slot3:isPlayerLoading(target, character2)) then
							if not(n > math.max(3, getSetting("TKRampageTimeout", 20))) then
								if not(convert(target)) then
									if theRampageAt.Protection then
										if getSetting2("TKRampageSkipProtected", true) then
											local flag = n >= math.max(0, getSetting("TKRampagePatience", 4));
											if not(flag) then
												theRampageAt.RampageVictim = target;
												return;
											end;
										else
											theRampageAt.RampageVictim = target;
											return;
										end;
									else
										theRampageAt.RampageVictim = target;
										return;
									end;
								end;
							end;
						end;
					end;
					callback(target, v2);
				end;
			end;
			target = callback2(arg6);
			if target then
			else
				if getSetting2("TKRampageLoop", true) then
					if convert2(slot11) ~= nil then
						table.clear(slot11);
						theRampageAt.RampageDone = 0;
						target = (callback2(arg6));
					else
					end;
				else
				end;
			end;
			theRampageAt.RampageVictim = target;
			if not target then
				slot13:ClearSelection();
				return;
			end;
			if target ~= theRampageAt.Target then
				slot13:SetValue(target.Name);
			end;
			theRampageAt.RampageSince = v2;
		end;
	end

	local function interval(env, arg)
		local callback = env[1];
		local table = env[2];
		local math = env[3];
		local getSetting = env[4];
		local getSetting2 = env[5];
		return function(arg2, arg3)
			if not(arg3) then
				local str = callback() and "Equip a gun to apply mods." or "All weapon mods off.";
				return str;
			end;
			local tbl = {arg3.tool.Name};
			if arg3.failed then
				tbl[#tbl + 1] = "settings mods only (" .. arg3.failed .. ")";
				local concat = table.concat;
				return concat(tbl, " \194\183 ");
			end;
			tbl[#tbl + 1] = math.floor(60 / arg3.interval + 0.5) .. " RPM";
			if getSetting("RG_NoRecoil") then
				tbl[#tbl + 1] = getSetting2("RG_RecoilPct", 0, 0, 100) .. "% recoil";
			end;
			if getSetting("RG_NoSpread") then
				tbl[#tbl + 1] = getSetting2("RG_SpreadPct", 0, 0, 100) .. "% spread";
			end;
			if getSetting("RG_InfAmmo") then
				tbl[#tbl + 1] = "inf ammo";
			end;
			arg3 = table.concat;
			return arg3(tbl, " \194\183 ");
		end;
	end

	local function movers(env)
		local convert = env[1];
		local v = env[2];
		return function(arg, vehicle)
			arg:release();
			arg:releaseGuns();
			arg:releaseLocks();
			for k, mover in convert(arg.movers) do
				k = arg.moverStock[mover];
				if k then
					mover.AngularSpeed = k;
				end;
			end;
			arg.vehicle = vehicle;
			arg.controller = nil;
			arg.movers = {};
			arg.cannons = {};
			arg.machineGuns = {};
			arg.locks = {};
			arg.targetLists = {};
			arg.nextShot, arg.nextScan = 0, v.clock() + 0.25;
			arg.scanMisses = 0;
			arg.lockScanAt = 0;
			arg.lockMisses = 0;
			arg.guiSeen = false;
		end;
	end

	local function dealt(arg, arg2, env, arg3)
		local v = env[1];
		local theStart = env[2];
		local slot3 = env[3];
		local string = env[4];
		local callback = env[5];
		local theDealt = env[6];
		local getSetting = env[7];
		local theDealt2 = env[8];
		local callback2 = env[9];
		local slot10 = env[10];
		local math = env[11];
		local getSetting2 = env[12];
		local slot13 = env[13];
		local slot14 = env[14];
		local slot15 = env[15];
		local slot16 = env[16];
		local slot17 = env[17];
		return function()
			local n, flag = v.clock() - theStart.Start, slot3[5][slot3[4]].Deaths > 0 and string.format("%.2f", slot3[5][slot3[4]].Kills / slot3[5][slot3[4]].Deaths) or callback(slot3[5][slot3[4]].Kills);
			theDealt.Dealt:SetText("Damage Dealt  " .. getSetting(theDealt2.dealt, string.format("%.0f", slot3[5][slot3[4]].Dealt)));
			theDealt.Taken:SetText("Damage Taken  " .. getSetting(theDealt2.taken, string.format("%.0f", slot3[5][slot3[4]].Taken)));
			theDealt.Hits:SetText(string.format("Hits  %s dealt \194\183 %s taken", getSetting(theDealt2.dealt, callback(slot3[5][slot3[4]].HitsDealt)), getSetting(theDealt2.taken, callback(slot3[5][slot3[4]].HitsTaken))));
			theDealt.Kills:SetText(string.format("Kills %s \194\183 Deaths %s \194\183 K/D %s", getSetting(theDealt2.kill, callback(slot3[5][slot3[4]].Kills)), getSetting(theDealt2.kill, callback(slot3[5][slot3[4]].Deaths)), getSetting(theDealt2.kill, flag)));
			theDealt.Best:SetText(string.format("Biggest hit  %s dealt \194\183 %s taken", getSetting(theDealt2.dealt, string.format("%.0f", slot3[5][slot3[4]].BestDealt)), getSetting(theDealt2.taken, string.format("%.0f", slot3[5][slot3[4]].BestTaken))));
			theDealt.Dps:SetText(string.format("Last 10s  %s/s out \194\183 %s/s in", getSetting(theDealt2.dealt, string.format("%.1f", callback2(slot10[5][slot10[4]].dealt))), getSetting(theDealt2.taken, string.format("%.1f", callback2(slot10[5][slot10[4]].taken)))));
			theDealt.Time:SetText(string.format("Session  %dm %02ds", math.floor(n / 60), math.floor(n % 60)));
			getSetting2(slot13[5][slot13[4]], slot14, "TOP ATTACKERS (damage taken)", theDealt2.taken);
			getSetting2(slot15[5][slot15[4]], slot16, "TOP VICTIMS (damage dealt)", theDealt2.dealt);
			if theStart.Dirty then
				theStart.Dirty = false;
				flag = theStart.Shown;
				for i = 1, flag, 1 do
					n = theStart.Entries[i];
					local v2, rich = slot17[i], n and n.rich or (i == 1 and getSetting(theDealt2.dim, "No combat logged yet. Hits you deal and take will show up here.") or "");
					v2:SetText(rich);
				end;
			end;
		end;
	end

	local function arrowSize(env, arg)
		local vector3 = env[1];
		local theArrowRadius = env[2];
		local getSetting = env[3];
		local getSetting2 = env[4];
		return function(arg2, part, arg3, arg4)
			local v = part.CFrame:PointToObjectSpace(arg4);
			arg4 = vector3.new(v.X, v.Z);
			if arg4.Magnitude < 0.001 then
				return;
			end;
			arg4 = arg4.Unit;
			local n, n2, v2 = arg3 * 0.5 + arg4 * theArrowRadius.ArrowRadius, vector3.new(-arg4.Y, arg4.X) * theArrowRadius.ArrowSize * 0.5, getSetting(arg2, "arrow", "Triangle");
			v2.PointA, v2.PointB, v2.PointC = n + arg4 * theArrowRadius.ArrowSize, n + n2, n - n2;
			v2.Filled, v2.Color = true, getSetting2(arg2, "EnemyArrowColor");
		end;
	end

	local function gsub(arg, arg2)
		return function(instance)
			local text2 = instance:IsA("TextButton") and instance.Text or "";
			if text2 == "" then
				local textLabel = instance:FindFirstChildWhichIsA("TextLabel", true);
				text2 = textLabel and textLabel.Text or "";
			else
			end;
			return (text2:gsub("<[^>]->", ""):gsub("[!%.]", ""):lower():match("^%s*(.-)%s*$"));
		end;
	end

	local function icons(env, arg, arg2)
		local theIcons = env[1];
		local getSetting = env[2];
		return function()
			theIcons.icons = theIcons.icons or getSetting("Controllers", "PlayerIconController");
			return theIcons.icons;
		end;
	end

	local function heldModel(arg, arg2, arg3, env)
		local theHeldModel = env[1];
		return function(arg4)
			local v = theHeldModel.heldModel(arg4);
			return v ~= nil;
		end;
	end

	local function waiting(env, arg)
		local instance = env[1];
		local theTeam = env[2];
		local callback = env[3];
		local theVictimSpot = env[4];
		local callback2 = env[5];
		local slot6 = env[6];
		local callback3 = env[7];
		local vector3 = env[8];
		local convert = env[9];
		local convert2 = env[10];
		local convert3 = env[11];
		local callback4 = env[12];
		local getSetting = env[13];
		local task = env[14];
		local vector32 = env[15];
		local v = env[16];
		local callback5 = env[17];
		local callback6 = env[18];
		local callback7 = env[19];
		return function(arg2, arg3)
			local attribute = instance:FindFirstChild(arg3);
			if attribute then
				if attribute.Team ~= nil then
					if attribute.Team == theTeam.Team then
						return "the helper is on your team";
					end;
				end;
			end;
			callback();
			theVictimSpot.victimSpot = callback2(slot6, callback3()) + vector3.new(0, 3, 0);
			convert({role = "quest", partner = arg3, task = "victim", stand = convert2(theVictimSpot.victimSpot), keepDowned = true});
			local character2 = attribute and attribute.Character;
			local upperTorso, humanoid2, n = character2 and (character2:FindFirstChild("UpperTorso") or character2:FindFirstChild("HumanoidRootPart")), character2 and (character2:FindFirstChildOfClass("Humanoid")), theVictimSpot.victimSpot + vector3.new(0, 1, 55);
			if upperTorso and humanoid2 and character2:GetAttribute("Downed") then
				local v2, v3, n2 = convert3(upperTorso), callback4();
				if if v2 then not n2 else not v2 then
					getSetting("Waiting for the revive prompt");
					task.wait(0.2);
					return;
				end;
				n2.CFrame = vector32.new(v2.Parent.Position + vector3.new(0, 0, 3));
				task.wait(0.3);
				fireproximityprompt(v2);
				getSetting("Reviving " .. arg3);
				n2 = v.clock() + 2;
				while true do
					task.wait(0.1);
					attribute = character2:GetAttribute("Downed");
					local flag = (if attribute then not v2.Parent else not attribute) or v.clock() > n2;
					if flag then
						break;
					end;
				end;
				callback5(n, theVictimSpot.victimSpot);
				return;
			end;
			callback5(n, theVictimSpot.victimSpot);
			attribute = upperTorso and humanoid2 and humanoid2.Health > 0 and (upperTorso.Position - theVictimSpot.victimSpot).Magnitude <= 15;
			if attribute then
				if character2:FindFirstChildOfClass("ForceField") then
					getSetting("Waiting for the helper's spawn protection to end");
					task.wait(0.2);
					return;
				end;
			end;
			if not attribute then
				getSetting("Waiting for the helper in the field");
				task.wait(0.2);
				return;
			end;
			humanoid2 = callback6();
			if not humanoid2 then
				return "needs an RPG Giver in your base";
			end;
			callback5(n, theVictimSpot.victimSpot);
			getSetting("Rocketing " .. arg3 .. " to down them");
			callback7(character2, humanoid2);
			task.wait(0.35);
		end;
	end

	local function nukeAlert(env, arg)
		local theWarning = env[1];
		local callback = env[2];
		local convert = env[3];
		local theNukeAlert = env[4];
		local getSetting = env[5];
		local string = env[6];
		local math = env[7];
		return function(arg2)
			theWarning.warning = nil;
			local v = callback();
			if v then
				if convert(arg2) == "Vector3" then
					if theNukeAlert.NukeAlert then
						if theNukeAlert.NukeAlert.Value then
							getSetting("Nuke", string.format("Detonated %d studs away", math.floor((v.Position - arg2).Magnitude)), 5);
						end;
					end;
				end;
			end;
		end;
	end

	local function players(env, arg)
		local theTeam = env[1];
		local convert = env[2];
		local thePlayers = env[3];
		local convert2 = env[4];
		return function()
			local tbl, team2, players2 = {}, theTeam.Team, thePlayers.players;
			for k, v in convert(players2) do
				k = v.Character;
				local flag = v ~= theTeam and k and (if team2 then v.Team ~= team2 else not team2);
				if flag then
					if not(convert2(v)) then
						local humanoidRootPart2, humanoid2 = k:FindFirstChild("HumanoidRootPart"), k:FindFirstChildOfClass("Humanoid");
						if humanoidRootPart2 then
							if humanoid2 then
								if humanoid2.Health > 0 then
									tbl[#tbl + 1] = {part = humanoidRootPart2, position = humanoidRootPart2.Position, health = humanoid2.Health, player = v};
								end;
							end;
						end;
					end;
				end;
			end;
			return tbl;
		end;
	end

	local function holdReload(env)
		local theDescribe = env[1];
		return function(settings, arg, arg2)
			local v = theDescribe.Describe(arg2, settings, false);
			if not(v) then
				return nil;
			end;
			settings = arg and arg.controller.allSettings and arg.controller.allSettings[arg2];
			if type(settings) == "table" then
				v.settings = settings;
			end;
			v.holdReload = true;
			return v;
		end;
	end

	local function basicFactionData(arg, arg2, env, arg3)
		local instance = env[1];
		return function(object)
			local factionSysRS = instance:FindFirstChild("FactionSysRS");
			local factionData = factionSysRS and (factionSysRS:FindFirstChild("FactionData"));
			factionSysRS = factionData and (factionData:FindFirstChild(object));
			object = factionSysRS and (factionSysRS:FindFirstChild("BasicFactionData"));
			factionData, factionSysRS = object and (object:FindFirstChild("FactionTag")), object and (object:FindFirstChild("FactionName"));
			factionData, factionSysRS = factionData and factionData.Value ~= "" and factionData.Value or nil, factionSysRS and factionSysRS.Value ~= "" and factionSysRS.Value or nil;
			if factionData then
				if factionSysRS then
					return "[" .. factionData .. "] " .. factionSysRS;
				end;
			end;
			return factionSysRS or factionData and "[" .. factionData .. "]" or nil;
		end;
	end

	local function originalCFrame(env)
		local theActive = env[1];
		local callback = env[2];
		local convert = env[3];
		local callback2 = env[4];
		local callback3 = env[5];
		local callback4 = env[6];
		local convert2 = env[7];
		local vector3 = env[8];
		local theStrafeVisualizer = env[9];
		local theAdornee = env[10];
		local vector32 = env[11];
		local theRad = env[12];
		return function()
			theActive.Active = false;
			local v, v2 = callback();
			local parent2 = theActive.Spectating and convert(v) == "Instance" and v2 and v2.Parent;
			if parent2 then
				callback2();
			elseif theActive.CameraBound then
				callback3();
			end;
			if theActive.Enabled then
				if v2 then
					if v2.Parent then
						v = callback4();
						local humanoidRootPart2, humanoid2 = v and (v:FindFirstChild("HumanoidRootPart")), v and (v:FindFirstChildOfClass("Humanoid"));
						if humanoidRootPart2 then
							if humanoid2 then
								if humanoid2.Health > 0 then
									if not(humanoid2.SeatPart) then
										if not(theActive.OriginalCFrame) then
											theActive.OriginalCFrame = humanoidRootPart2.CFrame;
										end;
										parent2 = v2.Position;
										local v3 = convert2(parent2);
										theActive.Active = true;
										humanoidRootPart2.CFrame = v3;
										humanoidRootPart2.AssemblyLinearVelocity = vector3.zero;
										if theStrafeVisualizer.StrafeVisualizer then
											if theStrafeVisualizer.StrafeVisualizer.Value then
												if (theStrafeVisualizer.StrafeMode and theStrafeVisualizer.StrafeMode.Value or "Strafe") == "Strafe" then
													local radius, n = theStrafeVisualizer.StrafeDistance and theStrafeVisualizer.StrafeDistance.Value or 8, theStrafeVisualizer.StrafeHeight and theStrafeVisualizer.StrafeHeight.Value or 0;
													theAdornee.Adornee = v2;
													theAdornee.Radius = radius;
													theAdornee.CFrame = vector32.new(0, n, 0) * vector32.Angles(theRad.rad(90), 0, 0);
													theAdornee.Visible = true;
												else
													theAdornee.Visible = false;
												end;
											else
												theAdornee.Visible = false;
											end;
										else
											theAdornee.Visible = false;
										end;
										return;
									end;
								end;
							end;
						end;
					end;
				end;
			end;
			theAdornee.Visible = false;
			theAdornee.Adornee = nil;
		end;
	end

	local function getMouseLocation(env, arg, arg2)
		local slot1 = env[1];
		local slot2 = env[2];
		local vector3 = env[3];
		local slot4 = env[4];
		return function()
			if slot1[5][slot1[4]] then
				local viewportSize, new2 = slot2[5][slot2[4]].ViewportSize, vector3.new;
				return new2(viewportSize.X / 2, viewportSize.Y / 2);
			end;
			return slot4:GetMouseLocation();
		end;
	end

	local function target(env, arg)
		local theIsTargeting = env[1];
		local theSilent = env[2];
		local theFrom = env[3];
		local theVisible = env[4];
		local theSilentPart = env[5];
		local slot6 = env[6];
		local theSilentFOVPosition = env[7];
		local slot8 = env[8];
		local vector3 = env[9];
		local slot10 = env[10];
		local theSilentShowFOV = env[11];
		local convert = env[12];
		local callback = env[13];
		local slot14 = env[14];
		local callback2 = env[15];
		local math = env[16];
		local slot17 = env[17];
		local convert2 = env[18];
		local slot19 = env[19];
		return function(deltaTime)
			if not(theIsTargeting.Enabled) then
				theSilent:Hide("Silent");
				theFrom.Visible = false;
				theVisible.Visible = false;
				theIsTargeting.IsTargeting = false;
				theIsTargeting.Target = nil;
				theSilentPart.SilentPart = nil;
				theSilentPart.SilentCham = nil;
				return;
			end;
			if (if slot6[5][slot6[4]] then slot6[5][slot6[4]].ViewportSize.X < 2 else not slot6[5][slot6[4]]) or slot6[5][slot6[4]].ViewportSize.Y < 2 then
				theSilent:Hide("Silent");
				theFrom.Visible = false;
				theVisible.Visible = false;
				return;
			end;
			local str = theSilentFOVPosition.SilentFOVPosition.Value or "Center of Screen";
			str = if slot8[5][slot8[4]] then "Center of Screen" else str;
			local config = vector3.new(slot6[5][slot6[4]].ViewportSize.X / 2, slot6[5][slot6[4]].ViewportSize.Y / 2);
			local mouseLocation = slot8[5][slot8[4]] and config or slot10:GetMouseLocation();
			mouseLocation = str == "Center of Screen" and config or mouseLocation;
			config = theSilent.Silent.Config;
			config.Enabled = theIsTargeting.Enabled and theSilentShowFOV.SilentShowFOV and theSilentShowFOV.SilentShowFOV.Value;
			config.Radius = theSilentFOVPosition.SilentFOVRadius.Value;
			config.Color = convert(theIsTargeting.Target and theSilentFOVPosition.SilentDynamicFOVColor.Value or theSilentFOVPosition.SilentFOVColor.Value);
			config.Position = mouseLocation;
			config.Shape = theSilentFOVPosition.SilentFOVShape.Value;
			config.Spinning = theSilentShowFOV.SilentFOVSpinning.Value;
			config.SpinSpeed = theSilentFOVPosition.SilentFOVSpinSpeed.Value;
			config.DotCount = theSilentFOVPosition.SilentFOVDotCount.Value;
			config.DeltaTime = deltaTime;
			theSilent:Update("Silent", config);
			config = callback();
			if config - slot14[5][slot14[4]] >= 0.03333333333333333 then
				slot14[5][slot14[4]] = config;
				local v, v2 = callback2(theSilentFOVPosition.SilentFOVRadius.Value, theSilentFOVPosition.SilentHitParts.Value, theSilentFOVPosition.SilentIgnoreSettings.Value, theSilentShowFOV.SilentVisibleCheck.Value, mouseLocation, theSilentShowFOV.SilentClosestPart.Value, theSilentFOVPosition.SilentTargets.Value, theSilentFOVPosition.SilentPriority and theSilentFOVPosition.SilentPriority.Value, theSilentFOVPosition.SilentVehicleTypes and theSilentFOVPosition.SilentVehicleTypes.Value, theSilentShowFOV.SilentVisibleFallback and theSilentShowFOV.SilentVisibleFallback.Value);
				if v and math.random(0, 100) <= theSilentFOVPosition.SilentHitChance.Value then
					theIsTargeting.IsTargeting = true;
					theIsTargeting.Target = v;
					theIsTargeting.TargetPart = v;
					theIsTargeting.AimOffset = v2;
					theIsTargeting.AimOffsetPart = v;
				else
					theIsTargeting.IsTargeting = false;
					theIsTargeting.Target = nil;
					theIsTargeting.AimOffset = nil;
					theIsTargeting.AimOffsetPart = nil;
				end;
			end;
			if theIsTargeting.Target and theIsTargeting.IsTargeting and not slot17:isLoadingTarget(theIsTargeting.Target) then
				theSilentPart.SilentPart = theIsTargeting.Target;
				deltaTime, config = convert2(theIsTargeting.Target.Position);
				if config then
					if theSilentShowFOV.SilentShowTargetLine then
						if theSilentShowFOV.SilentShowTargetLine.Value then
							theFrom.From = mouseLocation;
							theFrom.To = deltaTime;
							theFrom.Visible = true;
						else
							theFrom.Visible = false;
						end;
					else
						theFrom.Visible = false;
					end;
				else
					theFrom.Visible = false;
				end;
				if config then
					if theSilentShowFOV.SilentShowTargetDot then
						if theSilentShowFOV.SilentShowTargetDot.Value then
							theVisible.Position = deltaTime;
							theVisible.Visible = true;
						else
							theVisible.Visible = false;
						end;
					else
						theVisible.Visible = false;
					end;
				else
					theVisible.Visible = false;
				end;
				if theSilentShowFOV.SilentTargetChams.Value then
					local playerFromCharacter = slot19:GetPlayerFromCharacter(theIsTargeting.Target.Parent);
					if playerFromCharacter then
						theSilentPart.SilentCham = playerFromCharacter.Name;
					end;
				else
					theSilentPart.SilentCham = nil;
				end;
			else
				theIsTargeting.IsTargeting = false;
				theIsTargeting.Target = nil;
				theIsTargeting.TargetPart = nil;
				theSilentPart.SilentPart = nil;
				theFrom.Visible = false;
				theVisible.Visible = false;
				theSilentPart.SilentCham = nil;
			end;
		end;
	end

	local function heat(env)
		local callback = env[1];
		local convert = env[2];
		local slot3 = env[3];
		local theSet = env[4];
		local slot5 = env[5];
		local task = env[6];
		return function(arg, instance)
			if arg.alive then
				if arg.vehicle == instance then
					return;
				end;
			else
				return;
			end;
			arg.generation = arg.generation + 1;
			for k, connection2 in callback(arg.connections) do
				connection2:Disconnect();
			end;
			arg.connections = {};
			local heat2 = arg.heat;
			for k in convert(heat2) do
				slot3[k] = nil;
				theSet.set(k, nil, false);
			end;
			arg.heat = {};
			arg:restore();
			arg.planeRaycastParams = nil;
			arg.planeHandlingActive = false;
			arg.modules = {};
			arg.vehicle = instance;
			local generation2 = arg.generation;
			if instance then
				arg:watch(instance.AncestryChanged, function()
					if not(instance:IsDescendantOf(slot5)) then
						arg:setVehicle(nil);
					end;
				end);
				arg:watch(instance.DescendantAdded, function(object)
					if object:IsA("ModuleScript") then
						task.defer(function()
							arg:register(object, generation2);
							arg:queue();
						end);
					end;
				end);
				local ok, result = pcall(instance.QueryDescendants, instance, "ModuleScript");
				result = if ok then result else (instance:GetDescendants());
				for k, v in callback(result) do
					if arg.generation ~= generation2 then
						return;
					end;
					arg:register(v, generation2);
				end;
				arg:refreshDrivingConfig();
			end;
			arg:queue();
			for k, listener in callback(arg.listeners) do
				listener(instance);
			end;
		end;
	end

	local function placeId(env, arg, arg2)
		local theAlive = env[1];
		local theTeleportInitFailed = env[2];
		local theOnTeleport = env[3];
		local slot4 = env[4];
		local callback = env[5];
		local slot6 = env[6];
		local callback2 = env[7];
		local slot8 = env[8];
		local slot9 = env[9];
		local slot10 = env[10];
		local getSetting = env[11];
		local callback3 = env[12];
		local callback4 = env[13];
		local table = env[14];
		local convert = env[15];
		local callback5 = env[16];
		local slot17 = env[17];
		local v = env[18];
		local task = env[19];
		return function()
			slot8[5][slot8[4]] = theAlive:connect(theTeleportInitFailed.TeleportInitFailed, function(arg3, arg4, arg5, arg6, arg7)
				if arg3 ~= theOnTeleport then
					return;
				elseif arg6 ~= game.PlaceId then
					return;
				elseif not slot4[5][slot4[4]] then
					return;
				end;
				local serverInstanceId;
				if arg7 then
					pcall(function()
						serverInstanceId = arg7.ServerInstanceId;
					end);
				end;
				if serverInstanceId and serverInstanceId ~= "" then
					if serverInstanceId ~= slot4[5][slot4[4]] then
						return;
					end;
				end;
				slot6[5][slot6[4]] = callback(arg5 or arg4);
				callback2();
			end);
			slot10[5][slot10[4]] = theAlive:connect(theOnTeleport.OnTeleport, function(arg3)
				if slot4[5][slot4[4]] then
					if arg3 == Enum.TeleportState.InProgress then
						slot9[5][slot9[4]] = true;
					end;
				end;
				if slot4[5][slot4[4]] then
					if arg3 == Enum.TeleportState.Failed then
						slot6[5][slot6[4]] = "Teleport failed";
					end;
				end;
			end);
			getSetting("Looking for a new server...");
			local v2, tbl, tbl2, n, n2 = callback3() or callback4(nil), {}, {}, 0, 0;
			local v3;
			local flag = false;
			while true do
				local flag2 = theAlive.alive and n < 25;
				if not(flag2 and n2 < 12) then
					break;
				end;
				n += 1;
				while#v2.data > 0 and n2 < 12 do
					flag2 = table.remove(v2.data, 1);
					convert(v2);
					local flag3, flag4 = type(flag2) == "table" and callback5(flag2.playing), type(flag2) == "table" and callback5(flag2.maxPlayers);
					if type(flag2) == "table" then
						if type(flag2.id) == "string" then
							if flag2.id ~= "" then
								if flag2.id ~= game.JobId then
									if tbl2[flag2.id] then
									else
										if flag3 then
											if flag4 then
												if flag3 <= slot17 then
													if flag3 < flag4 then
													tbl2[flag2.id] = true;
													local n3 = n2 + 1;
													slot4[5][slot4[4]], slot6[5][slot6[4]], slot9[5][slot9[4]] = flag2.id, nil, false;
													getSetting("Joining server (attempt " .. n3 .. ")...");
													local ok, result = pcall(function()
													theTeleportInitFailed:TeleportToPlaceInstance(game.PlaceId, slot4[5][slot4[4]], theOnTeleport);
													end);
													if not(ok) then
													slot6[5][slot6[4]] = callback(result);
													end;
													result = v.clock() + 20;
													while true do
													ok = theAlive.alive and not slot6[5][slot6[4]] and not slot9[5][slot9[4]] and v.clock() < result;
													if not ok then
													break;
													end;
													task.wait(0.1);
													end;
													if slot9[5][slot9[4]] then
													return;
													end;
													if not(theAlive.alive) then
													return;
													end;
													if not slot6[5][slot6[4]] then
													error("Teleport did not respond. Try Join New Server again.", 0);
													end;
													ok = slot6[5][slot6[4]];
													slot4[5][slot4[4]] = nil;
													callback2();
													task.wait(0.25);
													n2, v3 = n3, ok;
													else
													end;
												else
												end;
											else
											end;
										else
										end;
									end;
								else
								end;
							else
							end;
						else
						end;
					else
					end;
				end;
				flag2 = v2.nextPageCursor;
				if type(flag2) == "string" and flag2 ~= "" and not tbl[flag2] then
					tbl[flag2] = true;
					v2 = (callback4(flag2));
				else
					if flag then
						break;
					else
						flag, v2 = true, callback4(nil);
					end;
				end;
			end;
			if v3 then
				error("Could not join a server: " .. v3:sub(1, 180), 0);
			end;
			getSetting("No available servers within Max Players. Increase it and try again.", nil, nil, nil, "error");
		end;
	end

	local function lookVector(env, arg, arg2)
		local vector3 = env[1];
		local callback = env[2];
		local slot3 = env[3];
		return function(arg3, part, part2)
			local lookVector2 = part.CFrame.LookVector;
			local n, raycastParams = part.Position + vector3.new(lookVector2.X, 0, lookVector2.Z).Unit * part2, RaycastParams.new();
			raycastParams.FilterDescendantsInstances = callback();
			part2 = slot3:Raycast(vector3.new(n.X, part.Position.Y + 6, n.Z), vector3.new(0, -60, 0), raycastParams);
			lookVector2 = part2 and part2.Position or vector3.new(n.X, arg3:GetPivot().Position.Y - 2, n.Z);
			return lookVector2;
		end;
	end

	local function findFirstChildAttachments(env, arg, arg2, arg3)
		local instance = env[1];
		return function()
			return instance:FindFirstChild("Attachments");
		end;
	end

	local function createHighlight(arg, arg2, env, arg3, arg4, arg5)
		local slot1 = env[1];
		local theEnemyChamsFillColor = env[2];
		local theChamsFill = env[3];
		local theEnemyChamsVisibleOnly = env[4];
		local convert = env[5];
		return function(arg6, arg7)
			local highlight = arg6.highlight;
			if not(arg7) then
				if highlight then
					if highlight.Enabled then
						highlight.Enabled = false;
						highlight.Adornee = nil;
					end;
				end;
				return;
			end;
			if highlight then
			else
				highlight = Instance.new("Highlight");
				highlight.Parent = slot1;
				arg6.highlight = highlight;
			end;
			highlight.FillColor = arg6.tint or theEnemyChamsFillColor.EnemyChamsFillColor;
			highlight.OutlineColor = arg6.tint or theEnemyChamsFillColor.EnemyChamsOutlineColor;
			highlight.FillTransparency = theChamsFill.ChamsFill;
			highlight.DepthMode = theEnemyChamsVisibleOnly.EnemyChamsVisibleOnly and Enum.HighlightDepthMode.Occluded or Enum.HighlightDepthMode.AlwaysOnTop;
			highlight.Adornee = convert(arg6.character);
			highlight.Enabled = true;
		end;
	end

	local function reverse(env, arg)
		local convert = env[1];
		local math = env[2];
		local convert2 = env[3];
		return function(arg2)
			local v = convert(math.max(0, math.floor(convert2(arg2) or 0))):reverse():gsub("(%d%d%d)", "%1,"):reverse();
			return (v:gsub("^,", ""));
		end;
	end

	local function coreGui(arg, arg2)
		return function()
			pcall(function()
				local robloxPromptGui = game:GetService("CoreGui"):FindFirstChild("RobloxPromptGui");
				local promptOverlay = robloxPromptGui and (robloxPromptGui:FindFirstChild("promptOverlay"));
				robloxPromptGui = promptOverlay and (promptOverlay:FindFirstChild("ErrorPrompt"));
				if robloxPromptGui then
					robloxPromptGui:Destroy();
				end;
			end);
		end;
	end

	local function clearShapes(arg, env, arg2)
		local math = env[1];
		local vector3 = env[2];
		return function(arg3, arg4, arg5, arg6, arg7, arg8, color2)
			arg3:EnsureShapes(arg4, arg7);
			arg3:ClearShapes(arg4, arg7);
			local n, n2 = math.pi * 2 / arg7, arg7 - 1;
			for i = 0, n2, 1 do
				local n3, v = i * n + arg8, arg3[arg4].Shapes[i + 1];
				if v then
					i, arg7 = arg5.X + math.cos(n3) * arg6, arg5.Y + math.sin(n3) * arg6;
					v.From = vector3.new(i - 2, arg7);
					v.To = vector3.new(i + 2, arg7);
					v.Color = color2;
					v.Thickness = 3;
					v.Visible = true;
				end;
			end;
		end;
	end

	local function voided(env, arg)
		local getSetting = env[1];
		local theVoided = env[2];
		local convert = env[3];
		local callback = env[4];
		return function(arg2)
			if getSetting("TKVoidWhenIdle", true) and arg2 then
				theVoided.Voided = convert(arg2);
			elseif theVoided.Voided then
				callback();
			end;
		end;
	end

	local function fpsChanged(arg, env)
		local math = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		return function(arg2)
			local fps = arg2.limitFps and arg2.fps or nil;
			fps = if arg2.focused then fps else if arg2.backgroundLimit then math.min(fps or math.huge, arg2.backgroundFps) else fps;
			if fps == nil then
				if not(arg2.fpsChanged) then
					return;
				end;
			end;
			if type(slot2) ~= "function" then
				arg2.errors.fps = "FPS cap unsupported by this executor";
				return;
			end;
			if fps ~= nil then
				if not(arg2.fpsChanged) then
					arg2.originalCap = nil;
					if type(slot3) == "function" then
						local ok, originalCap = pcall(slot3);
						if ok then
							if type(originalCap) == "number" then
								if originalCap == originalCap then
									if originalCap >= 0 then
										if originalCap < math.huge then
											arg2.originalCap = originalCap;
										end;
									end;
								end;
							end;
						end;
					end;
				end;
			end;
			local originalCap = fps or arg2.originalCap or 0;
			if arg2.fpsChanged then
				if arg2.lastCap == originalCap then
					if fps ~= nil then
						return;
					end;
				end;
			end;
			local ok = pcall(slot2, originalCap);
			arg2.errors.fps = (if ok then not ok else "Executor rejected FPS cap") or nil;
			if ok then
				arg2.fpsChanged = fps ~= nil;
				arg2.lastCap = fps;
			end;
		end;
	end

	local function vehicleAirdropName(env, arg)
		local getSetting = env[1];
		local callback = env[2];
		local convert = env[3];
		local convert2 = env[4];
		local table = env[5];
		local theNames = env[6];
		local theVehicleAirdropName = env[7];
		return function()
			local MountInfoService = getSetting("MountInfoService");
			if not(MountInfoService) then
				return;
			end;
			local v, v2 = callback(MountInfoService:GetListOfPlayerOwnedMounts(), 8);
			if v then
				if type(v2) ~= "table" then
					return;
				end;
			else
				return;
			end;
			MountInfoService = {};
			for k in convert(v2) do
				MountInfoService[#MountInfoService + 1] = convert2(k);
			end;
			table.sort(MountInfoService);
			theNames.names = MountInfoService;
			if theVehicleAirdropName.VehicleAirdropName then
				theVehicleAirdropName.VehicleAirdropName:SetValues(MountInfoService);
			end;
		end;
	end

	local function knit(env2, env, arg)
		local slot1 = env[1];
		local convert = env[2];
		local instance = env[3];
		return function()
			if slot1[5][slot1[4]] then
				local v = slot1[5][slot1[4]];
				return v;
			end;
			local ok, result = pcall(function()
				local v = convert2(instance:WaitForChild("Packages", 5):WaitForChild("Knit", 5));
				return convert(env2:Zm(v));
			end);
			if ok then
				if type(result) == "table" then
					slot1[5][slot1[4]] = result;
				end;
			end;
			result = slot1[5][slot1[4]];
			return result;
		end;
	end

	local function setupFor(env, arg)
		local theAlive = env[1];
		local player = env[2];
		local task = env[3];
		local callback = env[4];
		return function(arg2)
			local acsClient = arg2 and (arg2:WaitForChild("ACS_Client", 10));
			if acsClient then
				if theAlive.alive then
					if player.Character ~= arg2 then
						return;
					end;
				else
					return;
				end;
			else
				return;
			end;
			task.wait(1);
			if theAlive.alive then
				if callback() then
					if player.Character == arg2 then
						theAlive:setupFor(acsClient, arg2);
					end;
				end;
			end;
		end;
	end

	local function baseServiceCache(arg, arg2, env, arg3)
		local theKnit = env[1];
		local v = env[2];
		return function(arg4)
			if arg4.baseServiceCache then
				return arg4.baseServiceCache;
			end;
			local v2 = theKnit.knit();
			local ok, baseServiceCache2 = pcall(function()
				return v2.GetService("BaseService");
			end);
			if not(ok) then
				return nil;
			end;
			arg4.baseServiceCache = baseServiceCache2;
			arg4.padReceipts = {};
			if baseServiceCache2.ButtonTouched then
				local function fn32(arg5, arg6)
					if arg6 then
						arg4.padReceipts[arg5] = v.clock();
					end;
				end;
				arg4:connect(baseServiceCache2.ButtonTouched, fn32);
			end;
			return baseServiceCache2;
		end;
	end

	local function traverse(arg, env)
		local slot1 = env[1];
		return function()
			slot1:traverse();
		end;
	end

	local function rad(arg, arg2, env)
		local math = env[1];
		local getSetting = env[2];
		local vector3 = env[3];
		local vector32 = env[4];
		local callback = env[5];
		return function()
			local v, v2 = math.floor(getSetting("TKVoidOffset", 0)), vector3.new(vector32.new(callback(), math.random(1000000000, 2000000000), callback()));
			v2 = if v > 0 then v2 + vector32.new(math.random(-v, v), math.random(-v, v), math.random(-v, v)) else v2;
			v = vector3.Angles(math.rad(math.random(1, 359)), math.rad(math.random(1, 359)), math.rad(math.random(1, 359)));
			return v2 * v;
		end;
	end

	local function auto(env, arg, arg2, arg3)
		local callback = env[1];
		local slot2 = env[2];
		local convert = env[3];
		local getSetting = env[4];
		local task = env[5];
		local math = env[6];
		local getSetting2 = env[7];
		return function()
			while callback() do
				local ok, result = pcall(slot2);
				if not(ok) then
					warn("[Auto Repair] " .. convert(result));
					getSetting("Recovered from error");
				end;
				task.wait(math.max(1, getSetting2("AutoRepairInterval", 3)));
			end;
			getSetting("Idle");
		end;
	end

	local function fn32(arg, env, arg2, arg3)
		local theAlive = env[1];
		local theAlive2 = env[2];
		local callback = env[3];
		local task = env[4];
		return function()
			while true do
				local alive2 = theAlive.alive and theAlive2.alive;
				if not alive2 then
					break;
				end;
				callback();
				task.wait(5);
			end;
		end;
	end

	local function opsFilterHideDone(env2, env, arg, arg2)
		local theOpsFilterType = env[1];
		local getSetting = env[2];
		local theOpsFilterHideDone = env[3];
		local callback = env[4];
		local callback2 = env[5];
		local callback3 = env[6];
		local callback4 = env[7];
		local callback5 = env[8];
		return function()
			local str, str2, OpsFilterAmount, OpsFilterDistance, value2, op = theOpsFilterType.OpsFilterType and theOpsFilterType.OpsFilterType.Value or "Any", theOpsFilterType.OpsFilterVehicle and theOpsFilterType.OpsFilterVehicle.Value or "Any", getSetting("OpsFilterAmount"), getSetting("OpsFilterDistance"), theOpsFilterHideDone.OpsFilterHideDone and theOpsFilterHideDone.OpsFilterHideDone.Value, callback().Op;
			local ok, result = pcall(function()
				return op and op.Operations:Get();
			end);
			result = ok and type(result) == "table" and result or {};
			local tbl, v = {}, convert(callback3());
			for k, v2 in callback2(env2:Zm(v)) do
				ok, k = callback4()[v2], result[v2];
				if not(value2 and k and k.Completed) then
					local requirements, v3 = ok.def.Requirements;
					for k2, requirement in callback2(requirements) do
						if callback5(requirement, str, str2, OpsFilterAmount, OpsFilterDistance) then
							v3 = requirement;
							break;
						end;
					end;
					if v3 then
						local n, tbl2 = #tbl + 1, {name = v2, category = ok.category, req = v3};
						tbl2.done, tbl[n] = k and k.Completed, tbl2;
					end;
				end;
			end;
			return tbl;
		end;
	end

	local function fn33(arg, arg2, env)
		local theGetService = env[1];
		local slot2 = env[2];
		return function()
			local v = theGetService and theGetService.GetService(slot2);
			return v;
		end;
	end

	local function cooldown(env, arg)
		local v = env[1];
		return function(arg2, arg3)
			local n = v.clock() - (arg2._endTime[arg3] or 0);
			return n < (arg2._cooldown[arg3] or 0.25);
		end;
	end

	local function lastEquip(arg, env)
		local table = env[1];
		local slot2 = env[2];
		local theLastEquip = env[3];
		return function()
			table.clear(slot2);
			theLastEquip.LastEquip = 0;
		end;
	end

	local function enemyTycoon(arg, arg2, env, arg3)
		local theTycoons = env[1];
		local convert = env[2];
		local table = env[3];
		return function()
			local tbl, tbl2, v = {}, {}, theTycoons.tycoons();
			local children = v and v:GetChildren() or {};
			for k, child in convert(children) do
				if theTycoons.enemyTycoon(child) then
					v = theTycoons.teamName(child);
					if v ~= "None" then
						if not(tbl2[v]) then
							tbl2[v] = true;
							tbl[#tbl + 1] = v;
						end;
					end;
				end;
			end;
			table.sort(tbl);
			return tbl;
		end;
	end

	local function purchasedObjects(env, arg, arg2, arg3)
		local callback = env[1];
		local instance = env[2];
		local convert = env[3];
		local callback2 = env[4];
		return function(arg4)
			local v, tycoons = callback(), instance:FindFirstChild("Tycoon") and instance.Tycoon:FindFirstChild("Tycoons");
			local children = tycoons and tycoons:GetChildren() or {};
			for k, child in convert(children) do
				k = child:FindFirstChild("PurchasedObjects") and child.PurchasedObjects:FindFirstChild("Base Shield");
				if k then
					v[#v + 1] = k;
				end;
			end;
			return callback2(arg4, v);
		end;
	end

	local function shown(arg, env, arg2, arg3)
		local callback = env[1];
		local theAlive = env[2];
		local theMapRevealAll = env[3];
		local theSource = env[4];
		local callback2 = env[5];
		local callback3 = env[6];
		local table = env[7];
		local callback4 = env[8];
		local convert = env[9];
		return function()
			local v = callback();
			if not(v) then
				return;
			end;
			local value2 = theAlive.alive and theMapRevealAll.MapRevealAll and theMapRevealAll.MapRevealAll.Value;
			if value2 then
				local v2 = v.Sources[theSource.source];
				if if v2 then v2.Color ~= theSource.color else not v2 then
					local shown2 = theSource.shown;
					for k in callback2(shown2) do
						callback3(v.Unreveal, k, theSource.source);
					end;
					table.clear(theSource.shown);
					v.Sources[theSource.source] = {Priority = 10, Color = theSource.color};
				end;
			end;
			local shown2 = theSource.shown;
			for k, v2 in callback2(shown2) do
				if (if value2 then not k.Parent else not value2) or k.Character ~= v2 or not callback4(k) then
					callback3(v.Unreveal, k, theSource.source);
					theSource.shown[k] = nil;
				end;
			end;
			if not(value2) then
				return;
			end;
			shown2 = theAlive.players;
			for k, v2 in convert(shown2) do
				if not(theSource.shown[v2]) then
					if callback4(v2) then
						if callback3(v.Reveal, v2, theSource.source) then
							theSource.shown[v2] = v2.Character;
						end;
					end;
				end;
			end;
		end;
	end

	local function findFirstAncestor(arg, env, arg2, arg3)
		local instance = env[1];
		return function(object, instance2)
			if not(instance2:IsA("BasePart")) then
				return nil;
			end;
			local v = object.kinds[instance2.Name];
			if not(v) then
				return nil;
			end;
			object = instance:FindFirstChild("Tycoon");
			local tycoons = object and (object:FindFirstChild("Tycoons"));
			if tycoons ~= nil then
				if instance2:IsDescendantOf(tycoons) then
					if instance2:FindFirstAncestor("PurchasedObjects") ~= nil then
						return v;
					end;
				end;
			end;
			return nil;
		end;
	end

	local function clone(env2, env, arg)
		local convert = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local table = env[4];
		local getSetting = env[5];
		local theESPWhitelistDropdown = env[6];
		return function()
			local tbl, v = {}, convert2(slot2:GetPlayers());
			for k, v2 in convert(env2:Zm(v)) do
				if v2 ~= slot3 then
					tbl[#tbl + 1] = v2.Name;
				end;
			end;
			table.sort(tbl);
			getSetting(theESPWhitelistDropdown.ESPWhitelistDropdown, table.clone(tbl));
			table.insert(tbl, 1, "None");
			getSetting(theESPWhitelistDropdown.ESPPrioritizePlayerDropdown, tbl, "None");
		end;
	end

	local function vehicleGunServerSafe(arg, env, arg2, arg3)
		local theVehicleGunServerSafe = env[1];
		return function()
			local vehicleGunServerSafe2 = theVehicleGunServerSafe and theVehicleGunServerSafe.VehicleGunServerSafe;
			if vehicleGunServerSafe2 == nil then
				return true;
			end;
			return vehicleGunServerSafe2.Value ~= false;
		end;
	end

	local function systems(env, arg)
		local instance = env[1];
		return function()
			return instance:FindFirstChild("Game Systems");
		end;
	end

	local function reloadNow(arg, arg2, env, arg3, arg4)
		local slot1 = env[1];
		local task = env[2];
		local theReloadNow = env[3];
		return function(arg5)
			if slot1[arg5.weapon] then
				return;
			end;
			task.spawn(function()
				pcall(theReloadNow.ReloadNow, arg5);
			end);
		end;
	end

	local function pause(env, arg, arg2)
		local callback = env[1];
		local v = env[2];
		local slot3 = env[3];
		local thePause = env[4];
		local task = env[5];
		local player = env[6];
		return function(object, arg3, arg4, value)
			if callback(arg3) then
				return true;
			end;
			local n = v.clock() + (arg4 or 15);
			slot3[object] = true;
			while true do
				thePause.pause(1);
				if value then
					if not(value()) then
						break;
					end;
				end;
				pcall(function()
					fireproximityprompt(object, 0);
				end);
				pcall(function()
					fireproximityprompt(object);
				end);
				task.wait(0.3);
				arg4 = callback(arg3) or v.clock() >= n or not object or not object.Parent or not player.Character;
				if arg4 then
					break;
				end;
			end;
			slot3[object] = nil;
			return callback(arg3);
		end;
	end

	local function fn34(arg, arg2, env, arg3)
		local convert = env[1];
		return function(arg4)
			convert(type(arg4) == "number" and arg4 or nil);
		end;
	end

	local function quest(env)
		local theAutoQuestEnabled = env[1];
		local slot2 = env[2];
		local textLabel = env[3];
		local task = env[4];
		local callback = env[5];
		local slot6 = env[6];
		local slot7 = env[7];
		local player = env[8];
		local callback2 = env[9];
		local callback3 = env[10];
		local callback4 = env[11];
		local theIsHolding = env[12];
		local theCarryOwner = env[13];
		local callback5 = env[14];
		local callback6 = env[15];
		local callback7 = env[16];
		local callback8 = env[17];
		local convert = env[18];
		local callback9 = env[19];
		local convert2 = env[20];
		local textLabel2 = env[21];
		local callback10 = env[22];
		local callback11 = env[23];
		local callback12 = env[24];
		local callback13 = env[25];
		return function()
			local v;
			while true do
				local value2 = theAutoQuestEnabled.AutoQuestEnabled and theAutoQuestEnabled.AutoQuestEnabled.Value;
				if not(value2 and not v) then
					break;
				end;
				v = if slot2:ShouldRun("quest") then (slot2:BeginSide("quest")) else v;
				if not(v) then
					textLabel:SetText("Quest Status: Queued");
					task.wait(0.2);
				end;
			end;
			if not(v) then
				return;
			end;
			local v2, v3 = callback();
			if not(v3) then
				v(true);
				textLabel:SetText("Quest Status: Waiting for your character");
				return;
			end;
			if slot6[5][slot6[4]] then
				local v4 = slot7[5][slot7[4]];
				if v4 ~= player.Character then
					slot6[5][slot6[4]] = v3.CFrame;
				end;
			else
				slot6[5][slot6[4]] = v3.CFrame;
			end;
			slot7[5][slot7[4]] = player.Character;
			v3 = callback2();
			if not v3 then
				textLabel:SetText("Quest Status: Operation service unavailable");
				v(true);
				return;
			end;
			local v4 = callback3();
			local parts2 = callback4(v3, v4);
			if parts2 then
				if v4.kind == "drone" then
					if theIsHolding.isHolding("Drone") then
						if theCarryOwner.carryOwner.Drone == "quest" then
							callback5(v3, v4, v);
							return;
						end;
					end;
				end;
			end;
			if parts2 then
				callback6({Completed = true}, v4);
				textLabel:SetText("Quest Status: Already completed");
				v(true);
				callback7();
				return;
			end;
			textLabel:SetText("Quest Status: Activating " .. v4.label .. " quest");
			if not(callback8(v3, v4, 8)) then
				textLabel:SetText("Quest Status: Could not activate quest");
				v(true);
				return;
			end;
			task.wait(0.5);
			if v4.kind then
				if theAutoQuestEnabled.AutoQuestEnabled then
					if theAutoQuestEnabled.AutoQuestEnabled.Value then
						if callback3() == v4 then
							callback5(v3, v4, v);
						else
							v(true);
						end;
					else
						v(true);
					end;
				else
					v(true);
				end;
				return;
			end;
			parts2 = v4.parts;
			for k, v5 in convert(parts2) do
				if theAutoQuestEnabled.AutoQuestEnabled then
					if not(theAutoQuestEnabled.AutoQuestEnabled.Value) then
						break;
					end;
				else
					break;
				end;
				k = callback9(v3, v4);
				local v6 = convert2(k);
				textLabel2:SetText(("Parts Found: %d/%d"):format(callback10(k, v4), #v4.parts));
				if not(v6[v5]) then
					if not(k and k.Completed) then
						local v7 = callback11(v3, v4, v5);
						if not(v7) then
							textLabel:SetText("Quest Status: Retrying " .. v5);
							task.wait(0.5);
							v7 = callback11(v3, v4, v5);
							if not(v7) then
								textLabel:SetText("Quest Status: Failed to collect " .. v5);
								break;
							end;
						end;
					end;
				end;
				slot2:Touch("quest");
				task.wait(0.25);
			end;
			parts2 = callback12() + 5;
			while true do
				local flag = callback12() < parts2 and not callback4(v3, v4);
				if not flag then
					break;
				end;
				flag = callback9(v3, v4);
				textLabel2:SetText(("Parts Found: %d/%d"):format(callback10(flag, v4), #v4.parts));
				slot2:Touch("quest");
				task.wait(0.2);
			end;
			local v5, v6 = callback4(v3, v4), callback9(v3, v4);
			textLabel2:SetText(("Parts Found: %d/%d"):format(callback10(v6, v4), #v4.parts));
			v3, parts2 = callback();
			if parts2 then
				if slot6[5][slot6[4]] then
					if player.Character == slot7[5][slot7[4]] then
						theIsHolding.travelTo(slot6[5][slot6[4]].Position, {owner = "quest", finalCF = slot6[5][slot6[4]]});
					end;
				end;
			end;
			slot6[5][slot6[4]] = nil;
			if v5 then
				textLabel:SetText("Quest Status: Completed");
				v(false);
				callback13({Title = "Auto Quest", Description = v4.label .. " quest completed", Time = 4});
				callback7();
			elseif callback10(v6, v4) >= #v4.parts and v4.note then
				textLabel:SetText("Quest Status: Parts done - " .. v4.note);
				v(true);
				callback13({Title = "Auto Quest", Description = "All parts found! " .. v4.label .. " " .. v4.note .. ".", Time = 6});
				callback7();
			else
				textLabel:SetText("Quest Status: Incomplete");
				v(true);
			end;
		end;
	end

	local function capturePoint(env)
		local instance = env[1];
		return function()
			local gameSystems = instance:FindFirstChild("Game Systems");
			return gameSystems and gameSystems:FindFirstChild("CapturePoint") or nil;
		end;
	end

	local function effectsActive(arg, arg2, arg3)
		return function(arg4, object)
			if arg4.alive then
				if not(arg4.effectsActive) then
					return;
				end;
			else
				return;
			end;
			if object:IsA("ParticleEmitter") or object:IsA("Trail") or object:IsA("Beam") or object:IsA("Smoke") or object:IsA("Fire") or object:IsA("Sparkles") or object:IsA("PostEffect") then
				arg4:write(object, "Enabled", false, "graphics");
			end;
		end;
	end

	local function getAttributeName(arg, arg2, env, arg3, arg4, arg5)
		local theName = env[1];
		return function(arg6)
			local attribute, name2 = arg6:GetAttribute("Owner"), theName.Name;
			return attribute == name2;
		end;
	end

	local function repair(arg)
		return function(repairStatus)
			pcall(function()
				arg[1]:SetText("Repair Status: " .. repairStatus);
			end);
		end;
	end

	local function vehicle(arg, arg2, arg3, env, arg4, arg5, arg6)
		local theAlive = env[1];
		local slot2 = env[2];
		local instance = env[3];
		local slot4 = env[4];
		local getSetting = env[5];
		return function()
			if theAlive.alive then
				if slot2 == theAlive.generation then
					if theAlive.vehicle then
						local vehicle2 = theAlive.vehicle;
						if instance:IsDescendantOf(vehicle2) then
							if slot4 >= 2 then
								getSetting(instance, "mark");
							end;
							theAlive:register(instance, slot2);
							theAlive:queue();
						end;
					end;
				end;
			end;
		end;
	end

	local function largeDrone(arg, env, arg2)
		local slot1 = env[1];
		return function(arg3, object)
			local parent2 = object and object.Parent;
			if parent2 then
				if parent2.Name == "Plane Workspace" then
					if object:GetAttribute("LargeDrone") then
						return "UAV";
					end;
				end;
			end;
			object = parent2 and slot1[parent2.Name] or "Other";
			return object;
		end;
	end

	local function renderDisabled(arg, arg2)
		return function(arg3)
			local disable3d = arg3.disable3d or arg3.background3d and not arg3.focused;
			if arg3.renderDisabled == disable3d then
				return;
			elseif arg3.renderDisabled == nil then
				if not disable3d then
					return;
				end;
			end;
			local ok = pcall(function()
				arg2[1]:Set3dRenderingEnabled(not disable3d);
			end);
			arg3.errors.render = (if ok then not ok else "3D rendering control unavailable") or nil;
			if ok then
				arg3.renderDisabled = disable3d;
			end;
		end;
	end

	local function fn35(arg, arg2, env, arg3, arg4, arg5)
		local slot1 = env[1];
		local slot2 = env[2];
		return function()
			local n = 1;
			while true do
				if n <= 0 then
					return;
				else
					slot1[5][slot1[4]] = slot1[5][slot1[4]] - slot1[5][slot1[4]] % 2 + 1;
					slot2[5][slot2[4]] = (202733 * slot2[5][slot2[4]] + 21536883) % 268435456;
					slot2[5][slot2[4]], n = (1024157 * slot2[5][slot2[4]] + 2090605) % 268435456, 0;
				end;
			end;
		end;
	end

	local function nextShot(env, arg, arg2)
		local theVehicle = env[1];
		local callback = env[2];
		local slot3 = env[3];
		local math = env[4];
		local getSetting = env[5];
		local slot6 = env[6];
		local callback2 = env[7];
		local theToggled = env[8];
		local slot9 = env[9];
		local theTouchFire = env[10];
		local getSetting2 = env[11];
		local slot12 = env[12];
		local convert = env[13];
		local theFind = env[14];
		local textLabel = env[15];
		return function(arg3, nextShot2)
			local vehicle2 = theVehicle.vehicle;
			if vehicle2 ~= arg3.vehicle then
				arg3:setVehicle(vehicle2);
			end;
			if vehicle2 then
				if not(callback()) then
					return;
				end;
			else
				return;
			end;
			local controller2 = arg3.controller;
			if not(controller2 and not rawget(controller2, "disabled") and controller2.turretGui and controller2.turretGui:IsDescendantOf(slot3)) then
				arg3.controller = nil;
				local v = arg3:turretGuiPresent();
				if v then
					if not(arg3.guiSeen) then
						arg3.scanMisses = 0;
						arg3.nextScan = math.min(arg3.nextScan, nextShot2 + 0.25);
					end;
				end;
				arg3.guiSeen = v;
				if v then
					if nextShot2 >= arg3.nextScan then
						arg3:scan();
						if arg3.controller then
							arg3.scanMisses = 0;
						else
							arg3.scanMisses = arg3.scanMisses + 1;
							arg3.nextScan = nextShot2 + math.min(2 ^ arg3.scanMisses, 20);
						end;
					end;
				end;
				return;
			end;
			if arg3.touchController ~= controller2 then
				arg3:bindTouch(controller2);
			end;
			local v;
			local flag = false;
			if getSetting("VL_Cannon") or getSetting("VL_InstantCharge") then
				if slot6[5][slot6[4]] then
					local currentGun = controller2.currentGun;
					local flag2 = callback2(currentGun) == "Instance" and arg3:cannon(controller2, currentGun);
					v = flag2 and (if getSetting(flag2.charged and "VL_InstantCharge" or "VL_Cannon") then flag2 else nil);
				else
				end;
			else
			end;
			local suppressed = arg3.suppressed;
			if suppressed and ((if v then suppressed.gun ~= v.gun else not v) or suppressed.controller ~= controller2) then
				if suppressed.controller.activeGuns then
					if suppressed.controller.activeGuns[suppressed.gun] == false then
						suppressed.controller.activeGuns[suppressed.gun] = suppressed.previous;
					end;
				end;
				arg3.suppressed = nil;
				suppressed = nil;
			else
			end;
			if v then
				if type(controller2.activeGuns) == "table" then
					if not(suppressed) then
						arg3.suppressed = {gun = v.gun, controller = controller2, previous = controller2.activeGuns[v.gun]};
						v.gun:SetAttribute("BulletCount", 0);
					end;
					if controller2.activeGuns[v.gun] ~= false then
						controller2.activeGuns[v.gun] = false;
					end;
				end;
			end;
			if v then
				local touchFire = theToggled.Toggled ~= true and not slot9:GetFocusedTextBox() and vehicle2:GetAttribute("Destroyed") ~= true and (theTouchFire:mouseDown() or theTouchFire.touchFire);
				if touchFire then
					local n = 60 / (v.charged and getSetting2("VL_ChargeRate", 150, 30, 1200) or getSetting2("VL_CannonRate", 65, 10, 65));
					if v.nextShot then
						if nextShot2 - v.nextShot > 0.25 then
							v.nextShot = nextShot2;
						end;
					else
						v.nextShot = nextShot2;
					end;
					local n2 = 0;
					while nextShot2 >= v.nextShot and n2 < 3 do
						v.nextShot = v.nextShot + n;
						n2 += 1;
						if pcall(slot6[5][slot6[4]].FireGun, controller2, v.gun, slot12) then
							arg3.cannonShots = arg3.cannonShots + 1;
						end;
					end;
					flag = true;
				else
					if v then
						v.nextShot = nil;
					end;
				end;
			else
			end;
			local v2;
			local flag2 = false;
			if getSetting("VL_MGOverdrive") then
				if slot6[5][slot6[4]] then
					local focusedTextBox = slot9:GetFocusedTextBox();
					local v3, VL_MGRate, activeWeaponGroup, weaponBinds, v4, flag3 = if focusedTextBox then not focusedTextBox else vehicle2:GetAttribute("Destroyed") ~= true, getSetting2("VL_MGRate", 1200, 300, 1200), controller2.activeWeaponGroup, controller2.WeaponBinds or {}, v2, flag2;
					for k in convert(weaponBinds) do
						focusedTextBox = callback2(k) == "Instance" and arg3:machineGun(controller2, k);
						local flag4, v5 = focusedTextBox and k.Parent and k:GetAttribute("SwappedOut") ~= true and (type(activeWeaponGroup) ~= "table" or theFind.find(activeWeaponGroup, k) ~= nil);
						if flag4 then
							local switch = focusedTextBox.switch;
							v5 = if switch then controller2.currentGun == k else not switch;
						else
							v5 = flag4;
						end;
						if v5 then
							v4 = v4 or focusedTextBox;
							arg3:suppressGun(controller2, k);
							if arg3:triggerHeld(focusedTextBox, v3) then
								v4, flag3 = flag3 and v4 or focusedTextBox, true;
								if focusedTextBox.nextShot then
									if nextShot2 - focusedTextBox.nextShot > 0.25 then
										focusedTextBox.nextShot = nextShot2;
									end;
								else
									focusedTextBox.nextShot = nextShot2;
								end;
								local n, n2 = 60 / math.min(VL_MGRate, focusedTextBox.cap), 0;
								while nextShot2 >= focusedTextBox.nextShot and n2 < 8 do
									focusedTextBox.nextShot = focusedTextBox.nextShot + n;
									n2 += 1;
									if pcall(slot6[5][slot6[4]].FireGun, controller2, k, slot12) then
										arg3.mgShots = arg3.mgShots + 1;
									end;
								end;
							else
								focusedTextBox.nextShot = nil;
							end;
						else
							arg3:releaseGun(k);
						end;
					end;
					v2, flag2 = v4, flag3;
				else
				end;
			else
			end;
			if getSetting("VL_MissileInstantLock") or getSetting("VL_MissileLockAny") then
				if#arg3.locks == 0 then
					if nextShot2 >= (arg3.lockScanAt or 0) then
						if arg3:hasGuidedWeapons(controller2) then
							arg3.lockMisses = (arg3.lockMisses or 0) + 1;
							arg3.lockScanAt = nextShot2 + math.min(3 * 2 ^ (arg3.lockMisses - 1), 30);
							arg3:scan(true);
						else
							arg3.lockScanAt = nextShot2 + 30;
						end;
					end;
				end;
			end;
			arg3:syncLocks(nextShot2);
			if nextShot2 >= arg3.nextStatus then
				arg3.nextStatus = nextShot2 + 0.25;
				controller2 = vehicle2.Name;
				if v then
					local VL_ChargeRate = v.charged and getSetting2("VL_ChargeRate", 150, 30, 1200) or getSetting2("VL_CannonRate", 65, 10, 65);
					controller2 ..= (" \194\183 %s%s %d RPM \194\183 %d shells%s"):format(v.gun.Name, v.charged and " (instant charge)" or "", VL_ChargeRate, arg3.cannonShots, flag and " \194\183 FIRING" or "");
				else
					controller2 = if getSetting("VL_Cannon") or getSetting("VL_InstantCharge") then controller2 .. (getSetting("VL_InstantCharge") and " \194\183 select the railgun" or " \194\183 select the main cannon") else controller2;
				end;
				if getSetting("VL_MGOverdrive") then
					local trigger = v2 and v2.trigger;
					local name2 = trigger == Enum.UserInputType.MouseButton1 and "click" or trigger == Enum.UserInputType.MouseButton2 and "right click" or trigger and trigger.Name;
					controller2 ..= v2 and (" \194\183 %s [%s] %d RPM \194\183 %d rounds%s"):format(v2.gun.Name, name2, math.min(getSetting2("VL_MGRate", 1200, 300, 1200), v2.cap), arg3.mgShots, flag2 and " \194\183 FIRING" or "") or " \194\183 no machine gun";
				else
				end;
				controller2 = if getSetting("VL_MissileInstantLock") or getSetting("VL_MissileLockAny") then controller2 .. (#arg3.locks > 0 and (" \194\183 missile lock%s%s"):format(getSetting("VL_MissileInstantLock") and " instant" or "", getSetting("VL_MissileLockAny") and " any target" or "") or " \194\183 no guided missiles") else controller2;
				textLabel:SetText(controller2);
			end;
		end;
	end

	local function currentlyControlling(arg, env)
		local callback = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local theName = env[4];
		local convert = env[5];
		return function()
			callback();
			if not slot2[5][slot2[4]] then
				return nil;
			end;
			if not slot3[5][slot3[4]] then
				local ok, result = pcall(slot2[5][slot2[4]].GetController, "MountController");
				if ok then
					if type(result) == "table" then
						slot3[5][slot3[4]] = result;
					end;
				end;
			end;
			local value2 = slot3[5][slot3[4]] and rawget(slot3[5][slot3[4]], "AllPlayerMounts");
			local flag = type(value2) == "table" and value2[theName.Name];
			value2 = type(flag) == "table" and (flag.CurrentlyControlling or flag.CurrentlyRiding);
			flag = convert(value2) == "Instance" and value2.Parent and value2 or nil;
			return flag;
		end;
	end

	local function kills(arg, arg2, env, arg3, arg4)
		local callback = env[1];
		local textLabel = env[2];
		local callback2 = env[3];
		local getSetting = env[4];
		local convert = env[5];
		local callback3 = env[6];
		local theDetonateCluster = env[7];
		local convert2 = env[8];
		local theKills = env[9];
		return function()
			local v = callback();
			if not(v) then
				textLabel:SetText("Kill All: No rocket weapon available");
				return;
			end;
			local v2 = callback2();
			local n = #v2;
			if getSetting("KillAllVehicles") then
				for k, v3 in convert(callback3()) do
					v2[#v2 + 1] = v3;
				end;
			end;
			if#v2 == 0 then
				textLabel:SetText("Kill All: No enemies in range");
				return;
			end;
			local v3 = theDetonateCluster.DetonateCluster(convert2(v2), v.radius, v.weapon, v.vehicle);
			if v3 > 0 then
				theKills.kills = theKills.kills + v3;
				textLabel:SetText(("%s \194\183 %d rocket%s fired \194\183 %d players"):format(v.name or "Rocket", theKills.kills, theKills.kills == 1 and "" or "s", n));
			elseif theDetonateCluster.Reloading(v) or theDetonateCluster.Ammo(v) < 1 then
				textLabel:SetText(("Kill All: Reloading %s"):format(v.name or "launcher"));
			end;
		end;
	end

	local function controllingLargeDrone(env, arg, arg2)
		local instance = env[1];
		local callback = env[2];
		return function(arg3)
			if arg3 == "UAV" then
				local attribute = instance:GetAttribute("ControllingLargeDrone");
				return attribute == true;
			end;
			local v, v2, v3 = callback();
			return v3 ~= nil and v3.SeatPart ~= nil and v3.SeatPart.Name == "DroneControllerSeat";
		end;
	end

	local function container(env2, env, arg, arg2)
		local instance = env[1];
		local callback = env[2];
		local convert = env[3];
		local slot4 = env[4];
		local convert2 = env[5];
		local convert3 = env[6];
		return function()
			local playerGui = instance:FindFirstChildOfClass("PlayerGui");
			local ui = playerGui and (playerGui:FindFirstChild("UI"));
			playerGui = ui and (ui:FindFirstChild("Container"));
			ui = playerGui and (playerGui:FindFirstChild("Overlay"));
			if not ui then
				return;
			end;
			playerGui = {"Tutorial", "Notification", "Loading"};
			for k, v in callback(playerGui) do
				k = ui:FindFirstChild(v);
				if k then
					v = convert4(k:GetDescendants());
					for k2, v2 in callback(env2:Zm(v)) do
						if v2:IsA("GuiButton") then
							k2 = convert(v2);
							for k3, v3 in callback(slot4) do
								if k2 == v3 then
									if convert2(v2) then
										convert3(v2);
									end;
									break;
								end;
							end;
						end;
					end;
				end;
			end;
		end;
	end

	local function assemblyLinearVelocity(arg, env, arg2)
		local thePickupPrompt = env[1];
		local convert = env[2];
		local v = env[3];
		local vector3 = env[4];
		local slot5 = env[5];
		local callback = env[6];
		local vector32 = env[7];
		local task = env[8];
		return function(ctx, object)
			local v2 = thePickupPrompt.pickupPrompt(object);
			local v3 = v2 and convert(v2.Parent);
			if if v2 then not v3 else not v2 then
				ctx.failures[object] = v.clock() + 3;
				return;
			end;
			ctx:status("tycoon", "Grabbing tutorial cash pile");
			if not(thePickupPrompt.travelTo(v3 + vector3.new(0, 2, 0), {owner = "tycoon", snap = true, direct = true, loadedTarget = object})) then
				return;
			end;
			local function fn36()
				local parent2 = object.Parent;
				return if parent2 then object:GetAttribute("Claimed") == true else not parent2;
			end;
			if type(fireproximityprompt) == "function" then
				local v4, n = v.clock(), 0;
				while true do
					local v5 = fn36();
					local tycoon2 = (if v5 then not v5 else v.clock() - v4 < 1.5) and slot5:_toggleOn("tycoon");
					if not tycoon2 then
						break;
					end;
					if v.clock() - n >= 0.15 then
						v5, tycoon2 = callback();
						if tycoon2 then
							tycoon2.CFrame = vector32.new(v3 + vector3.new(0, 1, 0));
							tycoon2.AssemblyLinearVelocity = vector3.zero;
						end;
						pcall(fireproximityprompt, v2);
						n = v.clock();
					else
					end;
					task.wait();
				end;
			end;
			if not(fn36()) then
				thePickupPrompt.fire(v2, "tycoon", fn36);
			end;
			if not(fn36()) then
				ctx.failures[object] = v.clock() + 3;
			end;
		end;
	end

	local function arms(arg, arg2, env, arg3)
		local getSetting = env[1];
		return function(arg4)
			local WC_Gun = getSetting("WC_Gun") or getSetting("WC_Arms");
			return WC_Gun;
		end;
	end

	local function cashToCollect(arg, env, arg2, arg3)
		local convert = env[1];
		local instance = env[2];
		return function(arg4)
			local n = convert(instance:GetAttribute("CashToCollect")) or 0;
			return n;
		end;
	end

	local function findFirstAncestorOfClassModel(arg, env, arg2)
		local convert = env[1];
		return function(arg3)
			local model2 = convert(arg3) or arg3:FindFirstAncestorOfClass("Model") or arg3;
			return model2;
		end;
	end

	local function bSpeed(arg, env)
		local slot1 = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local callback = env[4];
		local callback2 = env[5];
		local convert = env[6];
		local table = env[7];
		local math = env[8];
		local convert2 = env[9];
		local theShots = env[10];
		return function(arg2, camera, arg3, part)
			if slot1:isLoadingTarget(part) then
				return false, 0;
			end;
			if slot2 then
				if slot3 then
					if not(camera) then
						return false, 0;
					end;
				else
					return false, 0;
				end;
			else
				return false, 0;
			end;
			local v, n = callback();
			if n then
				if part then
					if not(part.Parent) then
						return false, 0;
					end;
				else
					return false, 0;
				end;
			else
				return false, 0;
			end;
			local v2 = callback2(arg2, arg3, n);
			if not v2 then
				return false, 0;
			end;
			local position2 = part.Position;
			n = position2 - v2;
			local magnitude2 = n.Magnitude;
			if magnitude2 < 1 then
				return false, 0;
			elseif magnitude2 ~= magnitude2 then
				return false, 0;
			end;
			local n2 = n / magnitude2;
			local v3, v4, v5, v6 = convert(camera);
			local tbl = {};
			tbl.FireRate = camera.FireRate;
			tbl.BSpeed = camera.BSpeed;
			tbl.Magnitude = camera.Magnitude;
			tbl.Distance = camera.Distance;
			tbl.MaxSpread = camera.MaxSpread;
			tbl.MaxRecoilPower = camera.MaxRecoilPower;
			tbl.Mode = camera.Mode;
			local v7 = table.create(v4, n2);
			local ok, tbl2, n3 = pcall(function()
				slot2:FireServer(v7, arg2, arg3, v2, false);
			end), {v2, n2, 0}, 0;
			for i = 1, v4, 1 do
				local v8, tbl3 = math.min(3, magnitude2 * 0.5), {};
				H:Wm(tbl3, 0, position2 - n2 * v8, n2, magnitude2);
				n3 = if pcall(function()
					slot3:FireServer(arg2, part, position2, {tbl2, tbl3}, -n2, tbl);
				end) then n3 + 1 else n3;
			end;
			n = v6 * convert2(part) * n3;
			theShots.Shots = theShots.Shots + 1;
			if n3 > 0 then
				theShots.Hits = theShots.Hits + 1;
			end;
			theShots.Damage = theShots.Damage + n;
			return ok and n3 > 0, n;
		end;
	end

	local function createAttachment(env, arg, arg2, arg3)
		local getSetting = env[1];
		local theFromRGB = env[2];
		local task = env[3];
		return function(object, worldPosition)
			local attachment = Instance.new("Attachment");
			attachment.Name = "NobulemHit";
			attachment.Parent = object;
			if worldPosition then
				attachment.WorldPosition = worldPosition;
			end;
			worldPosition, object = ColorSequence.new(getSetting("HitEffectColor", theFromRGB.fromRGB(255, 100, 255))), Instance.new("ParticleEmitter");
			object.Texture = "rbxassetid://1084991215";
			object.Color = worldPosition;
			object.LightEmission = 1;
			object.LockedToPart = true;
			object.Lifetime = NumberRange.new(0.45);
			object.Speed = NumberRange.new(0);
			object.Rate = 0;
			object.ZOffset = 1;
			object.Size = NumberSequence.new(0.5, 7);
			object.Transparency = NumberSequence.new(0, 1);
			object.Parent = attachment;
			object:Emit(1);
			task.delay(1, function()
				attachment:Destroy();
			end);
		end;
	end

	local function moduleScript(env, arg)
		local slot1 = env[1];
		local instance = env[2];
		local slot3 = env[3];
		return function(arg2)
			local v = slot1[arg2];
			if v ~= nil then
				if v == false then
					return nil;
				end;
				return v;
			end;
			v = instance and (instance:FindFirstChild(arg2));
			local settings = v and (v:FindFirstChild("Settings"));
			if settings then
				if settings:IsA("ModuleScript") then
					local ok, result = pcall(slot3, settings);
					if ok then
						if type(result) == "table" then
							slot1[arg2] = result;
							return result;
						end;
					end;
				end;
			end;
			slot1[arg2] = false;
			return nil;
		end;
	end

	local function userId(arg, arg2, arg3, env, arg4, arg5)
		local v = env[1];
		local theFailures = env[2];
		local instance = env[3];
		local getSetting = env[4];
		local theTeam = env[5];
		local getSetting2 = env[6];
		local convert = env[7];
		local callback = env[8];
		local callback2 = env[9];
		local getSetting3 = env[10];
		local convert2 = env[11];
		local thePlayers = env[12];
		return function(arg6, arg7)
			if arg6:GetAttribute("Disabled") then
				return true;
			elseif arg6:GetAttribute("Claimed") then
				return true;
			end;
			if v.clock() < (theFailures.failures[arg6] or 0) then
				return true;
			end;
			if arg7 ~= "PartCrate" then
				return false;
			end;
			arg7 = arg6:GetAttribute("Owner") or arg6:GetAttribute("LastClaimedPlayer");
			local flag = type(arg7) == "string" and instance:FindFirstChild(arg7);
			if getSetting("SkipOwnCrates", true) then
				if arg7 == theTeam.Name then
					return true;
				elseif flag == theTeam then
					return true;
				end;
			end;
			if flag then
				if getSetting2("CrateWhitelistPlayers", {})[flag.Name] then
					return true;
				end;
				if flag.Team then
					if getSetting2("CrateWhitelistTeams", {})[flag.Team.Name] then
						return true;
					end;
				end;
				if getSetting("CrateSkipTeammates", true) then
					if flag.Team ~= nil then
						if flag.Team == theTeam.Team then
							return true;
						end;
					end;
				end;
				if getSetting("CrateSkipFriends", true) then
					theFailures.friends = theFailures.friends or {};
					if theFailures.friends[flag.UserId] == nil then
						local ok, result = pcall(theTeam.IsFriendsWith, theTeam, flag.UserId);
						if ok then
							theFailures.friends[flag.UserId] = result;
						end;
					end;
					if theFailures.friends[flag.UserId] then
						return true;
					end;
				end;
			end;
			arg7 = convert(arg6:GetAttribute("CrateType") or arg6:GetAttribute("Type") or arg6.Name):lower();
			local str = arg7:find("air", 1, true) and "Air" or arg7:find("naval", 1, true) and "Naval" or "Land";
			if not(getSetting2("CrateTypes", {Land = true, Air = true, Naval = true})[str]) then
				return true;
			end;
			arg7, str = callback(arg6), callback2();
			local n, CrateMaxStealDistance = callback(str), getSetting3("CrateMaxStealDistance", 0, 0, 5000);
			if arg7 then
				if n then
					if CrateMaxStealDistance > 0 then
						if (arg7 - n).Magnitude > CrateMaxStealDistance then
							return true;
						end;
					end;
				end;
			end;
			CrateMaxStealDistance = arg7 and (getSetting("CrateSkipOccupied", false) or getSetting("CrateSkipPopulatedBases", false));
			if CrateMaxStealDistance then
				str, arg6, n = getSetting3("CrateDetectionRadius", 80, 30, 250), thePlayers.players, 0;
				for k, v2 in convert2(arg6) do
					k = v2.Character and v2.Character:FindFirstChild("HumanoidRootPart");
					if v2 ~= theTeam then
						if k then
							if (k.Position - arg7).Magnitude < str then
								if getSetting("CrateSkipOccupied", false) then
									if v2 == flag then
										return true;
									end;
								end;
								n += 1;
							else
							end;
						else
						end;
					else
					end;
				end;
				if getSetting("CrateSkipPopulatedBases", false) then
					if n > getSetting3("CrateBasePlayerLimit", 0, 0, 8) then
						return true;
					end;
				end;
			end;
			return false;
		end;
	end

	local function ready(env2, env, arg)
		local slot1 = env[1];
		local slot2 = env[2];
		local callback = env[3];
		local theReady = env[4];
		local convert = env[5];
		local convert2 = env[6];
		return function(arg2, arg3, object, arg4)
			if arg3 then
				if slot1:isLoadingTarget(arg3) then
					return false;
				end;
			end;
			local flag;
			if object then
				local v = slot2[5][slot2[4]];
				flag = v and v.weapon == object and v or callback(object, arg4, object:IsA("Tool"));
			else
			end;
			if theReady.Ready(flag) then
			else
				if flag then
					if theReady.Ammo(flag) < 1 then
						theReady.Reload(flag);
					end;
				end;
				arg4 = object and not object:IsA("Tool") and "Vehicle Turret" or nil;
				local v = convert3(theReady.Launchers(arg4));
				flag = nil;
				for k, v2 in convert(env2:Zm(v)) do
					if theReady.Ready(v2) then
						flag = v2;
						break;
					end;
				end;
			end;
			if not(flag) then
				return false;
			end;
			arg4, object = arg3 and convert2(arg3) or arg2, theReady.Launch;
			return object(flag, arg3, arg4);
		end;
	end

	local function modules(arg, env, arg2)
		local slot1 = env[1];
		local instance = env[2];
		local convert = env[3];
		local slot4 = env[4];
		local convert2 = env[5];
		return function()
			if slot1[5][slot1[4]] then
				local v = slot1[5][slot1[4]];
				return v;
			end;
			slot1[5][slot1[4]] = {};
			local tables = instance:FindFirstChild("Modules") and instance.Modules:FindFirstChild("Tables");
			tables = tables and (tables:FindFirstChild("Operations"));
			local children = tables and tables:GetChildren() or {};
			for k, child in convert(children) do
				if child:IsA("ModuleScript") then
					local ok, result = pcall(slot4, child);
					if ok and type(result) == "table" then
						for k2, v in convert2(result) do
							if type(v) == "table" then
								if type(v.Requirements) == "table" then
									slot1[5][slot1[4]][k2] = {category = child.Name, def = v};
								end;
							end;
						end;
					end;
				end;
			end;
			children = slot1[5][slot1[4]];
			return children;
		end;
	end

	local function hint(arg, arg2, env, arg3)
		local callback = env[1];
		local slot2 = env[2];
		local convert = env[3];
		local v = env[4];
		return function(object, hint2, hintSource)
			if callback(hint2) ~= "Vector3" then
				return;
			elseif callback(object) ~= "Instance" then
				return;
			elseif object == slot2 then
				return;
			elseif not(object:IsA("Player")) then
				return;
			end;
			local v2 = convert(object);
			v2.Hint = hint2;
			v2.HintAt = v.clock();
			v2.HintSource = hintSource;
		end;
	end

	local function unbindAction(arg, arg2, arg3)
		return function()
			pcall(function()
				arg[1]:UnbindAction("NoMovement");
			end);
		end;
	end

	local function disconnect(arg, arg2, arg3, env)
		local slot1 = env[1];
		local slot2 = env[2];
		local callback = env[3];
		local player = env[4];
		local slot5 = env[5];
		local theStepped = env[6];
		local slot7 = env[7];
		local convert = env[8];
		local slot9 = env[9];
		return function()
			slot1[5][slot1[4]] = true;
			if slot2[5][slot2[4]] then
				slot2[5][slot2[4]]:Disconnect();
			end;
			callback(player.Character);
			slot2[5][slot2[4]] = slot5:connect(theStepped.Stepped, function()
				if not slot1[5][slot1[4]] then
					return;
				end;
				local v = slot7[5][slot7[4]];
				if v ~= player.Character then
					callback(player.Character);
				end;
				for k in convert(slot9) do
					if k.Parent then
						if k.CanCollide then
							k.CanCollide = false;
						end;
					end;
				end;
			end);
		end;
	end

	local function manualThread(env, arg, arg2)
		local theGeneration = env[1];
		local task = env[2];
		local theCancelMovement = env[3];
		local slot4 = env[4];
		local convert = env[5];
		return function()
			theGeneration:releaseSeatGuard();
			theGeneration:finishArmorTrip(false);
			theGeneration.generation = theGeneration.generation + 1;
			if theGeneration.streamRequest then
				if theGeneration.streamRequest.thread then
					pcall(task.cancel, theGeneration.streamRequest.thread);
				end;
			end;
			theGeneration.streamRequest = nil;
			theGeneration.selectionCache = nil;
			theGeneration.carryRetryAt = {};
			theGeneration.probeRetryAt = {};
			theGeneration.readySince = {};
			local v, tbl, v2 = setmetatable, {__mode = "k"};
			v2, theGeneration.carryOwner = v({}, tbl), {};
			theGeneration.carryEvidence = v2;
			theGeneration.diagnostics.jobs, theGeneration.diagnostics.lastJob = {}, nil;
			theGeneration.padReceipts = {};
			theGeneration.completionBase = nil;
			if theGeneration.schedulerThread then
				pcall(task.cancel, theGeneration.schedulerThread);
				theGeneration.schedulerThread = nil;
			end;
			theCancelMovement.cancelMovement();
			if theGeneration.prompt then
				pcall(function()
					theGeneration.prompt:InputHoldEnd();
				end);
				theGeneration.prompt = nil;
			end;
			if theGeneration.promptConnection then
				theGeneration.promptConnection:Disconnect();
				theGeneration.promptConnection = nil;
			end;
			slot4:Reset();
			if theGeneration.manualThread then
				pcall(task.cancel, theGeneration.manualThread);
				theGeneration.manualThread = nil;
			end;
			theGeneration.manualCash = false;
			theGeneration.manualHeartbeat = nil;
			for k, job in convert(theGeneration.jobs) do
				job.nextRun = 0;
			end;
		end;
	end

	local function getPlayers(env2, env, arg)
		local convert = env[1];
		local slot2 = env[2];
		local callback = env[3];
		return function(arg2)
			local v = convert2(slot2:GetPlayers());
			for k, v2 in convert(env2:Zm(v)) do
				callback(v2, arg2);
			end;
		end;
	end

	local function humanoidStateType(env, arg)
		local callback = env[1];
		local theActiveLease = env[2];
		local v = env[3];
		return function(arg2, arg3)
			local seatGuard, v2, v3 = callback();
			local manualCash2 = arg3 or arg2.manualCash or arg2.move ~= nil or theActiveLease.activeLease ~= nil;
			if arg2.alive then
				if seatGuard then
					if not(manualCash2) then
						arg2:releaseSeatGuard();
						return false;
					end;
				else
					arg2:releaseSeatGuard();
					return false;
				end;
			else
				arg2:releaseSeatGuard();
				return false;
			end;
			if arg2.seatGuard then
				if arg2.seatGuard.humanoid ~= v3 then
					arg2:releaseSeatGuard();
				end;
			end;
			seatGuard = arg2.seatGuard;
			if seatGuard then
			else
				seatGuard = {humanoid = v3, enabled = v3:GetStateEnabled(Enum.HumanoidStateType.Seated)};
				arg2.seatGuard = seatGuard;
			end;
			manualCash2 = v3.SeatPart;
			if not manualCash2 then
				if not(v3.Sit) then
					if v3:GetState() ~= Enum.HumanoidStateType.Seated then
						seatGuard.stuckAt = nil;
						seatGuard.retryAt = nil;
						seatGuard.reseatAt = nil;
						arg2 = Enum.HumanoidStateType.Seated;
						if v3:GetStateEnabled(arg2) then
							v3:SetStateEnabled(Enum.HumanoidStateType.Seated, false);
						end;
						return true;
					end;
				end;
			end;
			arg2 = Enum.HumanoidStateType.Seated;
			if not(v3:GetStateEnabled(arg2)) then
				v3:SetStateEnabled(Enum.HumanoidStateType.Seated, true);
			end;
			arg2 = v.clock();
			seatGuard.stuckAt = seatGuard.stuckAt or arg2;
			if arg2 < (seatGuard.retryAt or 0) then
				return false;
			end;
			seatGuard.retryAt = arg2 + 0.2;
			arg3 = manualCash2 and (manualCash2:FindFirstChild("SeatWeld"));
			if manualCash2 then
				if not arg3 then
					if arg2 - seatGuard.stuckAt >= 0.6 then
						if arg2 >= (seatGuard.reseatAt or 0) then
							seatGuard.reseatAt = arg2 + 2;
							local proximityPrompt = manualCash2:FindFirstChildWhichIsA("ProximityPrompt");
							if proximityPrompt then
								if type(fireproximityprompt) == "function" then
									proximityPrompt.Enabled = true;
									pcall(fireproximityprompt, proximityPrompt);
								end;
							end;
							return false;
						end;
					end;
				end;
			end;
			if arg3 then
				if v3:GetState() ~= Enum.HumanoidStateType.Seated then
					v3:ChangeState(Enum.HumanoidStateType.Seated);
				end;
			end;
			v3.Sit = false;
			v3.Jump = true;
			return false;
		end;
	end

	local function center(arg, env, arg2)
		local getSetting = env[1];
		local theTextSize = env[2];
		return function(arg3, arg4, text2, position2, color2, center2)
			local text3, v = getSetting(arg3, arg4, "Text");
			if v.text ~= text2 then
				v.text = text2;
				text3.Text = text2;
			end;
			text2 = theTextSize.TextSize;
			if v.size ~= text2 then
				v.size = text2;
				text3.Size = text2;
			end;
			if v.center ~= center2 then
				v.center = center2;
				text3.Center = center2;
			end;
			text3.Position = position2;
			text3.Color = color2;
		end;
	end

	local function armorState(env)
		local callback = env[1];
		local slot2 = env[2];
		local theHeldJob = env[3];
		local math = env[4];
		return function(arg, arg2)
			if arg2 == "armor" then
				return arg:armorState() and -1 or nil;
			end;
			local v, v2 = callback();
			if not(v2) then
				return nil;
			end;
			if slot2[arg2] or arg2 == "airdrop" then
				if theHeldJob.heldJob() then
					return nil;
				end;
			end;
			if slot2[arg2] then
				local v3, v4 = arg:nearestCollectible(arg2);
				return v4;
			end;
			if arg2 == "airdrop" then
				local v3, v4 = arg:nearestAirdrop();
				return v4;
			end;
			if arg2 == "tycoon" then
				local v3 = arg:tycoonStep(true);
				local magnitude2 = v3 and (v3 - v2.Position).Magnitude or math.huge;
				return magnitude2;
			end;
			local magnitude2 = arg.distanceProviders[arg2];
			local v3 = magnitude2 and magnitude2() or arg.externalTargets[arg2];
			magnitude2 = v3 and (v3 - v2.Position).Magnitude or math.huge;
			return magnitude2;
		end;
	end

	local function smokePart(env)
		local convert = env[1];
		return function(object)
			local smokePart2 = convert(object) == "Instance" and (object:FindFirstChild("SmokePart") or object:FindFirstChild("SmokePart1"));
			return smokePart2 or nil;
		end;
	end

	local function worldToViewportPoint(arg, env, arg2, arg3)
		local theEnemySkeleton = env[1];
		local convert = env[2];
		local slot3 = env[3];
		local vector3 = env[4];
		local callback = env[5];
		local slot6 = env[6];
		local getSetting = env[7];
		local getSetting2 = env[8];
		local getSetting3 = env[9];
		local math = env[10];
		local slot11 = env[11];
		local slot12 = env[12];
		return function(arg4, arg5, arg6, part)
			if theEnemySkeleton.EnemySkeleton and part < 1500 then
				local tbl = {};
				for k, v in convert(slot3) do
					local v2 = arg4.parts[v[1]];
					if v2 then
						if v2.Parent then
							local v3 = arg5:WorldToViewportPoint(v2.CFrame:PointToWorldSpace(v[2]));
							if v3.Z > 0 then
								tbl[k] = vector3.new(v3.X, v3.Y);
							end;
						end;
					end;
				end;
				for k, v in callback(slot6) do
					local v2, v3 = tbl[v[1]], tbl[v[2]];
					if v2 then
						if v3 then
							getSetting(arg4, "bone" .. k, v2, v3, getSetting2(arg4, "EnemySkeletonColor"));
						end;
					end;
				end;
			end;
			part = arg4.parts.Head;
			local enemyHeadDot = part and part.Parent and (theEnemySkeleton.EnemyHeadDot or theEnemySkeleton.EnemyLookLine);
			if enemyHeadDot then
				local v = arg5:WorldToViewportPoint(part.Position);
				local v2 = vector3.new(v.X, v.Y);
				if theEnemySkeleton.EnemyHeadDot then
					if v.Z > 0 then
						local v3 = getSetting3(arg4, "head", "Circle");
						v3.Filled = false;
						v3.Thickness = 1;
						v3.NumSides = 20;
						v3.Radius, v3.Position, v3.Color = math.max(0.65 * arg6, 2), v2, getSetting2(arg4, "EnemyHeadDotColor");
					end;
				end;
				local v3 = arg5:WorldToViewportPoint(part.Position + part.CFrame.LookVector * 10);
				if theEnemySkeleton.EnemyLookLine then
					if v.Z > 0 then
						if v3.Z > 0 then
							getSetting(arg4, "look", v2, vector3.new(v3.X, v3.Y), getSetting2(arg4, "EnemyLookLineColor"));
						end;
					end;
				end;
			end;
			if theEnemySkeleton.Enemy3DBox then
				part, enemyHeadDot = {}, arg4.root.CFrame;
				for k, v in callback(slot11) do
					arg6 = arg5:WorldToViewportPoint(enemyHeadDot:PointToWorldSpace(v));
					if arg6.Z > 0 then
						part[k] = vector3.new(arg6.X, arg6.Y);
					end;
				end;
				for k, v in callback(slot12) do
					local v2, v3 = part[v[1]], part[v[2]];
					if v2 then
						if v3 then
							getSetting(arg4, "edge" .. k, v2, v3, getSetting2(arg4, "Enemy3DBoxColor"));
						end;
					end;
				end;
			end;
		end;
	end

	local function fn36(env, arg)
		local callback = env[1];
		local convert = env[2];
		return function(arg2)
			local v, v2, v3 = callback();
			local v4 = convert(arg2);
			return v3 ~= nil and v4 ~= nil and v3.SeatPart == v4;
		end;
	end

	local function armorStatus(env, arg)
		local callback = env[1];
		local theHeldJob = env[2];
		local instance = env[3];
		local getSetting = env[4];
		local callback2 = env[5];
		local convert = env[6];
		local math = env[7];
		local callback3 = env[8];
		local callback4 = env[9];
		local getSetting2 = env[10];
		return function(arg2)
			local v, v2, v3 = callback();
			if (if v then v2.Anchored else not v) or v3.SeatPart then
				arg2:armorStatus("Waiting until alive and on foot");
				return nil;
			end;
			if theHeldJob.heldJob() then
				arg2:armorStatus("Waiting for the carried item to be delivered");
				return nil;
			end;
			local armorData, AutoArmorLoadout = instance:FindFirstChild("ArmorData"), getSetting("AutoArmorLoadout", "Current Loadout");
			local attribute = AutoArmorLoadout == "Current Loadout" and armorData and armorData:GetAttribute("EquippedSlot") or callback2(convert(AutoArmorLoadout):match("(%d+)$"));
			attribute = math.clamp(math.floor(callback2(attribute) or 1), 1, 4);
			AutoArmorLoadout = armorData and armorData:FindFirstChild("ArmorSlot" .. attribute);
			local attribute2 = AutoArmorLoadout and (AutoArmorLoadout:GetAttribute("Armor"));
			if type(attribute2) ~= "string" or attribute2 == "" or attribute2 == "Empty" then
				arg2:armorStatus("Save armor in loadout " .. attribute .. " first");
				return nil;
			end;
			if v:GetAttribute("ArmorLoadoutApplied") == true then
				if armorData:GetAttribute("EquippedSlot") == attribute then
					arg2:armorStatus("Loadout " .. attribute .. " equipped");
					return nil;
				end;
			end;
			armorData = callback3();
			if not armorData then
				arg2:armorStatus("Waiting for your tycoon");
				return nil;
			end;
			local purchasedObjects2 = armorData:FindFirstChild("PurchasedObjects");
			local armorLocker = purchasedObjects2 and (purchasedObjects2:FindFirstChild("ArmorLocker"));
			purchasedObjects2 = armorLocker and (armorLocker:FindFirstChild("PromptArmor"));
			local proximityPrompt = purchasedObjects2 and (purchasedObjects2:FindFirstChildWhichIsA("ProximityPrompt"));
			if (if purchasedObjects2 then not proximityPrompt else not purchasedObjects2) or not proximityPrompt.Enabled then
				local v4 = callback4(armorData);
				if v4 then
					theHeldJob.requestStream(v4);
				end;
				arg2:armorStatus("Waiting for your Armor Locker");
				return nil;
			end;
			armorData = callback4(purchasedObjects2);
			if not armorData then
				return nil;
			end;
			if not(getSetting2("AutoArmorVisitLocker", true)) then
				if (v2.Position - armorData).Magnitude > math.min(proximityPrompt.MaxActivationDistance, 10) then
					arg2:armorStatus("Waiting near your Armor Locker");
					return nil;
				end;
			end;
			return {character = v, root = v2, humanoid = v3, slot = AutoArmorLoadout, index = attribute, armor = attribute2, locker = armorLocker, part = purchasedObjects2, prompt = proximityPrompt, position = armorData};
		end;
	end

	local function arcRange(env, arg)
		local callback = env[1];
		local theHighArc = env[2];
		local math = env[3];
		local convert = env[4];
		local vector3 = env[5];
		return function(arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
			if not(arg9) then
				if callback(arg10) then
					if (callback(arg7) or 0) <= 0 then
						local v, v2, highArc = theHighArc.HighArc(arg2, arg3, arg4, arg5, arg6, arg7, arg8, false);
						if v then
							if theHighArc.ArcLength(v, callback(arg5), callback(arg6), v2) <= callback(arg10) * 0.98 then
								return v, v2, highArc;
							end;
						end;
						highArc = theHighArc.HighArc;
						return highArc(arg2, arg3, arg4, arg5, arg6, arg7, arg8, true);
					end;
				end;
			end;
			arg5, arg6, arg7 = callback(arg5), callback(arg6), callback(arg7) or 0;
			if arg5 then
				if arg5 <= 1 then
					return nil;
				elseif arg6 then
					if arg6 <= 0 then
						return nil;
					end;
				else
					return nil;
				end;
			else
				return nil;
			end;
			arg8, arg4 = callback(arg8) or math.huge, convert(arg4) == "Vector3" and arg4 or vector3.zero;
			local v, n, n2 = arg3, 0;
			for i = 1, 6, 1 do
				i = v - arg2;
				arg10 = vector3.new(i.X, 0, i.Z);
				local magnitude2 = arg10.Magnitude;
				if magnitude2 < 5 then
					return nil;
				end;
				local n3;
				if arg7 <= 0 then
					local n4 = arg5 * arg5;
					local n5 = n4 * n4 - arg6 * (arg6 * magnitude2 * magnitude2 + 2 * i.Y * n4);
					if n5 < 0 then
						return nil;
					end;
					n3 = math.atan((n4 + (arg9 and -1 or 1) * math.sqrt(n5)) / (arg6 * magnitude2));
					n = magnitude2 / (arg5 * math.cos(n3));
				else
					local v2, v3 = math.rad(88), theHighArc.ArcRange(math.rad(88), arg5, arg6, arg7, arg8, i.Y);
					local v4, v5;
					for i2 = 86, 10, -2 do
						local v6 = theHighArc.ArcRange(math.rad(i2), arg5, arg6, arg7, arg8, i.Y);
						if v6 and v3 and (v6 - magnitude2) * (v3 - magnitude2) <= 0 then
							v4, v5 = math.rad(i2), v6;
							break;
						end;
						v3, v2 = v6, math.rad(i2);
					end;
					if not(v4) then
						return nil;
					end;
					local v6;
					for i2 = 1, 16, 1 do
						i2 = (v4 + v2) * 0.5;
						local v7, v8 = theHighArc.ArcRange(i2, arg5, arg6, arg7, arg8, i.Y);
						if not(v7) then
							break;
						end;
						if (v7 - magnitude2) * (v5 - magnitude2) <= 0 then
							v2, v3 = i2, v7;
						else
							v4, v5 = i2, v7;
						end;
						v6 = v8;
					end;
					if not(v6) then
						return nil;
					end;
					n3, n = (v4 + v2) * 0.5, v6;
				end;
				n2 = arg10.Unit * math.cos(n3) + vector3.new(0, math.sin(n3), 0);
				magnitude2 = arg3 + arg4 * n;
				if (magnitude2 - v).Magnitude < 0.5 then
					break;
				end;
				v = magnitude2;
			end;
			return n2, n, v;
		end;
	end
end

do
	local function watchlist(arg, env, arg2)
		local callback = env[1];
		local convert = env[2];
		local slot3 = env[3];
		local slot4 = env[4];
		local task = env[5];
		local convert2 = env[6];
		local slot7 = env[7];
		return function(arg3)
			local result = callback();
			if result[arg3.Name:lower()] then
				return {role = "Watchlist", category = "Watchlist"};
			elseif result[convert(arg3.UserId)] then
				return {role = "Watchlist", category = "Watchlist"};
			end;
			local ok, result2 = pcall(arg3.IsInGroup, arg3, slot3);
			if ok then
				if result2 then
					return {role = "Roblox Staff", category = "Roblox Staff"};
				end;
			end;
			result2 = nil;
			for i = 1, 3, 1 do
				ok, result = pcall(arg3.GetRankInGroup, arg3, slot4);
				if ok then
					result2 = result;
					break;
				end;
				task.wait(i * 2);
			end;
			if not result2 then
				return nil, "rank lookup failed";
			end;
			for k, v in convert2(slot7) do
				if result2 > 1 then
					if v.test(result2) then
						k, ok = pcall(arg3.GetRoleInGroup, arg3, slot4);
						return {rank = result2, role = k and ok or v.name, category = v.name};
					end;
				end;
			end;
		end;
	end

	local function angles(env, arg, arg2, arg3)
		local callback = env[1];
		local theSpinbotSpeed = env[2];
		local theAngles = env[3];
		local theRad = env[4];
		return function(arg4)
			local v, v2, n = callback();
			if v2 then
				if not(n) then
					return;
				end;
			else
				return;
			end;
			n = theSpinbotSpeed.SpinbotSpeed.Value or 10;
			v2.CFrame = v2.CFrame * theAngles.Angles(0, theRad.rad(n * arg4 * 60), 0);
		end;
	end

	local function fn37(env, arg)
		local slot1 = env[1];
		return function(arg2, ...)
			return slot1:launch("spawn", 0, arg2, ...);
		end;
	end

	local function lookAt(env, arg, arg2, arg3)
		local callback = env[1];
		local theLookAt = env[2];
		local vector3 = env[3];
		return function(arg4, arg5)
			local v, v2 = callback();
			if not(v2) then
				return;
			end;
			if (v2.Position - arg4).Magnitude > 6 then
				v2.CFrame = theLookAt.lookAt(arg4, vector3.new(arg5.X, arg4.Y, arg5.Z));
			end;
			v2.AssemblyLinearVelocity = vector3.zero;
		end;
	end

	local function bulletCount()
		return function(arg, arg2, arg3)
			local activeGuns2 = arg2.activeGuns;
			if type(activeGuns2) ~= "table" then
				return;
			end;
			local v = arg.mgSuppressed[arg3];
			if if v then v.controller ~= arg2 else not v then
				arg.mgSuppressed[arg3] = {controller = arg2, previous = activeGuns2[arg3]};
				arg3:SetAttribute("BulletCount", 0);
			end;
			if activeGuns2[arg3] ~= false then
				activeGuns2[arg3] = false;
			end;
		end;
	end

	local function diedAt(arg, env, arg2, arg3)
		local convert = env[1];
		local v = env[2];
		return function(arg4)
			convert(arg4).DiedAt = v.clock();
		end;
	end

	local function autoQuestEnabled(env, arg, arg2)
		local theAutoQuestEnabled = env[1];
		return function()
			local autoQuestEnabled2 = theAutoQuestEnabled.AutoQuestEnabled;
			if autoQuestEnabled2 then
				if autoQuestEnabled2.Value then
					autoQuestEnabled2:SetValue(false);
				end;
			end;
		end;
	end

	local function fn38(env, arg, arg2, arg3)
		local slot1 = env[1];
		return function(arg4, arg5)
			local v = slot1[arg4];
			if v then
				if v.Value ~= nil then
					return v.Value;
				end;
			end;
			return arg5;
		end;
	end

	local function cameraGen(env, arg, arg2, arg3)
		local theCameraGen = env[1];
		local slot3 = env[3];
		local slot4 = env[4];
		local slot5 = env[5];
		local slot6 = env[6];
		local slot7 = env[7];
		local theMouseBehavior = env[8];
		local slot9 = env[9];
		local slot10 = env[10];
		local callback = env[11];
		local task = env[12];
		local theRenderStepped = env[2];
		local slot13 = env[13];
		local callback2 = env[14];
		local convert = env[15];
		return function()
			theCameraGen.CameraGen = theCameraGen.CameraGen + 1;
			local cameraGen2 = theCameraGen.CameraGen;
			if theCameraGen.CameraBound then
				pcall(function()
					theRenderStepped:UnbindFromRenderStep("NobulemTargetSpectate");
				end);
				theCameraGen.CameraBound = false;
			end;
			if slot3[5][slot3[4]] then
				slot3[5][slot3[4]]:Disconnect();
				slot3[5][slot3[4]] = nil;
			end;
			if slot4[5][slot4[4]] then
				slot4[5][slot4[4]]:Disconnect();
				slot4[5][slot4[4]] = nil;
			end;
			if slot5[5][slot5[4]] then
				slot5[5][slot5[4]]:Disconnect();
				slot5[5][slot5[4]] = nil;
			end;
			if slot6[5][slot6[4]] then
				slot6[5][slot6[4]]:Disconnect();
				slot6[5][slot6[4]] = nil;
			end;
			slot7[5][slot7[4]] = false;
			theMouseBehavior.MouseBehavior = Enum.MouseBehavior.Default;
			slot9[5][slot9[4]], slot10[5][slot10[4]] = {}, nil;
			local cameraState = theCameraGen.CameraState;
			theCameraGen.CameraState = nil;
			local v = callback();
			local humanoid2 = v and (v:FindFirstChildOfClass("Humanoid"));
			task.spawn(function()
				for i = 1, 16, 1 do
					if cameraGen2 ~= theCameraGen.CameraGen then
						break;
					elseif theCameraGen.CameraBound then
						break;
					elseif not slot13[5][slot13[4]] then
						break;
					end;
					slot13[5][slot13[4]].CameraType = Enum.CameraType.Custom;
					if humanoid2 then
						if humanoid2.Parent then
							slot13[5][slot13[4]].CameraSubject = humanoid2;
						end;
					end;
					if cameraState then
						if cameraState.FOV then
							i = callback2().NobulemSetBaseFOV;
							if i then
								i(cameraState.FOV);
							else
								slot13[5][slot13[4]].FieldOfView = cameraState.FOV;
							end;
						end;
					end;
					convert(cameraState);
					theRenderStepped.RenderStepped:Wait();
				end;
			end);
		end;
	end

	local function fireServer(arg, arg2, arg3, env, arg4)
		local slot1 = env[1];
		local slot2 = env[2];
		local callback = env[3];
		local callback2 = env[4];
		local callback3 = env[5];
		local convert = env[6];
		local math = env[8];
		local theShots = env[9];
		local table = env[7];
		return function(arg5, camera, arg6, object, arg7)
			if slot1 then
				if slot2 then
					if camera then
						if object then
							if not(object.Parent) then
								return false;
							end;
						else
							return false;
						end;
					else
						return false;
					end;
				else
					return false;
				end;
			else
				return false;
			end;
			local v, n = callback();
			local v2 = n and (callback2(arg5, arg6, n));
			if not v2 then
				return false;
			end;
			local v3, v4 = callback3(object, v2, arg7);
			n = v3 - v2;
			arg7 = n.Magnitude;
			if arg7 < 1 then
				return false;
			elseif arg7 ~= arg7 then
				return false;
			end;
			local n2 = n / arg7;
			local v5, v6 = convert(camera);
			local tbl = {};
			tbl.FireRate = camera.FireRate;
			tbl.BSpeed = camera.BSpeed;
			tbl.Magnitude = camera.Magnitude;
			tbl.Distance = camera.Distance;
			tbl.MaxSpread = camera.MaxSpread;
			tbl.MaxRecoilPower = camera.MaxRecoilPower;
			tbl.Mode = camera.Mode;
			local ok, tbl2, tbl3 = pcall(function()
				slot1:FireServer(table.create(v6, n2), arg5, arg6, v2, false);
			end), {v2, n2, 0}, {};
			n = math.min;
			H:Wm(tbl3, 0, v3 - n2 * n(3, arg7 * 0.5), n2, arg7);
			n = 0;
			for i = 1, v6, 1 do
				n = if pcall(function()
					slot2:FireServer(arg5, object, v3, {tbl2, tbl3}, v4 or -n2, tbl);
				end) then n + 1 else n;
			end;
			theShots.Shots = theShots.Shots + 1;
			if n > 0 then
				theShots.Hits = theShots.Hits + 1;
			end;
			return ok and n > 0;
		end;
	end

	local function lastFailure(env, arg)
		local convert = env[1];
		local v = env[2];
		return function(arg2, arg3, arg4)
			arg2.diagnostics.lastFailure = {job = arg3, reason = convert(arg4):sub(1, 160), time = v.clock()};
		end;
	end

	local function parkedAt(arg, arg2, env, arg3)
		local convert = env[1];
		local convert2 = env[2];
		local thePosition = env[3];
		local callback = env[4];
		local v = env[5];
		local theParkedAt = env[6];
		local thePosition2 = env[7];
		local math = env[8];
		return function(arg4)
			if convert(arg4) then
				return;
			end;
			if not(convert2(arg4)) then
				if (arg4:GetPivot().Position - thePosition.Position).Magnitude > 8 then
					callback(arg4, thePosition);
				end;
				return;
			end;
			local pivot = arg4:GetPivot();
			if v.clock() - (theParkedAt.parkedAt or 0) > 2 or (pivot.Position - thePosition2.Position).Magnitude > 8 or math.abs(pivot.LookVector.Y) > 0.12 then
				callback(arg4, thePosition2);
				theParkedAt.parkedAt = v.clock();
			end;
		end;
	end

	local function getMunitions(env, arg, arg2)
		local theKnit = env[1];
		return function(arg3)
			local v = theKnit.knit();
			local ok, result = pcall(function()
				return v and v.GetController("MunitionController");
			end);
			if ok then
				if type(result) ~= "table" then
					return nil;
				end;
			else
				return nil;
			end;
			local munitionCollectible, munitions = result.MunitionCollectible;
			local flag = false;
			ok = theKnit.heldModel("MunitionBackpack");
			if type(munitionCollectible) == "table" then
				if ok then
					if munitionCollectible.Instance == ok then
						pcall(function()
							munitions = munitionCollectible:GetMunitions();
							flag = munitionCollectible:IsFull() == true;
						end);
					end;
				end;
			end;
			local v2, v3 = munitions, flag;
			return result, v2, v3;
		end;
	end

	local function register(env2, env)
		local slot1 = env[1];
		local callback = env[2];
		local slot3 = env[3];
		local convert = env[4];
		local instance = env[5];
		return function()
			if slot1[5][slot1[4]] then
				local v = slot1[5][slot1[4]];
				return v;
			end;
			if callback() - slot3[5][slot3[4]] < 5 then
				return nil;
			end;
			slot3[5][slot3[4]] = callback();
			local ok, result = pcall(function()
				local v = convert2(instance:WaitForChild("CapturePoint", 10));
				return convert(env2:Zm(v));
			end);
			if ok then
				if type(result) == "table" then
					pcall(function()
						if result.Register then
							result.Register();
						end;
					end);
					slot1[5][slot1[4]] = result;
					return result;
				end;
			end;
			return nil;
		end;
	end

	local function ammo(arg, env, arg2, arg3)
		local callback = env[1];
		local theAmmo = env[2];
		return function(arg4, arg5, arg6)
			local v = callback(arg4, arg5, arg6);
			arg6 = v and theAmmo.Ammo(v) or 0;
			return arg6;
		end;
	end

	local function isLocked(env)
		local theIsLocked = env[1];
		local theAimbot = env[2];
		local theFrom = env[3];
		local theVisible = env[4];
		local theAimbotPart = env[5];
		local slot6 = env[6];
		local theAimbotFOVPosition = env[7];
		local slot8 = env[8];
		local callback = env[9];
		local vector3 = env[10];
		local theAimbotShowFOV = env[11];
		local convert = env[12];
		local callback2 = env[13];
		local convert2 = env[14];
		local callback3 = env[15];
		local v = env[16];
		local slot17 = env[17];
		local callback4 = env[18];
		local math = env[19];
		local callback5 = env[20];
		local callback6 = env[21];
		local theLookAt = env[22];
		local getSetting = env[23];
		local slot24 = env[24];
		return function(deltaTime)
			if not(theIsLocked.Enabled) then
				theAimbot:Hide("Aimbot");
				theFrom.Visible = false;
				theVisible.Visible = false;
				theIsLocked.IsLocked = false;
				theIsLocked.Target = nil;
				theIsLocked.TargetPart = nil;
				theAimbotPart.AimbotPart = nil;
				theAimbotPart.AimbotCham = nil;
				return;
			end;
			if (if slot6[5][slot6[4]] then slot6[5][slot6[4]].ViewportSize.X < 2 else not slot6[5][slot6[4]]) or slot6[5][slot6[4]].ViewportSize.Y < 2 then
				theAimbot:Hide("Aimbot");
				theFrom.Visible = false;
				theVisible.Visible = false;
				return;
			end;
			local str = theAimbotFOVPosition.AimbotFOVPosition.Value or "Center of Screen";
			str = if slot8[5][slot8[4]] then "Center of Screen" else str;
			local v2, n = callback(), vector3.new(slot6[5][slot6[4]].ViewportSize.X / 2, slot6[5][slot6[4]].ViewportSize.Y / 2);
			local position2, config = str == "Center of Screen" and n or v2, theAimbot.Aimbot.Config;
			config.Enabled = theIsLocked.Enabled and theAimbotShowFOV.AimbotShowFOV and theAimbotShowFOV.AimbotShowFOV.Value;
			config.Radius = theAimbotFOVPosition.AimbotFOVRadius.Value;
			config.Color = convert(theIsLocked.IsLocked and theAimbotFOVPosition.AimbotDynamicFOVColor.Value or theAimbotFOVPosition.AimbotFOVColor.Value);
			config.Position = position2;
			config.Shape = theAimbotFOVPosition.AimbotFOVShape.Value;
			config.Spinning = theAimbotShowFOV.AimbotFOVSpinning.Value;
			config.SpinSpeed = theAimbotFOVPosition.AimbotFOVSpinSpeed.Value;
			config.DotCount = theAimbotFOVPosition.AimbotFOVDotCount.Value;
			config.DeltaTime = deltaTime;
			theAimbot:Update("Aimbot", config);
			config = callback2();
			if not config then
				theIsLocked.IsLocked = false;
				theIsLocked.Target = nil;
				theIsLocked.TargetPart = nil;
				theAimbotPart.AimbotPart = nil;
				theFrom.Visible = false;
				theVisible.Visible = false;
				theAimbotPart.AimbotCham = nil;
				return;
			end;
			local targetPart2, targetPart3, n2, to = theIsLocked.TargetPart, theAimbotShowFOV.AimbotStickyAim.Value, theAimbotFOVPosition.AimbotStickyAimFOV.Value or 2, theAimbotFOVPosition.AimbotFOVRadius.Value;
			n, config = to * n2, false;
			if targetPart2 then
				config = convert2(targetPart2);
				if config then
					if targetPart3 then
						local v3, v4 = callback3(targetPart2.Position);
						config = if v4 then if (position2 - v3).Magnitude > n then false else config else false;
					else
					end;
				else
				end;
			else
			end;
			if not config then
				theIsLocked.IsLocked = false;
				theIsLocked.TargetPart = nil;
			end;
			if not config then
				if v.clock() >= slot17[5][slot17[4]] then
					slot17[5][slot17[4]] = v.clock() + 0.03333333333333333;
					targetPart3 = callback4(to, theAimbotFOVPosition.AimbotHitParts.Value, theAimbotFOVPosition.AimbotIgnoreSettings.Value, theAimbotShowFOV.AimbotVisibleCheck.Value, position2, theAimbotShowFOV.AimbotClosestPart.Value, theAimbotFOVPosition.AimbotTargets.Value, theAimbotFOVPosition.AimbotPriority and theAimbotFOVPosition.AimbotPriority.Value, theAimbotFOVPosition.AimbotVehicleTypes and theAimbotFOVPosition.AimbotVehicleTypes.Value);
					if targetPart3 then
						if math.random(0, 100) <= theAimbotFOVPosition.AimbotHitChance.Value then
							theIsLocked.IsLocked = true;
							theIsLocked.TargetPart = targetPart3;
							theIsLocked.LastUpdate = callback5();
						else
							theIsLocked.IsLocked = false;
							theIsLocked.TargetPart = nil;
						end;
					else
						theIsLocked.IsLocked = false;
						theIsLocked.TargetPart = nil;
					end;
				end;
			end;
			if theIsLocked.IsLocked and theIsLocked.TargetPart then
				theAimbotPart.AimbotPart = theIsLocked.TargetPart;
				targetPart2 = theAimbotShowFOV.AimbotPrediction.Value and theAimbotFOVPosition.AimbotPredictionAmount.Value or 0;
				n2 = callback6(theIsLocked.TargetPart, targetPart2) or theIsLocked.TargetPart.Position;
				to, targetPart3 = callback3(n2);
				if targetPart3 then
					config = math.clamp((deltaTime or 0.016666666666666666) * 60, 0.25, 4);
					if slot8[5][slot8[4]] then
						n = slot6[5][slot6[4]].CFrame;
						local v3 = theLookAt.lookAt(n.Position, n2);
						if theAimbotShowFOV.AimbotSmoothing.Value then
							local v4 = math.max(theAimbotFOVPosition.AimbotSmoothnessValue.Value, 1);
							slot6[5][slot6[4]].CFrame = n:Lerp(v3, math.clamp(config / v4, 0, 1));
						else
							slot6[5][slot6[4]].CFrame = v3;
						end;
					else
						local n3, n4 = to.X - v2.X, to.Y - v2.Y;
						if theAimbotShowFOV.AimbotSmoothing.Value then
							local n5 = math.max(theAimbotFOVPosition.AimbotSmoothnessValue.Value, 1) / config;
							n3, n4 = n3 / n5, n4 / n5;
						else
						end;
						local mousemoverel = getSetting("mousemoverel");
						if type(mousemoverel) == "function" then
							pcall(mousemoverel, n3, n4);
						else
							local n5 = theAimbotShowFOV.AimbotSmoothing.Value and math.clamp(config / math.max(theAimbotFOVPosition.AimbotSmoothnessValue.Value, 1), 0.05, 1) or 1;
							slot6[5][slot6[4]].CFrame = slot6[5][slot6[4]].CFrame:Lerp(theLookAt.lookAt(slot6[5][slot6[4]].CFrame.Position, n2), n5);
						end;
					end;
					if theAimbotShowFOV.AimbotShowTargetLine.Value then
						theFrom.From = position2;
						theFrom.To = to;
						theFrom.Visible = true;
					else
						theFrom.Visible = false;
					end;
					if theAimbotShowFOV.AimbotShowTargetDot.Value then
						theVisible.Position = to;
						theVisible.Visible = true;
					else
						theVisible.Visible = false;
					end;
					if theAimbotShowFOV.AimbotTargetChams.Value then
						local playerFromCharacter = slot24:GetPlayerFromCharacter(theIsLocked.TargetPart.Parent);
						if playerFromCharacter then
							theAimbotPart.AimbotCham = playerFromCharacter.Name;
						end;
					end;
				else
					theFrom.Visible = false;
					theVisible.Visible = false;
				end;
			else
				theFrom.Visible = false;
				theVisible.Visible = false;
				theAimbotPart.AimbotPart = nil;
				theAimbotPart.AimbotCham = nil;
			end;
		end;
	end

	local function canQuery(arg, env, arg2, arg3, arg4)
		local convert = env[1];
		return function(object)
			local flag = object:IsA("BasePart") and (object.CanQuery ~= false or object.CanCollide == true);
			local flag2 = flag and not convert(object);
			return flag2;
		end;
	end

	local function equip(arg, arg2, env, arg3, arg4)
		local theEquip = env[1];
		local convert = env[2];
		local task = env[3];
		local slot4 = env[4];
		return function(arg5)
			theEquip.equip = nil;
			theEquip.dirty = true;
			convert(arg5);
			task.spawn(slot4, arg5);
		end;
	end

	local function savedCFrame(arg, env, arg2)
		local theVoided = env[1];
		local callback = env[2];
		local vector3 = env[3];
		return function()
			theVoided.Voided = false;
			theVoided.BaitCFrame = nil;
			theVoided.HoldCFrame = nil;
			if theVoided.HardVoided then
				theVoided.HardVoided = false;
				local v, v2 = callback();
				if v2 then
					if theVoided.SavedCFrame then
						v2.CFrame = theVoided.SavedCFrame;
						v2.AssemblyLinearVelocity = theVoided.SavedVelocity or vector3.zero;
					end;
				end;
			end;
			theVoided.SavedCFrame = nil;
			theVoided.SavedVelocity = nil;
		end;
	end

	local function root(env, arg)
		local player = env[1];
		local vector3 = env[2];
		return function(arg2, arg3)
			local armorTrip = arg2.armorTrip;
			if not(armorTrip) then
				return;
			end;
			arg2.armorTrip = nil;
			if armorTrip.opened then
				if arg2.armorService then
					pcall(function()
						arg2.armorService:HideInterface();
					end);
				end;
			end;
			if arg3 ~= false then
				if player.Character == armorTrip.character then
					if armorTrip.root.Parent then
						if armorTrip.humanoid.Health > 0 then
							if not(armorTrip.humanoid.SeatPart) then
								if not(armorTrip.root.Anchored) then
									armorTrip.root.AssemblyLinearVelocity, armorTrip.root.AssemblyAngularVelocity = vector3.zero, vector3.zero;
									armorTrip.root.CFrame = armorTrip.origin;
								end;
							end;
						end;
					end;
				end;
			end;
		end;
	end

	local function getidentity(env)
		local getSetting = env[1];
		return function(arg, ...)
			local getthreadidentity, setthreadidentity = getSetting("getthreadidentity") or getSetting("getidentity"), getSetting("setthreadidentity") or getSetting("setidentity");
			local flag = type(getthreadidentity) == "function" and getthreadidentity();
			if flag then
				if type(setthreadidentity) == "function" then
					setthreadidentity(2);
				end;
			end;
			local ok, result = pcall(arg, ...);
			if flag then
				if type(setthreadidentity) == "function" then
					setthreadidentity(flag);
				end;
			end;
			return ok, result;
		end;
	end

	local function anchored(arg, env, arg2)
		local slot1 = env[1];
		local theFilterDescendantsInstances = env[2];
		local convert = env[3];
		local slot4 = env[4];
		local slot5 = env[5];
		local vector3 = env[6];
		return function(arg3, arg4, part, arg5)
			if slot1[5][slot1[4]] ~= arg4 then
				slot1[5][slot1[4]] = arg4;
				theFilterDescendantsInstances.FilterDescendantsInstances = {arg4};
			end;
			for k, v in convert(slot4) do
				k = arg4:FindFirstChild(v);
				if k then
					v = slot5:Raycast(k.Position, vector3.new(0, -1, 0), theFilterDescendantsInstances);
					if v then
						if not(v.Instance.Anchored) then
							return arg3 + v.Instance.AssemblyLinearVelocity * 0.032;
						end;
					end;
				end;
			end;
			return arg3 + part.AssemblyLinearVelocity * arg5;
		end;
	end

	local function job(env, arg, arg2)
		local theName = env[1];
		local callback = env[2];
		return function(arg3)
			local flag = type(arg3) == "table" and arg3.job == game.JobId and arg3.partner == theName.Name and arg3.name == callback();
			return flag;
		end;
	end

	local function cameraMinZoomDistance(env, arg, arg2, arg3)
		local theLockDistance = env[1];
		local theCameraMode = env[2];
		local callback = env[3];
		local vector3 = env[4];
		return function()
			if not(theLockDistance.Enabled) then
				return;
			end;
			pcall(function()
				theCameraMode.CameraMode = Enum.CameraMode.Classic;
				if theLockDistance.LockDistance then
					theCameraMode.CameraMinZoomDistance = theLockDistance.Distance;
					theCameraMode.CameraMaxZoomDistance = theLockDistance.Distance;
				else
					theCameraMode.CameraMinZoomDistance = 0.5;
					theCameraMode.CameraMaxZoomDistance = theLockDistance.Distance;
				end;
				local v = callback();
				if v then
					v.CameraOffset = vector3.new(theLockDistance.Shoulder, theLockDistance.Height, 0);
				end;
			end);
		end;
	end

	local function oil(arg)
		return function(arg2)
			local str = arg2:lower();
			return str:match("^oil %d+$") ~= nil or str:match("^pump%s*%d+$") ~= nil or str:match("^large oil %d+$") ~= nil or str:match("^oil drill %d+$") ~= nil or str:match("^oil derrick machine %d+$") ~= nil or str == "speedy oil extractor";
		end;
	end

	local function buildRigFromAttachments(env2, arg, arg2, env)
		local convert = env[1];
		local callback = env[2];
		local convert2 = env[3];
		local table = env[4];
		local slot6 = env[6];
		local slot5 = env[5];
		return function(arg3, arg4, arg5)
			local tbl, result = {}, convert(arg5);
			for k, v in callback(result) do
				k = convert2(v);
				if k then
					table.insert(tbl, k);
				end;
			end;
			if#tbl == 0 then
				local humanoidModelFromDescription;
				local ok = pcall(function()
					humanoidModelFromDescription = slot5:CreateHumanoidModelFromDescription(arg5, arg4.RigType);
				end);
				if ok and humanoidModelFromDescription then
					local v = convert3(humanoidModelFromDescription:GetChildren());
					for k, v2 in callback(env2:Zm(v)) do
						if v2:IsA("Accessory") or v2:IsA("Hat") then
							local ok2, result2 = pcall(function()
								return v2:Clone();
							end);
							if ok2 then
								if result2 then
									table.insert(tbl, result2);
								end;
							end;
						end;
					end;
					pcall(function()
						humanoidModelFromDescription:Destroy();
					end);
				end;
			end;
			for k, child in callback(arg3:GetChildren()) do
				if child:IsA("Accessory") or child:IsA("Hat") then
					pcall(function()
						child:Destroy();
					end);
				end;
			end;
			local flag = #result == 0;
			for k, v in callback(tbl) do
				k, result = pcall(slot6, arg3, arg4, v);
				flag = if k then if result then true else flag else flag;
			end;
			pcall(function()
				arg4:BuildRigFromAttachments();
			end);
			return flag;
		end;
	end

	local function isAParent(arg, env, arg2, arg3)
		local slot1 = env[1];
		local callback = env[2];
		return function(arg4)
			if type(arg4) ~= "table" then
				return false;
			elseif not slot1 then
				return false;
			end;
			local value2 = rawget(arg4, 1);
			if callback(value2) ~= "Instance" then
				return false;
			elseif value2.Parent ~= slot1 then
				return false;
			elseif not(value2:IsA("Folder")) then
				return false;
			end;
			value2 = rawlen(arg4);
			if value2 == 0 then
				return false;
			elseif value2 > 16 then
				return false;
			end;
			for i = 1, value2, 1 do
				local value3 = rawget(arg4, i);
				if callback(value3) ~= "Instance" then
					return false;
				elseif value3.Parent ~= slot1 then
					return false;
				elseif not(value3:IsA("Folder")) then
					return false;
				end;
			end;
			return true;
		end;
	end

	local function parentIsDescendantOf(env, arg, arg2)
		local slot1 = env[1];
		local callback = env[2];
		local slot3 = env[3];
		return function(object)
			if object then
				if not(object.Parent) then
					return false;
				end;
			else
				return false;
			end;
			if slot1:isLoadingTarget(object) then
				return false;
			end;
			if callback(object.Parent) then
				return object:IsDescendantOf(slot3);
			elseif callback(object) then
				return object:IsDescendantOf(slot3);
			end;
			local humanoid2 = object.Parent:FindFirstChild("Humanoid");
			if humanoid2 then
				if humanoid2.Health <= 0 then
					return false;
				end;
			end;
			return true;
		end;
	end

	local function worldPosition(arg, arg2)
		return function(instance)
			if instance then
				if not(instance.Parent) then
					return nil;
				end;
			else
				return nil;
			end;
			if instance:IsA("Attachment") then
				return instance.WorldPosition;
			end;
			if instance:IsA("BasePart") then
				return instance.Position;
			end;
			if instance:IsA("Model") then
				return instance:GetPivot().Position;
			end;
			return nil;
		end;
	end

	local function canCollideIsA(arg, arg2, arg3, env)
		local slot1 = env[1];
		return function(object)
			if object then
				if object:IsA("BasePart") then
					if not(object.Parent) then
						return;
					end;
				else
					return;
				end;
			else
				return;
			end;
			if slot1[object] == nil then
				slot1[object] = object.CanCollide;
			end;
			if object.CanCollide then
				object.CanCollide = false;
			end;
		end;
	end

	local function intValue()
		return function(instance, arg)
			local leaderstats = instance:FindFirstChild("leaderstats");
			instance = leaderstats and (leaderstats:FindFirstChild(arg));
			if instance then
				if instance:IsA("IntValue") then
					return instance.Value;
				elseif instance:IsA("NumberValue") then
					return instance.Value;
				end;
			end;
			return 0;
		end;
	end

	local function fn39(env, arg)
		local slot1 = env[1];
		local callback = env[2];
		return function()
			slot1[5][slot1[4]] = true;
			callback();
		end;
	end

	local function displayName(env)
		local getSetting = env[1];
		local string = env[2];
		return function(arg)
			local TKRampageIgnore = getSetting("TKRampageIgnore", "");
			if type(TKRampageIgnore) ~= "string" then
				return false;
			elseif TKRampageIgnore == "" then
				return false;
			end;
			local v, v2, gmatch2, v3 = string.lower(arg.Name), string.lower(arg.DisplayName or arg.Name), string.gmatch, string.lower(TKRampageIgnore);
			for k in gmatch2(v3, "[^,]+") do
				TKRampageIgnore = string.match(k, "^%s*(.-)%s*$");
				if TKRampageIgnore ~= "" then
					if TKRampageIgnore == v then
						return true;
					elseif TKRampageIgnore == v2 then
						return true;
					end;
				end;
			end;
			return false;
		end;
	end

	local function checking(env, arg, arg2)
		local theStaff = env[1];
		local callback = env[2];
		local getSetting = env[3];
		local convert = env[4];
		return function(arg3)
			local v = theStaff.staff[arg3];
			theStaff.staff[arg3], theStaff.checking[arg3] = nil, nil;
			if v then
				callback();
				if getSetting("ModDetector") then
					if getSetting("ModDetectorLeaveAlert") then
						convert({Title = "Staff left", Description = ("%s (@%s) \194\183 %s"):format(arg3.DisplayName, arg3.Name, v.role), Time = 6});
					end;
				end;
			end;
		end;
	end

	local function tycoons(arg, env, arg2, arg3)
		local instance = env[1];
		return function()
			local tycoon2 = instance:FindFirstChild("Tycoon");
			return tycoon2 and (tycoon2:FindFirstChild("Tycoons"));
		end;
	end

	local function actionText(env, arg)
		local math = env[1];
		local callback = env[2];
		local convert = env[3];
		return function(arg2)
			local cost2 = arg2.cost;
			if cost2 ~= nil then
				if cost2.Parent ~= nil then
					local max2, floor2, n = math.max, math.floor, callback(cost2.Value) or 0;
					return max2(0, floor2(n));
				end;
			end;
			cost2 = arg2.prompt;
			arg2 = cost2 ~= nil and cost2.Parent ~= nil and convert(cost2.ActionText or "") or "";
			cost2 = callback((arg2:gsub("%D", ""))) or 0;
			return cost2;
		end;
	end

	local function muzzle(arg, arg2, env, arg3, arg4)
		local theEnabled = env[1];
		local callback = env[2];
		local slot3 = env[3];
		local callback2 = env[4];
		local getSetting = env[5];
		local player = env[6];
		local slot7 = env[7];
		local slot8 = env[8];
		local slot9 = env[9];
		local theFilterDescendantsInstances = env[10];
		local callback3 = env[11];
		local callback4 = env[12];
		local math = env[13];
		local slot14 = env[14];
		local callback5 = env[15];
		local thePartVelocity = env[16];
		local convert = env[17];
		local vector3 = env[18];
		return function()
			if not(theEnabled.enabled) then
				return;
			end;
			callback();
			if not slot3[5][slot3[4]] then
				return;
			end;
			local v = callback2();
			if not(v) then
				getSetting("Weapon: equip a gun / select a cannon");
				return;
			end;
			getSetting("Weapon: " .. v.name);
			local character2 = player.Character;
			if slot7[5][slot7[4]] ~= character2 or slot8[5][slot8[4]] ~= slot3[5][slot3[4]] or slot9[5][slot9[4]] ~= v.vehicle then
				slot7[5][slot7[4]], slot8[5][slot8[4]], slot9[5][slot9[4]] = character2, slot3[5][slot3[4]], v.vehicle;
				local filterDescendantsInstances2 = {slot3[5][slot3[4]]};
				if character2 then
					filterDescendantsInstances2[#filterDescendantsInstances2 + 1] = character2;
				end;
				if v.vehicle then
					filterDescendantsInstances2[#filterDescendantsInstances2 + 1] = v.vehicle;
				end;
				theFilterDescendantsInstances.FilterDescendantsInstances = filterDescendantsInstances2;
			end;
			character2 = theEnabled.targets;
			for k, v2 in callback3(character2) do
				local model2, root2 = v2.model, v2.root;
				if root2.Parent and v2.airborne and callback4(model2, v) then
					k = (root2.Position - v.origin).Magnitude;
					if k <= math.min(theEnabled.distance, v.range) then
						local v3, v4 = slot3[5][slot3[4]]:WorldToViewportPoint(root2.Position);
						if v4 and v3.Z > 0 then
							local hit = theEnabled.visibleOnly and slot14:Raycast(v.origin, root2.Position - v.origin, theFilterDescendantsInstances);
							if if hit then hit.Instance:IsDescendantOf(model2) else not hit then
								local v5 = callback5(v.origin, root2.Position, thePartVelocity.PartVelocity(root2), v.speed, v.gravity, v.range);
								if v5 then
									if v.aimDepth then
										if (v5 - v.muzzle).Magnitude > 1 then
											local unit, n = (v5 - v.muzzle).Unit, v.muzzle - slot3[5][slot3[4]].CFrame.Position;
											local v6 = unit:Dot(n);
											local n2 = v6 * v6 - (n:Dot(n) - v.aimDepth * v.aimDepth);
											v5 = if n2 > 0 then v.muzzle + unit * (math.sqrt(n2) - v6) else v5;
										else
										end;
									else
									end;
								else
								end;
								if v5 then
									local v6, v7 = slot3[5][slot3[4]]:WorldToViewportPoint(v5);
									if v7 and v6.Z > 0 then
										local v8, v9, v10 = convert(model2), vector3.new(v6.X, v6.Y), vector3.new(v3.X, v3.Y);
										local n, tbl = v9 - v10, {v8.ringOutline, v8.ring};
										for k2, v11 in callback3(tbl) do
											v11.Position, v11.Radius = v9, theEnabled.radius;
											v11.Visible = true;
										end;
										v8.ring.Color, v8.line.Color = theEnabled.color, theEnabled.color;
										if theEnabled.line and n.Magnitude > theEnabled.radius + 2 then
											tbl = {v8.lineOutline, v8.line};
											for k2, v11 in callback3(tbl) do
												v11.From, v11.To = v10, v9 - n.Unit * theEnabled.radius;
												v11.Visible = true;
											end;
										end;
									end;
								end;
							end;
						end;
					end;
				end;
			end;
		end;
	end

	local function workers(arg, arg2, env, arg3, arg4)
		local v = env[1];
		return function(arg5, arg6)
			local v2 = arg5.workers[arg6];
			if v2 then
				v2.heartbeat = v.clock();
			end;
		end;
	end

	local function capture(env, arg)
		local callback = env[1];
		local callback2 = env[2];
		local callback3 = env[3];
		local vector3 = env[4];
		local theRequestStreamAroundAsync = env[5];
		local vector32 = env[6];
		local convert = env[7];
		local convert2 = env[8];
		local task = env[9];
		return function()
			callback();
			local v, v2 = callback2();
			if not(v) then
				return "capture point not found";
			end;
			local v3, v4 = callback3();
			if not(v4) then
				return;
			end;
			if (vector3.new(v4.Position.X, 0, v4.Position.Z) - vector3.new(v.X, 0, v.Z)).Magnitude > 10 then
				pcall(theRequestStreamAroundAsync.RequestStreamAroundAsync, theRequestStreamAroundAsync, v, 5);
				v4.CFrame = vector32.new(v + vector3.new(0, 3, 0));
			end;
			v4.AssemblyLinearVelocity = vector3.zero;
			convert("Standing on the capture point (held by " .. convert2(v2 or "nobody") .. ")");
			task.wait(0.5);
		end;
	end

	local function renderStepped(env, arg)
		local theConnection = env[1];
		local slot2 = env[2];
		local theRenderStepped = env[3];
		local slot4 = env[4];
		local callback = env[5];
		local callback2 = env[6];
		return function(arg2)
			if arg2 and not theConnection.connection then
				theConnection.connection = slot2:connect(theRenderStepped.RenderStepped, slot4);
			elseif if arg2 then not arg2 else theConnection.connection then
				theConnection.connection:Disconnect();
				theConnection.connection = nil;
				local entities2 = theConnection.entities;
				for k, v in callback(entities2) do
					for k2, drawing in callback(v.drawings) do
						drawing.visible = false;
						drawing.object.Visible = false;
					end;
					callback2(v, false);
				end;
			end;
		end;
	end

	local function fn40(env, arg, arg2)
		local slot1 = env[1];
		local textLabel = env[2];
		return function(arg3)
			if slot1[5][slot1[4]] ~= arg3 then
				slot1[5][slot1[4]] = arg3;
				textLabel:SetText(arg3);
			end;
		end;
	end

	local function aliveEnabled(env, arg, arg2)
		local theAlive = env[1];
		local player = env[2];
		return function(object)
			local enabled2 = theAlive.alive and object and object.Parent == player.Character and object.Enabled;
			return enabled2;
		end;
	end

	local function entries(env, arg, arg2, arg3)
		local table = env[1];
		local theEntries = env[2];
		return function(arg4, arg5)
			table.insert(theEntries.Entries, 1, {plain = arg4, rich = arg5});
			while true do
				arg4, arg5 = #theEntries.Entries, theEntries.Max;
				if not(arg4 > arg5) then
					break;
				end;
				table.remove(theEntries.Entries);
			end;
			theEntries.Dirty = true;
		end;
	end

	local function sit(arg, arg2, env, arg3, arg4)
		local callback = env[1];
		local slot2 = env[2];
		local instance = env[3];
		local v = env[4];
		local slot5 = env[5];
		local convert = env[6];
		local convert2 = env[7];
		local slot8 = env[8];
		return function()
			local seatPart2 = callback();
			local humanoid2 = seatPart2 and (seatPart2:FindFirstChildOfClass("Humanoid"));
			seatPart2 = humanoid2 and humanoid2.SeatPart;
			if seatPart2 then
				if humanoid2.Sit then
					if type(getgc) ~= "function" then
						if type(filtergc) ~= "function" then
							return nil;
						end;
					end;
				else
					return nil;
				end;
			else
				return nil;
			end;
			if slot2[5][slot2[4]] then
				humanoid2 = rawget(slot2[5][slot2[4]], "vehicle");
				if humanoid2 then
					if humanoid2.Parent then
						if seatPart2:IsDescendantOf(humanoid2) then
							local v2 = slot2[5][slot2[4]];
							return v2;
						end;
					end;
				end;
				slot2[5][slot2[4]] = nil;
			end;
			humanoid2 = instance:FindFirstChildOfClass("PlayerGui");
			if humanoid2 then
				if not(humanoid2:FindFirstChild("TurretGui")) then
					return nil;
				end;
			else
				return nil;
			end;
			if v.clock() - slot5[5][slot5[4]] < 1.5 then
				return nil;
			end;
			slot5[5][slot5[4]] = v.clock();
			local ok, result;
			if type(filtergc) == "function" then
				ok, result = pcall(filtergc, "table", {Keys = {"vehicle", "allSettings", "activeGuns"}}, false);
			else
				ok, result = pcall(getgc, true);
			end;
			if ok then
				if type(result) ~= "table" then
					return nil;
				end;
			else
				return nil;
			end;
			for k, v2 in convert(result) do
				if type(v2) == "table" then
					humanoid2, ok, k = rawget(v2, "vehicle"), rawget(v2, "allSettings"), rawget(v2, "activeGuns");
					if convert2(humanoid2) == "Instance" then
						if humanoid2.Parent then
							if type(ok) == "table" then
								if type(k) == "table" then
									if seatPart2:IsDescendantOf(humanoid2) then
										slot2[5][slot2[4]] = v2;
										slot8[5][slot8[4]] = v.clock();
										return v2;
									end;
								end;
							end;
						end;
					end;
				end;
			end;
			return nil;
		end;
	end

	local function modelCache(env, arg)
		local theWorkspaceRoot = env[1];
		local theModelCache = env[2];
		local callback = env[3];
		local convert = env[4];
		return function(arg2)
			local tbl = theWorkspaceRoot.workspaceRoot();
			local v = tbl and (tbl:FindFirstChild(arg2));
			if not(v) then
				return {};
			end;
			local modelCache2, tbl2 = theModelCache.modelCache and theModelCache.modelCache[arg2];
			if if modelCache2 then modelCache2.folder ~= v else not modelCache2 then
				theModelCache.modelCache = theModelCache.modelCache or {};
				if modelCache2 then
					for k, connection2 in callback(modelCache2.connections) do
						connection2:Disconnect();
					end;
				end;
				tbl2 = {folder = v, items = {}, connections = {}};
				theModelCache.modelCache[arg2] = tbl2;
				local function fn41(object)
					if object:IsA("Model") then
						tbl2.items[object] = true;
					end;
				end;
				tbl2.connections[1] = theModelCache:connect(v.ChildAdded, fn41);
				tbl2.connections[2] = theModelCache:connect(v.ChildRemoved, function(arg3)
					tbl2.items[arg3] = nil;
					theModelCache.failures[arg3] = nil;
				end);
				for k, child in callback(v:GetChildren()) do
					fn41(child);
				end;
			else
				tbl2 = modelCache2;
			end;
			tbl = {};
			for k in convert(tbl2.items) do
				if k.Parent == v then
					tbl[#tbl + 1] = k;
				end;
			end;
			return tbl;
		end;
	end

	local function create(env, arg)
		local task = env[1];
		return function(arg2, arg3, arg4, arg5, ...)
			if not(arg2.alive) then
				local thread = coroutine.create(function()
				end);
				coroutine.close(thread);
				return thread;
			end;
			local v = if type(arg5) == "thread" then arg5 else coroutine.create(function(...)
				local ok, result = xpcall(arg5, debug.traceback, ...);
				arg2.threads[coroutine.running()] = nil;
				if not(ok) then
					if arg2.alive then
						warn("[War Tycoon worker] " .. tostring(result));
					end;
				end;
			end);
			arg2.threads[v] = true;
			if arg3 == "delay" then
				task.delay(arg4, v, ...);
			elseif arg3 == "defer" then
				task.defer(v, ...);
			else
				task.spawn(v, ...);
			end;
			return v;
		end;
	end

	local function types(env, arg, arg2)
		local convert = env[1];
		local callback = env[2];
		local theName = env[3];
		local convert2 = env[4];
		local slot5 = env[5];
		local convert3 = env[6];
		local task = env[7];
		local callback2 = env[8];
		local convert4 = env[9];
		local convert5 = env[10];
		local convert6 = env[11];
		local convert7 = env[12];
		local vector3 = env[13];
		local callback3 = env[14];
		local vector32 = env[15];
		return function(arg3)
			local v = convert(arg3.park);
			if not(v) then
				return;
			end;
			local types2 = type(arg3.types) == "table" and arg3.types or {"Vehicle"};
			local v2 = callback(types2, theName.Name);
			local v3;
			if v2 then
			else
				for k, v4 in convert2(types2) do
					if slot5[v4] then
						local v5, v6 = convert3(v4);
						if v5 then
							v2, v3 = v5, v6;
							break;
						end;
						v2, v3 = v5, v6;
					else
					end;
				end;
				if v2 then
					task.wait(1);
				end;
			end;
			if not(v2) then
				callback2("Cannot supply a target: " .. convert4(v3));
				task.wait(2);
				return;
			end;
			if not(convert5(v2)) then
				if not(convert6(v2)) then
					callback2("Getting into " .. v2.Name);
					return;
				end;
			end;
			if arg3.stay then
				callback2("Target " .. v2.Name .. " waiting where it spawned");
				task.wait(0.3);
				return;
			end;
			v = if convert7(v2) then v + vector3.new(0, 25, 0) else v;
			if (v2:GetPivot().Position - v).Magnitude > 15 then
				callback3(v2, vector32.new(v));
			end;
			callback2("Target " .. v2.Name .. " parked");
			task.wait(0.15);
		end;
	end

	local function fn41(arg, arg2, env, arg3)
		local slot1 = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		return function()
			local n = 1;
			while true do
				if n <= 0 then
					return;
				else
					slot1[5][slot1[4]] = true;
					slot2[5][slot2[4]] = slot2[5][slot2[4]] - slot2[5][slot2[4]] % 2 + 1;
					slot3[5][slot3[4]] = (88411 * slot3[5][slot3[4]] + 129452975) % 268435456;
					slot3[5][slot3[4]], n = (309939 * slot3[5][slot3[4]] + 2209893) % 268435456, 0;
				end;
			end;
		end;
	end

	local function fn42(env)
		local slot1 = env[1];
		return function()
			slot1:queue();
		end;
	end

	local function strafing(arg, arg2, env)
		local theVoided = env[1];
		return function()
			local enabled2 = theVoided.Enabled or theVoided.Voided or theVoided.Strafing or theVoided.Streaming or theVoided.StreamBusy or false;
			return enabled2;
		end;
	end

	local function travelTo(arg, arg2, arg3, env, arg4)
		local callback = env[1];
		local slot2 = env[2];
		local callback2 = env[3];
		local callback3 = env[4];
		local convert = env[5];
		local ctx = env[6];
		local slot7 = env[7];
		local vector3 = env[8];
		local theTravelTo = env[9];
		local getSetting = env[10];
		return function(arg5)
			local prompt = arg5.prompt;
			if prompt == nil then
				return false;
			elseif prompt.Parent == nil then
				return false;
			elseif not(prompt.Enabled) then
				return false;
			end;
			if not(callback(prompt.ActionText or ""):lower():find("repair", 1, true)) then
				return false;
			end;
			local repair2 = slot2:BeginSide("repair");
			if not(repair2) then
				slot2:Abort("repair", true);
				return false;
			end;
			local flag = false;
			local ok, result = pcall(function()
				local v, v2 = callback2();
				local v3 = callback3(prompt.Parent) or callback3(arg5.model);
				if v2 then
					if not v3 then
						return;
					end;
				else
					return;
				end;
				local cFrame2 = v2.CFrame;
				convert("Walking to " .. callback(arg5.model.Name));
				ctx:diagnosticTarget("repair", prompt.Parent, "Repair " .. arg5.model.Name);
				pcall(function()
					slot7:RequestStreamAroundAsync(v3, 3);
				end);
				v2.AssemblyLinearVelocity = vector3.zero;
				if not(theTravelTo.travelTo(v3 + vector3.new(0, 3, 0), {owner = "repair"})) then
					return;
				end;
				slot2:Touch("repair");
				flag = theTravelTo.fire(prompt, "repair", function()
					local broken = arg5.broken;
					return broken == nil or broken.Parent == nil or not broken.Value;
				end);
				local v4, v5 = callback2();
				if v5 == v2 then
					if getSetting("AutoRepairReturn", true) then
						v5.AssemblyLinearVelocity = vector3.zero;
						theTravelTo.travelTo(cFrame2.Position, {owner = "repair", finalCF = cFrame2});
					end;
				end;
			end);
			repair2(false);
			if not(ok) then
				slot2:CycleError("repair", result);
			end;
			return flag;
		end;
	end

	local function resync(env, arg, arg2)
		local player = env[1];
		local v = env[2];
		local instance = env[3];
		local convert = env[4];
		local getSetting = env[5];
		local textLabel = env[6];
		local theCurrentCamera = env[7];
		local callback = env[8];
		local getSetting2 = env[9];
		return function(ctx)
			local character2 = player.Character;
			local tool = character2 and (character2:FindFirstChildOfClass("Tool"));
			if tool ~= ctx.markTool then
				ctx.markTool, ctx.markAt = tool, tool and v.clock() or nil;
			elseif ctx.markAt and v.clock() - ctx.markAt >= 0.5 then
				ctx.markAt = nil;
				local v2, tbl = instance and instance:FindFirstChild(tool.Name), {"Settings", "Animations"};
				for k, v3 in convert(tbl) do
					k = v2 and (v2:FindFirstChild(v3));
					if k then
						if k:IsA("ModuleScript") then
							getSetting(k, "mark");
						end;
					end;
				end;
			end;
			local v2 = tool and ctx:config(tool.Name);
			if ctx.dirty then
				ctx.dirty = false;
				ctx.resync = true;
				ctx:sync();
			end;
			if not(v2) then
				if ctx.equip then
					ctx.equip = nil;
					ctx.resync = true;
				end;
				if ctx.resync then
					ctx.resync = false;
					textLabel:SetText(ctx:describe(nil));
				end;
				return;
			end;
			local equip2, currentCamera2 = ctx.equip, theCurrentCamera.CurrentCamera;
			local v3 = currentCamera2 and currentCamera2:FindFirstChild(tool.Name);
			if not(v3) then
				return;
			end;
			if (if equip2 then equip2.tool ~= tool else not equip2) or equip2.model ~= v3 then
				if not(callback()) then
					if ctx.resync then
						ctx.resync = false;
						textLabel:SetText(ctx:describe(nil));
					end;
					return;
				end;
				equip2 = ctx:capture(character2, tool, v2, v3);
				ctx.equip = equip2;
				ctx.resync = true;
			else
			end;
			if ctx.resync then
				ctx.resync = false;
				ctx:applyLive(equip2, false);
				textLabel:SetText(ctx:describe(equip2));
			end;
			if equip2.ammo then
				if getSetting2("RG_InfAmmo") then
					ctx = equip2.ammo[tool];
					if type(ctx) == "number" then
						if ctx < equip2.mag then
							equip2.ammo[tool] = equip2.mag;
						end;
					end;
				end;
			end;
		end;
	end

	local function revive(arg, arg2, env, arg3)
		local slot1 = env[1];
		return function(arg4)
			if arg4.Name:lower():find("revive") then
				slot1[arg4] = true;
			end;
		end;
	end

	local function findFirstChildValue(arg, env, arg2)
		local instance = env[1];
		return function(object)
			local personalFactionData2, personalFactionData3 = instance:FindFirstChild("PersonalFactionData"), object:FindFirstChild("PersonalFactionData");
			personalFactionData2, personalFactionData3 = personalFactionData2 and (personalFactionData2:FindFirstChild("PersonalFaction")), personalFactionData3 and (personalFactionData3:FindFirstChild("PersonalFaction"));
			if personalFactionData2 then
				if not(personalFactionData3) then
					return false;
				end;
			else
				return false;
			end;
			return personalFactionData2.Value ~= "" and personalFactionData2.Value == personalFactionData3.Value;
		end;
	end

	local function equipAnim(env)
		local slot1 = env[1];
		local slot2 = env[2];
		local convert = env[3];
		return function(object)
			local ok, result = pcall(slot1, object);
			if ok then
				if type(result) ~= "table" then
					return nil;
				end;
			else
				return nil;
			end;
			if type(result.EquipAnim) ~= "function" then
				return false;
			elseif type(result.ReloadAnim) ~= "function" then
				return false;
			end;
			if type(slot2) == "function" then
				result, ok = pcall(slot2, object.Parent.ChildAdded);
				if result then
					if type(ok) ~= "table" then
						return nil;
					end;
				else
					return nil;
				end;
				for k, v in convert(ok) do
					if v.Enabled then
						if type(v.Function) == "function" then
							local ok2, result2 = pcall(getfenv, v.Function);
							if ok2 then
								if type(result2) == "table" then
									if result2.script == object then
										return true;
									end;
								end;
							end;
						end;
					end;
				end;
				return false;
			end;
			return true;
		end;
	end

	local function lockOnTargets(arg, env, arg2, arg3)
		local convert = env[1];
		local convert2 = env[2];
		return function(arg4, arg5)
			if type(arg5) ~= "table" then
				return true;
			end;
			local value2 = rawget(arg5, "allSettings");
			if type(value2) ~= "table" then
				return true;
			end;
			for k, v in convert(value2) do
				if type(v) == "table" then
					if v.LockOnTargets ~= nil then
						return true;
					elseif v.LockOnTime ~= nil then
						return true;
					end;
				end;
				if convert2(k) == "Instance" then
					if k:FindFirstChild("RocketSettings") then
						return true;
					end;
				end;
			end;
			return false;
		end;
	end

	local function client(arg, env)
		local instance = env[1];
		local convert = env[2];
		local slot3 = env[3];
		return function(...)
			local client2, tbl = instance:FindFirstChild("Client"), {"Controllers", "InterfaceController", "Views", "HUD", "Map", ...};
			for k, v in convert(tbl) do
				client2 = client2 and (client2:FindFirstChild(v));
			end;
			if not(client2) then
				return nil;
			end;
			local ok, result = pcall(slot3, client2);
			return ok and type(result) == "table" and result or nil;
		end;
	end

	local function fragment(env2, env, arg, arg2)
		local callback = env[1];
		local v = env[2];
		local convert = env[3];
		local theModels = env[4];
		local callback2 = env[5];
		local vector3 = env[6];
		local vector32 = env[7];
		local task = env[8];
		local convert2 = env[9];
		return function(ctx)
			local v2, v3 = callback();
			if not(v2) then
				return;
			end;
			if v.clock() < (ctx.fragmentCapUntil or 0) then
				ctx:status("fragment", "Daily research cap reached; waiting");
				return;
			end;
			local v4 = convert3(theModels.models("CosmicFragment"));
			local v5, v6;
			for k, v7 in convert(env2:Zm(v4)) do
				k = theModels.pickupPrompt(v7);
				local v8 = k and callback2(k.Parent);
				if v8 then
					if k.Enabled then
						if v7:GetAttribute("Claimed") then
						else
							if v7:GetAttribute("Disabled") then
							else
								if v.clock() >= (ctx.failures[v7] or 0) then
									local magnitude2 = (v3.Position - v8).Magnitude;
									if v5 then
										if magnitude2 < v5 then
											v5, v6 = magnitude2, v7;
										else
										end;
									else
										v5, v6 = magnitude2, v7;
									end;
								else
								end;
							end;
						end;
					else
					end;
				else
				end;
			end;
			if not(v6) then
				ctx:status("fragment", "Waiting for a Cosmic Fragment");
				return;
			end;
			v3 = theModels.pickupPrompt(v6);
			v4 = callback2(v3.Parent);
			ctx:diagnosticTarget("fragment", v6, "Pickup CosmicFragment");
			ctx:status("fragment", "Collecting Cosmic Fragment");
			if not(theModels.travelTo(v4 + vector3.new(0, 3, 0), {owner = "fragment", snap = true, direct = true, loadedTarget = v6})) then
				ctx.failures[v6] = v.clock() + 10;
				ctx:diagnosticFailure("fragment", "Cosmic Fragment travel interrupted");
				return;
			end;
			local generation2, v7 = ctx.generation, ctx:researchPoints();
			local fragment2, n = v.clock(), 0;
			while true do
				local flag = v6.Parent and not v6:GetAttribute("Claimed") and v.clock() - fragment2 < 6;
				if not(flag and (ctx:valid("fragment", v2, generation2))) then
					break;
				end;
				if v.clock() - n >= 0.3 then
					local v8, v9 = callback();
					if v9 then
						v9.CFrame = vector32.new(v4 + vector3.new(0, 2, 0));
						v9.AssemblyLinearVelocity = vector3.zero;
					end;
					pcall(fireproximityprompt, v3);
					n = v.clock();
				else
				end;
				task.wait();
			end;
			if v6.Parent then
				if not(v6:GetAttribute("Claimed")) then
					ctx.failures[v6] = v.clock() + 20;
					ctx:diagnosticFailure("fragment", "Cosmic Fragment pickup not accepted");
					return;
				end;
			end;
			local n2;
			ctx:waitFor(function()
				local flag = ctx:researchPoints();
				n2 = v7 and flag and flag - v7 or nil;
				flag = n2 ~= nil and n2 > 0;
				return flag;
			end, 2, "fragment", function()
				return true;
			end);
			if v7 and (n2 or 0) <= 0 then
				ctx.fragmentEmpty = (ctx.fragmentEmpty or 0) + 1;
				if ctx.fragmentEmpty >= 2 then
					ctx.fragmentEmpty, ctx.fragmentCapUntil = 0, v.clock() + 600;
				end;
			else
				ctx.fragmentEmpty = 0;
			end;
			fragment2 = ctx.jobs.fragment;
			if fragment2 then
				fragment2.count = fragment2.count + 1;
			end;
			ctx:status("fragment", "Collected: " .. (fragment2 and fragment2.count or 1) .. ((n2 or 0) > 0 and " | +" .. convert2(n2) .. " RP" or ""));
		end;
	end

	local function fn43(arg, env, arg2, arg3, arg4)
		local slot1 = env[1];
		return function(arg5, arg6)
			local v = slot1[arg5];
			if v == nil then
				return arg6 == true;
			end;
			return v.Value == true;
		end;
	end

	local function getConnectedParts(env2, env, arg, arg2)
		local convert = env[1];
		local slot2 = env[2];
		local callback = env[3];
		local v = env[4];
		local slot5 = env[5];
		local callback2 = env[6];
		local callback3 = env[7];
		local convert2 = env[8];
		return function(arg3, arg4, arg5)
			if not(arg5) then
				if convert(slot2) then
					callback();
				end;
				return;
			end;
			arg5 = v.clock();
			if arg5 - slot5[5][slot5[4]] >= 1 then
				slot5[5][slot5[4]] = arg5;
				if arg3 then
					local v2 = callback4(arg3:GetDescendants());
					for k, v3 in callback2(env2:Zm(v2)) do
						callback3(v3);
					end;
				end;
				if arg4 then
					local v2 = callback4(arg4:GetConnectedParts(true));
					for k, v3 in callback2(env2:Zm(v2)) do
						callback3(v3);
					end;
				end;
			end;
			for k in convert2(slot2) do
				if k then
					if k.Parent then
						if k.CanCollide then
							k.CanCollide = false;
						end;
					end;
				end;
			end;
		end;
	end

	local function normal(arg, env, arg2)
		local vector3 = env[1];
		local theFilterDescendantsInstances = env[2];
		local slot3 = env[3];
		local slot4 = env[4];
		return function(part, arg3)
			local position2 = part.Position;
			local n = position2 - arg3;
			local magnitude2 = n.Magnitude;
			if magnitude2 < 0.001 then
				return position2, vector3.yAxis;
			end;
			local n2 = n / magnitude2;
			theFilterDescendantsInstances.FilterDescendantsInstances = {part};
			local ok, result = pcall(slot3, slot4, arg3, n2 * (magnitude2 + 50), theFilterDescendantsInstances);
			if ok then
				if result then
					if result.Instance == part then
						return result.Position, result.Normal;
					end;
				end;
			end;
			return position2, -n2;
		end;
	end

	local function log(env, arg)
		local getSetting = env[1];
		local convert = env[2];
		local callback = env[3];
		local math = env[4];
		local slot5 = env[5];
		local table = env[6];
		local task = env[7];
		local slot8 = env[8];
		return function(text2, textColor3)
			if text2 == "" then
				return;
			end;
			if getSetting("HitlogDisplay", "Screen") == "Notification" then
				convert({Title = "Hit", Description = text2, Time = 2});
				return;
			end;
			callback();
			local textLabel = Instance.new("TextLabel");
			textLabel.BackgroundTransparency = 1;
			textLabel.AutomaticSize = Enum.AutomaticSize.X;
			textLabel.Size = UDim2.fromOffset(0, 17);
			textLabel.Font = Enum.Font.GothamMedium;
			textLabel.TextSize = 14;
			textLabel.TextColor3 = textColor3;
			textLabel.TextStrokeTransparency = 0.5;
			textLabel.Text = text2;
			math.order = (math.order or 0) - 1;
			textLabel.LayoutOrder = math.order;
			textLabel.Parent = slot5;
			table.insert(math.log, 1, textLabel);
			while true do
				text2 = #math.log;
				if not(text2 > 8) then
					break;
				end;
				table.remove(math.log):Destroy();
			end;
			task.delay(getSetting("HitlogDuration", 4), function()
				if not(textLabel.Parent) then
					return;
				end;
				slot8:Create(textLabel, TweenInfo.new(0.4), {TextTransparency = 1, TextStrokeTransparency = 1}):Play();
				task.wait(0.4);
				local v = table.find(math.log, textLabel);
				if v then
					table.remove(math.log, v);
				end;
				textLabel:Destroy();
			end);
		end;
	end

	local function out(env)
		local task = env[1];
		local v = env[2];
		return function(ctx, arg)
			if type(ctx) ~= "table" then
				return true, ctx;
			end;
			local flag, flag2, result = false, false;
			task.spawn(function()
				flag2, result = pcall(function()
					return ctx:expect();
				end);
				flag = true;
			end);
			local n = v.clock() + (arg or 8);
			while true do
				arg = not flag and v.clock() < n;
				if not arg then
					break;
				end;
				task.wait(0.05);
			end;
			if not flag then
				return false, "timed out";
			end;
			arg, n = flag2, result;
			return arg, n;
		end;
	end

	local function stand(env, arg)
		local convert = env[1];
		local callback = env[2];
		local callback2 = env[3];
		local vector3 = env[4];
		local vector32 = env[5];
		local getSetting = env[6];
		local task = env[7];
		return function(arg2)
			local v = convert(arg2.stand);
			if not(v) then
				return;
			end;
			callback();
			local v2, v3 = callback2();
			if not(v3) then
				return;
			end;
			v3.CFrame = vector3.new(v);
			v3.AssemblyLinearVelocity = vector32.zero;
			getSetting("Standing on the gun line");
			task.wait(0.1);
		end;
	end

	local function getAttributeChangedSignal(arg, arg2, env, arg3, arg4)
		local slot1 = env[1];
		local slot2 = env[2];
		local callback = env[3];
		local callback2 = env[4];
		local callback3 = env[5];
		return function(arg5)
			if slot1[5][slot1[4]] then
				pcall(function()
					slot1[5][slot1[4]]:Disconnect();
				end);
				slot1[5][slot1[4]] = nil;
			end;
			if not(arg5) then
				return;
			end;
			slot1[5][slot1[4]] = slot2:connect(arg5:GetAttributeChangedSignal("Downed"), function()
				if callback() then
					if callback2() then
						callback3();
					end;
				end;
			end);
		end;
	end

	local function hardVoided(arg, env)
		local theTarget = env[1];
		local textLabel = env[2];
		local textLabel2 = env[3];
		local textLabel3 = env[4];
		local textLabel4 = env[5];
		local textLabel5 = env[6];
		local textLabel6 = env[7];
		local string = env[8];
		local math = env[9];
		local callback = env[10];
		local convert = env[11];
		local textLabel7 = env[12];
		local textLabel8 = env[13];
		local getSetting = env[14];
		local textLabel9 = env[15];
		return function()
			local target2 = theTarget.Target;
			textLabel:SetText("State: " .. theTarget.State);
			if target2 then
				textLabel2:SetText("Target: " .. target2.DisplayName);
				local character2 = target2.Character;
				local humanoid2 = character2 and (character2:FindFirstChildOfClass("Humanoid"));
				if humanoid2 then
					textLabel3:SetText(string.format("Health: %d / %d", math.floor(humanoid2.Health), math.floor(math.max(1, humanoid2.MaxHealth))));
				else
					textLabel3:SetText("Health: -");
				end;
				textLabel4:SetText("Guard: " .. (theTarget.Protection or "None"));
				local v, v2 = callback();
				humanoid2 = character2 and (character2:FindFirstChild("HumanoidRootPart"));
				if v2 then
					if humanoid2 then
						if theTarget.HardVoided then
							textLabel5:SetText("Range: -");
						else
							textLabel5:SetText(string.format("Range: %d studs", math.floor((humanoid2.Position - v2.Position).Magnitude)));
						end;
					else
						textLabel5:SetText("Range: -");
					end;
				else
					textLabel5:SetText("Range: -");
				end;
				if humanoid2 then
					textLabel6:SetText("Intel: Loaded");
				else
					local v3, v4, v5 = convert(target2);
					if v3 then
						character2 = (if v5 then not v5 else "live") or v5 < 1 and "now";
						local str = character2 or math.floor(v5) .. "s ago";
						local v6, position2 = string.format("Intel: %s (%s)", v4, str), theTarget.HardVoided and theTarget.SavedCFrame and theTarget.SavedCFrame.Position or v2 and v2.Position;
						v6 = if position2 then v6 .. string.format(" | %d studs", math.floor((v3 - position2).Magnitude)) else v6;
						textLabel6:SetText(v6);
					else
						textLabel6:SetText("Intel: None");
					end;
				end;
			else
				textLabel2:SetText("Target: None");
				textLabel3:SetText("Health: -");
				textLabel4:SetText("Guard: -");
				textLabel5:SetText("Range: -");
				textLabel6:SetText("Intel: -");
			end;
			textLabel7:SetText(string.format("Shots %d | Hits %d | Kills %d", theTarget.Shots, theTarget.Hits, theTarget.Kills));
			textLabel8:SetText(string.format("Damage: %d", math.floor(theTarget.Damage)));
			if getSetting("TKRampage", false) then
				if theTarget.RampageVictim then
					textLabel9:SetText(string.format("Rampage: %d done | %d left", theTarget.RampageDone, theTarget.RampageLeft));
				else
					textLabel9:SetText(string.format("Rampage: %d done | nobody left", theTarget.RampageDone));
				end;
			else
				textLabel9:SetText("Rampage: Off");
			end;
		end;
	end

	local function ancestryChanged(env, arg, arg2)
		local slot1 = env[1];
		local callback = env[2];
		local callback2 = env[9];
		local callback3 = env[10];
		local task = env[11];
		local convert = env[3];
		local table = env[4];
		local slot5 = env[5];
		local thePromptTriggered = env[6];
		local slot7 = env[7];
		local convert2 = env[8];
		return function(object)
			if slot1[5][slot1[4]] then
				return false;
			end;
			if not object or not object.Parent then
				return false;
			end;
			if callback() then
				return false;
			end;
			slot1[5][slot1[4]] = true;
			local flag, flag2, tbl = false, false, {};
			local function fn44(arg3)
				if flag then
					return;
				end;
				flag = true;
				if arg3 then
					flag2 = true;
				end;
				arg3 = tbl;
				for k, v in convert(arg3) do
					pcall(function()
						v:Disconnect();
					end);
				end;
				tbl = {};
			end;
			pcall(function()
				table.insert(tbl, slot5:connect(thePromptTriggered.PromptTriggered, function(arg3, arg4)
					if arg3 == object then
						if arg4 == slot7 then
							fn44(true);
						end;
					end;
				end));
				table.insert(tbl, slot5:connect(object.AncestryChanged, function()
					if not(object.Parent) then
						fn44(true);
					end;
				end));
			end);
			local n = 0;
			pcall(function()
				n = convert2(object.HoldDuration) or 0;
			end);
			local ok = pcall(function()
				object:InputHoldBegin();
			end);
			if not(ok) then
				fn44(false);
				callback2();
				slot1[5][slot1[4]] = false;
				pcall(function()
					fireproximityprompt(object);
				end);
				return false;
			end;
			ok = callback3() + n + 0.4;
			while true do
				local flag3 = not flag and callback3() < ok;
				if not flag3 then
					break;
				end;
				if not(object.Parent) then
					break;
				end;
				if callback() then
					break;
				end;
				task.wait(0.05);
			end;
			pcall(function()
				object:InputHoldEnd();
			end);
			task.wait(0.05);
			fn44(flag2);
			callback2();
			slot1[5][slot1[4]] = false;
			return flag2;
		end;
	end

	local function worldEnabledDefer(env, arg)
		local slot1 = env[1];
		local theWorldEnabled = env[2];
		local task = env[3];
		local callback = env[4];
		return function()
			if slot1[5][slot1[4]] then
				return;
			elseif theWorldEnabled.WorldEnabled then
				if not(theWorldEnabled.WorldEnabled.Value) then
					return;
				end;
			else
				return;
			end;
			slot1[5][slot1[4]] = true;
			task.defer(function()
				slot1[5][slot1[4]] = false;
				callback();
			end);
		end;
	end

	local function primaryPart(env2, env, arg, arg2)
		local instance = env[1];
		local theTeam = env[2];
		local callback = env[3];
		local convert = env[4];
		local instance2 = env[5];
		return function()
			local tbl, gameSystems, team2 = {}, instance:FindFirstChild("Game Systems"), theTeam.Team;
			local children = gameSystems and gameSystems:GetChildren() or {};
			for k, child in callback(children) do
				if child.Name:match(" Workspace$") then
					gameSystems = convert2(child:GetChildren());
					for k2, v in callback(env2:Zm(gameSystems)) do
						k2 = v:IsA("Model") and convert(v:GetAttribute("Owner") or v:GetAttribute("Team") or "");
						k = k2 and (instance2:FindFirstChild(k2));
						local flag = k2 == theTeam.Name or team2 and (k2 == team2.Name or k and k.Team == team2);
						if k2 then
							if not(flag) then
								local primaryPart2 = v.PrimaryPart or v:FindFirstChild("MainPart") or v:FindFirstChildWhichIsA("BasePart");
								if primaryPart2 then
									tbl[#tbl + 1] = {part = primaryPart2, position = primaryPart2.Position, health = 1000};
								end;
							end;
						end;
					end;
				end;
			end;
			return tbl;
		end;
	end

	local function settings(env, arg)
		local theAlive = env[1];
		local convert = env[2];
		return function(arg2)
			if theAlive.alive then
				if convert(arg2) ~= "Instance" then
					return nil;
				end;
			else
				return nil;
			end;
			local v = theAlive.configs[arg2.Name];
			return v and v.settings or nil;
		end;
	end

	local function mountInfoController(arg, arg2, env)
		local v = env[1];
		local instance = env[2];
		local convert = env[3];
		return function(arg3)
			if arg3.mountInfoController then
				return arg3.mountInfoController;
			end;
			if v.clock() < (arg3.nextMountInfoTry or 0) then
				return nil;
			end;
			arg3.nextMountInfoTry = v.clock() + 2;
			local packages = instance:FindFirstChild("Packages");
			local knit2 = packages and (packages:FindFirstChild("Knit"));
			if not knit2 then
				return nil;
			end;
			local ok, mountInfoController2 = pcall(function()
				local getController2 = convert(knit2).GetController;
				return getController2("MountInfoController");
			end);
			if ok then
				if mountInfoController2 then
					if type(mountInfoController2.GetMountConfigByName) == "function" then
						arg3.mountInfoController = mountInfoController2;
						return mountInfoController2;
					end;
				end;
			end;
		end;
	end

	local function detected(arg, env, arg2, arg3, arg4)
		local player = env[1];
		local convert = env[2];
		local slot3 = env[3];
		local slot4 = env[4];
		local theDetected = env[5];
		local task = env[6];
		local slot7 = env[7];
		return function(arg5)
			if type(arg5) ~= "string" then
				return;
			end;
			if not(arg5:find("Cannot require a non-RobloxScript module from a RobloxScript", 1, true)) then
				if not(arg5:find("Requested module experienced an error while loading", 1, true)) then
					return;
				end;
			end;
			local character2 = player.Character;
			local acsClient = character2 and (character2:FindFirstChild("ACS_Client"));
			if convert(acsClient) then
				if slot3[acsClient] then
					return;
				end;
			else
				return;
			end;
			character2 = acsClient:GetFullName();
			if arg5:find("Cannot require a non-RobloxScript module from a RobloxScript", 1, true) then
				if arg5:find(character2 .. ".FireModuleClient", 1, true) then
					if not(slot4[acsClient]) then
						theDetected.Detected = theDetected.Detected + 1;
					end;
					slot4[acsClient] = true;
				end;
			end;
			if slot4[acsClient] then
				task.delay(0.25, slot7, acsClient);
			end;
		end;
	end

	local function fireGun(env, arg, arg2, arg3)
		local theAlive = env[1];
		local table = env[16];
		local slot2 = env[2];
		local theIsTargeting = env[3];
		local callback = env[4];
		local convert = env[5];
		local convert2 = env[6];
		local callback2 = env[7];
		local theSilentBallistics = env[8];
		local theIntercept = env[9];
		local theSilentLead = env[10];
		local math = env[11];
		local callback3 = env[12];
		local slot13 = env[13];
		local slot14 = env[14];
		local theRecord = env[15];
		return function(arg4)
			if type(arg4) ~= "table" then
				return;
			elseif type(arg4.FireGun) ~= "function" then
				return;
			end;
			local fireGun2 = arg4.FireGun;
			local function fn44(arg5, arg6, object, arg7, arg8, arg9, part, arg10, arg11)
				if theAlive.alive then
					if arg9 ~= slot2 then
						return arg7;
					elseif arg10 ~= nil then
						return arg7;
					elseif arg11 ~= nil then
						return arg7;
					elseif theIsTargeting.Enabled then
						if not(theIsTargeting.IsTargeting) then
							return arg7;
						end;
					else
						return arg7;
					end;
				else
					return arg7;
				end;
				if callback(object) ~= "Instance" then
					return arg7;
				elseif object.Parent then
					if callback(arg8) ~= "Vector3" then
						return arg7;
					elseif callback(arg7) ~= "Vector3" then
						return arg7;
					elseif arg7.Magnitude < 1.0E-6 then
						return arg7;
					end;
				else
					return arg7;
				end;
				part = theIsTargeting.Target;
				if callback(part) ~= "Instance" then
					return arg7;
				elseif not(part.Parent) then
					return arg7;
				end;
				part = convert(part);
				if not(convert2(part)) then
					return arg7;
				end;
				arg10, arg9 = part.Position, type(arg6) == "table" and callback2(arg6.BulletSpeed);
				arg10 = if arg9 then if arg9 > 0 then if arg6.BeamFire then arg10 else if theSilentBallistics.SilentBallistics then if theSilentBallistics.SilentBallistics.Value then theIntercept.Intercept(part, arg10, arg8, arg9, callback2(arg6.BulletDrop) or 0, theSilentLead.SilentLead and theSilentLead.SilentLead.Value or 0) else arg10 else arg10 else arg10 else arg10;
				arg9 = arg10 - arg8;
				if arg9.Magnitude < 1.0E-6 then
					return arg7;
				end;
				part, arg10 = callback(arg5) == "Instance" and arg5.Name == "Mid Turret" and 5 or 30, math.clamp(arg9.Unit:Dot(arg7.Unit), -1, 1);
				if math.deg(math.acos(arg10)) > part then
					return arg7;
				end;
				if not(type(arg6) == "table" and arg6.ignoreVehicle == true) then
					arg10 = RaycastParams.new();
					arg10.FilterType = Enum.RaycastFilterType.Include;
					arg10.FilterDescendantsInstances = {object};
					if callback3(slot13 or slot14, arg8, arg9.Unit * math.min(arg9.Magnitude, 60), arg10) then
						if not(callback3(slot13 or slot14, arg8, arg7.Unit * 60, arg10)) then
							return arg7;
						end;
					end;
				end;
				return arg9.Unit;
			end;
			local function fireGun3(arg5, arg6, arg7, arg8, arg9, arg10, arg11, ...)
				local ok, result = pcall(fn44, arg5, arg6, arg8, arg9, arg10, arg11, ...);
				arg9 = if ok then result else arg9;
				if arg11 == slot2 then
					pcall(theRecord.record, arg9);
				end;
				return fireGun2(arg5, arg6, arg7, arg8, arg9, arg10, arg11, ...);
			end;
			arg4.FireGun = fireGun3;
			table.insert(theAlive.cleanups, function()
				if arg4.FireGun == fireGun3 then
					arg4.FireGun = fireGun2;
				end;
			end);
		end;
	end

	local function streamerMaskESP(arg, arg2, arg3, env, arg4)
		local theEnabled = env[1];
		local getSetting = env[2];
		local convert = env[3];
		return function(arg5)
			local StreamerMaskESP = theEnabled.enabled and getSetting("StreamerMaskESP", true) and convert(arg5) or arg5;
			return StreamerMaskESP;
		end;
	end

	local function handPump()
		return function(arg, arg2, arg3)
			if arg:pendingCash() > 0 then
				return false;
			end;
			return arg:handPump(arg2, arg3);
		end;
	end

	local function damage(arg, arg2, arg3, env, arg4, arg5)
		local convert = env[1];
		local theRocketName = env[2];
		return function(arg6, arg7, arg8)
			local v = convert(arg6);
			if v then
				if not(v.damage > 0) then
					if not(v.radius > 0) then
						return nil;
					end;
				end;
			else
				return nil;
			end;
			local v2, v3 = theRocketName.RocketName(arg6, arg7, v.settings);
			if not(v2) then
				return nil;
			end;
			return {weapon = arg6, vehicle = arg7 or arg6, name = arg6.Name, rocket = v2, guided = v3 == true, score = v.score, radius = v.radius, damage = v.damage, hdm = v.hdm, settings = v.settings, amount = v.amount, owned = arg8};
		end;
	end

	local function cacheCount(env, arg)
		local theCache = env[1];
		local convert = env[2];
		local table = env[3];
		return function(arg2)
			if theCache.cache[arg2] then
				local cache = theCache.cache;
				return cache[arg2];
			end;
			local str, tbl, n = arg2:lower(), {}, 1;
			while n <= #arg2 do
				local v, v2, v3;
				for k, token2 in convert(theCache.tokens) do
					k = n;
					while k <= #arg2 do
						local pos2, v4 = str:find(token2.lower, k, true);
						if not(pos2) then
							break;
						end;
						local str2, str3, boundary = arg2:sub(pos2 - 1, pos2 - 1), arg2:sub(v4 + 1, v4 + 1), token2.boundary;
						local flag, v5 = not boundary;
						if boundary then
							local match = str2:match("[%w_]");
							v5 = if match then not match else not str3:match("[%w_]");
						else
							v5 = flag;
						end;
						if v5 then
							if v then
								if pos2 < v then
									v, v2, v3 = pos2, v4, token2;
								else
								end;
							else
								v, v2, v3 = pos2, v4, token2;
							end;
							break;
						end;
						k = v4 + 1;
					end;
				end;
				if not(v) then
					table.insert(tbl, arg2:sub(n));
					break;
				end;
				table.insert(tbl, arg2:sub(n, v - 1));
				table.insert(tbl, v3.replacement);
				n = v2 + 1;
			end;
			str = table.concat(tbl);
			if theCache.cacheCount == nil then
				theCache.cacheCount = 0;
			end;
			theCache.cacheCount = theCache.cacheCount + 1;
			if theCache.cacheCount > 2000 then
				theCache.cache = {};
				theCache.cacheCount = 0;
			end;
			theCache.cache[arg2] = str;
			return str;
		end;
	end

	local function fn44(arg, arg2, env, arg3)
		local slot1 = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		return function()
			local n = 1;
			while true do
				if n <= 0 then
					return;
				else
					slot1[5][slot1[4]] = true;
					slot2[5][slot2[4]] = slot2[5][slot2[4]] - slot2[5][slot2[4]] % 2 + 1;
					slot3[5][slot3[4]], n = (433735 * slot3[5][slot3[4]] + 22940733) % 268435456, 0;
				end;
			end;
		end;
	end

	local function rep(arg, arg2, arg3, env, arg4, arg5)
		local slot1 = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local slot4 = env[4];
		local slot5 = env[5];
		local getSetting = env[6];
		local slot7 = env[7];
		local index = env[8];
		local slot9 = env[9];
		return function()
			while true do
				if slot1[5][slot1[4]] then
					if slot2[5][slot2[4]] < slot3[5][slot3[4]] then
						slot2[5][slot2[4]] += 1;
					end;
					local v = slot4[5][slot4[4]](slot2[5][slot2[4]] / 5);
					slot7[5][slot7[4]] = slot5[getSetting("P", 30780822482938)] .. slot5[getSetting("\206", 10650770187967)]:rep(v) .. slot5[getSetting("\218", 11767495764687)]:rep(20 - v) .. slot5[getSetting("\18 \11", 17444542037878)] .. slot2[5][slot2[4]] .. slot5[getSetting(" \207\135\147I", 4720313110828)];
				end;
				index(0.03);
				if slot9[5][slot9[4]] then
					break;
				end;
			end;
		end;
	end

	local function fn45(env, arg, arg2, arg3)
		local string = env[1];
		return function(arg4)
			if arg4 >= 1000000000000 then
				local format = string.format;
				return format("%.1fT", arg4 / 1000000000000);
			end;
			if arg4 >= 1000000000 then
				local format = string.format;
				return format("%.1fB", arg4 / 1000000000);
			end;
			if arg4 >= 1000000 then
				local format = string.format;
				return format("%.1fM", arg4 / 1000000);
			end;
			if arg4 >= 1000 then
				local format = string.format;
				return format("%.1fK", arg4 / 1000);
			end;
			local format = string.format;
			return format("%.0f", arg4);
		end;
	end

	local function gameId(env, arg, arg2, arg3, arg4)
		local convert = env[107];
		return function()
			if type(readfile) ~= "function" then
				return nil;
			elseif type(isfile) ~= "function" then
				return nil;
			end;
			local ok, result = pcall(function()
				if not(isfile("Servers.JSON")) then
					return nil;
				end;
				local v = convert(readfile("Servers.JSON"));
				return arg[1]:JSONDecode(env:Zm(v));
			end);
			if ok then
				if type(result) == "table" then
					if result.gameId == game.PlaceId then
						if type(result.data) == "table" then
							return result;
						end;
					end;
				end;
			end;
		end;
	end

	local function animations(arg)
		return function(arg2, arg3)
			if arg3.animations ~= nil then
				return arg3.animations or nil;
			end;
			local animations2 = arg3.config:FindFirstChild("Animations");
			local ok, animations3 = pcall(function()
				local v = animations2 and (arg[1](animations2, true));
				return v;
			end);
			if ok then
				if animations2 then
					if animations3 == nil then
						return nil;
					end;
				end;
			end;
			if ok then
				if type(animations3) ~= "table" then
					arg3.animations = false;
					return nil;
				elseif type(animations3.ReloadAnim) ~= "function" then
					arg3.animations = false;
					return nil;
				end;
			else
				arg3.animations = false;
				return nil;
			end;
			arg3.animations = animations3;
			arg3.instantReload = function(arg4, arg5, arg6)
				local v = arg6 and arg6[5];
				local rocket = v and (v:FindFirstChild("Rocket"));
				if rocket then
					if rocket:IsA("BasePart") then
						rocket.Transparency = 0;
					end;
				end;
				if type(animations3.IdleAnim) == "function" then
					animations3.IdleAnim(arg4, arg5, arg6);
				end;
			end;
			return animations3;
		end;
	end

	local function fn46(arg, env)
		local slot1 = env[1];
		local convert = env[2];
		local math = env[3];
		return function(arg2, value, arg3, arg4)
			local v = slot1[arg2] and convert(slot1[arg2].Value) or value;
			v = if v then if v ~= v then value else v else value;
			value = math.clamp;
			return value(v, arg3, arg4);
		end;
	end

	local function pellets(env, arg)
		local convert = env[1];
		return function(arg2, arg3)
			if not(arg2) then
				return 0;
			end;
			local n = arg2.perBullet * convert(arg3);
			return n * arg2.pellets;
		end;
	end

	local function heldSince(arg, arg2, env, arg3)
		local theHolding = env[1];
		local v = env[2];
		local getSetting = env[3];
		local slot4 = env[4];
		return function()
			if theHolding.Holding then
				return;
			end;
			theHolding.Holding = true;
			theHolding.HeldSince = v.clock();
			local mouse1press = getSetting("mouse1press");
			if type(mouse1press) == "function" then
				pcall(mouse1press);
			else
				pcall(function()
					local VirtualInputManager, mouseLocation = game:GetService("VirtualInputManager"), slot4:GetMouseLocation();
					local x, v2 = mouseLocation.X, game;
					VirtualInputManager:SendMouseButtonEvent(x, mouseLocation.Y, 0, true, v2, 0);
				end);
			end;
		end;
	end

	local function fn47(arg, env, arg2, arg3)
		local slot1 = env[1];
		return function(arg4)
			local v = slot1[arg4];
			return v ~= nil and v.Value == true;
		end;
	end

	local function fn48(env, arg, arg2)
		local convert = env[1];
		local table = env[2];
		return function(object, arg3)
			local tbl = {};
			for k, v in convert(arg3) do
				if v then
					local v2 = object:FindFirstChild(k);
					if v2 then
						table.insert(tbl, v2);
					end;
				end;
			end;
			return tbl;
		end;
	end

	local function fn49(arg, arg2, env, arg3)
		local theRpgBusy = env[1];
		return function()
			theRpgBusy.rpgBusy = false;
		end;
	end

	local function state(env, arg)
		local theStreamBusy = env[1];
		local callback = env[2];
		local callback2 = env[3];
		local callback3 = env[4];
		local callback4 = env[5];
		local slot6 = env[6];
		local callback5 = env[7];
		local callback6 = env[8];
		local getSetting = env[9];
		local convert = env[10];
		local callback7 = env[11];
		local slot12 = env[12];
		local v = env[13];
		local callback8 = env[14];
		local callback9 = env[15];
		local math = env[16];
		local getSetting2 = env[17];
		local callback10 = env[18];
		local callback11 = env[19];
		local callback12 = env[20];
		local convert2 = env[21];
		local convert3 = env[22];
		local getSetting3 = env[23];
		local callback13 = env[24];
		local slot25 = env[25];
		local callback14 = env[26];
		local convert4 = env[27];
		local callback15 = env[28];
		local convert5 = env[29];
		local callback16 = env[30];
		local vector3 = env[31];
		local theLookAt = env[32];
		local callback17 = env[33];
		local callback18 = env[34];
		local convert6 = env[35];
		local callback19 = env[36];
		local callback20 = env[37];
		local convert7 = env[38];
		local convert8 = env[39];
		local callback21 = env[40];
		return function()
			if theStreamBusy.StreamBusy then
				return;
			end;
			local v2, v3, v4 = callback();
			if not(theStreamBusy.Enabled) then
				if theStreamBusy.Streaming then
					callback2(false);
				end;
				if theStreamBusy.Voided then
					callback3();
				end;
				if theStreamBusy.Strafing then
					callback4();
				end;
				if not(slot6[5][slot6[4]]()) then
					if theStreamBusy.CameraBound then
						callback5();
					end;
					theStreamBusy.State = "Off";
				end;
				theStreamBusy.Protection = nil;
				return;
			end;
			local v5, v6, v7 = callback6();
			if getSetting("TKRampage", false) then
				local position2 = theStreamBusy.HardVoided and theStreamBusy.SavedCFrame and theStreamBusy.SavedCFrame.Position or v3 and v3.Position;
				convert(position2);
				v5, v6, v7 = callback6();
			else
				if theStreamBusy.RampageVictim then
					callback7();
				end;
			end;
			if not(v5) then
				theStreamBusy.State = "No Target";
				theStreamBusy.Part = nil;
				theStreamBusy.Protection = nil;
				theStreamBusy.Engaged = nil;
				if theStreamBusy.Streaming then
					callback2(false);
				end;
				if theStreamBusy.Voided then
					callback3();
				end;
				if theStreamBusy.Strafing then
					callback4();
				end;
				if theStreamBusy.CameraBound then
					callback5();
				end;
				return;
			end;
			if slot12:isPlayerLoading(v5, v6) then
				theStreamBusy.State = "Target Loading";
				theStreamBusy.Part = nil;
				theStreamBusy.Protection = "Loading";
				theStreamBusy.Engaged = nil;
				theStreamBusy.GuardSeen = "Loading";
				theStreamBusy.GuardAt = v.clock();
				if theStreamBusy.Streaming then
					callback2(false);
				end;
				if theStreamBusy.Strafing then
					callback4();
				end;
				if theStreamBusy.CameraBound then
					callback5();
				end;
				callback8(v3);
				return;
			end;
			if getSetting("TKPlayerSpectate", false) or getSetting("TKSpectate", true) then
				if not(theStreamBusy.CameraBound) then
					callback9();
				end;
			elseif theStreamBusy.CameraBound then
				callback5();
			end;
			local humanoidRootPart2 = v6 and (v6:FindFirstChild("HumanoidRootPart"));
			if not(v6 and v7 and humanoidRootPart2) then
				theStreamBusy.Part = nil;
				theStreamBusy.Protection = nil;
				if theStreamBusy.Strafing then
					callback4();
				end;
				local position2, flag = theStreamBusy.HardVoided and theStreamBusy.SavedCFrame and theStreamBusy.SavedCFrame.Position or v3 and v3.Position, theStreamBusy.GuardSeen ~= nil and v.clock() - theStreamBusy.GuardAt < math.max(1, getSetting2("TKStreamGuard", 15));
				if not(flag) then
					if callback10(v5, position2) then
						if callback11(v5, v3) then
							return;
						end;
					end;
				end;
				if theStreamBusy.Streaming then
					callback2(false);
				end;
				theStreamBusy.State = "Respawning";
				callback8(v3);
				return;
			end;
			if theStreamBusy.Streaming then
				callback2(true);
			end;
			callback12(v5, v6);
			if getSetting("TKStreamKeep", true) then
				convert2(humanoidRootPart2);
			end;
			if v7.Health <= 0 then
				convert3(v5);
				theStreamBusy.State = "Target Down";
				theStreamBusy.Part = nil;
				theStreamBusy.Protection = nil;
				if theStreamBusy.Strafing then
					callback4();
				end;
				if theStreamBusy.Engaged == v5 then
					theStreamBusy.Engaged = nil;
					theStreamBusy.Kills = theStreamBusy.Kills + 1;
					if getSetting("TKNotifyKill", true) then
						getSetting3("Target eliminated", v5.DisplayName .. " (@" .. v5.Name .. ")", 3);
					end;
				end;
				humanoidRootPart2 = getSetting("TKRampage", false);
				if (if humanoidRootPart2 then not humanoidRootPart2 else getSetting("TKAutoNext", false)) and v.clock() - theStreamBusy.LastNext > 0.5 then
					theStreamBusy.LastNext = v.clock();
					local v8 = callback13();
					if v8 then
						slot25:SetValue(v8.Name);
					elseif getSetting("TKAutoDeselect", false) then
						slot25:ClearSelection();
					end;
				elseif humanoidRootPart2 then
				elseif getSetting("TKAutoDeselect", false) then
					slot25:ClearSelection();
				end;
				callback8(v3);
				return;
			end;
			humanoidRootPart2 = callback14(v5, v6, v7);
			theStreamBusy.Protection = humanoidRootPart2;
			theStreamBusy.Part = convert4(v6);
			theStreamBusy.GuardSeen = humanoidRootPart2;
			theStreamBusy.GuardAt = v.clock();
			if not(v3 and v4 and v4.Health > 0) then
				theStreamBusy.State = "Local Dead";
				if theStreamBusy.Strafing then
					callback4();
				end;
				return;
			end;
			if humanoidRootPart2 == "Base Shield" and callback15() then
				local humanoidRootPart3 = v6:FindFirstChild("HumanoidRootPart");
				local v8 = humanoidRootPart3 and convert5(humanoidRootPart3.Position);
				if not(theStreamBusy.ShieldMode) then
					theStreamBusy.ShieldMode = true;
					callback16();
				end;
				if theStreamBusy.Voided then
					callback3();
				end;
				if v8 and not v4.SeatPart then
					if theStreamBusy.ShieldDome ~= v8 or not theStreamBusy.ShieldSpot then
						local n = vector3.new(v3.Position.X - v8.Position.X, 0, v3.Position.Z - v8.Position.Z);
						local unit, n2 = n.Magnitude > 1 and n.Unit or vector3.new(1, 0, 0), math.max(v8.Size.X, v8.Size.Z) * 0.5;
						n = v8.Position + unit * (n2 - 5) + vector3.new(0, 8, 0);
						theStreamBusy.ShieldDome = v8;
						theStreamBusy.ShieldSpot = theLookAt.lookAt(n + unit * 40 + vector3.new(0, 10, 0), n);
					end;
					if not(theStreamBusy.OriginCFrame) then
						theStreamBusy.OriginCFrame = v3.CFrame;
					end;
					theStreamBusy.Strafing = true;
					v3.CFrame = theStreamBusy.ShieldSpot;
					v3.AssemblyLinearVelocity = vector3.zero;
					if v4:GetState() == Enum.HumanoidStateType.Swimming then
						v4:ChangeState(Enum.HumanoidStateType.Freefall);
					end;
				elseif theStreamBusy.Strafing then
					theStreamBusy.ShieldSpot = nil;
					callback4();
				end;
				local v9, v10, v11, v12 = callback17();
				if not(v9) then
					theStreamBusy.State = v12 or "No Weapon";
					return;
				end;
				local v13, v14, v15 = callback18(v10);
				local n, v16 = 60 / (v15 * math.clamp(getSetting2("TKShieldSpeed", 400), 100, 2000) / 100), v.clock();
				v15, v12 = math.min(12, math.floor((v16 - theStreamBusy.LastShot) / n)), convert6(v8);
				theStreamBusy.State = "Breaking Shield" .. (v12 and " " .. math.floor(v12) or "");
				if v15 < 1 then
					return;
				end;
				theStreamBusy.LastShot = v16;
				for i = 1, v15, 1 do
					if not(callback19(v9, v10, v11, v8, humanoidRootPart3.Position)) then
						theStreamBusy.State = "Shield Rejected";
						break;
					end;
				end;
				return;
			end;
			if theStreamBusy.ShieldMode then
				theStreamBusy.ShieldMode = false;
				theStreamBusy.ShieldSpot = nil;
				callback16();
			end;
			if humanoidRootPart2 then
				theStreamBusy.State = "Void: " .. humanoidRootPart2;
				if theStreamBusy.Strafing then
					callback4();
				end;
				theStreamBusy.Voided = callback20(v3);
				return;
			end;
			if theStreamBusy.Voided then
				if not(getSetting("TKVoidWhileKilling", false)) then
					callback3();
				end;
			end;
			local TKMaxDistance, magnitude2 = getSetting2("TKMaxDistance", 0), theStreamBusy.Part and (theStreamBusy.Part.Position - v3.Position).Magnitude or 0;
			if TKMaxDistance > 0 then
				if magnitude2 > TKMaxDistance then
					theStreamBusy.State = "Out Of Range";
					if theStreamBusy.Strafing then
						callback4();
					end;
					return;
				end;
			end;
			local v8, v9, v10, v11 = callback17();
			if not(v8) then
				theStreamBusy.State = v11 or "No Weapon";
				if theStreamBusy.Strafing then
					callback4();
				end;
				return;
			end;
			if getSetting("TKStrafe", true) and not v4.SeatPart and theStreamBusy.Part then
				if not(theStreamBusy.OriginCFrame) then
					theStreamBusy.OriginCFrame = v3.CFrame;
				end;
				theStreamBusy.Strafing = true;
				v3.CFrame = convert7(theStreamBusy.Part.Position);
				v3.AssemblyLinearVelocity = vector3.zero;
				convert8(theStreamBusy.Part);
			elseif theStreamBusy.Strafing then
				callback4();
			end;
			magnitude2, humanoidRootPart2, v4 = callback18(v9);
			TKMaxDistance = math.clamp(getSetting2("TKFireSpeed", 100), 10, 400) / 100;
			local n, v12 = 60 / v4 / TKMaxDistance + math.max(0, getSetting2("TKFireDelay", 0)), v.clock();
			if v12 - theStreamBusy.LastShot < n then
				theStreamBusy.State = "Engaging";
				if getSetting("TKVoidWhileKilling", false) then
					theStreamBusy.Voided = callback20(v3);
				end;
				return;
			end;
			theStreamBusy.LastShot = v12;
			n = callback21(v8, v9, v10, theStreamBusy.Part, v7);
			if n then
				theStreamBusy.Engaged = v5;
			end;
			theStreamBusy.State = n and "Engaging" or "Rejected";
			if getSetting("TKVoidWhileKilling", false) then
				theStreamBusy.Voided = callback20(v3);
			end;
		end;
	end

	local function autoPressTutorialButtons(env, arg)
		local theAlive = env[1];
		local getSetting = env[2];
		local slot3 = env[3];
		local slot4 = env[4];
		local task = env[5];
		return function()
			while theAlive.alive do
				if getSetting("AutoSkipTutorials") then
					pcall(slot3);
				end;
				if getSetting("AutoPressTutorialButtons") then
					pcall(slot4);
				end;
				task.wait(0.5);
			end;
		end;
	end
end

do
	local function fn50(arg, arg2, env)
		local convert = env[1];
		local slot2 = env[2];
		return function(arg3, arg4)
			if type(arg3) ~= "table" then
				return false;
			elseif type(arg4) ~= "table" then
				return false;
			end;
			local flag = false;
			for k, v in convert(slot2) do
				k = arg4[v];
				if k ~= nil then
					if arg3[v] ~= k then
						arg3[v] = k;
						flag = true;
					else
					end;
				else
				end;
			end;
			return flag;
		end;
	end

	local function originCFrame(arg, arg2, env)
		local theStreaming = env[1];
		local table = env[2];
		local slot3 = env[3];
		local thePlayer = env[4];
		local getSetting = env[5];
		local callback = env[6];
		local vector3 = env[7];
		return function(arg3)
			if not(theStreaming.Streaming) then
				return;
			end;
			theStreaming.Streaming = false;
			theStreaming.StreamRound = 0;
			theStreaming.StreamPlace = nil;
			theStreaming.StreamHold = nil;
			table.clear(slot3);
			thePlayer.Player = nil;
			local streamOrigin = theStreaming.StreamOrigin;
			theStreaming.StreamOrigin = nil;
			if not(streamOrigin) then
				return;
			end;
			if arg3 then
				if not(theStreaming.OriginCFrame) then
					theStreaming.OriginCFrame = streamOrigin;
				end;
				return;
			end;
			if getSetting("TKStreamReturn", true) then
				local v, v2 = callback();
				if v2 then
					v2.CFrame = streamOrigin;
					v2.AssemblyLinearVelocity = vector3.zero;
				end;
			end;
		end;
	end

	local function aimLock(arg, arg2, env)
		local theAimLock = env[1];
		return function()
			local aimLock2 = theAimLock.aimLock;
			theAimLock.aimLock = nil;
			if aimLock2 then
				if type(aimLock2.controller.overrideAim) == "table" then
					aimLock2.controller.overrideAim[aimLock2.gun] = nil;
				end;
			end;
		end;
	end

	local function bottombar(arg, arg2, env)
		local instance = env[1];
		local convert = env[2];
		return function()
			local playerGui = instance:FindFirstChildOfClass("PlayerGui");
			if not(playerGui) then
				return nil;
			end;
			local tbl = {"UI", "Container", "Screen", "DeathScreen", "Bottombar", "Respawn", "Button"};
			for k, v in convert(tbl) do
				playerGui = playerGui:FindFirstChild(v);
				if not(playerGui) then
					return nil;
				end;
			end;
			return playerGui;
		end;
	end

	local function attempt(arg, env, arg2, arg3, arg4)
		local theSide = env[1];
		return function(arg5, lastJob, target2, kind2, attempt2)
			lastJob = lastJob or theSide.side or "cash";
			local tbl = arg5.diagnostics.jobs[lastJob] or {};
			arg5.diagnostics.jobs[lastJob] = tbl;
			tbl.target, tbl.kind = target2, kind2 or "Travel";
			tbl.attempt = attempt2;
			arg5.diagnostics.lastJob = lastJob;
		end;
	end

	local function pausedUntil(arg, arg2, env, arg3)
		local thePausedUntil = env[1];
		local math = env[2];
		local v = env[3];
		return function(arg4)
			thePausedUntil.PausedUntil = math.max(thePausedUntil.PausedUntil, v.clock() + (arg4 or 1));
		end;
	end

	local function fn51(env)
		local theStatus = env[1];
		local callback = env[2];
		local slot3 = env[3];
		return function(status)
			theStatus.status = status;
			callback(slot3, "Status: " .. status);
		end;
	end

	local function thread(arg, env, arg2)
		local callback = env[1];
		local v = env[2];
		local task = env[3];
		local slot4 = env[4];
		local callback2 = env[5];
		return function(arg3)
			local probes = arg3.probes;
			for k, probe in callback(probes) do
				if coroutine.status(k) == "dead" then
					arg3.probes[k] = nil;
				elseif v.clock() - probe.started > 30 then
					arg3.probes[k] = nil;
					arg3.probeRetryAt[probe.name] = v.clock() + 30;
					arg3.selectionCache = nil;
					pcall(task.cancel, k);
				end;
			end;
			probes = arg3.workers;
			for k, probe in callback(probes) do
				if probe.thread then
					if coroutine.status(probe.thread) ~= "dead" then
						if probe.timeout then
							if v.clock() - probe.heartbeat > probe.timeout then
								slot4:Abort(k);
								pcall(task.cancel, probe.thread);
								probe.retryAt = v.clock() + 2;
							end;
						end;
					end;
				end;
				local alive2, v2 = arg3.alive and probe.enabled() and callback2();
				if alive2 then
					local thread2 = probe.thread;
					v2 = if thread2 then coroutine.status(probe.thread) == "dead" else not thread2;
				else
					v2 = alive2;
				end;
				if v2 then
					if v.clock() >= probe.retryAt then
						probe.heartbeat = v.clock();
						probe.retryAt = v.clock() + 2;
						probe.thread = task.spawn(function()
							local ok, result = xpcall(probe.run, debug.traceback);
							probe.retryAt = v.clock() + 2;
							if not(ok) then
								if arg3.alive then
									slot4:Abort(k);
									if probe.onError then
										pcall(probe.onError, result);
									end;
								end;
							end;
						end);
					end;
				end;
			end;
		end;
	end

	local function revision(arg, arg2, env, arg3)
		local task = env[1];
		return function(arg4, arg5)
			if arg5 then
				arg4.revision = arg4.revision + 1;
			end;
			if arg4.pending then
				return;
			elseif not(arg4.alive) then
				return;
			end;
			arg4.pending = true;
			task.delay(0.1, function()
				arg4.pending = false;
				if arg4.alive then
					arg4:sync();
				end;
			end);
		end;
	end

	local function hintSource(arg, arg2, arg3, env, arg4, arg5, arg6)
		local v = env[1];
		local slot2 = env[2];
		local getSetting = env[3];
		local callback = env[4];
		local math = env[5];
		local getSetting2 = env[6];
		return function(arg7)
			local v2, v3, TKStreamVehicles = v.clock(), slot2[arg7], getSetting("TKStreamVehicles", true) and callback()[arg7.Name] or nil;
			local position2, huge2, v4 = TKStreamVehicles and TKStreamVehicles.Model.Parent and TKStreamVehicles.Model:GetPivot().Position or nil, v3 and v3.Hint and v2 - v3.HintAt or math.huge, math.max(5, getSetting2("TKStreamMemory", 180));
			if position2 then
				if TKStreamVehicles.Rank == 1 then
					if huge2 > 3 then
						return position2, TKStreamVehicles.Model.Name, nil;
					elseif (v3.Hint - position2).Magnitude < 150 then
						return position2, TKStreamVehicles.Model.Name, nil;
					end;
				end;
			end;
			if huge2 < v4 then
				return v3.Hint, v3.HintSource == "Seen" and "Last Seen" or v3.HintSource, huge2;
			end;
			if position2 then
				return position2, "Owns " .. TKStreamVehicles.Model.Name, nil;
			end;
			return nil;
		end;
	end

	local function camoBusy(env2, arg, env)
		local theCamoBusy = env[1];
		local textLabel = env[6];
		local convert3 = env[14];
		local v = env[15];
		local theAlive = env[2];
		local theUnloaded = env[3];
		local theAutoFreeCamoSpins = env[4];
		local instance = env[5];
		local getSetting = env[7];
		local convert = env[8];
		local theMatch = env[9];
		local convert2 = env[10];
		local callback = env[11];
		local getSetting2 = env[12];
		local task = env[13];
		return function(arg2)
			if theCamoBusy.camoBusy then
				return;
			end;
			theCamoBusy.camoBusy = true;
			local function fn52()
				local value2 = theAlive.alive and not theUnloaded.Unloaded and (arg2 or theAutoFreeCamoSpins.AutoFreeCamoSpins and theAutoFreeCamoSpins.AutoFreeCamoSpins.Value);
				return value2;
			end;
			local ok, result = pcall(function()
				local camoGifts = instance:FindFirstChild("CamoGifts");
				if not(camoGifts) then
					textLabel:SetText("Free Camo Spins: None");
					return;
				end;
				local SkinService = getSetting("SkinService");
				local camoCaseSpin, str, n, n2 = SkinService and (SkinService:FindFirstChild("CamoCaseSpin")), convert4(camoGifts:GetAttributes()), 0, 0;
				for k, v2 in convert(env2:Zm(str)) do
					SkinService, camoGifts = theMatch.match(k, "^(.+)_(%d+)$");
					camoGifts = convert2(camoGifts);
					if SkinService then
						if camoGifts then
							if type(v2) == "number" then
								if v2 > 0 then
									k = n + v2;
									if fn52() then
										if camoCaseSpin then
											local v3, v4 = callback(camoCaseSpin, fn52, SkinService, camoGifts);
											if v3 then
												if v4 then
													local n3 = n2 + 1;
													getSetting2("Camo Case", "Used free " .. SkinService .. " x" .. camoGifts, 4, nil, "success");
													n2 = n3;
												else
												end;
											else
											end;
											task.wait(2);
										else
										end;
									else
									end;
									n = k;
								else
								end;
							else
							end;
						else
						end;
					else
					end;
				end;
				str = n2 > 0 and "Free Camo Spins: Used " .. n2 or (n > 0 and "Free Camo Spins: Retrying" or "Free Camo Spins: None");
				textLabel:SetText(str);
			end);
			if not(ok) then
				textLabel:SetText("Free Camo Spins: Error");
				warn("[Rewards/camo] " .. convert3(result));
			end;
			theCamoBusy.nextCamo = v.clock() + 20;
			theCamoBusy.camoBusy = false;
		end;
	end

	local function font(env, arg, arg2)
		local string = env[1];
		return function(arg3, arg4)
			local format = string.format;
			return format("<font color=\"%s\">%s</font>", arg3, arg4);
		end;
	end

	local function upvalue(arg, arg2, env, arg3, arg4)
		local getSetting = env[1];
		local math = env[2];
		local getSetting2 = env[3];
		local convert = env[4];
		return function(arg5, arg6, arg7)
			if arg6 then
				if not(arg6.layout) then
					return;
				end;
			else
				return;
			end;
			local stock = arg6.stock;
			local v21, v22 = stock.v21, stock.v22;
			if arg7 then
			else
				if getSetting("RG_RapidFire") then
					local v = math.min(stock.v21, 60 / getSetting2("RG_RPM", 1200, 100, 3600));
					local v2 = math.min(stock.v22, v);
					v21, v22 = v, v2;
				else
				end;
			end;
			arg5:upvalue(arg6, "v21", v21);
			arg5:upvalue(arg6, "v22", v22);
			local flag = not arg7;
			local n, tbl = (if arg7 then flag else getSetting("RG_NoRecoil")) and getSetting2("RG_RecoilPct", 0, 0, 100) / 100 or 1, {"v17", "v18", "VP", "HP", "DP"};
			for k, v in convert(tbl) do
				arg5:upvalue(arg6, v, stock[v] * n);
			end;
			tbl = (if arg7 then flag else getSetting("RG_NoSpread")) and getSetting2("RG_SpreadPct", 0, 0, 100) / 100 or 1;
			arg5:upvalue(arg6, "v20", stock.v20 * tbl);
			arg6.interval = v21;
		end;
	end

	local function autoStealOnSpawn(env)
		local getSetting = env[1];
		local task = env[2];
		local theAlive = env[3];
		local convert = env[4];
		local getSetting2 = env[5];
		return function()
			if not(getSetting("AutoStealOnSpawn")) then
				return;
			end;
			task.wait(2);
			if theAlive.alive then
				convert(getSetting2("WeaponStealerList"));
			end;
		end;
	end

	local function ragebot(arg, arg2, env, arg3, arg4)
		local textLabel = env[1];
		local textLabel2 = env[2];
		return function(status)
			textLabel:SetText("Status: " .. status);
			textLabel2.Text = "Ragebot \226\128\162 " .. status;
		end;
	end

	local function fn52(env, arg)
		local slot1 = env[1];
		local callback = env[2];
		return function()
			local flag = type(slot1) == "function" and callback() ~= nil;
			return flag;
		end;
	end

	local function classOf(env, arg)
		local theAlive = env[1];
		local theAlive2 = env[2];
		local getSetting = env[3];
		local convert = env[4];
		local task = env[5];
		return function()
			while true do
				local alive2 = theAlive.alive and theAlive2.alive;
				if not alive2 then
					break;
				end;
				local ok, result = pcall(function()
					theAlive:setVehicle(theAlive:seatedVehicle());
					if theAlive:refreshDrivingConfig() then
						theAlive:queue();
					elseif getSetting("Dyno_Enable") then
						theAlive:queue();
					end;
				end);
				if not(ok) then
					warn("[Vehicle tuning] " .. convert(result));
				end;
				result = theAlive:classOf(theAlive.vehicle);
				task.wait((result == "Plane" or result == "UAV") and getSetting("Dyno_Enable") and 0.1 or 0.5);
			end;
		end;
	end

	local function score(env, arg, arg2)
		local callback = env[1];
		local theVehicleLaunchers = env[2];
		local table = env[3];
		return function(arg3)
			local tbl = {};
			if arg3 ~= "Own Launcher" then
				local vehicleLaunchers = theVehicleLaunchers.VehicleLaunchers;
				for k, v in callback(vehicleLaunchers()) do
					tbl[#tbl + 1] = v;
				end;
			end;
			if arg3 ~= "Vehicle Turret" then
				local ownedLaunchers = theVehicleLaunchers.OwnedLaunchers;
				for k, v in callback(ownedLaunchers()) do
					tbl[#tbl + 1] = v;
				end;
			end;
			table.sort(tbl, function(arg4, arg5)
				return arg4.score > arg5.score;
			end);
			return tbl;
		end;
	end

	local function magnitudeNew(arg, env, arg2)
		local vector3 = env[1];
		return function(arg3, arg4, arg5, arg6)
			local n, n2, n3 = arg3 * arg4, 16, 0;
			for i = 0, n2, 1 do
				arg4 = (i == 0 or i == n2) and 1 or (i % 2 == 0 and 2 or 4);
				n3 += arg4 * (n - vector3.new(0, arg5 * arg6 * i / n2, 0)).Magnitude;
			end;
			return n3 * arg6 / 48;
		end;
	end

	local function seenAt(env, arg, arg2)
		local slot1 = env[1];
		local convert = env[2];
		local v = env[3];
		local getSetting = env[4];
		return function(arg3, object)
			if slot1:isPlayerLoading(arg3, object) then
				return nil;
			end;
			local humanoidRootPart2 = object and (object:FindFirstChild("HumanoidRootPart"));
			if not(humanoidRootPart2) then
				return nil;
			end;
			object = convert(arg3);
			object.Seen = humanoidRootPart2.Position;
			object.SeenAt = v.clock();
			getSetting(arg3, humanoidRootPart2.Position, "Seen");
			return humanoidRootPart2;
		end;
	end

	local function parentName(arg, env, arg2)
		local slot1 = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		return function(arg3)
			local v = arg3;
			while true do
				arg3 = v and v ~= slot1 and v ~= slot2;
				if not arg3 then
					break;
				end;
				local parent2 = v.Parent;
				if v:IsA("Model") then
					if parent2 then
						if slot3[parent2.Name] then
							if parent2.Parent then
								if parent2.Parent.Name == "Game Systems" then
									return v;
								end;
							end;
						end;
					end;
				end;
				v = parent2;
			end;
		end;
	end

	local function parentFindFirstChild(arg, arg2, env, arg3)
		local instance = env[1];
		return function(arg4)
			local gameSystems, parent2 = instance:FindFirstChild("Game Systems"), arg4;
			while gameSystems and parent2 and parent2.Parent do
				if parent2.Parent.Parent == gameSystems then
					return parent2;
				end;
				parent2 = parent2.Parent;
			end;
			return nil;
		end;
	end

	local function teamOwner(env, arg)
		local theOwner = env[1];
		local theTeam = env[2];
		return function(arg2)
			local v = theOwner.owner(arg2);
			if v then
				if v == theTeam then
					return false;
				end;
			else
				return false;
			end;
			arg2 = theTeam.Team and v.Team == theTeam.Team;
			return not arg2;
		end;
	end

	local function frame(arg, arg2, env, arg3)
		local convert = env[1];
		local theFrame = env[2];
		return function(arg4)
			local drawings2 = arg4.drawings;
			for k, v in convert(drawings2) do
				if v.visible then
					if v.frame ~= theFrame.frame then
						v.visible = false;
						v.object.Visible = false;
					end;
				end;
			end;
		end;
	end

	local function drone(arg, env, arg2)
		local theIsHolding = env[1];
		local theCarryOwner = env[2];
		local textLabel = env[3];
		return function()
			if theIsHolding.isHolding("Drone") then
				theCarryOwner.carryOwner.Drone = "quest";
				return theCarryOwner:deposit("quest", "Drone");
			end;
			if theIsHolding.heldJob() then
				textLabel:SetText("Quest Status: Waiting for the carried item to be delivered");
				return false;
			end;
			if not(theIsHolding.controller()) then
				textLabel:SetText("Quest Status: Waiting for collectible inventory");
				return false;
			end;
			local drone2 = theCarryOwner:nearestCollectible("drone");
			if not(drone2) then
				textLabel:SetText("Quest Status: Waiting for a crashed drone");
				return false;
			end;
			textLabel:SetText("Quest Status: Collecting a crashed drone");
			local quest2 = theCarryOwner:pickup("quest", "Drone", drone2) and theCarryOwner:deposit("quest", "Drone");
			return quest2;
		end;
	end

	local function fn53(env, arg, arg2)
		local theCurrentCamera = env[1];
		local slot2 = env[2];
		return function()
			slot2[5][slot2[4]] = theCurrentCamera.CurrentCamera;
		end;
	end

	local function collision()
		return function(arg)
			local name2 = arg.Name;
			if name2 == "RShieldArmor" then
				return false;
			elseif name2 == "Collision" then
				return false;
			end;
			if name2 == "Ignorable" then
				return true;
			end;
			return arg.CanCollide == false and arg.Transparency == 1 and arg.Material ~= Enum.Material.ForceField;
		end;
	end

	local function remoteEvent(arg, env, arg2, arg3)
		local instance = env[1];
		return function()
			local remotes = instance:FindFirstChild("Remotes");
			local repairObject = remotes and (remotes:FindFirstChild("RepairObject"));
			if repairObject then
				if repairObject:IsA("RemoteEvent") then
					return repairObject;
				end;
			end;
			return nil;
		end;
	end

	local function fn54(arg, env, arg2, arg3)
		local slot1 = env[1];
		local slot2 = env[2];
		return function()
			if slot1[5][slot1[4]] then
				pcall(slot2);
			end;
		end;
	end

	local function fn55(arg)
		return function(arg2, arg3)
			if type(arg2) ~= "table" then
				return false;
			elseif type(arg3) ~= "table" then
				return false;
			elseif#arg2 ~= #arg3 then
				return false;
			end;
			for i = 1, #arg2, 1 do
				if arg2[i] ~= arg3[i] then
					return false;
				end;
			end;
			return true;
		end;
	end

	local function lockAdded(env, arg)
		local callback = env[1];
		local callback2 = env[2];
		local table = env[3];
		return function(arg2)
			local locks = arg2.locks or {};
			for k, lock in callback(locks) do
				k = rawget(lock, "settings");
				local lockOnTime2 = type(k) == "table" and arg2.lockStock[k];
				if lockOnTime2 ~= nil then
					if type(k) == "table" then
						k.LockOnTime = lockOnTime2 or nil;
					end;
				end;
				lockOnTime2, k = rawget(lock, "TargetList"), arg2.lockAdded[lock];
				if type(lockOnTime2) == "table" and k then
					for k2 in callback2(k) do
						local v = table.find(lockOnTime2, k2);
						if v then
							table.remove(lockOnTime2, v);
						end;
					end;
				end;
				arg2.lockAdded[lock] = nil;
			end;
			locks = arg2.targetLists or {};
			for k, lock in callback(locks) do
				k = arg2.targetListAdded[lock] or {};
				for k2 in callback2(k) do
					local v = table.find(lock, k2);
					if v then
						table.remove(lock, v);
					end;
				end;
				arg2.targetListAdded[lock] = nil;
			end;
		end;
	end

	local function autoCaptureRecapture(env, arg)
		local theAutoCaptureEnabled = env[1];
		local slot2 = env[2];
		local textLabel = env[3];
		local task = env[4];
		local slot5 = env[5];
		local getSetting = env[7];
		local theAutoCaptureReturn = env[8];
		local callback = env[9];
		local callback2 = env[10];
		local callback3 = env[11];
		local getSetting2 = env[12];
		local convert = env[6];
		return function()
			while true do
				local value2 = theAutoCaptureEnabled.AutoCaptureEnabled and theAutoCaptureEnabled.AutoCaptureEnabled.Value;
				if not value2 then
					break;
				end;
				value2 = nil;
				while true do
					local value3 = theAutoCaptureEnabled.AutoCaptureEnabled and theAutoCaptureEnabled.AutoCaptureEnabled.Value;
					if not(value3 and not value2) then
						break;
					end;
					value2 = if slot2:ShouldRun("capture") then (slot2:BeginSide("capture")) else value2;
					if not value2 then
						textLabel:SetText("Capture Status: Queued (farming active)");
						task.wait(0.25);
					end;
				end;
				if not value2 then
					return;
				end;
				local ok, result = xpcall(slot5, function(arg2)
					local v = convert(arg2);
					return v .. "\10" .. debug.traceback("", 2);
				end);
				pcall(value2, true);
				if not(ok) then
					getSetting("error");
					error(result, 0);
				end;
				getSetting(result);
				if result == "cancelled" then
					return;
				end;
				if result == "preempted" then
					textLabel:SetText("Capture Status: Preempted - retrying");
					task.wait(2);
				else
					if result == "captured" then
						ok = theAutoCaptureReturn.AutoCaptureReturn and theAutoCaptureReturn.AutoCaptureReturn.Value == "Stay at Point";
						callback({Title = "Auto Capture Point", Time = 4, Description = ok and "Point captured - staying at the point" or "Point captured - returned to your position"});
					elseif result == "already" then
						callback({Title = "Auto Capture Point", Time = 3, Description = "Point is already held by your team"});
					elseif result == "timeout" then
						callback({Type = "error", Title = "Auto Capture Point", Time = 5, Description = "Capture timed out - point contested?"});
					elseif result == "died" then
						callback({Type = "error", Title = "Auto Capture Point", Time = 4, Description = "Died while capturing"});
					end;
					if theAutoCaptureReturn.AutoCaptureRecapture then
						if not(theAutoCaptureReturn.AutoCaptureRecapture.Value) then
							callback2();
							return;
						end;
					else
						callback2();
						return;
					end;
					if result == "died" or result == "respawned" or result == "no-point" or result == "no-character" or result == "timeout" then
						task.wait(3);
					elseif result == "captured" or result == "already" then
						while true do
							value2 = theAutoCaptureEnabled.AutoCaptureEnabled and theAutoCaptureEnabled.AutoCaptureEnabled.Value and theAutoCaptureReturn.AutoCaptureRecapture and theAutoCaptureReturn.AutoCaptureRecapture.Value;
							if not value2 then
								break;
							end;
							local v = callback3();
							getSetting2(v, "Guarding point");
							if v.ours ~= true then
								break;
							elseif v.points ~= nil then
								if v.points < 100 then
									break;
								end;
							end;
							task.wait(2);
						end;
						task.wait(1);
					end;
				end;
			end;
		end;
	end

	local function wtf(arg, arg2, env, arg3)
		local slot1 = env[1];
		return function(arg4, arg5, arg6, arg7, arg8)
			if type(arg4) == "table" then
				slot1:Notify({Title = arg4.Title or "nobulem.wtf", Description = arg4.Description or "", Time = arg4.Time or arg6 or 3, BigIcon = arg4.BigIcon or "rbxassetid://138831083704120", Type = arg4.Type});
				return;
			end;
			if type(arg5) == "number" then
				if arg6 == nil then
					local v;
					arg5, arg6 = v, arg5;
				else
				end;
			else
			end;
			if arg5 then
				slot1:Notify({Title = arg4 or "nobulem.wtf", Description = arg5 or "", Time = arg6 or 3, BigIcon = "rbxassetid://138831083704120", Type = arg8});
				return;
			end;
			slot1:Notify({Title = "nobulem.wtf", Description = arg4 or "", Time = arg6 or 3, BigIcon = "rbxassetid://138831083704120", Type = arg8});
		end;
	end

	local function playerGui(arg, env, arg2)
		local instance = env[1];
		return function(arg3)
			local playerGui2 = instance:FindFirstChildOfClass("PlayerGui");
			return playerGui2 ~= nil and playerGui2:FindFirstChild("TurretGui") ~= nil;
		end;
	end

	local function waitForChildHumanoid(env)
		local slot1 = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local callback = env[4];
		return function(arg)
			slot1[5][slot1[4]] = arg;
			slot2[5][slot2[4]] = arg:WaitForChild("HumanoidRootPart", 10);
			slot3[5][slot3[4]] = arg:WaitForChild("Humanoid", 10);
			if slot2[5][slot2[4]] then
				if not slot3[5][slot3[4]] then
					callback();
				end;
			else
				callback();
			end;
		end;
	end

	local function killAllIgnore(env)
		local slot1 = env[1];
		local theKillAllIgnore = env[2];
		local convert = env[3];
		return function(player)
			if slot1:isPlayerLoading(player) then
				return true;
			end;
			local tbl, character2 = theKillAllIgnore.KillAllIgnore and theKillAllIgnore.KillAllIgnore.Value or {}, player.Character;
			if tbl.ForceField then
				if character2 then
					if character2:FindFirstChildOfClass("ForceField") then
						return true;
					end;
				end;
			end;
			if tbl.Shield then
				if convert(player) then
					return true;
				end;
			end;
			return false;
		end;
	end

	local function bait(env, arg)
		local getSetting = env[1];
		local convert = env[2];
		local math = env[3];
		local vector3 = env[4];
		local vector32 = env[5];
		local callback = env[6];
		return function(arg2)
			local TKVoidType = getSetting("TKVoidType", "Random");
			if TKVoidType == "Bait" then
				local v = convert(arg2);
				if v then
					return v;
				end;
			elseif TKVoidType == "Vertical" then
				local v, v2 = math.floor(getSetting("TKVoidOffset", 0)), vector3.new(vector32.new(0, math.random(1000000000, 2000000000), 0));
				v2 = if v > 0 then v2 + vector32.new(math.random(-v, v), 0, math.random(-v, v)) else v2;
				return v2;
			end;
			return callback();
		end;
	end

	local function thickness(arg, env, arg2)
		local getSetting = env[1];
		return function(arg3, arg4, from, to, color2, thickness2)
			local line2 = getSetting(arg3, arg4, "Line");
			line2.From, line2.To, line2.Color, line2.Thickness = from, to, color2, thickness2 or 1;
		end;
	end

	local function assemblyRootPart(env, arg)
		local callback = env[1];
		return function()
			local v, v2, model2 = callback();
			local seatPart2 = model2 and model2.SeatPart;
			if seatPart2 then
				if model2.Sit then
					if not(seatPart2:IsA("VehicleSeat")) then
						if not(seatPart2:IsA("Seat")) then
							return nil;
						end;
					end;
				else
					return nil;
				end;
			else
				return nil;
			end;
			model2 = seatPart2:FindFirstAncestorOfClass("Model");
			local parent2 = model2;
			while parent2 and parent2.Parent and parent2.Parent:IsA("Model") do
				parent2 = parent2.Parent;
			end;
			model2 = parent2 or model2;
			local assemblyRootPart2 = seatPart2.AssemblyRootPart or model2 and model2.PrimaryPart or seatPart2;
			if assemblyRootPart2 then
				if not(assemblyRootPart2:IsA("BasePart")) then
					return nil;
				end;
			else
				return nil;
			end;
			return seatPart2, model2, assemblyRootPart2;
		end;
	end

	local function remoteUAV(arg, env)
		local instance = env[1];
		local theCurrentCamera = env[3];
		local v = env[4];
		local instance2 = env[5];
		local convert = env[2];
		local convert2 = env[6];
		return function(arg2)
			local character2 = instance.Character;
			local humanoid2 = character2 and (character2:FindFirstChildOfClass("Humanoid"));
			if humanoid2 then
				if humanoid2.Health <= 0 then
					return nil;
				end;
			else
				return nil;
			end;
			local function fn56(instance3)
				local flag = convert(instance3) == "Instance" and instance3:IsA("Model") and instance3:IsDescendantOf(theCurrentCamera) and not instance3:GetAttribute("Destroyed") and arg2:findVehicle(instance3) == instance3;
				return flag;
			end;
			if character2:GetAttribute("InDrone") == true then
				humanoid2 = instance:FindFirstChildOfClass("PlayerGui");
				humanoid2 = humanoid2 and (humanoid2:FindFirstChild("ControlGui"));
				local drone2 = humanoid2 and (humanoid2:FindFirstChild("Drone"));
				drone2 = drone2 and drone2:IsA("ObjectValue") and drone2.Value;
				if fn56(drone2) then
					return drone2;
				end;
			end;
			if instance:GetAttribute("ControllingLargeDrone") == true then
				humanoid2 = theCurrentCamera.CurrentCamera;
				character2 = humanoid2 and arg2:findVehicle(humanoid2.CameraSubject);
				local function fn57(arg3)
					local flag = fn56(arg3) and arg2:classOf(arg3) == "UAV" and (arg3:GetAttribute("CurrentPilot") == instance.Name or arg3:GetAttribute("Pilot") == instance.Name);
					return flag;
				end;
				if fn57(character2) then
					arg2.remoteUAV = character2;
					return character2;
				end;
				if fn57(arg2.remoteUAV) then
					return arg2.remoteUAV;
				end;
			end;
			arg2.remoteUAV = nil;
			humanoid2 = arg2.mountControlController;
			if if humanoid2 then not humanoid2 else v.clock() >= (arg2.nextMountControlTry or 0) then
				arg2.nextMountControlTry = v.clock() + 2;
				character2 = instance2:FindFirstChild("Packages");
				local knit2 = character2 and (character2:FindFirstChild("Knit"));
				if knit2 then
					local ok, mountControlController = pcall(function()
						local getController2 = convert2(knit2).GetController;
						return getController2("MountController");
					end);
					if ok then
						if mountControlController then
							if type(mountControlController.GetMountControlling) == "function" then
								arg2.mountControlController = mountControlController;
								humanoid2 = mountControlController;
							else
							end;
						else
						end;
					else
					end;
				else
				end;
			else
			end;
			if humanoid2 then
				local ok, result = pcall(humanoid2.GetMountControlling, humanoid2, instance);
				if ok then
					if fn56(result) then
						return result;
					end;
				end;
			end;
		end;
	end

	local function errorUntil(arg, arg2, arg3, env)
		local theAlive = env[1];
		local getSetting = env[2];
		local theBusy = env[3];
		local v = env[4];
		local callback = env[5];
		return function()
			if theAlive.alive then
				if getSetting("CramAuraEnabled") then
					if theBusy.busy then
						return;
					end;
				else
					return;
				end;
			else
				return;
			end;
			theBusy.busy = true;
			local v2 = v.clock();
			local ok, result = pcall(theBusy.step, theBusy, v2);
			theBusy.busy = false;
			if not(ok) then
				theBusy.errorUntil = v2 + 2;
				theBusy:setStatus(callback(result));
				warn("[C-RAM Defense] " .. callback(result));
			end;
		end;
	end

	local function fn56(arg, env)
		local convert = env[1];
		local slot2 = env[2];
		return function(arg2)
			local v = convert(slot2[arg2] and slot2[arg2].Value);
			return v and v > 0 and v or nil;
		end;
	end

	local function fn57(env, arg, arg2, arg3)
		local slot1 = env[1];
		return function(arg4)
			local v = slot1[arg4];
			return v ~= nil and v.Value == true;
		end;
	end

	local function textUpdates()
		return function(arg)
			arg.textUpdateThread = nil;
			if not(arg.alive) then
				return;
			end;
			local textUpdates2 = arg.textUpdates;
			arg.textUpdates = {};
			for k, v in pairs(textUpdates2) do
				if not(arg.alive) then
					break;
				end;
				local ok, result = xpcall(v, debug.traceback);
				if not(ok) then
					warn("[War Tycoon UI] " .. tostring(result));
				end;
			end;
		end;
	end

	local function fOV(env, arg, arg2)
		local theCameraGeneration = env[1];
		local slot3 = env[3];
		local slot4 = env[4];
		local slot5 = env[5];
		local slot6 = env[6];
		local slot7 = env[7];
		local callback = env[8];
		local callback2 = env[9];
		local task = env[10];
		local theRenderStepped = env[2];
		local slot11 = env[11];
		local callback3 = env[12];
		local theCameraMode = env[13];
		local theMouseBehavior = env[14];
		return function()
			theCameraGeneration.CameraGeneration = theCameraGeneration.CameraGeneration + 1;
			local cameraGeneration2 = theCameraGeneration.CameraGeneration;
			if theCameraGeneration.CameraBound then
				pcall(function()
					theRenderStepped:UnbindFromRenderStep("NobulemStrafeThirdPerson");
				end);
				theCameraGeneration.CameraBound = false;
			end;
			if slot3[5][slot3[4]] then
				slot3[5][slot3[4]]:Disconnect();
				slot3[5][slot3[4]] = nil;
			end;
			if slot4[5][slot4[4]] then
				slot4[5][slot4[4]]:Disconnect();
				slot4[5][slot4[4]] = nil;
			end;
			if slot5[5][slot5[4]] then
				slot5[5][slot5[4]]:Disconnect();
				slot5[5][slot5[4]] = nil;
			end;
			slot6[5][slot6[4]], slot7[5][slot7[4]] = {}, nil;
			local cameraState = theCameraGeneration.CameraState;
			theCameraGeneration.CameraState = nil;
			local v = callback();
			local humanoid2 = v and (v:FindFirstChildOfClass("Humanoid"));
			local v2 = callback2();
			task.spawn(function()
				for i = 1, 16, 1 do
					if cameraGeneration2 ~= theCameraGeneration.CameraGeneration then
						break;
					elseif theCameraGeneration.CameraBound then
						break;
					elseif not slot11[5][slot11[4]] then
						break;
					end;
					slot11[5][slot11[4]].CameraType = Enum.CameraType.Custom;
					if humanoid2 then
						if humanoid2.Parent then
							slot11[5][slot11[4]].CameraSubject = humanoid2;
						end;
					end;
					if cameraState then
						if cameraState.FOV then
							if callback3().NobulemSetBaseFOV then
								callback3().NobulemSetBaseFOV(cameraState.FOV);
							else
								slot11[5][slot11[4]].FieldOfView = cameraState.FOV;
							end;
						end;
					end;
					if v2 then
						theCameraMode.CameraMode = Enum.CameraMode.LockFirstPerson;
						theCameraMode.CameraMinZoomDistance = 0.5;
						theCameraMode.CameraMaxZoomDistance = 0.5;
						theMouseBehavior.MouseBehavior = Enum.MouseBehavior.LockCenter;
					elseif cameraState then
						theCameraMode.CameraMode = cameraState.Mode;
						theCameraMode.CameraMinZoomDistance = cameraState.MinZoom;
						theCameraMode.CameraMaxZoomDistance = cameraState.MaxZoom;
						theMouseBehavior.MouseBehavior = cameraState.MouseBehavior;
					else
						theCameraMode.CameraMode = Enum.CameraMode.Classic;
						theCameraMode.CameraMinZoomDistance = 0.5;
						theCameraMode.CameraMaxZoomDistance = 128;
						theMouseBehavior.MouseBehavior = Enum.MouseBehavior.Default;
					end;
					theRenderStepped.RenderStepped:Wait();
				end;
			end);
		end;
	end

	local function fieldsWrite(arg, env, arg2, arg3)
		local convert = env[1];
		local convert2 = env[2];
		return function(arg4, arg5)
			local v = arg4.fields[arg5];
			if not(v) then
				return;
			end;
			local tbl = {};
			for k in convert(v) do
				tbl[#tbl + 1] = k;
			end;
			for k, v2 in convert2(tbl) do
				arg4:write(arg5, v2, nil, false);
			end;
		end;
	end

	local function touch(arg, arg2, arg3, env, arg4, arg5)
		local callback = env[1];
		local v = env[2];
		local callback2 = env[3];
		local getSetting = env[4];
		local theEnsureOnFoot = env[5];
		local vector3 = env[6];
		local vector32 = env[7];
		local theHeartbeat = env[8];
		local slot9 = env[9];
		return function(ctx, object, arg6, value, arg7, arg8, arg9)
			local v2, v3 = callback();
			if v2 then
				if object then
					if not(object:IsA("BasePart")) then
						return false;
					end;
				else
					return false;
				end;
			else
				return false;
			end;
			local rotation = ctx.diagnostics.jobs[arg8 or "cash"];
			if rotation then
				if rotation.target ~= object then
					ctx:diagnosticTarget(arg8, object, "Touch");
				end;
			else
				ctx:diagnosticTarget(arg8, object, "Touch");
			end;
			local generation2, n, v4 = ctx.generation, v.clock() + arg7, callback2(object);
			if not(v4) then
				return false;
			end;
			local n2, PadRetryInterval, n3, n4 = arg6 - v4, getSetting("PadRetryInterval", 0.12, 0.05, 0.5), 0, 0;
			while true do
				if not(ctx:valid(arg8, v2, generation2)) then
					return false;
				end;
				if value() then
					return true;
				end;
				if not(theEnsureOnFoot.ensureOnFoot(arg8)) then
					return false;
				end;
				v4 = callback2(object);
				if v4 then
					if v3.Anchored then
						return false;
					end;
				else
					return false;
				end;
				arg6 = v4 + n2;
				if if arg9 then (v3.Position - arg6).Magnitude > 1 else not arg9 then
					v3.AssemblyLinearVelocity, v3.AssemblyAngularVelocity = vector3.zero, vector3.zero;
					v3.CFrame = vector32.new(arg6) * v3.CFrame.Rotation;
				end;
				if v.clock() >= n3 then
					n4 += 1;
					n3 = v.clock() + PadRetryInterval;
					if arg9 then
						if n4 >= 2 then
							rotation = v3.CFrame.Rotation;
							v3.AssemblyLinearVelocity, v3.AssemblyAngularVelocity = vector3.zero, vector3.zero;
							v3.CFrame = vector32.new(arg6 + vector3.new(0, 3.5, 0)) * rotation;
							theHeartbeat.Heartbeat:Wait();
							if not(ctx:valid(arg8, v2, generation2)) then
								return false;
							end;
							if value() then
								return true;
							end;
							arg7 = callback2(object);
							if arg7 then
								if v3.Anchored then
									return false;
								end;
							else
								return false;
							end;
							v3.AssemblyAngularVelocity = vector3.zero;
							v3.AssemblyLinearVelocity = vector3.new(0, -18, 0);
							v3.CFrame = vector32.new(arg7.X, arg7.Y + 1.4, arg7.Z) * rotation;
						end;
					end;
					ctx:touch(object, arg9);
					if not(ctx:valid(arg8, v2, generation2)) then
						return false;
					end;
					if value() then
						return true;
					end;
				else
				end;
				slot9:Touch(arg8);
				theHeartbeat.Heartbeat:Wait();
				local v5 = v.clock();
				if v5 >= n then
					break;
				end;
			end;
			return ctx:valid(arg8, v2, generation2) and value() == true;
		end;
	end

	local function boat(env, arg)
		local thePlane = env[1];
		local convert = env[2];
		local convert2 = env[3];
		local player = env[4];
		local callback = env[5];
		local convert3 = env[6];
		local slot7 = env[7];
		return function(object, part)
			local currentGun, name2 = part.controller.currentGun, object.Parent and object.Parent.Name;
			currentGun = if name2 == thePlane.Plane.space or name2 == thePlane.Boat.space then convert(part.controller) or currentGun else currentGun;
			part = convert2(currentGun);
			if not part then
				return nil;
			end;
			local raycastParams, filterDescendantsInstances2, hit = RaycastParams.new(), {object, player.Character}, callback();
			for k, v in convert3(thePlane) do
				name2 = hit and hit:FindFirstChild(v.space);
				if name2 then
					filterDescendantsInstances2[#filterDescendantsInstances2 + 1] = name2;
				end;
			end;
			raycastParams.FilterDescendantsInstances = filterDescendantsInstances2;
			hit = slot7:Raycast(part.Position, part.CFrame.LookVector * 400, raycastParams);
			return hit and hit.Position, part, currentGun;
		end;
	end

	local function pivotTo(env2, arg, arg2, arg3, env, arg4, arg5)
		local convert = env[1];
		local vector3 = env[2];
		local task = env[3];
		return function(instance, arg6)
			for i = 1, 10, 1 do
				if not(instance.Parent) then
					return;
				end;
				instance:PivotTo(arg6);
				i = convert2(instance:GetDescendants());
				for k, v in convert(env2:Zm(i)) do
					if v:IsA("BasePart") then
						v.AssemblyLinearVelocity, v.AssemblyAngularVelocity = vector3.zero, vector3.zero;
					end;
				end;
				task.wait();
			end;
		end;
	end

	local function packed(env, arg)
		local callback = env[1];
		local getSetting = env[2];
		local table = env[3];
		local slot4 = env[4];
		local convert = env[5];
		local math = env[6];
		local v = env[7];
		local theShots = env[8];
		local convert2 = env[9];
		local string = env[10];
		return function(object, arg2)
			if checkcaller() then
				return false;
			end;
			local v2, v3, v4, bulletHit = arg2[1], arg2[2], arg2[4], object.Parent and object.Parent:FindFirstChild("BulletHit");
			local n = callback(v2, v3, v4, bulletHit);
			if not(n) then
				return false;
			end;
			local target2, packed2, unit, settings2, range, velocity, origin2 = n.target, n.packed, n.unit, n.settings, n.range, n.velocity, n.origin;
			getSetting(object, "FireServer", table.create(#v2, unit), table.unpack(arg2, 2, arg2.n));
			n = #v2;
			for i = 1, n, 1 do
				pcall(slot4, bulletHit, packed2);
			end;
			object = convert(settings2.BSpeed) or 0;
			settings2 = (object > 0 and math.min(range, 20000) / object or 3) + 0.5;
			n = {muzzle = v4, slack = 0.25 + velocity.Magnitude * 0.04, expires = v.clock() + settings2};
			table.insert(theShots.shots, n);
			theShots.liveUntil = math.max(theShots.liveUntil, n.expires);
			theShots.fired = theShots.fired + 1;
			convert2(string.format("[SilentAim DBG] teleport hit %s x%d travel=%.0f", target2.Name, #v2, (packed2[3] - origin2).Magnitude));
			return true;
		end;
	end

	local function points(arg, env, arg2, arg3)
		local callback = env[1];
		local callback2 = env[2];
		local getSetting = env[3];
		local callback3 = env[4];
		local theAutoCaptureEnabled = env[5];
		local task = env[6];
		local theEnsureOnFoot = env[8];
		local slot9 = env[9];
		local vector3 = env[10];
		local slot11 = env[11];
		local math = env[12];
		local theAutoCaptureHoldTimeout = env[13];
		local slot14 = env[14];
		local slot7 = env[7];
		return function()
			local v, n = callback();
			if not(n) then
				return "no-character";
			end;
			n = callback2();
			getSetting(n, "Checking point");
			if n.ours == true then
				if n.points ~= nil then
					if n.points >= 100 then
						return "already";
					end;
				end;
			end;
			local pos2 = n.pos;
			n = callback3() + 10;
			while not pos2 do
				if theAutoCaptureEnabled.AutoCaptureEnabled then
					if not(theAutoCaptureEnabled.AutoCaptureEnabled.Value) then
						return "cancelled";
					end;
				else
					return "cancelled";
				end;
				if callback3() >= n then
					return "no-point";
				end;
				task.wait(0.5);
				pos2 = callback2().pos;
			end;
			pcall(function()
				slot7:RequestStreamAroundAsync(pos2, 8);
			end);
			task.wait(0.2);
			local v2, v3;
			v2, v2, v3 = callback();
			if v2 then
				if not(v3) then
					return "no-character";
				end;
			else
				return "no-character";
			end;
			if not(theEnsureOnFoot.ensureOnFoot("capture")) then
				return "cancelled";
			end;
			slot9[5][slot9[4]] = {cf = v2.CFrame, root = v2};
			v2.AssemblyLinearVelocity = vector3.zero;
			v2.AssemblyAngularVelocity = vector3.zero;
			if not(theEnsureOnFoot.travelTo(pos2 + slot11, {owner = "capture"})) then
				return "cancelled";
			end;
			v3 = math.clamp(theAutoCaptureHoldTimeout.AutoCaptureHoldTimeout.Value or 25, 10, 60);
			local n2, n3, points2, v4 = callback3() + v3, 0;
			while true do
				n = callback3();
				if not(n < n2) then
					break;
				end;
				if theAutoCaptureEnabled.AutoCaptureEnabled then
					if not(theAutoCaptureEnabled.AutoCaptureEnabled.Value) then
						return "cancelled";
					end;
				else
					return "cancelled";
				end;
				if not(slot14:Touch("capture")) then
					return "preempted";
				end;
				v3, v2 = callback();
				if not v2 then
					return "died";
				end;
				if v2 ~= slot9[5][slot9[4]].root then
					return "respawned";
				end;
				if callback3() - n3 >= 0.5 then
					n3 = callback3();
					local n4 = v2.Position - pos2;
					if vector3.new(n4.X, 0, n4.Z).Magnitude > 12 or n4.Y < - 5 or n4.Y > 28 then
						v2.AssemblyLinearVelocity = vector3.zero;
						if not(theEnsureOnFoot.travelTo(pos2 + slot11, {owner = "capture"})) then
							return "cancelled";
						end;
					end;
				else
				end;
				local v5 = callback2();
				if v5.points ~= nil then
					if v5.points ~= points2 then
						points2, v4 = v5.points, nil;
					else
						v4 = v4 or (callback3());
					end;
				else
				end;
				local n4 = v5.source == "flag" and 95 or 100;
				if v5.ours == true then
					if v5.points ~= nil then
						if v5.points >= n4 then
							getSetting(v5, "Captured");
							return "captured";
						end;
					end;
				end;
				n4 = if v4 then if callback3() - v4 > 6 then "Capturing (contested?)" else "Capturing" else "Capturing";
				getSetting(v5, n4);
				task.wait(0.25);
			end;
			getSetting(callback2(), "Timed out");
			return "timeout";
		end;
	end

	local function detonate(env)
		local math = env[1];
		local table = env[2];
		local theDetonate = env[3];
		return function(arg, arg2, arg3, arg4)
			if#arg == 0 then
				return 0;
			end;
			arg2 = math.max(arg2 or 0, 1);
			local v, n = table.clone(arg), 0;
			while#v > 0 do
				arg = table.remove(v);
				local part2, position2, n2 = arg.part, arg.position, #v;
				for i = n2, 1, -1 do
					if (v[i].position - position2).Magnitude <= arg2 * 0.8 then
						table.remove(v, i);
					end;
				end;
				if not(theDetonate.Detonate(position2, part2, arg3, arg4)) then
					break;
				end;
				n += 1;
			end;
			return n;
		end;
	end

	local function getChildrenTycoons(env)
		local callback = env[1];
		local theTycoons = env[2];
		local convert = env[3];
		return function(object)
			local tbl, v = {}, callback();
			if v then
				if not(object) then
					tbl[1] = v;
				end;
			end;
			object = theTycoons.tycoons();
			local children = object and object:GetChildren() or {};
			for k, child in convert(children) do
				if child ~= v then
					tbl[#tbl + 1] = child;
				end;
			end;
			return tbl;
		end;
	end

	local function enabledTarget(arg, env, arg2)
		local theTarget = env[1];
		return function()
			local flag = theTarget.Enabled and theTarget.Target ~= nil;
			return flag;
		end;
	end

	local function setValue(arg, env)
		local callback = env[2];
		local theOpsFilterType = env[1];
		return function()
			pcall(function()
				theOpsFilterType.OpsFilterType:SetValue("Any");
				theOpsFilterType.OpsFilterVehicle:SetValue("Any");
				theOpsFilterType.OpsFilterAmount:SetValue("");
				theOpsFilterType.OpsFilterDistance:SetValue("");
			end);
			callback();
		end;
	end

	local function weapons(env2, arg, arg2, env, arg3, arg4, arg5)
		local slot2 = env[2];
		local callback = env[3];
		local slot4 = env[4];
		local instance = env[5];
		local theDirty = env[1];
		return function(arg6)
			local tycoon2 = arg6:ownTycoon();
			local purchasedObjects2 = tycoon2 and (tycoon2:FindFirstChild("PurchasedObjects"));
			if purchasedObjects2 ~= arg6.folder then
				arg6:unwatch();
				arg6.folder = purchasedObjects2;
				if purchasedObjects2 then
					local function fn58(object)
						if object:IsA("Model") then
							theDirty.dirty = true;
						elseif object:IsA("ModuleScript") then
							theDirty.dirty = true;
						elseif object.Name:match("^SmokePart") then
							theDirty.dirty = true;
						end;
					end;
					arg6.watchers[1] = slot2:connect(purchasedObjects2.DescendantAdded, fn58);
					arg6.watchers[2] = slot2:connect(purchasedObjects2.DescendantRemoving, fn58);
				end;
			end;
			arg6.tycoon = tycoon2;
			if not(purchasedObjects2) then
				arg6.weapons = {};
				return;
			end;
			if not(arg6.dirty) then
				if#arg6.weapons > 0 then
					if arg6.fireRemote then
						if arg6.hitRemote then
							return;
						end;
					end;
				end;
			end;
			arg6.dirty = false;
			tycoon2 = {};
			for k, weapon in callback(arg6.weapons) do
				tycoon2[weapon.gun] = weapon;
			end;
			arg6.weapons = {};
			local tbl, v = {}, callback2(purchasedObjects2:QueryDescendants("Model"));
			for k, v2 in callback(env2:Zm(v)) do
				if v2.Name:lower():gsub("[^%w]", "") == "cram" then
					k = callback2(v2:QueryDescendants("ModuleScript#Settings"));
					for k2, v3 in callback(env2:Zm(k)) do
						local parent2, parent3 = v3.Parent, tbl[v3];
						k2 = if parent3 then not parent3 else parent2:FindFirstChild("SmokePart", true) or parent2:FindFirstChild("SmokePart1", true);
						if k2 and (k2:IsA("BasePart")) then
							local ok, result = pcall(slot4, v3);
							if ok and type(result) == "table" and type(result.FireRate) == "number" and type(result.BulletSpeed) == "number" then
								tbl[v3] = true;
								parent3 = parent2;
								while parent3 and parent3 ~= purchasedObjects2 and not(parent3:IsA("Model") and parent3.Name:lower():gsub("[^%w]", "") == "cram") do
									parent3 = parent3.Parent;
								end;
								local weapons2, n, tbl2 = arg6.weapons, #arg6.weapons + 1, {gun = parent2, smoke = k2, settings = result, vehicle = parent3 or v2, clientValues = {FireRate = result.FireRate, OverheatCount = result.OverheatCount, CooldownTime = result.CooldownTime, BulletSpread = result.BulletSpread}};
								tbl2.nextShot, weapons2[n] = tycoon2[parent2] and tycoon2[parent2].nextShot or 0, tbl2;
							end;
						end;
					end;
				end;
			end;
			tbl = instance:FindFirstChild("BulletFireSystem");
			arg6.fireRemote = tbl and tbl:FindFirstChild("FireTurret");
			arg6.hitRemote = tbl and tbl:FindFirstChild("RegisterTurretHit");
		end;
	end

	local function positionCharacter(env, arg, arg2)
		local callback = env[1];
		local math = env[2];
		local convert = env[3];
		local thePlayers = env[4];
		local slot5 = env[5];
		local theTarget = env[6];
		local callback2 = env[7];
		return function()
			local v, v2 = callback();
			local position2, huge2, players2 = v2 and v2.Position, math.huge, thePlayers.players;
			v2 = nil;
			for k, v3 in convert(players2) do
				if v3 ~= slot5 then
					if v3 ~= theTarget.Target then
						k = v3.Character;
						local humanoid2, humanoidRootPart2 = k and (k:FindFirstChildOfClass("Humanoid")), k and (k:FindFirstChild("HumanoidRootPart"));
						if k then
							if humanoid2 then
								if humanoidRootPart2 then
									if humanoid2.Health > 0 then
										if callback2(v3, k, humanoid2) then
										else
											local magnitude2 = position2 and (humanoidRootPart2.Position - position2).Magnitude or 0;
											if magnitude2 < huge2 then
												huge2, v2 = magnitude2, v3;
											else
											end;
										end;
									else
									end;
								else
								end;
							else
							end;
						else
						end;
					else
					end;
				else
				end;
			end;
			return v2;
		end;
	end

	local function fromRGB(env2, env, arg, arg2)
		local callback = env[1];
		local vector3 = env[2];
		local callback2 = env[3];
		return function(arg3)
			if type(arg3) == "table" then
				if arg3.Color then
					if callback(arg3.Color) == "Color3" then
						return arg3.Color;
					end;
					if type(arg3.Color) == "string" then
						local str = arg3.Color:gsub("#", "");
						if#str == 6 then
							if str:match("^%x+$") then
								local fromRGB2, v, v2, v3 = vector3.fromRGB, callback2(str:sub(1, 2), 16), callback2(str:sub(3, 4), 16), convert(callback2(str:sub(5, 6), 16));
								return fromRGB2(v, v2, env2:Zm(v3));
							end;
						end;
					end;
					local new2 = vector3.new;
					return new2(1, 1, 1);
				end;
				local new2 = vector3.new;
				return new2(1, 1, 1);
			end;
			if callback(arg3) == "Color3" then
				return arg3;
			end;
			arg3 = vector3.new;
			return arg3(1, 1, 1);
		end;
	end

	local function getMountConfigByName(env, arg, arg2, arg3)
		local theIsfrozen = env[1];
		return function(arg4)
			local vehicle2, generation2 = arg4.vehicle, arg4.generation;
			if vehicle2 then
				if not(arg4:usesMountConfig(vehicle2)) then
					return false;
				end;
			else
				return false;
			end;
			local v = arg4:mountInfo();
			if not(v) then
				return false;
			end;
			local ok, result = pcall(v.GetMountConfigByName, v, vehicle2.Name);
			if arg4.alive then
				if arg4.generation ~= generation2 then
					return false;
				elseif arg4.vehicle ~= vehicle2 then
					return false;
				end;
			else
				return false;
			end;
			if ok then
				if type(result) ~= "table" then
					return false;
				elseif theIsfrozen.isfrozen(result) then
					return false;
				end;
			else
				return false;
			end;
			v = arg4.modules[vehicle2];
			if v then
				if v.settings == result then
					return false;
				end;
			end;
			if v then
				arg4:restore("tuning");
			end;
			arg4.modules[vehicle2] = {kind = "tuning", settings = result, source = "MountInfoController"};
			return true;
		end;
	end

	local function autoQuestSelection(arg, env)
		local theAutoQuestSelection = env[1];
		local convert = env[2];
		local slot3 = env[3];
		return function()
			local value2 = theAutoQuestSelection.AutoQuestSelection and theAutoQuestSelection.AutoQuestSelection.Value;
			for k, v in convert(slot3) do
				if v.label == value2 then
					return v;
				end;
			end;
			return slot3[1];
		end;
	end

	local function history(arg, arg2, env)
		local theIsfrozen = env[1];
		local convert = env[2];
		return function(arg3, arg4, arg5, last, arg6)
			if type(arg4) ~= "table" then
				return;
			elseif theIsfrozen.isfrozen(arg4) then
				return;
			end;
			local tbl = arg3.fields[arg4];
			local tbl2 = tbl and tbl[arg5];
			if not(arg6) then
				if tbl2 then
					if arg4[arg5] == tbl2.last then
						arg4[arg5] = tbl2.original;
					end;
					tbl[arg5] = nil;
					if not(convert(tbl)) then
						arg3.fields[arg4] = nil;
					end;
				end;
				return;
			end;
			if tbl then
			else
				tbl = {};
				arg3.fields[arg4] = tbl;
			end;
			if tbl2 then
			else
				tbl2 = {original = arg4[arg5]};
				tbl[arg5] = tbl2;
				arg6 = arg3.history[arg4];
				if arg6 then
				else
					arg6 = {};
					arg3.history[arg4] = arg6;
				end;
				if arg6[arg5] == nil then
					arg6[arg5] = {original = tbl2.original};
				end;
			end;
			tbl2.last = last;
			if arg4[arg5] ~= last then
				arg4[arg5] = last;
			end;
		end;
	end

	local function autoCaptureReturn(arg, env)
		local slot1 = env[1];
		local theAutoCaptureReturn = env[2];
		local callback = env[3];
		local vector3 = env[4];
		return function(arg2)
			local v = slot1[5][slot1[4]];
			slot1[5][slot1[4]] = nil;
			if not(v) then
				return;
			end;
			if theAutoCaptureReturn.AutoCaptureReturn then
				if theAutoCaptureReturn.AutoCaptureReturn.Value == "Stay at Point" then
					if arg2 == "captured" then
						return;
					end;
				end;
			end;
			local v2, v3 = callback();
			if v3 then
				if v3 == v.root then
					v3.AssemblyLinearVelocity = vector3.zero;
					v3.CFrame = v.cf;
				end;
			end;
		end;
	end

	local function reload(arg, env, arg2)
		local slot1 = env[1];
		local callback = env[2];
		local theReady = env[3];
		local convert = env[4];
		local convert2 = env[5];
		local convert3 = env[6];
		local callback2 = env[7];
		local convert4 = env[8];
		local math = env[9];
		local slot10 = env[10];
		return function(arg3, object, arg4)
			if arg3 then
				if not(arg3.weapon.Parent) then
					return false;
				end;
			else
				return false;
			end;
			if object then
				if object.Parent then
					if slot1:isLoadingTarget(object) then
						return false;
					end;
				else
					return false;
				end;
			end;
			local v = callback();
			if not(v) then
				return false;
			end;
			if not(theReady.Ready(arg3)) then
				if theReady.Ammo(arg3) < 1 then
					if not(arg3.holdReload) then
						theReady.Reload(arg3);
					end;
				end;
				return false;
			end;
			local weapon = arg3.weapon;
			if weapon:IsA("Tool") then
				if not(convert(weapon)) then
					return false;
				end;
			end;
			local v2, v3 = convert2(arg3);
			local v4 = arg4 or object and (convert3(object));
			if callback2(v2) ~= "Vector3" then
				return false;
			elseif callback2(v4) ~= "Vector3" then
				return false;
			end;
			arg4 = v4 - v2;
			local magnitude2 = arg4.Magnitude;
			if magnitude2 < 1 then
				return false;
			elseif magnitude2 > (convert4(arg3.settings.Distance) or 4000) + 110 - 20 then
				return false;
			end;
			local n, v5 = v2 + arg4.Unit * math.clamp(magnitude2 - 8, 0, 110), theReady.Ammo(arg3);
			magnitude2 = {Origin = n, Direction = (v4 - n).Unit, Settings = arg3.settings, Rocket = v3, RocketName = arg3.rocket, Vehicle = arg3.vehicle or weapon, Weapon = weapon, PlrFired = slot10};
			if arg3.guided then
				if object then
					magnitude2.Target = object;
				end;
			end;
			if not(pcall(v.Fire, v, magnitude2)) then
				return false;
			end;
			pcall(v.ConsumeAmmo, v, weapon, arg3.vehicle or weapon, "RocketsLeft", math.max(v5 - 1, 0));
			if v5 <= 1 then
				if not(arg3.holdReload) then
					theReady.Reload(arg3);
				end;
			end;
			return true;
		end;
	end

	local function localBTEnabled(env, arg)
		local slot1 = env[1];
		local table = env[9];
		local theCleanups = env[10];
		local slot2 = env[2];
		local slot3 = env[3];
		local slot4 = env[4];
		local thePause = env[5];
		local callback = env[6];
		local theLocalBTEnabled = env[7];
		local task = env[8];
		return function(arg2)
			if type(arg2) ~= "table" then
				return;
			end;
			local fireGun2 = rawget(arg2, "FireGun");
			if type(fireGun2) ~= "function" then
				return;
			elseif slot1[fireGun2] then
				return;
			end;
			local function fireGun3(arg3, arg4, ...)
				local flag = false;
				if arg3 == slot2 then
					if type(arg4) == "table" then
						local flag2, v, v2 = ...;
						local ok, result = pcall(slot3, arg4, flag2, v2);
						flag2 = ok and result == true;
						if not flag2 then
							pcall(slot4, arg4, v2);
						end;
						if thePause.Enabled then
							pcall(thePause.pause, 0.4);
						end;
						ok = callback().NobulemTraceLocalShot;
						if ok then
							if theLocalBTEnabled.LocalBTEnabled then
								if theLocalBTEnabled.LocalBTEnabled.Value then
									task.defer(ok, table.clone(arg4), v2);
								end;
							end;
						end;
						flag = flag2;
					else
					end;
				else
				end;
				if flag then
					return;
				end;
				return fireGun2(arg3, arg4, ...);
			end;
			slot1[fireGun3] = true;
			arg2.FireGun = fireGun3;
			table.insert(theCleanups.cleanups, function()
				if arg2.FireGun == fireGun3 then
					arg2.FireGun = fireGun2;
				end;
			end);
		end;
	end

	local function hooked(env, arg, arg2, arg3)
		local theCamera = env[1];
		local theFOVEnabled = env[2];
		local callback = env[3];
		local math = env[4];
		local v = env[5];
		local callback2 = env[6];
		local convert = env[7];
		local callback3 = env[8];
		return function(arg4)
			local camera2 = theCamera.Camera;
			if camera2 then
				if not(theFOVEnabled.FOVEnabled) then
					return;
				end;
			else
				return;
			end;
			local v2, hooked2 = callback(), theFOVEnabled.FOVMode == "Scale Zoom" and theCamera.Hooked;
			if v2 then
				if theCamera.Aiming then
				elseif hooked2 then
				else
					theCamera.Base = theCamera.Applied or theCamera.Base;
					theCamera.Applied = nil;
				end;
			end;
			theCamera.Aiming = v2;
			local blend2 = v2 and not hooked2 and 0 or 1;
			theCamera.Blend = theCamera.Blend + (blend2 - theCamera.Blend) * math.clamp((arg4 or 0.016) * 8, 0, 1);
			if math.abs(theCamera.Blend - blend2) < 0.002 then
				theCamera.Blend = blend2;
			end;
			if not(theCamera.Hooked) then
				if v2 or theCamera.Base < 69.75 or v.clock() - theCamera.LastGameWrite < 0.25 then
					if theCamera.Applied then
						callback2();
					end;
					return;
				end;
			end;
			if theCamera.Blend <= 0 then
				if theCamera.Applied then
					callback2();
				end;
				return;
			end;
			blend2 = convert(theCamera.Base);
			if theCamera.Applied then
				if math.abs(blend2 - theCamera.Applied) < 0.01 then
					if math.abs(camera2.FieldOfView - blend2) < 0.01 then
						return;
					end;
				end;
			end;
			theCamera.Applied = blend2;
			callback3(camera2, blend2);
		end;
	end

	local function fn58(arg, arg2, env, arg3)
		local convert = env[1];
		return function(arg4, arg5, arg6, arg7, arg8)
			local flag, flag2, flag3 = false, false, false;
			for i = 1, arg5, 1 do
				local v = arg4[i];
				if convert(v) == "Instance" then
					if arg6 ~= nil and v == arg6 then
						flag = true;
					else
						if arg8 ~= nil and v == arg8 then
							flag2 = true;
						else
							if arg7 ~= nil then
								if flag3 then
								else
									if v == arg7 then
										flag3 = true;
									else
										local ok, result = pcall(v.IsDescendantOf, v, arg7);
										flag3 = if ok then if result == true then true else flag3 else flag3;
									end;
								end;
							else
							end;
						end;
					end;
				else
				end;
			end;
			return flag, flag3, flag2;
		end;
	end

	local function release(arg, env, arg2)
		local theAlive = env[1];
		local callback = env[2];
		local callback2 = env[3];
		local slot4 = env[4];
		local convert = env[5];
		local theGuns = env[6];
		local math = env[7];
		local v = env[8];
		return function()
			if not(theAlive.alive) then
				return;
			end;
			local v2 = callback();
			if v2 then
				for k in callback2(slot4) do
					if k.Parent then
						convert(k);
					else
						slot4[k] = nil;
					end;
				end;
			end;
			local guns = theGuns.guns;
			for k, gun2 in callback2(guns) do
				if gun2.owned then
					local fireRate2 = gun2.settings and gun2.settings.FireRate;
					local v3 = math.max(theGuns.minInterval, type(fireRate2) == "number" and fireRate2 > 0 and 60 / fireRate2 or 1);
					if v2 then
						if k.Parent then
							if v.clock() - gun2.t0 >= v3 then
								theGuns.release(k);
							end;
						else
							theGuns.release(k);
						end;
					else
						theGuns.release(k);
					end;
				end;
			end;
		end;
	end

	local function allowedInWater(arg, env, arg2)
		local slot1 = env[1];
		local slot2 = env[2];
		return function(object)
			if object then
				if not(object:IsA("ModuleScript")) then
					return;
				end;
			else
				return;
			end;
			if slot1[object] ~= nil then
				return;
			end;
			local ok, result = pcall(slot2, object, true);
			if ok then
				if type(result) ~= "table" then
					return;
				end;
			else
				return;
			end;
			if slot1[object] == nil then
				slot1[object] = {hadValue = result.AllowedInWater ~= nil, value = result.AllowedInWater};
			end;
			result.AllowedInWater = true;
		end;
	end

	local function descriptionCharacter(env, arg, arg2)
		local slot1 = env[1];
		local player = env[2];
		local theDescription = env[3];
		local task = env[4];
		local callback = env[5];
		return function(arg3)
			if slot1[5][slot1[4]] and arg3 == player.Character and theDescription.description then
				local generation2 = theDescription.generation;
				task.defer(function()
					callback(arg3, theDescription.description, generation2, false);
				end);
			end;
		end;
	end

	local function fn59(arg, arg2, env, arg3)
		local convert = env[1];
		return function(arg4, arg5)
			local n = #arg4;
			for i = 1, n, 1 do
				local v = arg4[i];
				if v == arg5 then
					return true;
				end;
				if convert(v) == "Instance" then
					if arg5:IsDescendantOf(v) then
						return true;
					end;
				end;
			end;
			return false;
		end;
	end

	local function weapon(arg, arg2, env)
		local player = env[1];
		local vector3 = env[2];
		local convert = env[3];
		return function(arg3)
			local weapon2 = arg3.weapon;
			if weapon2:IsA("Tool") then
				local character2 = player.Character;
				local head2 = character2 and (character2:FindFirstChild("Head"));
				character2 = head2 and head2.Position + vector3.new(0, 1, 0);
				return character2;
			end;
			for k, descendant in convert(weapon2:GetDescendants()) do
				if descendant:IsA("BasePart") then
					if descendant.Name:sub(1, 6) == "Rocket" then
						if descendant.Transparency < 1 then
							return descendant.Position, descendant;
						end;
					end;
				end;
			end;
			local basePart2 = weapon2:FindFirstChildWhichIsA("BasePart", true);
			if basePart2 then
				return basePart2.Position;
			end;
			return arg3.vehicle and arg3.vehicle:GetPivot().Position;
		end;
	end

	local function setDisabled(env, arg, arg2)
		local slot1 = env[1];
		local theRefreshing = env[2];
		local slot3 = env[3];
		local slot4 = env[4];
		return function()
			if slot1[5][slot1[4]].SetDisabled then
				slot1[5][slot1[4]]:SetDisabled(theRefreshing.refreshing or theRefreshing.spawning);
			end;
			if slot3[5][slot3[4]].SetDisabled then
				slot3[5][slot3[4]]:SetDisabled(theRefreshing.refreshing or theRefreshing.spawning or #slot3[5][slot3[4]].Values == 0);
			end;
			if slot4[5][slot4[4]].SetDisabled then
				slot4[5][slot4[4]]:SetDisabled(theRefreshing.refreshing or theRefreshing.spawning or not theRefreshing.owned[slot3[5][slot3[4]].Value]);
			end;
		end;
	end

	local function keepDowned(env, arg)
		local callback = env[1];
		local callback2 = env[2];
		local callback3 = env[3];
		local slot4 = env[4];
		local callback4 = env[5];
		local slot6 = env[6];
		local player = env[7];
		local callback5 = env[8];
		local getSetting = env[9];
		local task = env[10];
		local callback6 = env[11];
		local convert = env[12];
		local callback7 = env[13];
		local convert2 = env[14];
		local callback8 = env[15];
		local convert3 = env[16];
		return function()
			local v, v2 = callback(), callback2();
			callback3(slot4, "Partner: " .. (v2 and callback4(v2.name) .. " (" .. callback4(v2.status or "online") .. ")" or "offline"));
			if v2 then
				if type(v2.op) == "string" then
					callback3(slot6, "Operation: " .. v2.op .. " (progress shows on the quest account)");
				end;
			end;
			local character2 = player.Character;
			local humanoid2 = character2 and (character2:FindFirstChildOfClass("Humanoid"));
			if humanoid2 and humanoid2.Health <= 0 then
				callback5();
				getSetting("Waiting for respawn");
				task.wait(0.3);
			elseif character2 and character2:GetAttribute("Downed") and v2 and v2.task == "victim" and v2.keepDowned then
				getSetting("Downed, waiting to be revived");
				task.wait(0.2);
			elseif character2 and (character2:GetAttribute("Downed")) then
				local humanoid3 = character2:FindFirstChildOfClass("Humanoid");
				getSetting("Respawning");
				if humanoid3 then
					humanoid3.Health = 0;
				end;
				task.wait(0.3);
				callback5();
			elseif callback6() then
				if v2 then
					if v2.task == "target" then
						convert(v2);
					elseif v2.task == "shoot" then
						callback7(v2, v2.name);
					elseif v2.task == "victim" then
						convert2(v2);
					else
						callback8();
						getSetting("Standing by: " .. callback4(v2.status or "quest account is working alone"));
						task.wait(0.5);
					end;
				else
					getSetting(v and "Waiting for " .. v or "Pick the quest account as partner");
					task.wait(0.5);
				end;
			else
				callback5();
				getSetting("Waiting for respawn");
				task.wait(0.3);
			end;
			convert3({role = "helper", partner = v});
		end;
	end

	local function prompt(env2, env, arg, arg2, arg3)
		local convert = env[1];
		local convert2 = env[2];
		return function(arg4)
			local model2 = arg4.model;
			arg4.broken = nil;
			arg4.cost = nil;
			arg4.health = nil;
			arg4.maxHealth = nil;
			arg4.prompt = nil;
			if model2 then
				if not(model2.Parent) then
					return arg4;
				end;
			else
				return arg4;
			end;
			local v = convert3(model2:GetDescendants());
			local v2, v3;
			for k, v4 in convert(env2:Zm(v)) do
				k = v4.Name;
				if k == "Broken" and arg4.broken == nil and v4:IsA("BoolValue") then
					arg4.broken = v4;
				else
					if k == "RepairCost" and arg4.cost == nil and v4:IsA("NumberValue") then
						arg4.cost = v4;
					else
						if k == "Health" and arg4.health == nil and v4:IsA("NumberValue") then
							arg4.health = v4;
						else
							if k == "maxHealth" and arg4.maxHealth == nil and v4:IsA("NumberValue") then
								arg4.maxHealth = v4;
							else
								if k == "RepairPrompt" and v2 == nil then
									v2 = v4;
								else
									if v4:IsA("ProximityPrompt") then
										if arg4.prompt == nil then
											if convert2(v4.ActionText or ""):lower():find("repair", 1, true) then
												arg4.prompt = v4;
											end;
										end;
										v3 = v3 or v4;
									else
									end;
								end;
							end;
						end;
					end;
				end;
			end;
			if v2 then
				if v2:IsA("ProximityPrompt") then
					arg4.prompt = v2;
				elseif v2:IsA("ObjectValue") then
					if v2.Value then
						if v2.Value:IsA("ProximityPrompt") then
							arg4.prompt = v2.Value;
						end;
					end;
				end;
			end;
			arg4.prompt = arg4.prompt or v3;
			return arg4;
		end;
	end

	local function fn60(arg, arg2, env, arg3, arg4)
		local slot1 = env[1];
		local convert = env[2];
		local slot3 = env[3];
		return function(arg5)
			if type(arg5) ~= "table" then
				return nil;
			end;
			local tbl = slot1[arg5];
			if tbl then
				return tbl;
			end;
			tbl = {};
			for k, v in convert(slot3) do
				k = rawget(arg5, v);
				if type(k) == "number" then
					tbl[v] = k;
				end;
			end;
			slot1[arg5] = tbl;
			return tbl;
		end;
	end

	local function fn61(arg, env, arg2, arg3, arg4)
		local slot1 = env[1];
		local theAspectFrame = env[2];
		local callback = env[3];
		local convert = env[4];
		local slot5 = env[5];
		return function()
			if slot1[5][slot1[4]] then
				slot1[5][slot1[4]]();
			else
				theAspectFrame.AspectFrame = nil;
			end;
			callback();
			convert(slot5[5][slot5[4]]);
		end;
	end

	local function toObjectSpace(arg, arg2, env)
		local slot1 = env[1];
		local vector3 = env[2];
		local vector32 = env[3];
		return function(part, object, arg3, part2)
			if part then
				if slot1[5][slot1[4]] then
					local smokePart2 = slot1[5][slot1[4]]:FindFirstChild(part.Name);
					local z = smokePart2 and smokePart2:FindFirstChild(part.Name);
					smokePart2 = z and (z:FindFirstChild("SmokePart"));
					if smokePart2 then
						if smokePart2:IsA("BasePart") then
							if part2 then
								z = smokePart2.CFrame:ToObjectSpace(part2.CFrame).Z;
								local n = smokePart2.CFrame * vector3.new(0, 0, z + 0.5);
								return n.Position;
							end;
						end;
					end;
				end;
			end;
			part = object and (object:FindFirstChild("SmokePart", true));
			if part then
				if part:IsA("BasePart") then
					return part.Position;
				end;
			end;
			object = part2 and part2.Position + vector32.new(0, 1.5, 0) or nil;
			return object;
		end;
	end

	local function getupvalue(arg, arg2, env, arg3)
		local slot1 = env[1];
		local instance = env[2];
		local slot3 = env[3];
		local convert = env[4];
		return function()
			if slot1[5][slot1[4]] then
				local v = slot1[5][slot1[4]];
				return v;
			end;
			local getupvalue2 = type(debug) == "table" and debug.getupvalue or getupvalue;
			if type(getupvalue2) ~= "function" then
				return nil;
			end;
			local turretSystem = instance:FindFirstChild("TurretSystem");
			local gunfire = turretSystem and (turretSystem:FindFirstChild("Gunfire", true));
			if gunfire then
				if not(gunfire:IsA("ModuleScript")) then
					return nil;
				end;
			else
				return nil;
			end;
			local ok, result = pcall(slot3, gunfire);
			if ok then
				if type(result) == "table" then
					if not(type(result.FireGun) == "function") then
						return nil;
					end;
				else
					return nil;
				end;
			else
				return nil;
			end;
			for i = 1, 80, 1 do
				gunfire, turretSystem, ok = pcall(getupvalue2, result.FireGun, i);
				if not gunfire then
					break;
				end;
				if type(ok) == "table" then
					for k, v in convert(ok) do
						if type(v) == "table" then
							if rawget(v, "gunCaster") ~= nil then
								if type(rawget(v, "ClientValues")) == "table" then
									slot1[5][slot1[4]] = ok;
									i = slot1[5][slot1[4]];
									return i;
								end;
							end;
						end;
					end;
				end;
			end;
			return nil;
		end;
	end

	local function ragebotHitPart(env, arg, arg2)
		local theRagebotHitPart = env[1];
		return function(object)
			local str = theRagebotHitPart.RagebotHitPart and theRagebotHitPart.RagebotHitPart.Value or "Head";
			return object:FindFirstChild(str) or object:FindFirstChild("UpperTorso") or object:FindFirstChild("Torso") or object:FindFirstChild("HumanoidRootPart");
		end;
	end

	local function remoteWait(arg, env)
		local convert = env[1];
		local callback = env[2];
		local convert2 = env[3];
		local v = env[4];
		local theRemoteWait = env[5];
		local callback2 = env[6];
		local task = env[7];
		local convert3 = env[8];
		local convert4 = env[9];
		local convert5 = env[10];
		local callback3 = env[11];
		local callback4 = env[12];
		return function(arg2)
			local v2, v3, str = convert(arg2), callback(), arg2 == "UAV" and "UAV" or "drone";
			if if v2 then not convert2(arg2) else not v2 then
				local flag = arg2 == "Drone" and v3 and v3:GetAttribute("InDrone") and v.clock() - (theRemoteWait.remoteWait or v.clock()) < 12;
				theRemoteWait.remoteWait = theRemoteWait.remoteWait or v.clock();
				if flag or v.clock() - (theRemoteWait.remoteLaunched or 0) < 4 then
					callback2("Waiting for the " .. str .. " console");
					task.wait(0.3);
					return;
				end;
				callback2("Launching a " .. str);
				local v4, v5 = convert3(arg2);
				theRemoteWait.remoteLaunched = v.clock();
				theRemoteWait.remoteWait = nil;
				if not(v4) then
					return nil, nil, nil, v5;
				end;
				v2 = v4;
			else
			end;
			theRemoteWait.remoteWait = nil;
			v3 = convert4(v2);
			arg2 = v3 and v3.controller.currentGun;
			if convert5(arg2) ~= "Instance" then
				callback2("Finding the " .. str .. "'s rockets");
				task.wait(0.5);
				return;
			end;
			if callback3(v2, v3, arg2) < 1 then
				callback4(v2, arg2, v3);
				callback2("Reloading the " .. v2.Name);
				task.wait(0.5);
				return;
			end;
			return v2, v3, arg2;
		end;
	end

	local function fn62(arg, env, arg2)
		local slot1 = env[1];
		return function(arg3)
			local v = slot1[arg3];
			return v ~= nil and v.Value == true;
		end;
	end

	local function aPCs(env2, arg, env, arg2)
		local callback = env[1];
		local callback2 = env[2];
		local theRagebotPriority = env[3];
		local theRagebotOnScreenOnly = env[4];
		local slot5 = env[5];
		local theTarget = env[6];
		local callback3 = env[7];
		local callback4 = env[8];
		local callback5 = env[9];
		local callback6 = env[10];
		local math = env[11];
		local callback7 = env[12];
		local thePlayers = env[13];
		local vector3 = env[14];
		local instance = env[15];
		local string = env[16];
		local theTeam = env[17];
		local slot18 = env[18];
		local convert = env[19];
		return function()
			local huge2 = callback();
			local humanoidRootPart2 = huge2 and (huge2:FindFirstChild("HumanoidRootPart"));
			if not(humanoidRootPart2) then
				return nil, nil, nil;
			end;
			local v, str, value2, value3, n, viewportSize = callback2(), theRagebotPriority.RagebotPriority and theRagebotPriority.RagebotPriority.Value or "Closest", theRagebotOnScreenOnly.RagebotOnScreenOnly and theRagebotOnScreenOnly.RagebotOnScreenOnly.Value, theRagebotOnScreenOnly.RagebotLimitFOV and theRagebotOnScreenOnly.RagebotLimitFOV.Value, theRagebotPriority.RagebotFOVRadius and theRagebotPriority.RagebotFOVRadius.Value or 300, slot5[5][slot5[4]] and slot5[5][slot5[4]].ViewportSize;
			local n2, tbl = viewportSize and viewportSize / 2, theRagebotPriority.RagebotTargets and theRagebotPriority.RagebotTargets.Value or {Players = true};
			if value3 then
				if theRagebotOnScreenOnly.RagebotStickyFOV then
					if theRagebotOnScreenOnly.RagebotStickyFOV.Value then
						if theTarget.Target then
							viewportSize = theTarget.Target;
							if callback3(viewportSize) == "Instance" and tbl.Players then
								local v2, v3 = callback4(viewportSize);
								huge2 = v2 and (callback5(v2));
								if huge2 then
									if (huge2.Position - humanoidRootPart2.Position).Magnitude <= v then
										return viewportSize, huge2, v3;
									end;
								end;
							elseif callback3(viewportSize) == "table" then
								if viewportSize.IsVehicle then
									if viewportSize.Model then
										if viewportSize.Model.Parent then
											local apCs = viewportSize.TargetType == "APC" and tbl.APCs or viewportSize.TargetType == "Drone" and tbl.Drones or viewportSize.TargetType == "Vehicle" and tbl.Vehicles;
											local v2 = apCs and callback6(viewportSize.Model);
											if v2 then
												if (v2.Position - humanoidRootPart2.Position).Magnitude <= v then
													return viewportSize, v2, nil;
												end;
											end;
										end;
									end;
								end;
							end;
						end;
					end;
				end;
			end;
			local tbl2, v2, v3;
			huge2 = math.huge;
			if tbl.Players then
				viewportSize = thePlayers.players;
				for k, v4 in callback7(viewportSize) do
					local v5, v6 = callback4(v4);
					if v5 then
						k = callback5(v5);
						if k then
							local magnitude2 = (k.Position - humanoidRootPart2.Position).Magnitude;
							if magnitude2 <= v then
								local flag, v7, v8 = true;
								if value2 or str == "Crosshair" or value3 then
									local v9 = slot5[5][slot5[4]];
									local v10, v11 = v9:WorldToViewportPoint(k.Position);
									flag = if value2 then if v11 then flag else false else flag;
									flag, v7, v8 = if value3 then if v11 then if n2 then if (vector3.new(v10.X, v10.Y) - n2).Magnitude > n then false else flag else false else false else flag, v10, v11;
								else
								end;
								if flag then
									local v9 = if str == "Lowest Health" then v6.Health else if str == "Crosshair" then if v8 then if n2 then (vector3.new(v7.X, v7.Y) - n2).Magnitude else 1000000000 + magnitude2 else 1000000000 + magnitude2 else magnitude2;
									if v9 < huge2 then
										huge2, tbl2, v2, v3 = v9, v4, k, v6;
									else
									end;
								else
								end;
							else
							end;
						else
						end;
					else
					end;
				end;
			else
			end;
			if tbl.APCs or tbl.Drones or tbl.Vehicles then
				viewportSize = instance:FindFirstChild("Game Systems");
				if viewportSize then
					local tbl3 = {};
					if tbl.APCs then
						tbl3[#tbl3 + 1] = {viewportSize:FindFirstChild("Vehicle Workspace"), true, "APC"};
						tbl3[#tbl3 + 1] = {viewportSize:FindFirstChild("Tank Workspace"), true, "APC"};
						tbl3[#tbl3 + 1] = {viewportSize:FindFirstChild("Hovercraft Workspace"), true, "APC"};
					end;
					if tbl.Vehicles then
						local tbl4, tbl5 = theRagebotPriority.RagebotVehicleTypes and theRagebotPriority.RagebotVehicleTypes.Value or {}, {{"Vehicle Workspace", "Cars"}, {"Hovercraft Workspace", "Cars"}, {"Tank Workspace", "Tanks"}, {"Helicopter Workspace", "Helicopters"}, {"Plane Workspace", "Planes"}, {"Boat Workspace", "Boats"}, {"Submarine Workspace", "Boats"}};
						for k, v4 in callback7(tbl5) do
							if tbl4[v4[2]] then
								tbl3[#tbl3 + 1] = {viewportSize:FindFirstChild(v4[1]), false, "Vehicle"};
							end;
						end;
					end;
					if tbl.Drones then
						tbl3[#tbl3 + 1] = {viewportSize:FindFirstChild("Drone Workspace"), false, "Drone"};
					end;
					for k, v4 in callback7(tbl3) do
						local v5, v6, v7 = v4[1], v4[2], v4[3];
						if v5 then
							v4 = callback8(v5:GetChildren());
							for k2, v8 in callback7(env2:Zm(v4)) do
								k2 = v8:IsA("Model") and (if v6 then string.find(string.upper(v8.Name), "APC", 1, true) else not v6);
								if k2 then
									local attribute, attribute2 = v8:GetAttribute("Owner"), v8:GetAttribute("Team");
									local flag, flag2, flag3 = v7 == "Vehicle" and attribute2 and theTeam.Team and attribute2 == theTeam.Team.Name, callback8(v8:GetDescendants()), false;
									for k3, v9 in callback7(env2:Zm(flag2)) do
										if v9:IsA("VehicleSeat") or v9:IsA("Seat") then
											attribute2 = v9.Occupant;
											k = attribute2 and slot18:GetPlayerFromCharacter(attribute2.Parent);
											if k and k ~= theTeam then
												k3 = theTeam.Team and k.Team == theTeam.Team or (convert(k));
												if not k3 then
													flag3 = true;
													break;
												end;
											end;
										end;
									end;
									attribute2 = nil;
									if flag3 then
										attribute2 = flag3;
									else
										flag2 = attribute and attribute == theTeam.Name;
										attribute2 = if flag2 then not flag2 else not flag;
									end;
									if attribute2 then
										flag2 = callback6(v8);
										if flag2 then
											attribute = (flag2.Position - humanoidRootPart2.Position).Magnitude;
											if attribute <= v then
												local flag4, v9, v10 = true;
												if value2 or str == "Crosshair" or value3 then
													flag = slot5[5][slot5[4]];
													local v11, v12 = flag:WorldToViewportPoint(flag2.Position);
													flag4 = if value2 then if v12 then flag4 else false else flag4;
													flag4, v9, v10 = if value3 then if v12 then if n2 then if (vector3.new(v11.X, v11.Y) - n2).Magnitude > n then false else flag4 else false else false else flag4, v11, v12;
												else
												end;
												if flag4 then
													local v11 = if str == "Crosshair" then if v10 then if n2 then (vector3.new(v9.X, v9.Y) - n2).Magnitude else attribute else attribute else attribute;
													if v11 < huge2 then
													huge2, tbl2, v2, v3 = v11, {IsVehicle = true, Name = v8.Name, DisplayName = v8.Name, Model = v8, TargetType = v7}, flag2, nil;
													else
													end;
												else
												end;
											else
											end;
										else
										end;
									else
									end;
								else
								end;
							end;
						else
						end;
					end;
				else
				end;
			else
			end;
			return tbl2, v2, v3;
		end;
	end

	local function inDrone(env, arg)
		local player = env[1];
		return function()
			local character2 = player.Character;
			if not(character2) then
				return true;
			end;
			if character2:GetAttribute("Downed") == true then
				return true;
			end;
			if character2:GetAttribute("InDrone") == true then
				return true;
			end;
			local humanoid2 = character2:FindFirstChildOfClass("Humanoid");
			if humanoid2 then
				if humanoid2.Health <= 0 then
					return true;
				end;
			else
				return true;
			end;
			return false;
		end;
	end

	local function inventoryChanged(arg, arg2, env, arg3)
		local theController = env[1];
		local theKnit = env[2];
		local callback = env[3];
		return function()
			if theController.controller then
				return theController.controller;
			end;
			local v = theKnit.knit();
			if not(v) then
				return nil;
			end;
			local ok, controller2 = pcall(v.GetController, "CollectibleController");
			if ok then
				if type(controller2) == "table" then
					theController.controller = controller2;
					if controller2.InventoryChanged then
						local function fn63()
							for k, job2 in callback(theController.jobs) do
								job2.nextRun = 0;
							end;
							theController.selectionCache = nil;
							theController.carryRetryAt = {};
							local carryOwner2 = theController.carryOwner;
							for k in callback(carryOwner2) do
								if not(theKnit.isHolding(k)) then
									theController.carryOwner[k] = nil;
								end;
							end;
						end;
						theController:connect(controller2.InventoryChanged, fn63);
					end;
				end;
			end;
			return theController.controller;
		end;
	end

	local function remoteReload(arg, env, arg2, arg3)
		local theRemoteReload = env[1];
		local callback = env[2];
		local task = env[3];
		local theReloadNow = env[4];
		return function(arg4, remoteReload2, arg5)
			if theRemoteReload.remoteReload == remoteReload2 then
				return;
			end;
			local v = callback(arg4, arg5, remoteReload2);
			if not v then
				return;
			end;
			theRemoteReload.remoteReload = remoteReload2;
			task.spawn(function()
				pcall(theReloadNow.ReloadNow, v);
				if theRemoteReload.remoteReload == remoteReload2 then
					theRemoteReload.remoteReload = nil;
				end;
			end);
		end;
	end

	local function getListOfPlayerOwnedMounts(arg, arg2, arg3, env, arg4, arg5)
		local callback = env[1];
		local table = env[2];
		return function(arg6)
			local tbl, tbl2, ok, result = {}, {}, pcall(function()
				return arg6.mountInfo:GetListOfPlayerOwnedMounts():expect();
			end);
			if ok and type(result) == "table" then
				for k in callback(result) do
					if type(k) == "string" then
						if not(tbl2[k]) then
							tbl2[k] = true;
							tbl[#tbl + 1] = k;
						end;
					end;
				end;
			end;
			result = arg6.upgrades;
			for k, v in callback(result) do
				if type(v) == "table" and v.Category and v.Category ~= "Mount" and not tbl2[k] then
					local flag = false;
					pcall(function()
						flag = arg6.controller:IsItemUnlocked(k);
					end);
					if flag then
						tbl2[k] = true;
						tbl[#tbl + 1] = k;
					end;
				end;
			end;
			table.sort(tbl);
			return tbl;
		end;
	end

	local function option(env, arg)
		local slot1 = env[1];
		local theAlive = env[2];
		local task = env[5];
		local theUnloaded = env[3];
		local slot4 = env[4];
		local math = env[6];
		local callback = env[7];
		local slot8 = env[8];
		local slot9 = env[9];
		local slot10 = env[10];
		local convert = env[11];
		local v = env[12];
		return function(arg2, arg3)
			local v2 = slot1[arg2];
			if v2.busy then
				return;
			elseif not(theAlive.alive) then
				return;
			end;
			v2.busy = true;
			local generation2 = v2.generation;
			local function fn63()
				local value2 = theAlive.alive and not theUnloaded.Unloaded and generation2 == v2.generation and (arg3 or slot4[v2.toggle] and slot4[v2.toggle].Value);
				return value2;
			end;
			local function fn64(arg4)
				if fn63() then
					v2.label:SetText(v2.title .. ": " .. arg4);
				end;
			end;
			task.spawn(function()
				local v3 = math.clamp(callback(slot8[v2.option] and slot8[v2.option].Value) or v2.interval, 5, 300);
				local ok, result = xpcall(function()
					fn64("Checking...");
					local flag = arg2 == "session" and slot9 or slot10;
					return flag(fn63, fn64, v3);
				end, debug.traceback);
				if not(ok) then
					fn64("Error - retrying");
					warn("[Rewards/" .. arg2 .. "] " .. convert(result));
				end;
				v2.nextAt = v.clock() + (ok and callback(result) or 20);
				v2.busy = false;
			end);
		end;
	end

	local function duoMinHealth(env, arg, arg2, arg3)
		local callback = env[1];
		local convert = env[2];
		local callback2 = env[3];
		local getSetting = env[4];
		local task = env[5];
		local callback3 = env[6];
		local player = env[7];
		local vector3 = env[8];
		local callback4 = env[9];
		local vector32 = env[10];
		local convert2 = env[11];
		local callback5 = env[12];
		local getSetting2 = env[13];
		local math = env[14];
		return function(arg4, setting)
			local v, n = callback(arg4.types, true);
			if not(v) then
				return n;
			end;
			if convert(v) then
				return;
			end;
			n = callback2();
			if not n then
				getSetting("Loading the repair zone");
				task.wait(0.5);
				return;
			end;
			arg4 = callback3(n.Position, {n, v, player.Character});
			arg4 = vector3.new(n.Position.X, arg4.Y + 4, n.Position.Z);
			if (v:GetPivot().Position - arg4).Magnitude > 12 then
				callback4(v, vector32.new(arg4));
			end;
			n = callback3(arg4 + vector3.new(0, 0, -65), {v, player.Character}) + vector3.new(0, 3, 0);
			convert2({role = "quest", partner = setting, task = "shoot", zone = callback5(arg4), stand = callback5(n), minHealth = getSetting2("DuoMinHealth", 700, 300, 3000)});
			setting = v:FindFirstChild("Health");
			getSetting("Taking fire in " .. v.Name .. " (" .. (setting and math.floor(setting.Value) or 0) .. " HP)");
			task.wait(0.3);
		end;
	end

	local function tool(env, arg, arg2)
		local callback2 = env[3];
		local callback3 = env[4];
		local instance = env[5];
		local convert = env[1];
		local callback = env[2];
		return function()
			local v;
			local n, v2 = -1;
			local function fn63(object)
				if object then
					if not(object:IsA("Tool")) then
						return;
					end;
				else
					return;
				end;
				local v3 = convert(object.Name);
				if not(v3) then
					return;
				end;
				local v4 = callback(v3, object.Name);
				if v4 > n then
					v, n, v2 = object, v4, v3;
				end;
			end;
			local backpack2 = callback2();
			if backpack2 then
				for k, child in callback3(backpack2:GetChildren()) do
					fn63(child);
				end;
			end;
			backpack2 = instance:FindFirstChildOfClass("Backpack");
			if backpack2 then
				for k, child in callback3(backpack2:GetChildren()) do
					fn63(child);
				end;
			end;
			backpack2, fn63 = v, v2;
			return backpack2, fn63;
		end;
	end

	local function delegated(arg, env, arg2, arg3)
		local convert = env[1];
		local theDelegated = env[2];
		local slot3 = env[3];
		return function(arg4)
			local delegated2 = theDelegated.delegated;
			for k in convert(delegated2) do
				if k ~= arg4 then
					theDelegated.delegated[k] = nil;
					if slot3[k] then
						if slot3[k].Value then
							pcall(function()
								slot3[k]:SetValue(false);
							end);
						end;
					end;
				end;
			end;
		end;
	end
end

do
	local function dir(arg, env, arg2)
		local theList = env[1];
		return function(arg3, arg4)
			local unit, list = arg3.Unit, theList.list;
			arg3 = #list;
			for i = arg3, 1, -1 do
				local v = list[i];
				if v.dir:Dot(unit) > 0.99999 then
					i = v.owner ~= false and v.owner == theList.owner(arg4);
					return i;
				end;
			end;
			return false;
		end;
	end

	local function enumType(arg, arg2, env, arg3, arg4)
		local convert = env[1];
		local table = env[2];
		local callback = env[3];
		return function(arg5, ...)
			local tbl = {};
			H:Wm(tbl, 0, ...);
			if tbl[1] == "giveUp" then
				local tbl2 = {};
				local n = #tbl;
				for i = 4, n, 1 do
					local v = tbl[i];
					if convert(v) == "EnumItem" then
						if v.EnumType == Enum.KeyCode then
							table.insert(tbl2, v);
						end;
					end;
				end;
				pcall(function()
					callback().NobulemGiveUpBinding = {callback = tbl[2], keys = tbl2};
				end);
			end;
		end;
	end

	local function set(env)
		local callback = env[1];
		local getSetting = env[2];
		local callback2 = env[3];
		local getSetting2 = env[4];
		local callback3 = env[5];
		local callback4 = env[6];
		local convert = env[7];
		local slot8 = env[8];
		local convert2 = env[9];
		local theSet = env[10];
		return function(arg, weapon, object)
			local function fn63(arg2, arg3, arg4)
				if weapon[arg2] == nil then
					return;
				end;
				local v = arg:base(weapon, arg2, "weapons");
				arg:write(weapon, arg2, arg3 and arg4 or v, "weapons");
			end;
			local v = callback(object, weapon, arg.vehicle);
			if type(weapon.FireRate) == "number" then
				local v2 = arg:base(weapon, "FireRate", "weapons");
				fn63("FireRate", getSetting("VehicleGunRapidFire"), callback2(v2, getSetting2("VehicleGunFireRateMult", 3, 1, 20)));
			end;
			fn63("BulletSpread", getSetting("VehicleGunNoSpread"), 0);
			fn63("LockOnTime", getSetting("VehicleGunInstantLock"), 0);
			fn63 = v and (getSetting("VehicleGunRapidFire") or getSetting("VehicleGunNoSpread"));
			if fn63 then
				if callback3() then
					callback4(object, arg.vehicle, v);
				end;
			end;
			if object then
				if object.Parent then
					fn63 = getSetting("VehicleGunNoOverheat");
					local v2 = fn63 and (convert(v));
					slot8[object] = v2 and true or nil;
					if v2 then
						convert2(object);
					end;
					theSet.set(object, weapon, fn63 and theSet.supports(v));
				end;
			end;
		end;
	end

	local function antiAFK(env2, arg, arg2, env, arg3, arg4)
		local convert = env[1];
		local thePrepare = env[2];
		local table = env[3];
		local convert2 = env[4];
		local theDropped = env[5];
		local getSetting = env[6];
		local theSwallowFlag = env[7];
		local thePause = env[8];
		local callback = env[9];
		local theLocalBTEnabled = env[10];
		local task = env[11];
		local callback2 = env[12];
		local callback3 = env[13];
		local convert3 = env[14];
		local callback4 = env[15];
		local slot16 = env[16];
		local convert4 = env[17];
		local instance = env[18];
		local slot19 = env[19];
		return function(arg5, ...)
			if convert(arg5) ~= "Instance" then
				return;
			end;
			local name2, v, v2 = arg5.Name;
			local prepare2 = name2 == "BulletHit" or name2 == "Equip" and thePrepare.prepare;
			if prepare2 then
				v2 = table.pack(...);
				v = if thePrepare.prepare then thePrepare.prepare(arg5, v2) else v;
			else
			end;
			if name2 == "BulletHit" then
				if not(checkcaller()) then
					if convert2(v2) then
						theDropped.dropped = theDropped.dropped + 1;
						return true;
					end;
				end;
				if v then
					prepare2 = table.unpack;
					local v3 = callback5(prepare2(v, 1, v.n));
					return true, getSetting(arg5, "FireServer", env2:Zm(v3));
				end;
				return;
			end;
			if v then
				prepare2 = table.unpack;
				local v3 = callback5(prepare2(v, 1, v.n));
				return true, getSetting(arg5, "FireServer", env2:Zm(v3));
			end;
			if name2 == "FireTurret" then
				if theSwallowFlag.swallowFlag(...) then
					return true;
				end;
			end;
			if name2 == "FireGun" then
				if thePause.Enabled then
					thePause.pause(0.4);
				end;
				local v3, nobulemTraceLocalShot = table.pack(...), callback().NobulemTraceLocalShot;
				if nobulemTraceLocalShot then
					if theLocalBTEnabled.LocalBTEnabled then
						if theLocalBTEnabled.LocalBTEnabled.Value then
							task.defer(nobulemTraceLocalShot, v3[1], v3[4]);
						end;
					end;
				end;
				if callback2(arg5, v3) then
					return true;
				end;
				return;
			end;
			if name2 == "RegisterTurretHit" then
				prepare2 = table.pack(...);
				if callback3() then
					local v3 = convert3(prepare2[1]);
					if v3 then
						if callback4(prepare2[5], v3) then
							slot16[5][slot16[4]] += 1;
						end;
					end;
				end;
				local v3 = convert4(prepare2);
				if v3 then
					local unpack = table.unpack;
					local v4 = callback5(unpack(v3, 1, v3.n));
					return true, getSetting(arg5, "FireServer", env2:Zm(v4));
				end;
				return;
			end;
			if name2 == "SendAFK" then
				if arg5 == instance:FindFirstChild("SendAFK") then
					if slot19[5][slot19[4]] then
						if theLocalBTEnabled.AntiAFK then
							if theLocalBTEnabled.AntiAFK.Value then
								return true;
							end;
						end;
					end;
				end;
			end;
			if name2 == "FDMG" then
				if thePause.Enabled then
					return true;
				elseif theLocalBTEnabled.DisableFallDamage then
					if theLocalBTEnabled.DisableFallDamage.Value then
						return true;
					end;
				end;
			end;
			if name2 == "SuffocatePlayer" then
				if theLocalBTEnabled.AntiDrown then
					if theLocalBTEnabled.AntiDrown.Value then
						return true;
					end;
				end;
			end;
		end;
	end

	local function bSpeedHuge(arg, env, arg2)
		local callback = env[1];
		local math = env[2];
		local convert = env[3];
		local thePack = env[4];
		return function(arg3, arg4, arg5, arg6)
			local v, v2 = callback(arg4, arg5);
			local n = v - arg5;
			local magnitude2 = n.Magnitude;
			if magnitude2 < 0.001 then
				return nil;
			elseif magnitude2 ~= magnitude2 then
				return nil;
			elseif magnitude2 == math.huge then
				return nil;
			end;
			local n2, v3 = n / magnitude2, math.min(magnitude2, math.max(1, (convert(arg6.BSpeed) or 0) / 60));
			n, magnitude2 = {{arg5, n2, v3}, {v - n2 * v3, n2, v3}}, thePack.pack;
			return magnitude2(arg3, arg4, v, n, v2, arg6), n2;
		end;
	end

	local function guns(env, arg)
		local convert = env[1];
		local slot2 = env[2];
		return function(arg2)
			local tbl = {};
			for k, v in convert(arg2) do
				k = slot2[v];
				if k then
					if k.land then
						tbl[#tbl + 1] = k.folder;
					elseif k.guns then
						tbl[#tbl + 1] = k.folder;
					end;
				end;
			end;
			return tbl;
		end;
	end

	local function relayed(env, arg)
		local callback = env[1];
		local theOutgoing = env[2];
		local callback2 = env[3];
		local callback3 = env[4];
		local convert = env[5];
		local v = env[6];
		local theName = env[7];
		local slot8 = env[8];
		local slot9 = env[9];
		local httpService = env[10];
		local callback4 = env[11];
		local convert2 = env[12];
		return function()
			local result, outgoing = callback(), theOutgoing.outgoing;
			if result then
				if outgoing then
					if not(callback2()) then
						return;
					end;
				else
					return;
				end;
			else
				return;
			end;
			if callback3() then
				theOutgoing.relayed = nil;
				return;
			end;
			local v2 = convert(outgoing);
			local flag = v2 ~= theOutgoing.relaySent or v.clock() - (theOutgoing.relaySentAt or 0) > 3.5;
			local tbl = {job = game.JobId, name = theName.Name, partner = result, msg = flag and outgoing or nil};
			outgoing, result = pcall(slot8, {Url = slot9, Method = "POST", Body = httpService:JSONEncode(tbl), Headers = {["Content-Type"] = "application/json", ["X-Nobulem-Key"] = callback4()}});
			if outgoing then
				if type(result) ~= "table" then
					return;
				elseif convert2(result.StatusCode) ~= 200 then
					return;
				end;
			else
				return;
			end;
			outgoing, tbl = pcall(httpService.JSONDecode, httpService, result.Body);
			if outgoing then
				if type(tbl) ~= "table" then
					return;
				end;
			else
				return;
			end;
			if flag then
				theOutgoing.relaySent, theOutgoing.relaySentAt = v2, v.clock();
			end;
			if type(tbl.partner) == "table" then
				theOutgoing.relayed, theOutgoing.relayedAt = tbl.partner, v.clock();
			else
				theOutgoing.relayed = nil;
			end;
		end;
	end

	local function labels(arg, env, arg2)
		local theLabels = env[1];
		return function(textLabel, arg3)
			if textLabel then
				if theLabels.labels[textLabel] ~= arg3 then
					theLabels.labels[textLabel] = arg3;
					textLabel:SetText(arg3);
				end;
			end;
		end;
	end

	local function packages(arg, arg2, arg3, env)
		local slot1 = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local instance = env[4];
		local slot5 = env[5];
		return function()
			if slot1[5][slot1[4]] then
				if slot2[5][slot2[4]] then
					local v, v2 = slot1[5][slot1[4]], slot2[5][slot2[4]];
					return v, v2;
				end;
			end;
			if not slot3[5][slot3[4]] then
				local packages2 = instance:FindFirstChild("Packages");
				local knit2 = packages2 and (packages2:FindFirstChild("Knit"));
				if not(knit2) then
					return nil;
				end;
				local ok, result = pcall(slot5, knit2);
				if ok then
					if type(result) ~= "table" then
						return nil;
					end;
				else
					return nil;
				end;
				slot3[5][slot3[4]] = result;
			end;
			local ok, result = pcall(slot3[5][slot3[4]].GetController, "RocketController");
			local ok2, result2 = pcall(slot3[5][slot3[4]].GetService, "RocketService");
			if ok then
				if ok2 then
					if type(result) == "table" then
						if type(result2) == "table" then
							slot1[5][slot1[4]], slot2[5][slot2[4]] = result, result2;
						end;
					end;
				end;
			end;
			result, ok2 = slot1[5][slot1[4]], slot2[5][slot2[4]];
			return result, ok2;
		end;
	end

	local function shapes(env, arg)
		local vector3 = env[1];
		local table = env[2];
		return function(arg2, arg3, arg4)
			local v = arg2[arg3];
			if not(v) then
				return;
			end;
			while#v.Shapes < arg4 do
				arg3 = vector3.new("Line");
				arg3.Thickness = 2;
				arg3.Transparency = 1;
				arg3.Visible = false;
				arg3.ZIndex = 999;
				table.insert(v.Shapes, arg3);
			end;
		end;
	end

	local function aliveToggle(env, arg)
		local theAlive = env[1];
		local convert = env[2];
		return function(arg2, arg3)
			local alive2 = theAlive.alive and convert(arg2._toggle[arg3]);
			return alive2;
		end;
	end

	local function guiObject(arg, arg2)
		return function(arg3)
			local parent2 = arg3;
			while parent2 and not parent2:IsA("LayerCollector") do
				if parent2:IsA("GuiObject") then
					if not(parent2.Visible) then
						return false;
					end;
				end;
				parent2 = parent2.Parent;
			end;
			local flag, v = parent2 ~= nil;
			if flag then
				arg3 = parent2:IsA("ScreenGui");
				v = if arg3 then parent2.Enabled else not arg3;
			else
				v = flag;
			end;
			return v;
		end;
	end

	local function fn63(arg, env)
		local slot1 = env[1];
		local callback = env[2];
		return function(arg2)
			if slot1[arg2] then
				callback();
			end;
		end;
	end

	local function ghosts(env)
		local getSetting = env[1];
		local theGhosts = env[2];
		local callback = env[3];
		local getSetting2 = env[4];
		local getSetting3 = env[5];
		local theFromRGB = env[6];
		local convert = env[7];
		local vector3 = env[8];
		local slot9 = env[9];
		local task = env[10];
		local convert2 = env[11];
		local slot12 = env[12];
		return function(object)
			if getSetting("HitChamsOnlyLast") then
				while true do
					local ghosts2 = theGhosts.ghosts;
					if not ghosts2[1] then
						break;
					end;
					callback(theGhosts.ghosts[1]);
				end;
			end;
			while true do
				local n = #theGhosts.ghosts;
				if not(n >= 12) then
					break;
				end;
				callback(theGhosts.ghosts[1]);
			end;
			local HitChamsType, HitChamsFillColor, HitChamsOutlineColor, model2 = getSetting2("HitChamsType", "Neon"), getSetting3("HitChamsFillColor", theFromRGB.fromRGB(255, 100, 255)), getSetting3("HitChamsOutlineColor", theFromRGB.fromRGB(255, 0, 255)), Instance.new("Model");
			model2.Name = "NobulemHitChams";
			local tbl = {};
			local kindNames = theGhosts.kindNames;
			for k in convert(kindNames) do
				local flag = k ~= "HumanoidRootPart" and object:FindFirstChild(k);
				if flag then
					if flag:IsA("BasePart") then
						local part2 = Instance.new("Part");
						part2.Anchored = true;
						part2.CanCollide = false;
						part2.CanTouch = false;
						part2.CanQuery = false;
						part2.CastShadow = false;
						part2.Size = k == "Head" and vector3.new(1.2, 1.2, 1.2) or flag.Size;
						part2.CFrame = flag.CFrame;
						part2.Color = HitChamsFillColor;
						part2.Material = HitChamsType == "ForceField" and Enum.Material.ForceField or HitChamsType == "Glass" and Enum.Material.Glass or Enum.Material.Neon;
						part2.Transparency = HitChamsType == "Outline" and 0.99 or HitChamsType == "ForceField" and 0 or 0.45;
						if k == "Head" then
							part2.Shape = Enum.PartType.Ball;
						end;
						part2.Parent = model2;
						tbl[#tbl + 1] = part2;
					end;
				end;
			end;
			if#tbl == 0 then
				model2:Destroy();
				return;
			end;
			local highlight, v;
			if HitChamsType == "Outline" or getSetting("HitChamsThroughWalls") then
				highlight = Instance.new("Highlight");
				highlight.FillColor = HitChamsFillColor;
				highlight.OutlineColor = HitChamsOutlineColor;
				highlight.FillTransparency = HitChamsType == "Outline" and 1 or 0.6;
				highlight.DepthMode = getSetting("HitChamsThroughWalls") and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded;
				highlight.Parent = model2;
				v = highlight;
			else
				v = highlight;
			end;
			model2.Parent = slot9;
			theGhosts.ghosts[#theGhosts.ghosts + 1] = model2;
			task.delay(getSetting2("HitChamsDuration", 1), function()
				if not(model2.Parent) then
					return;
				end;
				local HitChamsFade = getSetting2("HitChamsFade", "Fade");
				if HitChamsFade ~= "None" then
					local tweenInfo = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
					for k, v2 in convert2(tbl) do
						k = {Transparency = 1};
						if HitChamsFade == "Expand" then
							k.Size = v2.Size * 1.6;
						end;
						if HitChamsFade == "Rise" then
							k.CFrame = v2.CFrame + vector3.new(0, 4, 0);
						end;
						slot12:Create(v2, tweenInfo, k):Play();
					end;
					if v then
						slot12:Create(v, tweenInfo, {FillTransparency = 1, OutlineTransparency = 1}):Play();
					end;
					task.wait(0.35);
				end;
				callback(model2);
			end);
		end;
	end

	local function artilleryEnabled(arg, env, arg2, arg3, arg4)
		local theSilent = env[1];
		local callback = env[2];
		local callback2 = env[3];
		local theGravity = env[4];
		return function(instance, arg5, arg6)
			local silent = theSilent.Silent;
			if silent then
				if silent.Enabled then
					if silent.IsTargeting then
						if not(theSilent.ArtilleryEnabled()) then
							return nil;
						end;
					else
						return nil;
					end;
				else
					return nil;
				end;
			else
				return nil;
			end;
			if type(instance) ~= "table" then
				return nil;
			elseif callback(arg5) ~= "Instance" then
				return nil;
			elseif callback(arg6) ~= "Vector3" then
				return nil;
			end;
			local value2 = rawget(instance, "overrideAim");
			if value2 == true then
				return nil;
			elseif type(value2) == "table" then
				if value2[arg5] then
					return nil;
				end;
			end;
			value2 = rawget(instance, "allSettings");
			local flag = type(value2) == "table" and value2[arg5];
			if type(flag) ~= "table" then
				return nil;
			elseif not(theSilent.IsArtillery(flag, arg5)) then
				return nil;
			end;
			arg5 = callback2(flag.BulletSpeed);
			if not arg5 then
				return nil;
			end;
			value2 = rawget(instance, "vehicle");
			instance = theSilent.ArtilleryAimPart and theSilent.ArtilleryAimPart(value2) or silent.Target;
			if callback(instance) ~= "Instance" then
				return nil;
			elseif instance:IsA("BasePart") then
				if not(instance.Parent) then
					return nil;
				end;
			else
				return nil;
			end;
			if callback(value2) == "Instance" then
				if instance:IsDescendantOf(value2) then
					return nil;
				end;
			end;
			local highArc, position2, v, n = theSilent.HighArc, instance.Position, theSilent.PartVelocity(instance), theGravity.Gravity * (callback2(flag.BulletDrop) or 1);
			return (highArc(arg6, position2, v, arg5, n, 0, nil, false, flag.Distance));
		end;
	end

	local function threads(arg, arg2, env)
		local theThreads = env[1];
		local task = env[2];
		return function(arg3)
			if arg3 == coroutine.running() then
				return;
			end;
			theThreads.threads[arg3] = nil;
			if arg3 then
				if coroutine.status(arg3) ~= "dead" then
					task.cancel(arg3);
				end;
			end;
		end;
	end

	local function questBusy(env)
		local theQuestBusy = env[1];
		local textLabel = env[6];
		local callback3 = env[11];
		local v = env[14];
		local theAlive = env[2];
		local theUnloaded = env[3];
		local theAutoClaimQuestRewards = env[4];
		local callback = env[5];
		local convert = env[7];
		local getSetting = env[8];
		local callback2 = env[9];
		local getSetting2 = env[10];
		local task = env[12];
		local string = env[13];
		return function(arg)
			if theQuestBusy.questBusy then
				return;
			end;
			theQuestBusy.questBusy = true;
			local function fn64()
				local value2 = theAlive.alive and not theUnloaded.Unloaded and (arg or theAutoClaimQuestRewards.AutoClaimQuestRewards and theAutoClaimQuestRewards.AutoClaimQuestRewards.Value);
				return value2;
			end;
			local ok, result = pcall(function()
				local playerQuests = callback();
				local BrandService = playerQuests and playerQuests.GetService("BrandService");
				playerQuests = BrandService and BrandService.PlayerQuests and BrandService.PlayerQuests:Get();
				if type(playerQuests) ~= "table" then
					textLabel:SetText("Quests: Data unavailable");
					return;
				end;
				local n, n2, n3 = 0, 0, 0;
				for k, playerQuest in convert(playerQuests) do
					if not(fn64()) then
						return;
					end;
					if type(playerQuest) == "table" then
						if playerQuest.Claimed then
							n = n + 1;
						else
							if playerQuest.Completed then
								BrandService = getSetting("BrandService");
								local v2, v3 = callback2(BrandService and BrandService:FindFirstChild("ClaimReward"), fn64, k);
								if v2 then
									if v3 then
										local n4 = n2 + 1;
										getSetting2("Quest Reward", "Claimed " .. callback3(k), 4, nil, "success");
										n2 = n4;
									else
									end;
								else
								end;
								task.wait(0.5);
							else
								n3 = n3 + 1;
							end;
						end;
					else
					end;
				end;
				textLabel:SetText(string.format("Quests: %d claimed | %d in progress | %d done", n2, n3, n));
			end);
			if not(ok) then
				textLabel:SetText("Quests: Error - retrying");
				warn("[Rewards/quests] " .. callback3(result));
			end;
			theQuestBusy.nextQuest = v.clock() + 30;
			theQuestBusy.questBusy = false;
		end;
	end

	local function damageDistance(env, arg)
		local callback = env[1];
		return function(arg2)
			if arg2.damage then
				callback(arg2.name, arg2.damage, arg2.distance, arg2.health);
			end;
		end;
	end

	local function connectConnections(env, arg, arg2, arg3)
		local slot1 = env[1];
		return function(arg4, arg5, arg6)
			local v = slot1:connect(arg5, arg6);
			arg4.connections[v] = true;
			return v;
		end;
	end

	local function manualHeartbeat(arg, env, arg2)
		local v = env[1];
		local theManualCash = env[2];
		return function(arg3, arg4)
			local activeLease2 = arg3.activeLease;
			arg3 = activeLease2 and (if arg4 then activeLease2.name == arg4 else not arg4);
			if arg3 then
				activeLease2.heartbeat = v.clock();
				return true;
			end;
			if not(arg4) then
				if theManualCash.manualCash then
					theManualCash.manualHeartbeat = v.clock();
					return true;
				end;
			end;
			return false;
		end;
	end

	local function protected(env)
		local theAlive = env[1];
		local textLabel = env[2];
		local theProtected = env[3];
		local task = env[4];
		return function()
			while theAlive.alive do
				local enabled2 = theProtected.Enabled;
				local str = (if enabled2 then not enabled2 else "Off") or theProtected.Protected and "Protected";
				textLabel:SetText("God Mode: " .. (str or "Paused"));
				task.wait(0.25);
			end;
		end;
	end

	local function fn64(arg, env, arg2)
		local callback = env[1];
		local callback2 = env[2];
		local slot3 = env[3];
		return function(arg3)
			local v = callback();
			if not v then
				return false;
			end;
			slot3[5][slot3[4]] = callback2();
			return (pcall(function()
				v:FireServer(arg3);
			end));
		end;
	end

	local function reloadRocket(env, arg, arg2, arg3)
		local slot1 = env[1];
		local task = env[2];
		local theAmmo = env[3];
		local callback = env[4];
		local convert = env[5];
		return function(arg4)
			local weapon2 = arg4.weapon;
			if slot1[weapon2] then
				while slot1[weapon2] do
					task.wait(0.1);
				end;
				local v = theAmmo.Ammo(arg4);
				return v > 0;
			end;
			local v, v2 = callback();
			if not v2 or not weapon2.Parent then
				return false;
			end;
			if weapon2:IsA("Tool") then
				if not(convert(weapon2)) then
					return false;
				end;
			end;
			slot1[weapon2] = true;
			local ok, result = pcall(function()
				local v3 = v2:ReloadRocket(weapon2, arg4.vehicle or weapon2);
				if type(v3) == "table" then
					if type(v3.expect) == "function" then
						return v3:expect();
					end;
				end;
				return v3;
			end);
			slot1[weapon2] = nil;
			if ok then
				if type(result) == "number" then
					if result > 0 then
						if weapon2.Parent then
							pcall(weapon2.SetAttribute, weapon2, "RocketsLeft", result);
							return true;
						end;
					end;
				end;
			end;
			return false;
		end;
	end

	local function aFKDetection(arg, arg2, env, arg3, arg4, arg5)
		local slot1 = env[1];
		local slot2 = env[2];
		return function(object)
			if not object or object.Name ~= "AFKDetection" then
				return;
			elseif not(object:IsA("LocalScript")) then
				return;
			end;
			if slot1[5][slot1[4]] ~= object then
				slot1[5][slot1[4]], slot2[5][slot2[4]] = object, object.Enabled;
			end;
			pcall(function()
				object.Enabled = false;
			end);
		end;
	end

	local function raycast(env, arg)
		local slot1 = env[1];
		local vector3 = env[2];
		return function(arg2, part)
			local raycastParams = RaycastParams.new();
			raycastParams.FilterDescendantsInstances = part or {};
			part = slot1:Raycast(arg2 + vector3.new(0, 80, 0), vector3.new(0, -250, 0), raycastParams);
			return part and part.Position or arg2;
		end;
	end

	local function randomCFrame(arg, arg2, env)
		local getSetting = env[1];
		local v = env[2];
		local theRandomCFrame = env[3];
		local vector3 = env[4];
		local vector32 = env[5];
		local math = env[6];
		return function(arg3)
			local TKStrafeDistance, TKStrafeHeight = getSetting("TKStrafeDistance", 45), getSetting("TKStrafeHeight", 25);
			if getSetting("TKStrafeMode", "Orbit") == "Random" then
				local v2, randomCFrame2 = v.clock(), theRandomCFrame.RandomCFrame;
				if if randomCFrame2 then v2 - theRandomCFrame.RandomAt > 0.09 else not randomCFrame2 then
					theRandomCFrame.RandomAt = v2;
					theRandomCFrame.RandomCFrame = vector3.lookAt(arg3 + vector32.new((math.random() * 2 - 1) * TKStrafeDistance, math.random() * math.max(TKStrafeDistance * 0.35, 1) + TKStrafeHeight, (math.random() * 2 - 1) * TKStrafeDistance), arg3);
				end;
				return theRandomCFrame.RandomCFrame;
			end;
			local n = getSetting("TKStrafeSpeed", 150) * 0.12;
			local v2 = math.rad(360 * (v.clock() * n % 1));
			local n2, lookAt2 = vector3.Angles(0, v2, 0) * vector3.new(0, 0, TKStrafeDistance) + (arg3 + vector32.new(0, TKStrafeHeight, 0)), vector3.lookAt;
			return lookAt2(n2.Position, arg3);
		end;
	end

	local function angularSpeed(env, arg)
		local slot1 = env[1];
		local slot3 = env[3];
		local convert = env[2];
		return function(arg2, arg3, arg4, arg5)
			if type(slot1) == "function" then
				local tbl, tbl2 = {}, {};
				local function fn65(arg6)
					local ok, result = pcall(slot1, "table", arg6, false);
					if ok and type(result) == "table" then
						for k, v in convert(result) do
							if not(tbl[v]) then
								tbl[v] = true;
								tbl2[#tbl2 + 1] = v;
							end;
						end;
					end;
				end;
				if arg2 then
					fn65({Keys = {"vehicle", "turretGui"}});
				end;
				if arg3 then
					fn65({Keys = {"LerpAlpha", "AngularSpeed"}});
				end;
				if arg5 then
					fn65({Keys = {"FireGun", "OverheatMonitor"}});
				end;
				if arg4 then
					fn65({Keys = {"seeker", "TargetList", "vehicle"}});
				end;
				return tbl2;
			end;
			if type(slot3) == "function" then
				arg4, arg5 = pcall(slot3, true);
				if arg4 then
					if type(arg5) == "table" then
						return arg5;
					end;
				end;
			end;
			return {};
		end;
	end

	local function parentIsA(env, arg)
		local instance = env[1];
		local slot2 = env[2];
		return function(arg2, object)
			local gameSystems, v = instance:FindFirstChild("Game Systems"), object;
			while v and v ~= gameSystems do
				object = v.Parent;
				if object then
					if object.Parent == gameSystems then
						if slot2[object.Name] then
							if v:IsA("Model") then
								return v;
							end;
						end;
					end;
				end;
				v = object;
			end;
		end;
	end

	local function currentPilot(env2, arg, arg2, env, arg3)
		local v = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local table = env[4];
		local instance = env[5];
		local callback = env[6];
		local string = env[7];
		local callback2 = env[8];
		return function()
			local gameSystems = v.clock();
			if gameSystems - slot2[5][slot2[4]] < 0.5 then
				return slot3;
			end;
			slot2[5][slot2[4]] = gameSystems;
			table.clear(slot3);
			gameSystems = instance:FindFirstChild("Game Systems");
			if not gameSystems then
				return slot3;
			end;
			local v2 = callback3(gameSystems:GetChildren());
			for k, v3 in callback(env2:Zm(v2)) do
				if string.sub(v3.Name, -9) == "Workspace" then
					gameSystems = callback3(v3:GetChildren());
					for k2, v4 in callback(env2:Zm(gameSystems)) do
						k = v4:IsA("Model") and v4:GetAttribute("MountType");
						if k and k ~= "UAV" and not v4:GetAttribute("LargeDrone") and not v4:GetAttribute("Exploded") and not v4:GetAttribute("Removing") then
							callback2(v4:GetAttribute("CurrentPilot"), v4, 1);
							callback2(v4:GetAttribute("Pilot"), v4, 1);
							k2 = v4:FindFirstChild("Passengers");
							if k2 then
								local v5 = callback3(k2:GetChildren());
								for k3, v6 in callback(env2:Zm(v5)) do
									callback2(v6.Name, v4, 1);
								end;
							end;
							callback2(v4:GetAttribute("Owner"), v4, 2);
						end;
					end;
				end;
			end;
			return slot3;
		end;
	end

	local function filterType()
		return function(arg)
			return arg.FilterType;
		end;
	end

	local function worker(arg, arg2, env, arg3, arg4)
		local ctx = env[1];
		local callback = env[2];
		return function(arg5, arg6, arg7)
			ctx:diagnosticFailure(arg6, "Worker error: " .. callback(arg7));
			warn("[Farming/" .. arg6 .. "] " .. callback(arg7));
			arg5:Abort(arg6);
		end;
	end

	local function device(env, arg)
		local theTouchEnabled = env[1];
		return function(arg2)
			local controller2 = arg2.controller;
			arg2 = controller2 and controller2.device == "Mobile" or theTouchEnabled.TouchEnabled and not theTouchEnabled.MouseEnabled;
			return arg2;
		end;
	end

	local function smoke(arg, arg2, arg3, env)
		local player = env[1];
		return function(arg4, arg5, part)
			local position2, position3 = arg5.smoke.Position, part.Position;
			local n = position3 - position2;
			if n.Magnitude <= 0.01 then
				return;
			end;
			local unit, fireRemote, vehicle2, gun2, smoke2, tbl, vehicle3 = n.Unit, arg4.fireRemote, arg5.vehicle, arg5.gun, arg5.smoke, {}, arg5.vehicle;
			H:Wm(tbl, 0, vehicle3, player.Character);
			fireRemote:FireServer(vehicle2, gun2, smoke2, position2, unit, position3, tbl);
			arg4.hitRemote:FireServer(arg5.gun, arg5.smoke, arg5.vehicle, {hitPart = part, hitPoint = position3, normal = -unit, origin = position2, direction = unit}, arg5.clientValues);
			arg4.shots = arg4.shots + 1;
		end;
	end

	local function fn65(env, arg, arg2)
		local slot1 = env[1];
		return function(arg3, arg4)
			local v = slot1[arg3];
			if v == nil then
				return arg4;
			elseif v.Value == nil then
				return arg4;
			end;
			return v.Value;
		end;
	end

	local function fn66(env, arg)
		local convert = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local convert2 = env[4];
		return function(arg2)
			if convert(arg2) ~= "Instance" then
				return nil;
			end;
			local v = slot2[arg2] or slot3[convert2(arg2)];
			return v;
		end;
	end

	local function maxRecoilPower(arg, env, arg2, arg3)
		local slot1 = env[1];
		local callback = env[2];
		local slot3 = env[3];
		local slot4 = env[4];
		local callback2 = env[5];
		local math = env[6];
		local callback3 = env[7];
		local table = env[8];
		local convert = env[10];
		local theLastDamage = env[11];
		local theTeleportHit = env[9];
		return function(arg4, camera, arg5, part, arg6)
			if slot1:isLoadingTarget(part) then
				return false, 0;
			end;
			arg6 = arg6 or {};
			local n = callback();
			local humanoidRootPart2 = n and (n:FindFirstChild("HumanoidRootPart"));
			if humanoidRootPart2 then
				if part then
					if not(part.Parent) then
						return false, 0;
					end;
				else
					return false, 0;
				end;
			else
				return false, 0;
			end;
			if slot3 then
				if not slot4 then
					return false, 0;
				end;
			else
				return false, 0;
			end;
			local v = callback2(arg4, arg5, n, humanoidRootPart2);
			if not v then
				return false, 0;
			end;
			local position2 = part.Position;
			n = position2 - v;
			humanoidRootPart2 = n.Magnitude;
			if humanoidRootPart2 < 1 then
				return false, 0;
			elseif humanoidRootPart2 ~= humanoidRootPart2 then
				return false, 0;
			elseif humanoidRootPart2 == math.huge then
				return false, 0;
			end;
			local n2 = n / humanoidRootPart2;
			n = callback3(arg4, camera);
			local pellets2 = n.pellets;
			pellets2 = if arg6.pelletOverride then math.max(1, math.floor(arg6.pelletOverride)) else pellets2;
			local tbl = {};
			tbl.FireRate = camera.FireRate;
			tbl.BSpeed = camera.BSpeed;
			tbl.Magnitude = camera.Magnitude;
			tbl.Distance = camera.Distance;
			tbl.MaxSpread = camera.MaxSpread;
			tbl.MaxRecoilPower = camera.MaxRecoilPower;
			tbl.Mode = camera.Mode;
			local v2 = table.create(pellets2, n2);
			camera = pcall(function()
				slot3:FireServer(v2, arg4, arg5, v, false);
			end);
			if not camera then
				return false, 0;
			end;
			local tbl2, n3 = {v, n2, humanoidRootPart2}, 0;
			for i = 1, pellets2, 1 do
				humanoidRootPart2, i = pcall(function()
					if theTeleportHit.teleportHit then
						local teleportHit = theTeleportHit.teleportHit;
						return teleportHit(slot4, arg4, part, v, tbl);
					end;
					slot4:FireServer(arg4, part, position2, {tbl2, tbl2}, -n2, tbl);
					return true;
				end);
				n3 = if humanoidRootPart2 then if i then n3 + 1 else n3 else n3;
			end;
			humanoidRootPart2 = n.perBullet * convert(part) * n3;
			theLastDamage.LastDamage = humanoidRootPart2;
			return camera and n3 > 0, humanoidRootPart2;
		end;
	end

	local function findFirstChildIsA(env)
		local slot1 = env[1];
		local instance = env[2];
		local slot3 = env[3];
		return function(arg)
			local v = slot1[arg];
			if v ~= nil then
				if v == false then
					return nil;
				end;
				return v;
			end;
			v = instance and (instance:FindFirstChild(arg));
			local settings2 = v and (v:FindFirstChild("Settings"));
			if settings2 then
				if settings2:IsA("ModuleScript") then
					local ok, result = pcall(slot3, settings2);
					if ok then
						if type(result) == "table" then
							slot1[arg] = result;
							return result;
						end;
					end;
				end;
			end;
			slot1[arg] = false;
			return nil;
		end;
	end

	local function fireModuleClient(env, arg, arg2)
		local theAlive = env[1];
		local player = env[2];
		local slot3 = env[3];
		local slot4 = env[4];
		local task = env[5];
		return function()
			local acsClient, tbl = setmetatable, {__mode = "k"};
			local v = acsClient({}, tbl);
			while theAlive.alive do
				tbl = player.Character;
				acsClient = tbl and (tbl:FindFirstChild("ACS_Client"));
				local fireModuleClient2 = acsClient and (acsClient:FindFirstChild("FireModuleClient"));
				if fireModuleClient2 then
					if not(v[fireModuleClient2]) then
						local ok, result = pcall(slot3, fireModuleClient2, true);
						if ok then
							if type(result) == "table" then
								v[fireModuleClient2] = true;
								pcall(slot4, result);
							end;
						end;
					end;
				end;
				task.wait(1);
			end;
		end;
	end

	local function gravity(env, arg, arg2)
		local theGravity = env[1];
		local thePartVelocity = env[2];
		local vector3 = env[3];
		return function(arg3, arg4, arg5, arg6, arg7, arg8)
			local n, v, n2, n3 = theGravity.Gravity * arg7, thePartVelocity.PartVelocity(arg3), (arg4 - arg5).Magnitude / arg6, arg4;
			for i = 1, 6, 1 do
				n3 = arg4 + v * (n2 + arg8) + vector3.new(0, 0.5 * n * n2 * n2, 0);
				n2 = (n3 - arg5).Magnitude / arg6;
			end;
			return n3;
		end;
	end

	local function getTagged(arg, env, arg2, arg3)
		local callback = env[1];
		local convert = env[2];
		return function(arg4)
			local v = callback();
			if not(v) then
				return nil;
			end;
			local CollectionService = game:GetService("CollectionService");
			for k, v2 in convert(CollectionService:GetTagged("ManualPump")) do
				if v2:IsDescendantOf(v) then
					return v2;
				end;
			end;
			return nil;
		end;
	end

	local function fn67(env)
		local slot1 = env[1];
		return function(arg, arg2)
			local v = slot1[arg];
			if v == nil then
				return arg2;
			end;
			return v.Value == true;
		end;
	end

	local function module(arg, env)
		local theGun = env[1];
		local v = env[2];
		local callback = env[5];
		local convert2 = env[6];
		local convert = env[3];
		local slot4 = env[4];
		return function(arg2)
			local gun2 = theGun.gun;
			if gun2.controller then
				if gun2.controller.vehicle == arg2 then
					if not(rawget(gun2.controller, "disabled")) then
						return gun2;
					end;
				end;
			end;
			if v.clock() < theGun.nextScan then
				return nil;
			end;
			theGun.nextScan = v.clock() + 2;
			gun2.controller = nil;
			local function fn68(controller2)
				if type(controller2) ~= "table" then
					return;
				end;
				if rawget(controller2, "vehicle") == arg2 and rawget(controller2, "turretGui") ~= nil and not rawget(controller2, "disabled") then
					local value2 = rawget(controller2, "turretGui");
					if convert(value2) == "Instance" then
						if value2:IsDescendantOf(slot4) then
							gun2.controller = controller2;
						end;
					end;
				elseif not(gun2.module) then
					if type(rawget(controller2, "FireGun")) == "function" then
						if type(rawget(controller2, "OverheatMonitor")) == "function" then
							gun2.module = controller2;
						end;
					end;
				end;
			end;
			if type(filtergc) == "function" then
				pcall(function()
					local table_ = filtergc("table", {Keys = {"vehicle", "turretGui"}}) or {};
					for k, v2 in callback(table_) do
						fn68(v2);
					end;
					if not(gun2.module) then
						local v2, tbl = filtergc, {};
						tbl.Keys = {"FireGun", "OverheatMonitor"};
						fn68(v2("table", tbl, true));
					end;
				end);
			elseif type(getgc) == "function" then
				local v2 = getgc;
				for k, v3 in callback(v2(true)) do
					fn68(v3);
				end;
			end;
			if gun2.module and not(gun2.aim and gun2.fire) then
				local getupvalues, fireGun2 = debug.getupvalues, gun2.module.FireGun;
				for k, v2 in convert2(getupvalues(fireGun2)) do
					if type(v2) == "table" then
						if type(rawget(v2, "CastAimRay")) == "function" then
							gun2.aim = v2;
						elseif v2 ~= gun2.module then
							if type(rawget(v2, "FireGun")) == "function" then
								gun2.fire = v2;
							end;
						end;
					end;
				end;
			end;
			return gun2.controller and gun2.aim and gun2.fire and gun2 or nil;
		end;
	end

	local function antiAFKAlive(env, arg)
		local theAlive = env[1];
		local theAntiAFK = env[2];
		local callback = env[3];
		local task = env[4];
		local slot5 = env[5];
		return function()
			while true do
				local value2 = theAlive.alive and theAntiAFK.AntiAFK and theAntiAFK.AntiAFK.Value;
				if not value2 then
					break;
				end;
				callback();
				task.wait(120);
			end;
			slot5[5][slot5[4]] = nil;
		end;
	end

	local function maxHealth(arg)
		return function(instance)
			local humanoid2 = instance:FindFirstChildOfClass("Humanoid");
			if humanoid2 then
				if humanoid2.MaxHealth > 0 then
					return humanoid2.Health, humanoid2.MaxHealth;
				end;
			end;
			humanoid2 = instance:FindFirstChild("Health");
			if humanoid2 and (humanoid2:IsA("NumberValue") or humanoid2:IsA("IntValue")) then
				local maxHealth2 = instance:FindFirstChild("MaxHealth");
				local attribute = maxHealth2 and (maxHealth2:IsA("NumberValue") or maxHealth2:IsA("IntValue")) and maxHealth2.Value or instance:GetAttribute("MaxHealth");
				attribute = if type(attribute) ~= "number" or attribute <= 0 then humanoid2.Value > 0 and humanoid2.Value or 100 else attribute;
				return humanoid2.Value, attribute;
			end;
			humanoid2 = instance:GetAttribute("Health");
			if type(humanoid2) == "number" then
				local attribute = instance:GetAttribute("MaxHealth");
				return humanoid2, if type(attribute) ~= "number" then humanoid2 > 0 and humanoid2 or 100 else if attribute <= 0 then humanoid2 > 0 and humanoid2 or 100 else attribute;
			end;
			return nil, nil;
		end;
	end

	local function launchDefer(env, arg, arg2)
		local slot1 = env[1];
		return function(arg3, ...)
			return slot1:launch("defer", 0, arg3, ...);
		end;
	end

	local function findFirstChildPersonalFaction(env)
		local instance = env[1];
		return function(object)
			local personalFactionData2, personalFactionData3 = instance:FindFirstChild("PersonalFactionData"), object:FindFirstChild("PersonalFactionData");
			personalFactionData2, personalFactionData3 = personalFactionData2 and (personalFactionData2:FindFirstChild("PersonalFaction")), personalFactionData3 and (personalFactionData3:FindFirstChild("PersonalFaction"));
			if personalFactionData2 then
				if not(personalFactionData3) then
					return false;
				end;
			else
				return false;
			end;
			return personalFactionData2.Value ~= "" and personalFactionData2.Value == personalFactionData3.Value;
		end;
	end

	local function findFirstChildName(env2, arg, env, arg2, arg3)
		local instance = env[1];
		local theName = env[2];
		local convert = env[3];
		return function()
			local tycoon2 = instance:FindFirstChild("Tycoon");
			if not(tycoon2) then
				return nil;
			end;
			local tycoons2 = tycoon2:FindFirstChild("Tycoons");
			if not(tycoons2) then
				return nil;
			end;
			tycoon2 = tycoons2:FindFirstChild(theName.Name);
			if tycoon2 then
				return tycoon2;
			end;
			tycoon2 = convert2(tycoons2:GetChildren());
			for k, v in convert(env2:Zm(tycoon2)) do
				k = v:FindFirstChild("Owner");
				if k then
					if k.Value == theName.Name then
						return v;
					end;
				end;
				if v:GetAttribute("Owner") == theName.Name then
					return v;
				end;
			end;
			return nil;
		end;
	end

	local function findFirstChildOfClassName(env, arg)
		local callback = env[1];
		local convert = env[2];
		return function()
			local flag = callback();
			local tool2 = flag and (flag:FindFirstChildOfClass("Tool"));
			flag = tool2 ~= nil and convert(tool2.Name) ~= nil;
			return flag;
		end;
	end

	local function acquiredAt(env, arg, arg2, arg3)
		local theLostAt = env[1];
		local callback = env[2];
		local callback2 = env[3];
		local callback3 = env[4];
		local v = env[5];
		local math = env[6];
		local callback4 = env[7];
		local callback5 = env[8];
		return function()
			if not(theLostAt.Enabled) then
				return;
			end;
			local v2 = callback();
			local v3, v4 = (if v2 then not v2 else callback2()) and callback3() or nil, v.clock();
			if v3 then
				theLostAt.LostAt = nil;
				if not(theLostAt.AcquiredAt) then
					theLostAt.AcquiredAt = v4;
					theLostAt.Delay = (theLostAt.DelayMs + math.random() * theLostAt.JitterMs) / 1000;
				end;
				if v4 - theLostAt.AcquiredAt >= theLostAt.Delay then
					callback4();
				end;
			else
				theLostAt.AcquiredAt = nil;
				if theLostAt.Holding then
					if v4 - theLostAt.HeldSince >= theLostAt.MinHold then
						callback5();
					end;
				end;
			end;
		end;
	end

	local function equipTool(arg, arg2, arg3, env, arg4, arg5)
		local player = env[1];
		local v = env[2];
		local task = env[3];
		return function(object)
			local character2 = player.Character;
			local humanoid2 = character2 and (character2:FindFirstChildOfClass("Humanoid"));
			if humanoid2 then
				if humanoid2.Health <= 0 then
					return false;
				end;
			else
				return false;
			end;
			if object.Parent == character2 then
				return true;
			end;
			pcall(humanoid2.EquipTool, humanoid2, object);
			humanoid2 = v.clock() + 1;
			while true do
				local flag = object.Parent ~= character2 and v.clock() < humanoid2;
				if not flag then
					break;
				end;
				task.wait();
			end;
			return object.Parent == character2;
		end;
	end

	local function ragebotIgnore(arg, arg2, env, arg3, arg4)
		local slot1 = env[1];
		local slot2 = env[2];
		local theRagebotIgnore = env[3];
		local convert = env[4];
		local convert2 = env[5];
		return function(player)
			if player == slot1 then
				return nil;
			end;
			local character2 = player.Character;
			if slot2:isPlayerLoading(player, character2) then
				return nil;
			end;
			if character2 then
				if not(character2.Parent) then
					return nil;
				end;
			else
				return nil;
			end;
			local humanoid2 = character2:FindFirstChildOfClass("Humanoid");
			if humanoid2 then
				if humanoid2.Health <= 0 then
					return nil;
				end;
			else
				return nil;
			end;
			if character2:FindFirstChildOfClass("ForceField") then
				return nil;
			end;
			local value2 = theRagebotIgnore.RagebotIgnore and theRagebotIgnore.RagebotIgnore.Value;
			if value2 then
				if value2.Friends then
					if convert(player) then
						return nil;
					end;
				end;
				if value2.Faction then
					if convert2(player) then
						return nil;
					end;
				end;
			end;
			return character2, humanoid2;
		end;
	end

	local function fn68(arg)
		return function(arg2)
			return arg2.FilterDescendantsInstances;
		end;
	end

	local function executeAction(arg, arg2, env)
		local instance = env[1];
		local theCleanups = env[10];
		local table = env[18];
		local convert = env[2];
		local callback = env[3];
		local instance2 = env[4];
		local callback2 = env[5];
		local callback3 = env[6];
		local thePartVelocity = env[7];
		local vector3 = env[8];
		local math = env[9];
		local theChildAdded = env[11];
		local v = env[12];
		local task = env[13];
		local theHeartbeat = env[14];
		local theTarget = env[15];
		local theSilentGrenadeTP = env[16];
		local vector32 = env[17];
		return function()
			local packages2 = instance:WaitForChild("Packages", 10);
			local knit2 = packages2 and (packages2:WaitForChild("Knit", 10));
			if not knit2 then
				return;
			end;
			local ok, result = pcall(function()
				local getService2 = convert(knit2).GetService;
				return getService2("ToolService");
			end);
			if ok then
				if type(result) ~= "table" then
					return;
				elseif type(result.ExecuteAction) ~= "function" then
					return;
				end;
			else
				return;
			end;
			local executeAction2, n = result.ExecuteAction, 0;
			local function fn69(arg3)
				local ok2, backpack2 = callback(), instance2:FindFirstChildOfClass("Backpack");
				local result2 = ok2 and ok2:FindFirstChild(arg3) or backpack2 and backpack2:FindFirstChild(arg3);
				backpack2 = result2 and (result2:FindFirstChild("Settings"));
				if backpack2 then
					if not(backpack2:IsA("ModuleScript")) then
						return nil;
					end;
				else
					return nil;
				end;
				ok2, result2 = pcall(convert, backpack2);
				if ok2 then
					if type(result2) == "table" then
						if callback2(result2.velocity) then
							if callback3(result2.gravity) == "Vector3" then
								return result2;
							end;
						end;
					end;
				end;
				return nil;
			end;
			local function fn70(arg3, part, arg4, arg5)
				local n2, v2, position2, n3 = -arg5.Y, thePartVelocity.PartVelocity(part), part.Position;
				for i = 1, 3, 1 do
					i = position2 - arg3;
					arg5 = vector3.new(i.X, 0, i.Z);
					local magnitude2 = arg5.Magnitude;
					if magnitude2 < 0.5 then
						return i.Unit;
					elseif n2 <= 0 then
						return i.Unit;
					end;
					local n4 = arg4 ^ 4 - n2 * (n2 * magnitude2 * magnitude2 + 2 * i.Y * arg4 * arg4);
					i = n4 >= 0 and math.atan((arg4 * arg4 - math.sqrt(n4)) / (n2 * magnitude2)) or math.rad(45);
					n3 = arg5.Unit * math.cos(i) + vector3.yAxis * math.sin(i);
					position2 = part.Position + v2 * (magnitude2 / (arg4 * math.cos(i)));
				end;
				return n3;
			end;
			local function fn71(object, arg3)
				local n2 = callback();
				local humanoidRootPart2 = n2 and (n2:FindFirstChild("HumanoidRootPart"));
				if not(humanoidRootPart2) then
					return;
				end;
				local position2, v2 = humanoidRootPart2.Position;
				humanoidRootPart2, n2 = theCleanups:connect(theChildAdded.ChildAdded, function(part2)
					if not(v2) then
						if part2.Name == "BodyAttach" then
							if part2:IsA("BasePart") then
								if (part2.Position - position2).Magnitude < 30 then
									v2 = part2;
								end;
							end;
						end;
					end;
				end), v.clock() + 2;
				while true do
					local flag = not v2 and v.clock() < n2 and arg3 == n;
					if not flag then
						break;
					end;
					task.wait();
				end;
				humanoidRootPart2:Disconnect();
				if not v2 or v2.Anchored then
					return;
				end;
				local n3, v3 = v.clock() + 12;
				v3 = theCleanups:connect(theHeartbeat.Heartbeat, function()
					local parent2 = object and object.Parent and object or theTarget.Target;
					if v2.Parent then
						if arg3 ~= n then
							v3:Disconnect();
							return;
						elseif v.clock() > n3 then
							v3:Disconnect();
							return;
						elseif theSilentGrenadeTP.SilentGrenadeTP then
							if not(theSilentGrenadeTP.SilentGrenadeTP.Value) then
								v3:Disconnect();
								return;
							end;
						else
							v3:Disconnect();
							return;
						end;
					else
						v3:Disconnect();
						return;
					end;
					if parent2 then
						if parent2.Parent then
							local v4 = v2;
							v4.CFrame = vector32.new(parent2.Position);
							v4 = v2;
							v4.AssemblyLinearVelocity = vector3.zero;
						end;
					end;
				end);
			end;
			local function executeAction3(arg3, arg4, arg5, ...)
				if arg5 == "Throw" and theTarget.Enabled and theSilentGrenadeTP.SilentGrenade and theSilentGrenadeTP.SilentGrenade.Value then
					local target2, parent2 = theTarget.Target, callback();
					local humanoidRootPart2 = parent2 and (parent2:FindFirstChild("HumanoidRootPart"));
					parent2 = target2 and target2.Parent and humanoidRootPart2 and fn69(arg4);
					if parent2 then
						local v2 = table.pack(...);
						local n2 = v2.n;
						for i = n2, 1, -1 do
							if callback3(v2[i]) == "Vector3" then
								v2[i] = fn70(humanoidRootPart2.Position, target2, callback2(parent2.velocity), parent2.gravity);
								break;
							end;
						end;
						if theSilentGrenadeTP.SilentGrenadeTP then
							if theSilentGrenadeTP.SilentGrenadeTP.Value then
								n += 1;
								task.spawn(fn71, target2, n);
							end;
						end;
						n2 = table.unpack;
						return executeAction2(arg3, arg4, arg5, n2(v2, 1, v2.n));
					end;
				end;
				return executeAction2(arg3, arg4, arg5, ...);
			end;
			result.ExecuteAction = executeAction3;
			table.insert(theCleanups.cleanups, function()
				n += 1;
				if result.ExecuteAction == executeAction3 then
					result.ExecuteAction = executeAction2;
				end;
			end);
		end;
	end

	local function needsPrepare(env)
		local slot1 = env[1];
		local theAlive = env[2];
		local theIsTargeting = env[3];
		local theActive = env[4];
		local convert = env[5];
		local slot6 = env[6];
		local theNeedsPrepare = env[7];
		local theLiveUntil = env[8];
		local v = env[9];
		local slot10 = env[10];
		local callback = env[11];
		return function(arg, ...)
			local v2 = getnamecallmethod();
			if type(v2) ~= "string" then
				local v3 = slot1[5][slot1[4]];
				return v3(arg, ...);
			end;
			if not(theAlive.alive) then
				local v3 = slot1[5][slot1[4]];
				return v3(arg, ...);
			end;
			if v2 == "Raycast" then
				if not(theIsTargeting.Enabled and theIsTargeting.IsTargeting and theIsTargeting.Target) then
					if not(theActive.Active) then
						local v3 = slot1[5][slot1[4]];
						return v3(arg, ...);
					end;
				end;
			end;
			if v2 == "FireServer" then
				if convert(arg) ~= "Instance" then
					local v3 = slot1[5][slot1[4]];
					return v3(arg, ...);
				end;
				local name2 = arg.Name;
				if not(slot6[name2]) then
					local v3 = slot1[5][slot1[4]];
					return v3(arg, ...);
				end;
				if name2 == "Equip" or name2 == "BulletHit" then
					local needsPrepare2 = theNeedsPrepare.needsPrepare;
					local v3 = needsPrepare2 and (needsPrepare2(arg, ...));
					if not(v3) then
						if name2 == "Equip" then
							needsPrepare2 = slot1[5][slot1[4]];
							return needsPrepare2(arg, ...);
						elseif theLiveUntil.liveUntil < v.clock() then
							local v4 = slot1[5][slot1[4]];
							return v4(arg, ...);
						end;
					end;
				end;
			elseif v2 == "BindAction" then
				if...~= "giveUp" then
					local v3 = slot1[5][slot1[4]];
					return v3(arg, ...);
				end;
			end;
			local v3 = slot10[v2];
			if not(v3) then
				local v4 = slot1[5][slot1[4]];
				return v4(arg, ...);
			end;
			local ok, result, result2 = pcall(v3, arg, ...);
			if ok then
				if result then
					return result2;
				end;
			end;
			return callback(arg, v2, ...);
		end;
	end

	local function autoRespawn(env)
		local theAutoRespawn = env[1];
		return function()
			local flag = theAutoRespawn.AutoRespawn and theAutoRespawn.AutoRespawn.Value == true;
			return flag;
		end;
	end

	local function moverStock(arg, env, arg2)
		local getSetting = env[1];
		local getSetting2 = env[2];
		local convert = env[3];
		return function(arg3)
			local VL_TraverseMult = getSetting("VL_FastTraverse") and getSetting2("VL_TraverseMult", 4, 1, 10) or 1;
			for k, mover in convert(arg3.movers) do
				k = arg3.moverStock[mover];
				if k then
					mover.AngularSpeed = k * VL_TraverseMult;
				end;
			end;
		end;
	end

	local function duoEnabled(arg, arg2, env)
		local theThread = env[1];
		local callback = env[2];
		local getSetting = env[3];
		local theDuoEnabled = env[4];
		local callback2 = env[5];
		local task = env[6];
		local theAlive = env[7];
		local slot8 = env[8];
		local callback3 = env[9];
		local theDuoRole = env[10];
		local slot11 = env[11];
		local slot12 = env[12];
		local slot13 = env[13];
		local getSetting2 = env[14];
		local convert = env[15];
		return function()
			if theThread.thread then
				return;
			end;
			if not(callback()) then
				getSetting("Operations", "This executor has no file access or HTTP requests, so the two accounts cannot coordinate.", 6, nil, "error");
				theDuoEnabled.DuoEnabled:SetValue(false);
				return;
			end;
			if callback2() then
				pcall(makefolder, "nobulem");
				pcall(makefolder, "nobulem/duo");
			end;
			theThread.blockedUntil = {};
			theThread.reasons = {};
			theThread.relayThread = task.spawn(function()
				while true do
					local value2 = theAlive.alive and theDuoEnabled.DuoEnabled and theDuoEnabled.DuoEnabled.Value;
					if not value2 then
						break;
					end;
					pcall(slot8);
					task.wait(1);
				end;
				theThread.relayThread = nil;
			end);
			theThread.thread = task.spawn(function()
				while true do
					local value2 = theAlive.alive and theDuoEnabled.DuoEnabled and theDuoEnabled.DuoEnabled.Value;
					if not value2 then
						break;
					end;
					callback3();
					local ok, result = pcall(theDuoRole.DuoRole.Value == slot11 and slot12 or slot13);
					if not(ok) then
						getSetting2("Retrying after error");
						warn("[Operations Duo] " .. convert(result));
						task.wait(1);
					end;
					task.wait();
				end;
				theThread.thread = nil;
			end);
		end;
	end

	local function world(arg, env, arg2)
		local getSetting = env[1];
		return function(arg3, arg4)
			local str = arg4.Name:sub(2);
			if not(getSetting("SK_World")) then
				if not(arg3.world[arg4]) then
					return;
				end;
			end;
			arg3.world[arg4] = getSetting("SK_Enable") and getSetting("SK_World") or nil;
			arg3:paint(arg4, str, true);
		end;
	end

	local function fn69(env, arg, arg2)
		local slot1 = env[1];
		return function(arg3)
			local flag = arg3 ~= nil and slot1[arg3.weapon] == true;
			return flag;
		end;
	end

	local function wav(env, arg, arg2)
		local slot1 = env[1];
		return function()
			local sound = Instance.new("Sound");
			sound.SoundId = "rbxasset://sounds/electronicpingshort.wav";
			sound.Volume = 3;
			sound.PlayOnRemove = true;
			sound.Parent = slot1;
			sound:Destroy();
		end;
	end

	local function aliveConnect(arg, arg2)
		return function(arg3, arg4, arg5)
			local connection2 = arg4:Connect(arg5);
			arg3.connections[connection2] = true;
			if not(arg3.alive) then
				connection2:Disconnect();
			end;
			return connection2;
		end;
	end

	local function positionFindFirstAncestorOfClass(env, arg)
		local vector3 = env[1];
		return function(part)
			local model2 = part:FindFirstAncestorOfClass("Model");
			if model2 then
				if model2:FindFirstChildOfClass("Humanoid") then
					local position2, v = (model2:FindFirstChild("HumanoidRootPart") or part).Position, vector3.new(0, 2.8, 0);
					return position2 - v;
				end;
			end;
			return part.Position;
		end;
	end

	local function names(env, arg)
		local task = env[1];
		local slot2 = env[2];
		local theAlive = env[3];
		local theUnloaded = env[4];
		local v = env[5];
		local callback = env[6];
		local callback2 = env[7];
		local theNames = env[8];
		local theAirstrikeTarget = env[9];
		local callback3 = env[10];
		local theNames2 = env[11];
		local slot12 = env[12];
		local theAirstrikeAuto = env[13];
		local slot14 = env[14];
		local textLabel = env[15];
		local string = env[16];
		local math = env[17];
		local callback4 = env[18];
		local slot19 = env[19];
		local callback5 = env[20];
		local textLabel2 = env[21];
		return function()
			task.delay(3, slot2);
			local n = 0;
			while true do
				local names2 = theAlive.alive and not theUnloaded.Unloaded;
				if not names2 then
					break;
				end;
				if v.clock() - n > 3 then
					n = v.clock();
					names2 = callback();
					if not(callback2(names2, theNames.names)) then
						if theAirstrikeTarget.AirstrikeTarget then
							theNames.names = names2;
							theAirstrikeTarget.AirstrikeTarget:SetValues(names2);
						end;
					end;
					local v2 = callback3();
					if not(callback2(v2, theNames2.names)) then
						if theAirstrikeTarget.NukeLaunchBase then
							theNames2.names = v2;
							theAirstrikeTarget.NukeLaunchBase:SetValues(v2);
						end;
					end;
					pcall(slot12);
				else
				end;
				if theAirstrikeAuto.AirstrikeAuto and theAirstrikeAuto.AirstrikeAuto.Value and not theNames.busy then
					pcall(slot14, true);
				elseif not(theNames.busy) then
					names2 = theAirstrikeTarget.AirstrikeType and theAirstrikeTarget.AirstrikeType.Value;
					local n2 = names2 and (theNames.readyAt[names2] or 0) - v.clock() or 0;
					textLabel:SetText(n2 > 0 and string.format("Airstrike: Cooldown %ds | Munitions %d", math.ceil(n2), callback4()) or "Airstrike: Ready | Munitions " .. callback4());
				end;
				if theAirstrikeAuto.NukeLaunchAuto and theAirstrikeAuto.NukeLaunchAuto.Value and not theNames2.busy and v.clock() >= theNames2.nextAuto then
					theNames2.nextAuto = v.clock() + 10;
					pcall(slot19);
				elseif not(theNames2.busy) then
					if not(theAirstrikeAuto.NukeLaunchAuto and theAirstrikeAuto.NukeLaunchAuto.Value) then
						names2 = callback5();
						textLabel2:SetText(names2 > 0 and string.format("Nuke: Cooldown %dm %ds", names2 // 60, math.floor(names2 % 60)) or "Nuke: Ready | Munitions " .. callback4() .. "/200");
					end;
				end;
				task.wait(1);
			end;
		end;
	end

	local function original(env, arg, arg2)
		local callback = env[1];
		return function(arg3, arg4, arg5)
			if type(arg4) ~= "table" then
				return arg4;
			end;
			arg5 = arg5 or {};
			if arg5[arg4] then
				return arg5[arg4];
			end;
			local tbl = {};
			arg5[arg4] = tbl;
			for k, v in callback(arg4) do
				tbl[k] = arg3:wireCopy(v, arg5);
			end;
			local tbl2 = arg3.fields[arg4] or {};
			for k, v in callback(tbl2) do
				tbl[k] = v.original;
			end;
			return tbl;
		end;
	end

	local function fn70(arg, env, arg2)
		local callback = env[1];
		local callback2 = env[2];
		return function(arg3, arg4, arg5, arg6, arg7)
			local v = callback(arg4, arg5, arg6, arg7);
			if not(v) then
				return false;
			end;
			callback2(arg3, v);
			return true;
		end;
	end

	local function gas(arg, env)
		local callback = env[1];
		local convert = env[2];
		local slot3 = env[3];
		local theRequestStreamAroundAsync = env[4];
		return function()
			local gasStations = callback() and callback():FindFirstChild("Gas Stations");
			local children = gasStations and gasStations:GetChildren() or {};
			for k, child in convert(children) do
				gasStations = child:IsA("Model") and child:FindFirstChild("RepairZone");
				if gasStations then
					if (gasStations.Position - slot3).Magnitude < 80 then
						return gasStations;
					end;
				end;
			end;
			pcall(theRequestStreamAroundAsync.RequestStreamAroundAsync, theRequestStreamAroundAsync, slot3, 5);
		end;
	end

	local function fn71(arg, arg2, env, arg3, arg4)
		local slot1 = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local slot4 = env[4];
		local slot5 = env[5];
		return function()
			local n = 0;
			while true do
				if n <= 0 then
					slot1[5][slot1[4]] = true;
					local v = slot2[5][slot2[4]][nil];
					slot3[5][slot3[4]](528300588, 4);
					slot4[5][slot4[4]] = 169384855;
					slot5[5][slot5[4]]();
					n = 1;
				else
					return;
				end;
			end;
		end;
	end

	local function slots(arg, env, arg2, arg3)
		local slot1 = env[1];
		local getSetting = env[2];
		local convert = env[4];
		local slot3 = env[3];
		return function(arg4, arg5)
			if not slot1 then
				return "Skins unavailable on this executor.";
			end;
			if not(getSetting("SK_Enable")) then
				return "Skins off (real camos).";
			end;
			local v, v2 = arg4:slots();
			if v then
			elseif v2 then
			else
				return "Pick a primary or secondary camo.";
			end;
			local function fn72(arg6)
				local name2 = arg6 and slot3[arg6] and slot3[arg6].Name or "Stock";
				return name2;
			end;
			local n = 0;
			for k in convert(arg4.folders) do
				n += 1;
			end;
			return ("%s / %s on %d weapons%s"):format(fn72(v), fn72(v2), n, arg5.VFXUsing and " \194\183 camo VFX" or "");
		end;
	end

	local function tKHitPart(env, arg)
		local getSetting = env[1];
		return function(object)
			local head2 = object:FindFirstChild((getSetting("TKHitPart", "Head"))) or object:FindFirstChild("Head") or object:FindFirstChild("UpperTorso") or object:FindFirstChild("Torso") or object:FindFirstChild("HumanoidRootPart");
			return head2;
		end;
	end

	local function other(arg, arg2, arg3, env, arg4)
		local callback = env[1];
		return function(arg5, arg6)
			local v = arg6 and arg6[arg5];
			if type(v) == "table" then
				if v.Category then
					if v.Category ~= "Mount" then
						return "Base";
					end;
				end;
			end;
			local v2 = callback();
			if not v2 then
				return "Other Vehicles";
			end;
			local function fn72(arg7)
				local v3 = v2[arg7];
				return type(v3) == "table" and v3[arg5] ~= nil;
			end;
			if fn72("TankNames") then
				return "Tanks";
			end;
			if fn72("HelicopterNames") then
				return "Helicopters";
			end;
			if fn72("PlaneNames") then
				return "Planes";
			elseif fn72("UAVNames") then
				return "Planes";
			end;
			if fn72("HovercraftNames") then
				return "Hovercrafts";
			end;
			if fn72("shipNames") then
				return "Ships";
			elseif fn72("boatNames") then
				return "Ships";
			end;
			if fn72("SubmarineNames") then
				return "Submarines";
			end;
			if fn72("droneNames") then
				return "Drones";
			end;
			return "Other Vehicles";
		end;
	end

	local function errors(env)
		local slot1 = env[1];
		local convert = env[2];
		local convert2 = env[3];
		local textLabel = env[4];
		local table = env[5];
		return function(arg)
			if arg.alive then
				if arg.ready then
					if arg.batch then
						return;
					end;
				else
					return;
				end;
			else
				return;
			end;
			arg:applyRendering();
			arg:applyFps();
			arg:setGraphics(arg.lowGraphics);
			if arg.mute then
				local errors2, v = arg.errors, arg:write(slot1[5][slot1[4]], "MasterVolume", 0, "audio");
				errors2.audio = (if v then not v else "Audio mute unavailable") or nil;
			else
				arg:restore("audio");
				arg.errors.audio = nil;
			end;
			if not(arg.limitFps) then
				if not(arg.backgroundLimit) then
					if not(arg.fpsChanged) then
						arg.errors.fps = nil;
					end;
				end;
			end;
			local tbl = {arg.focused and "Focused" or "Background", arg.renderDisabled and "3D off" or "3D on"};
			if arg.fpsChanged then
				tbl[#tbl + 1] = convert(arg.lastCap) .. " FPS cap";
			end;
			if arg.lowGraphics then
				tbl[#tbl + 1] = "Low graphics";
			end;
			if arg.mute then
				tbl[#tbl + 1] = "Muted";
			end;
			local tbl2 = {"render", "fps", "graphics", "audio"};
			for k, v in convert2(tbl2) do
				if arg.errors[v] then
					tbl[#tbl + 1] = arg.errors[v];
				end;
			end;
			textLabel:SetText(table.concat(tbl, " | "));
		end;
	end

	local function outline(env)
		local v = env[1];
		local slot2 = env[2];
		local convert = env[3];
		local slot4 = env[4];
		local vector3 = env[5];
		local math = env[6];
		local slot7 = env[7];
		return function()
			local v2, n = v.clock(), #slot2;
			for i = n, 1, -1 do
				local v3 = slot2[i];
				local n2 = v2 - v3.born;
				if n2 >= v3.lifetime + v3.fade then
					convert(i);
				elseif v3.kind == "Line" then
					if slot4[5][slot4[4]] then
						local v4, v5 = slot4[5][slot4[4]]:WorldToViewportPoint(v3.origin);
						local v6, v7 = slot4[5][slot4[4]]:WorldToViewportPoint(v3.finish);
						v3.line.Visible = v5 or v7;
						v3.outline.Visible = v3.line.Visible;
						v3.line.From = vector3.new(v4.X, v4.Y);
						v3.line.To = vector3.new(v6.X, v6.Y);
						v3.outline.From = v3.line.From;
						v3.outline.To = v3.line.To;
						v4 = math.clamp(1 - math.max(0, n2 - v3.lifetime) / v3.fade, 0, 1);
						v3.line.Transparency = v4;
						v3.outline.Transparency = v4;
					else
						v3.line.Visible = false;
						v3.outline.Visible = false;
					end;
				elseif n2 > v3.lifetime then
					local width0 = v3.width * math.clamp(1 - (n2 - v3.lifetime) / v3.fade, 0, 1);
					v3.beam.Width0 = width0;
					v3.beam.Width1 = width0;
				end;
			end;
			if#slot2 == 0 then
				if slot7[5][slot7[4]] then
					slot7[5][slot7[4]]:Disconnect();
					slot7[5][slot7[4]] = nil;
				end;
			end;
		end;
	end

	local function stock()
		return function(arg, arg2, arg3, arg4)
			local v = arg:stock(arg2, arg3);
			arg:write(arg2, arg3, type(v) == "number" and v * (arg4 or 1) or v, arg4 ~= nil and type(v) == "number");
		end;
	end

	local function bindToRenderStep(env, arg)
		local slot1 = env[1];
		return function(arg2, arg3, arg4, arg5)
			if not(arg2.alive) then
				return;
			end;
			arg2.renderBindings[arg3] = true;
			slot1:BindToRenderStep(arg3, arg4, arg5);
		end;
	end

	local function silentBulletTP(arg, env, arg2, arg3, arg4)
		local theSilentBulletTP = env[1];
		local theIsTargeting = env[2];
		local callback = env[3];
		local slot4 = env[4];
		local convert = env[5];
		return function()
			if theSilentBulletTP.SilentBulletTP then
				if not(theSilentBulletTP.SilentBulletTP.Value) then
					return nil;
				end;
			else
				return nil;
			end;
			if theIsTargeting.Enabled then
				if not(theIsTargeting.IsTargeting) then
					return nil;
				end;
			else
				return nil;
			end;
			local target2 = theIsTargeting.Target;
			if callback(target2) ~= "Instance" then
				return nil;
			elseif target2:IsA("BasePart") then
				if not(target2.Parent) then
					return nil;
				end;
			else
				return nil;
			end;
			if slot4:isLoadingTarget(target2) then
				return nil;
			end;
			target2 = convert(target2);
			if callback(target2) ~= "Instance" then
				return nil;
			elseif target2:IsA("BasePart") then
				if not(target2.Parent) then
					return nil;
				end;
			else
				return nil;
			end;
			return target2;
		end;
	end

	local function capturedBy(env)
		local instance = env[1];
		local slot2 = env[2];
		local convert = env[3];
		local callback = env[4];
		local convert2 = env[5];
		local callback2 = env[6];
		return function()
			local capturePoint2 = instance:FindFirstChild("CapturePoint");
			local ok, result = pcall(slot2, capturePoint2);
			if ok then
				if type(result) ~= "table" then
					return nil;
				end;
			else
				return nil;
			end;
			if result.Register then
				if not(result.DidRegister) then
					pcall(result.Register);
				end;
			end;
			capturePoint2 = type(result.Objects) == "table" and result.Objects or {};
			for k, v in convert(capturePoint2) do
				if type(v) == "table" then
					if callback(v.Position) == "Vector3" then
						if v.Position.Magnitude > 1 then
							ok, result = v.CapturedBy, v.Position;
							k = callback(ok) == "Instance" and ok.Name or ok and convert2(ok);
							return result, k;
						end;
					end;
				end;
			end;
			result = callback2() and callback2():FindFirstChild("CapturePoint");
			capturePoint2 = result and (result:FindFirstChild("Flag"));
			if capturePoint2 then
				ok = result:FindFirstChild("Captured Team");
				return capturePoint2:GetPivot().Position, ok and ok.Value ~= "" and ok.Value or nil;
			end;
		end;
	end

	local function fn72(arg, arg2, arg3, env, arg4)
		local convert = env[1];
		local callback = env[2];
		local table = env[3];
		return function()
			local tbl = {};
			for k in convert(callback()) do
				tbl[#tbl + 1] = k;
			end;
			table.sort(tbl);
			return tbl;
		end;
	end

	local function bulletDrop(arg, env, arg2, arg3)
		local theAimGun = env[1];
		local callback = env[2];
		local callback2 = env[3];
		local theGravity = env[4];
		return function(object, arg4, arg5)
			local aimGun = theAimGun.AimGun;
			local controller2, gun2, cf = aimGun.controller, aimGun.gun, aimGun.cf;
			if type(controller2) ~= "table" then
				return nil;
			elseif callback(gun2) ~= "Instance" then
				return nil;
			elseif callback(cf) ~= "CFrame" then
				return nil;
			end;
			if object then
				if not(object.Parent) then
					return nil;
				end;
			else
				return nil;
			end;
			aimGun = rawget(controller2, "overrideAim");
			if type(aimGun) == "table" then
				if aimGun[gun2] then
					return nil;
				end;
			end;
			aimGun = rawget(controller2, "allSettings");
			controller2 = type(aimGun) == "table" and aimGun[gun2];
			if type(controller2) ~= "table" then
				return nil;
			elseif controller2.BeamFire then
				return nil;
			elseif controller2.FlamethrowerSettings then
				return nil;
			end;
			aimGun = callback2(controller2.BulletSpeed);
			if aimGun then
				if aimGun <= 0 then
					return nil;
				end;
			else
				return nil;
			end;
			cf = if callback(controller2.SmokePartOffset) == "CFrame" then cf * controller2.SmokePartOffset else cf;
			if theAimGun.ArtilleryEnabled() then
				if theAimGun.IsArtillery(controller2, gun2) then
					local v = theAimGun.HighArc(cf.Position, arg4, theAimGun.PartVelocity(object), aimGun, theGravity.Gravity * (callback2(controller2.BulletDrop) or 1), 0, nil, false, controller2.Distance);
					if v then
						return cf.Position + v * 2000;
					end;
				end;
			end;
			local intercept, position2, n = theAimGun.Intercept, cf.Position, callback2(controller2.BulletDrop) or 0;
			return intercept(object, arg4, position2, aimGun, n, arg5 or 0);
		end;
	end

	local function hide(env)
		local task = env[1];
		local theHide = env[2];
		return function()
			task.defer(theHide.hide);
		end;
	end

	local function ragebotWeaponPriority(arg, env, arg2)
		local callback = env[1];
		local theHead = env[2];
		local theRagebotWeaponPriority = env[3];
		return function(arg3, arg4)
			local v = callback(arg4 or "?", arg3);
			arg3, arg4 = v.perBullet * theHead.Head * v.pellets, theRagebotWeaponPriority.RagebotWeaponPriority and theRagebotWeaponPriority.RagebotWeaponPriority.Value;
			if arg4 then
				if arg4 == "Per Shot" then
					return arg3;
				end;
			end;
			return arg3 * (v.rpm / 60);
		end;
	end

	local function fly(arg, env)
		local slot1 = env[1];
		local theFly = env[2];
		local slot3 = env[3];
		return function()
			slot1[5][slot1[4]] = false;
			theFly.fly = false;
			if slot3[5][slot3[4]] then
				slot3[5][slot3[4]]:Disconnect();
				slot3[5][slot3[4]] = nil;
			end;
		end;
	end

	local function findFirstChildSmokePart(arg, arg2)
		return function(object)
			local smokePart2 = object:FindFirstChild("SmokePart") or object:FindFirstChild("SmokePart1");
			return smokePart2 and smokePart2:IsA("BasePart") and smokePart2 or nil;
		end;
	end

	local function nextRefresh(arg, env)
		local theCurrentCamera = env[1];
		local theFrame = env[2];
		local v = env[3];
		local math = env[4];
		local slot5 = env[5];
		local convert = env[6];
		local thePlayers = env[7];
		local slot8 = env[8];
		local callback = env[9];
		local callback2 = env[10];
		local callback3 = env[11];
		local theEnemyChams = env[12];
		local convert2 = env[13];
		return function()
			local currentCamera2 = theCurrentCamera.CurrentCamera;
			if not(currentCamera2) then
				return;
			end;
			theFrame.frame = theFrame.frame + 1;
			local v2, viewportSize = v.clock(), currentCamera2.ViewportSize;
			local n, mouseLocation, players2 = viewportSize.Y / (2 * math.tan(math.rad(currentCamera2.FieldOfView) * 0.5)), slot5:GetMouseLocation(), thePlayers.players;
			for k, v3 in convert(players2) do
				if v3 ~= slot8 then
					k = theFrame.entities[v3];
					if k then
						if v2 >= k.nextRefresh then
							k.nextRefresh = v2 + 0.2;
							callback(v3, k);
						end;
					else
						k = {drawings = {}, parts = {}, tags = {}, nextRefresh = v2 + math.random() * 0.2};
						theFrame.entities[v3] = k;
						callback(v3, k);
					end;
					local flag = k.ready and k.root.Parent ~= nil and v3.Character == k.character and k.hum.Health > 0 and callback2(k, currentCamera2, viewportSize, n, mouseLocation);
					callback3(k, flag and theEnemyChams.EnemyChams);
					convert2(k);
				end;
			end;
		end;
	end

	local function fn73(env)
		local theAlive = env[1];
		local theEnabled = env[2];
		local task = env[3];
		local slot4 = env[4];
		local slot5 = env[5];
		local slot6 = env[6];
		return function()
			while true do
				local flag = theAlive.alive and not theEnabled.Enabled;
				if not flag then
					break;
				end;
				task.wait(0.25);
			end;
			if not(theAlive.alive) then
				return;
			end;
			local ok, result = pcall(slot4, slot5);
			if ok then
				if theAlive.alive then
					pcall(slot6, result);
				end;
			end;
		end;
	end

	local function leaderstats(env, arg)
		local instance = env[1];
		local convert = env[2];
		return function()
			local leaderstats2 = instance:FindFirstChild("leaderstats");
			local cash2 = leaderstats2 and (leaderstats2:FindFirstChild("Cash") or leaderstats2:FindFirstChild("Money"));
			leaderstats2 = cash2 and convert(cash2.Value) or 0;
			return leaderstats2;
		end;
	end

	local function saved(arg, env, arg2, arg3)
		local theSaved = env[1];
		return function()
			local saved2 = theSaved.Saved;
			if not(saved2) then
				return;
			end;
			theSaved.Saved = nil;
			local root2 = saved2.root;
			if root2.Parent then
				if (root2.Position - saved2.hidden).Magnitude < 4 then
					root2.CFrame = saved2.cframe;
					root2.AssemblyLinearVelocity = saved2.velocity;
					root2.AssemblyAngularVelocity = saved2.angular;
				end;
			end;
		end;
	end

	local function hipHeight(env)
		local vector3 = env[2];
		local convert = env[3];
		local math = env[1];
		return function(instance, part, object, arg, arg2)
			local n = part.Position.Y - part.Size.Y / 2;
			local n2, v = part.Position.Y + part.Size.Y / 2;
			local function fn74(part2)
				if part2:IsA("BasePart") then
					if not(part2.CanCollide) then
						return;
					end;
				else
					return;
				end;
				local v2 = part2.CFrame:PointToObjectSpace(part.Position);
				if math.abs(v2.X) > part2.Size.X / 2 + 0.05 then
					return;
				elseif math.abs(v2.Z) > part2.Size.Z / 2 + 0.05 then
					return;
				end;
				local y = part2.CFrame:PointToWorldSpace(vector3.new(v2.X, part2.Size.Y / 2, v2.Z)).Y;
				if y >= n - 2 then
					if y <= n2 + 0.1 then
						if v then
							if y > v then
								v = y;
							end;
						else
							v = y;
						end;
					end;
				end;
			end;
			fn74(instance);
			for k, descendant in convert(instance:GetDescendants()) do
				fn74(descendant);
			end;
			fn74 = arg.Size.Y / 2 + arg2.HipHeight;
			if arg2.RigType == Enum.HumanoidRigType.R6 then
				instance = object:FindFirstChild("Left Leg") or object:FindFirstChild("Right Leg");
				fn74 = if instance then if instance:IsA("BasePart") then fn74 + instance.Size.Y else fn74 else fn74;
			else
			end;
			instance, arg, object = vector3.new, part.Position.X, (v or n) + fn74 + 0.05;
			return instance(arg, object, part.Position.Z);
		end;
	end

	local function progress(arg, arg2, env, arg3, arg4)
		local math = env[1];
		local convert = env[2];
		local convert2 = env[3];
		local convert3 = env[4];
		return function(arg5, arg6)
			local goal = arg6.goal or #arg6.parts;
			if arg5 then
				if arg5.Completed then
					return goal;
				end;
			end;
			if arg6.kind then
				local progress2 = arg5 and arg5.Progress;
				local n = type(progress2) == "table" and math.clamp(convert(progress2[1]) or 0, 0, goal) or 0;
				return n;
			end;
			local v, n = convert2(arg5), 0;
			for k, part2 in convert3(arg6.parts) do
				n = if v[part2] then n + 1 else n;
			end;
			n = if arg5 then if type(arg5.Progress) == "table" then if type(arg5.Progress[1]) == "number" then math.max(n, math.min(#arg6.parts, arg5.Progress[1])) else n else n else n;
			return n;
		end;
	end

	local function fn74(env, arg)
		local slot1 = env[1];
		return function(arg2, arg3, arg4)
			if type(arg2) ~= "string" then
				return;
			elseif arg2 == "" then
				return;
			end;
			local v = slot1[arg2];
			if v then
				if arg4 < v.Rank then
					slot1[arg2] = {Model = arg3, Rank = arg4};
				end;
			else
				slot1[arg2] = {Model = arg3, Rank = arg4};
			end;
		end;
	end

	local function holdCFrame(arg, arg2, env, arg3, arg4)
		local getSetting = env[1];
		local theSavedCFrame = env[2];
		local v = env[3];
		local math = env[4];
		local callback = env[5];
		local vector3 = env[6];
		local getSetting2 = env[7];
		local theRenderStepped = env[8];
		return function(part)
			if part then
				if not(part.Parent) then
					return false;
				end;
			else
				return false;
			end;
			if getSetting("TKVoidMode", "Desync") == "Hard" then
				if not(theSavedCFrame.SavedCFrame) then
					theSavedCFrame.SavedCFrame = part.CFrame;
					theSavedCFrame.SavedVelocity = part.AssemblyLinearVelocity;
				end;
				theSavedCFrame.HardVoided = true;
				local v2, holdCFrame2 = v.clock(), theSavedCFrame.HoldCFrame;
				if if holdCFrame2 then v2 - theSavedCFrame.HoldAt > math.max(0.05, getSetting("TKVoidRefresh", 0.4)) else not holdCFrame2 then
					theSavedCFrame.HoldAt = v2;
					theSavedCFrame.HoldCFrame = callback(nil);
				end;
				part.CFrame = theSavedCFrame.HoldCFrame;
				part.AssemblyLinearVelocity = vector3.zero;
				return true;
			end;
			local cFrame2, assemblyLinearVelocity2, flag = part.CFrame, part.AssemblyLinearVelocity, true;
			if getSetting2("TKVoidSpam", false) then
				local v2, v3, v4 = v.clock(), math.max(0.01, getSetting("TKVoidTime", 0.47)), math.max(0.01, getSetting("TKVoidReturnTime", 0.1));
				local n = v2 - theSavedCFrame.LastVoid;
				if n > v3 then
					theSavedCFrame.LastVoid = v2;
					flag = false;
				else
					flag = if n < v4 then false else flag;
				end;
			else
			end;
			if flag then
				part.CFrame = callback(cFrame2.Position);
			end;
			theRenderStepped.RenderStepped:Wait();
			if part.Parent then
				part.CFrame = cFrame2;
				part.AssemblyLinearVelocity = assemblyLinearVelocity2;
			end;
			return flag;
		end;
	end
end

do
	local function info(env, arg)
		local theKnit = env[1];
		local instance = env[2];
		local convert = env[3];
		return function()
			if theKnit.knit then
				return;
			end;
			local packages2 = instance:FindFirstChild("Packages");
			local knit2 = packages2 and (packages2:FindFirstChild("Knit"));
			assert(knit2, "Vehicle services are not loaded yet.");
			packages2 = convert(knit2);
			local MountInfoController, MountInfoService, MountService, BaseController = packages2.GetController("MountInfoController"), packages2.GetService("MountInfoService"), packages2.GetService("MountService"), packages2.GetController("BaseController");
			theKnit.knit = packages2;
			theKnit.info = MountInfoController;
			theKnit.service = MountInfoService;
			theKnit.mounts = MountService;
			theKnit.base = BaseController;
		end;
	end

	local function carryRetryAt(env, arg, arg2)
		local theHeldJob = env[1];
		local slot2 = env[2];
		local theJobs = env[3];
		local v = env[4];
		return function()
			local v2 = theHeldJob.heldJob();
			if v2 then
				if slot2:_toggleOn(v2) then
					if slot2:OnCooldown(v2) then
						return nil;
					end;
				else
					return nil;
				end;
			else
				return nil;
			end;
			local v3, v4 = theJobs.jobs[v2], v.clock();
			if v3 and v4 < v3.nextRun then
				return nil;
			elseif v4 < (theJobs.carryRetryAt[v2] or 0) then
				return nil;
			end;
			return v2;
		end;
	end

	local function gunfire(arg, arg2, env)
		local getSetting = env[1];
		local getSetting2 = env[2];
		return function(arg3, arg4, arg5, arg6, arg7)
			if getSetting("TKStreamGunfire", true) then
				getSetting2(arg3, arg7, "Gunfire");
			end;
		end;
	end

	local function fn75(env)
		local slot1 = env[1];
		return function(arg)
			local v = slot1[arg];
			if v then
				v:destroy();
				slot1[arg] = nil;
			end;
		end;
	end

	local function isMouseButtonPressed(arg, env, arg2, arg3)
		local slot1 = env[1];
		return function(arg4)
			if arg4:touchOnly() then
				return false;
			end;
			local flag = arg4.mouseHeld == true or slot1:IsMouseButtonPressed(Enum.UserInputType.MouseButton1);
			return flag;
		end;
	end

	local function fOVEnabled(env, arg)
		local theFOVEnabled = env[1];
		local theCamera = env[2];
		local slot3 = env[3];
		return function(arg2, arg3)
			if arg3 == "FieldOfView" then
				if theFOVEnabled.FOVEnabled then
					if arg2 == theCamera.Camera then
						if not(checkcaller()) then
							return theCamera.Base;
						end;
					end;
				end;
			end;
			local v = slot3[5][slot3[4]];
			return v(arg2, arg3);
		end;
	end

	local function typeEnabled(env, arg, arg2, arg3)
		local theEnabled = env[1];
		local callback = env[2];
		local slot3 = env[3];
		local convert = env[4];
		local callback2 = env[5];
		return function(object, arg4)
			arg4 = if object then if object.Parent then if object.Parent.Name == "PartCrate" then if object.Parent.Parent then if object.Parent.Parent.Name == "Collectibles Workspace" then "Crate Workspace" else arg4 else arg4 else arg4 else arg4 else arg4;
			if theEnabled.enabled then
				if not(theEnabled.typeEnabled[arg4]) then
					return;
				end;
			else
				return;
			end;
			if object then
				if not(object:IsA("Model")) then
					return;
				end;
			else
				return;
			end;
			if callback(object, arg4) then
				return;
			end;
			if slot3[object] then
				if slot3[object].typeKey == arg4 then
					return;
				end;
				convert(object);
			end;
			slot3[object] = callback2(object, arg4);
		end;
	end

	local function point(env, arg)
		local callback = env[1];
		local callback2 = env[2];
		local callback3 = env[3];
		local slot4 = env[4];
		local callback4 = env[5];
		local math = env[6];
		local getSetting = env[7];
		local task = env[8];
		local vector3 = env[9];
		local callback5 = env[10];
		local slot11 = env[11];
		local callback6 = env[12];
		local callback7 = env[13];
		local callback8 = env[14];
		local theLine = env[15];
		local callback9 = env[16];
		local callback10 = env[17];
		local callback11 = env[18];
		local convert = env[19];
		local convert2 = env[20];
		local convert3 = env[21];
		local callback12 = env[22];
		local callback13 = env[23];
		local convert4 = env[24];
		local callback14 = env[25];
		local convert5 = env[26];
		return function(arg2, arg3)
			if arg2.inPlace then
				callback();
				callback2({role = "quest", partner = arg3, task = "target", types = arg2.targets, park = callback3(slot4), stay = true});
				local v = callback4(arg2.targets, arg3);
				local health2 = v and (v:FindFirstChild("Health"));
				if if health2 then health2.Value == math.huge else not health2 then
					getSetting("Waiting for the helper's " .. arg2.targets[1]);
					task.wait(0.3);
					return;
				end;
				local pivot = v:GetPivot();
				local unit, raycastParams = vector3.new(-pivot.LookVector.X, 0, -pivot.LookVector.Z).Unit, RaycastParams.new();
				raycastParams.FilterDescendantsInstances = callback5();
				local n = pivot.Position + unit * 50;
				unit = slot11:Raycast(vector3.new(n.X, pivot.Position.Y + 6, n.Z), vector3.new(0, -40, 0), raycastParams);
				local n2, v2 = (unit and unit.Position or n) + vector3.new(0, 3, 0), callback6();
				if not(v2) then
					return "needs an RPG Giver in your base";
				end;
				callback7(n2, pivot.Position);
				getSetting("Destroying " .. v.Name .. " in its hangar (" .. math.floor(health2.Value) .. ")");
				callback8(v, v2);
				task.wait(0.8);
				return;
			end;
			if arg2.weapon == "rpg" then
				callback();
				callback2({role = "quest", partner = arg3, task = "target", types = arg2.targets, park = callback3(slot4)});
				local v = callback4(arg2.targets, arg3, slot4, 30);
				local health2, n = v and (v:FindFirstChild("Health")), slot4 + vector3.new(0, 4, math.max(55, arg2.range or 0));
				callback7(n, slot4);
				if if health2 then health2.Value == math.huge else not health2 then
					getSetting("Waiting for the helper's target vehicle");
					task.wait(0.2);
					return;
				end;
				local v2 = callback6();
				if not(v2) then
					return "needs an RPG Giver in your base";
				end;
				callback7(n, slot4);
				getSetting("Destroying " .. v.Name .. " (" .. math.floor(health2.Value) .. ")");
				callback8(v, v2);
				task.wait(0.35);
				return;
			end;
			local line2 = theLine.line;
			local function fn76()
				if line2 then
					callback2({role = "quest", partner = arg3, task = "target", types = arg2.targets, park = callback3(line2.point + vector3.new(0, 3, 0))});
				end;
			end;
			fn76();
			local v, v2 = callback9(arg2.from, nil, arg2.mount);
			if not(v) then
				return v2;
			end;
			if not(callback10(v)) then
				if not(callback11(v)) then
					if convert(v) then
						return;
					end;
				end;
			end;
			convert2(v);
			v2 = convert3(v);
			if not v2 then
				getSetting("Finding the vehicle's gun");
				task.wait(0.5);
				return;
			end;
			local v3, v4, v5 = callback12(v, v2);
			v3 = if v4 then if callback11(v) then callback13(v, v4, math.max(arg2.range or 45, 60)) else v3 else v3;
			if callback10(v) then
				v3 = convert4(arg2.range or 45);
				if not line2 or (line2.point - v3).Magnitude > 20 then
					line2 = {point = v3};
					theLine.line = line2;
				else
				end;
			else
				local flag = v3 and (not line2 or (line2.point - v3).Magnitude > 20);
				if flag then
					line2 = {point = v3};
					theLine.line = line2;
				else
				end;
			end;
			if not line2 or not v4 then
				getSetting("Gun line is blocked");
				task.wait(0.5);
				return;
			end;
			fn76();
			fn76 = line2.point;
			local v6 = callback4(arg2.targets, arg3, fn76, 35);
			fn76 = v6 and (v6:FindFirstChild("Health"));
			if if fn76 then fn76.Value == math.huge else not fn76 then
				getSetting("Waiting for a target on the gun line");
				task.wait(0.2);
				return;
			end;
			local v7 = callback14(v, v2, v4, v5, v6:GetPivot().Position, v6.PrimaryPart or v6:FindFirstChildWhichIsA("BasePart", true));
			if not(v7) then
				return "the current gun has no settings";
			end;
			getSetting("Firing " .. v5.Name .. " at " .. v6.Name .. " (" .. math.floor(fn76.Value) .. ")");
			task.wait(math.max(60 / (convert5(v7.FireRate) or 600), 0.05));
		end;
	end

	local function partVelocity(arg, arg2, env)
		local theProfile = env[1];
		local vector3 = env[2];
		return function(part, arg3, arg4)
			if part then
				if not(part.Parent) then
					return nil;
				end;
			else
				return nil;
			end;
			local position2 = part.Position;
			arg4 = arg4 or 0;
			local v, v2 = theProfile.Profile();
			if not(v) then
				if arg4 <= 0 then
					return position2;
				end;
				local n = theProfile.PartVelocity(part) * arg4;
				return position2 + n;
			end;
			local v3, n = theProfile.PartVelocity(part), (position2 - arg3).Magnitude / v;
			for i = 1, 3, 1 do
				n = (position2 + v3 * (n + arg4) - arg3).Magnitude / v;
			end;
			arg3 = position2 + v3 * (n + arg4);
			arg3 = if v2 > 0 then arg3 + vector3.new(0, 0.5 * v2 * n * n, 0) else arg3;
			return arg3;
		end;
	end

	local function fieldsOriginal(arg, arg2)
		return function(arg3, arg4, arg5)
			local v = arg3.fields[arg4] and arg3.fields[arg4][arg5];
			if v then
				return v.original;
			end;
			return arg4[arg5];
		end;
	end

	local function fn76(env2, env, arg, arg2, arg3)
		local slot1 = env[1];
		local slot2 = env[2];
		return function(arg4, arg5, arg6)
			local n, v = 18;
			local v2, v3, n2, v4, n3, n4, n5, v5, v6, v7, v8, v9 = arg4, arg5, arg6;
			while true do
				arg4 = nil;
				if n <= 14 then
					if n <= 6 then
						if n <= 2 then
							if n <= 0 then
								n, n4 = 6, (n4 - 128) * 128 + n5;
							elseif n <= 1 then
								n, n5, n2 = 8, (n5 - 128) * 16384 + (v5 - 128) + v7 * 128, n2 + 3;
							else
								return v2, v3;
							end;
						elseif n <= 4 then
							if n <= 3 then
								n, n4, n2 = 5, (n4 - 128) * 16384 + (n5 - 128) + v5 * 128, n2 + 3;
							else
								n, n2 = 5, n2 + 1;
							end;
						elseif n <= 5 then
							arg5 = callback5(v6, n2);
							n, n5 = arg5 < 128 and 29 or 13, arg5;
						else
							n, n3 = 24, n3 + 2;
						end;
					elseif n <= 10 then
						if n <= 8 then
							if n <= 7 then
								arg6 = callback5(v4, n3 + 1);
								n, n5 = arg6 < 128 and 0 or 21, arg6;
							else
								local v10, n6 = callback5(v6, n2), n2 + 1;
								callback3(v4, n3 + n4, v10, n5);
								n = 2;
							end;
						elseif n <= 9 then
							local flag, flag2, flag3 = v[1], v[5], v[2];
							local n6, flag4 = flag + flag2, flag2 <= 0;
							flag2, flag = n6 >= flag3, n6 <= flag3;
							flag3 = flag4 and flag2 or not flag4 and flag;
							v[1] = n6;
							if flag3 then
								n, v9 = 22, n6;
							else
								n = 17;
							end;
						else
							local v10 = callback5(v6, n2 + 1);
							n, n5 = v10 < 128 and 26 or 16, v10;
						end;
					elseif n <= 12 then
						if n <= 11 then
							local v10 = callback5(v4, n3 + 3);
							n, n4, n3 = 24, (n4 - 128) * 128 + (n5 - 128) * 2097152 + (v5 - 128) + v10 % 128 * 16384 + (v10 - v10 % 128) * 2097152, n3 + 4;
						else
							local v10 = callback5(v6, n2 + 3);
							n, n5, n2 = 8, (n5 - 128) * 128 + (v5 - 128) * 2097152 + (v7 - 128) + v10 % 128 * 16384 + (v10 - v10 % 128) * 2097152, n2 + 4;
						end;
					elseif n <= 13 then
						local v10 = callback5(v6, n2 + 1);
						n, v5 = v10 < 128 and 19 or 15, v10;
					else
						local n6, n7 = n4 - 1, 1 + 0;
						local tbl = {n7, v8 - n7, v, n6 + 0, nil};
						n, v = 23, tbl;
					end;
				elseif n <= 22 then
					if n <= 18 then
						if n <= 16 then
							if n <= 15 then
								local v10 = callback5(v6, n2 + 2);
								n, v7 = v10 < 128 and 1 or 12, v10;
							else
								local v10 = callback5(v6, n2 + 2);
								n, v5 = v10 < 128 and 3 or 27, v10;
							end;
						elseif n <= 17 then
							local v10 = v[3];
							n, v = 14, v10;
						else
							local v10, v11 = v2[5][v3], v2[4];
							local n6 = v10 + 1;
							v10 = callback5(v11, n6);
							n, v4, n3, n4 = v10 < 128 and 20 or 7, v11, n6, v10;
						end;
					elseif n <= 20 then
						if n <= 19 then
							n, n5, n2 = 8, (n5 - 128) * 128 + v5, n2 + 2;
						else
							n, n3 = 24, n3 + 1;
						end;
					elseif n <= 21 then
						local v10 = callback5(v4, n3 + 2);
						n, v5 = v10 < 128 and 25 or 11, v10;
					else
						local v10, v11, v12 = env2[47], callback4(v4, n3 + v9), slot1[5][slot1[4]][v3];
						v10(v6, v9, (callback(v11, v12, v7)));
						arg4 = slot2[5][slot2[4]][v3];
						n, v3 = 9, arg4;
					end;
				elseif n <= 26 then
					if n <= 24 then
						if n <= 23 then
							local flag, flag2, flag3 = v[2], v[1], v[4];
							local n6, flag4 = flag + flag2, flag2 <= 0;
							flag, flag2 = n6 >= flag3, n6 <= flag3;
							flag3 = flag4 and flag or not flag4 and flag2;
							v[2] = n6;
							if flag3 then
								n, n4 = 30, n6;
							else
								n = 28;
							end;
						else
							local n6, n7 = 157, 127;
							arg4 = (n2 + v3) % 256;
							local v10, n8, n9 = convert2(n4), n2 * 16843009, n4 - n4 % 4;
							local n10, n11 = n9 - 1, 4 + 0;
							local tbl = {0 - n11, n10 + 0, v, nil, n11};
							n, v, v3, n5, v5, v6, v7, v8 = 9, tbl, arg4, n6, n7, v10, n8, n9;
						end;
					elseif n <= 25 then
						n, n4, n3 = 24, (n4 - 128) * 16384 + (n5 - 128) + v5 * 128, n3 + 3;
					else
						n, n4, n2 = 5, (n4 - 128) * 128 + n5, n2 + 2;
					end;
				elseif n <= 28 then
					if n <= 27 then
						local v10 = callback5(v6, n2 + 3);
						n, n4, n2 = 5, (n4 - 128) * 128 + (n5 - 128) * 2097152 + (v5 - 128) + v10 % 128 * 16384 + (v10 - v10 % 128) * 2097152, n2 + 4;
					else
						local v10 = v[3];
						v2[6] = convert(v2);
						local v11, v12, v13 = env2:Rm(v2, v6);
						local v14 = callback5(v6, v13);
						n, v, v2, v3, n2, n4 = v14 < 128 and 4 or 10, v10, v11, v12, v13, v14;
					end;
				elseif n <= 29 then
					n, n2 = 8, n2 + 1;
				else
					arg4 = (n5 * v3 + v5) % 256;
					callback2(v6, n4, (callback(callback5(v4, n3 + n4), n2, arg4)));
					n, v3 = 23, arg4;
				end;
			end;
		end;
	end

	local function fn77(arg, env, arg2)
		local callback = env[1];
		local theLaunch = env[2];
		return function(arg3, arg4, arg5, arg6)
			local v = callback(arg3, arg4, arg5);
			arg3 = v ~= nil and theLaunch.Launch(v, arg6);
			return arg3;
		end;
	end

	local function shotsFired(arg, arg2, env, arg3)
		local theTarget = env[1];
		local task = env[2];
		local convert3 = env[21];
		local theRagebotDamageMode = env[3];
		local theRagebotMultiTarget = env[4];
		local callback = env[5];
		local convert = env[6];
		local math = env[7];
		local callback2 = env[8];
		local callback3 = env[9];
		local callback4 = env[10];
		local callback5 = env[11];
		local getSetting = env[12];
		local v = env[13];
		local convert2 = env[14];
		local callback6 = env[15];
		local callback7 = env[16];
		local callback8 = env[17];
		local callback9 = env[18];
		local textLabel = env[19];
		local string = env[20];
		return function()
			while true do
				if theTarget.Enabled then
					local ok, result = pcall(function()
						local str = theRagebotDamageMode.RagebotDamageMode and theRagebotDamageMode.RagebotDamageMode.Value or "Bullets";
						local flag, flag2, value2, target2, v2, n = str ~= "Rockets", str ~= "Bullets", theRagebotMultiTarget.RagebotMultiTarget and theRagebotMultiTarget.RagebotMultiTarget.Value, callback();
						theTarget.Target = target2;
						theTarget.TargetPart = v2;
						local v3, v4, v5, v6, v7 = if value2 then convert(math.floor(theRagebotDamageMode.RagebotMaxTargets and theRagebotDamageMode.RagebotMaxTargets.Value or 8)) else if target2 then if v2 then {{player = target2, part = v2, humanoid = n}} else {} else {};
						if#v3 > 0 then
							if flag then
								local v8, gun2, settings2 = if theRagebotMultiTarget.RagebotUseVehicleWeapons then if theRagebotMultiTarget.RagebotUseVehicleWeapons.Value then callback2() else v7 else v7;
								if v8 then
									gun2, settings2 = v8.gun, v8.settings;
								else
									gun2, settings2, v6 = callback3();
								end;
								theTarget.Gun = gun2;
								theTarget.GunSettings = settings2;
								v4, v5, v7 = gun2, settings2, v8;
							else
							end;
						else
						end;
						value2 = callback4();
						str = value2 and (value2:FindFirstChild("HumanoidRootPart"));
						value2 = v2 and str and (v2.Position - str.Position).Magnitude or 0;
						callback5(target2, n, v4 and v4.Name, value2);
						if#v3 == 0 then
							getSetting("Searching");
						elseif flag and not v4 and not flag2 then
							getSetting("No usable weapon");
						else
							n = theRagebotDamageMode.RagebotFireCap and theRagebotDamageMode.RagebotFireCap.Value or 600;
							v2 = v5 and math.min(v5.FireRate or 600, n) or n;
							target2 = 60 / math.max(v2, 1);
							if v.clock() - theTarget.LastShot >= target2 then
								theTarget.LastShot = v.clock();
								local n2, n3 = 0, 0;
								if flag then
									if v4 then
										local value3, v8, v9, v10 = theRagebotMultiTarget.RagebotOverkill and theRagebotMultiTarget.RagebotOverkill.Value, math.floor(theRagebotDamageMode.RagebotMaxShotsPerTick and theRagebotDamageMode.RagebotMaxShotsPerTick.Value or 4), n2, n3;
										for k, v11 in convert2(v3) do
											if v11.part then
												if v11.part.Parent then
													str, k = nil;
													if v7 then
													str, k = callback6(v7, v11.part), 0;
													else
													if value3 then
													str, k = callback7(v4, v5, v6, v11.part, v11.humanoid, v8);
													else
													str, k = callback8(v4, v5, v6, v11.part);
													end;
													end;
													if str then
													local n4, n5 = v9 + 1, v10 + (k or 0);
													v9, v10 = n4, n5;
													else
													end;
												else
												end;
											else
											end;
										end;
										n2, n3 = v9, v10;
									else
									end;
								else
								end;
								if flag2 then
									local v8, v9 = callback9(v3, flag);
									n2, n3 = n2 + v8, n3 + v9;
								else
								end;
								if n2 > 0 then
									theTarget.ShotsFired = theTarget.ShotsFired + n2;
									theTarget.Hits = theTarget.Hits + n2;
									textLabel:SetText(string.format("Shots Fired: %d  \226\128\162  ~%d dmg", theTarget.ShotsFired, math.floor(n3)));
								end;
								local name2 = v7 and "Vehicle weapon" or flag2 and not flag and "Rockets" or v4 and v4.Name or "Rockets";
								getSetting(string.format("%s \226\134\146 %d target%s \226\128\162 %.0f studs", name2, #v3, #v3 == 1 and "" or "s", value2));
							end;
						end;
					end);
					if not(ok) then
						if _G.SilentAimDebug then
							print("[Ragebot DBG] loop error: " .. convert3(result));
						end;
					end;
					task.wait(0.03);
				else
					task.wait(0.15);
				end;
			end;
		end;
	end

	local function fn78(env, arg, arg2)
		local math = env[1];
		return function()
			local v = math.random(1000000000, 2000000000);
			if math.random(1, 2) == 1 then
				return-v;
			end;
			return v;
		end;
	end

	local function unit(arg, arg2, env, arg3)
		local theFilterDescendantsInstances = env[1];
		local slot2 = env[2];
		local vector3 = env[3];
		local math = env[4];
		return function(part, arg4, part2)
			theFilterDescendantsInstances.FilterDescendantsInstances = {part};
			local n = part2 - arg4;
			part2 = n.Magnitude > 1 and slot2:Raycast(arg4, n, theFilterDescendantsInstances);
			if part2 then
				if part2.Instance == part then
					return part2.Position, part2.Normal;
				end;
			end;
			part2 = vector3.new(arg4.X - part.Position.X, 0, arg4.Z - part.Position.Z);
			n, arg4 = part2.Magnitude > 1 and part2.Unit or vector3.new(1, 0, 0), math.max(part.Size.X, part.Size.Z) * 0.5 - 2;
			local n2, v = part.Position + n * arg4, vector3.new(0, 2, 0);
			return n2 + v, n;
		end;
	end

	local function rShieldArmor(env)
		local slot1 = env[1];
		local table = env[2];
		local slot3 = env[3];
		local player = env[4];
		local theFilterDescendantsInstances = env[5];
		local slot6 = env[6];
		local convert = env[7];
		return function(arg, arg2, arg3)
			local n = arg2 - arg;
			table.clear(slot1);
			slot1[1] = slot3[5][slot3[4]];
			arg2 = player.Character;
			if arg2 then
				slot1[#slot1 + 1] = arg2;
			end;
			for i = 1, 6, 1 do
				theFilterDescendantsInstances.FilterDescendantsInstances = slot1;
				i = slot6:Raycast(arg, n, theFilterDescendantsInstances);
				if not i then
					return true;
				end;
				arg2 = i.Instance;
				if arg2:IsDescendantOf(arg3) then
					return arg2.Name ~= "RShieldArmor";
				end;
				if not(convert(arg2)) then
					return false;
				end;
				slot1[#slot1 + 1] = arg2;
			end;
			return false;
		end;
	end

	local function deaths(arg, arg2, arg3, env, arg4)
		local theLastAttackerAt = env[1];
		local slot2 = env[2];
		local v = env[3];
		local callback = env[4];
		local string = env[5];
		local callback2 = env[6];
		local getSetting = env[7];
		local theTime = env[8];
		return function()
			if not(theLastAttackerAt.Enabled) then
				return;
			end;
			slot2[5][slot2[4]].Deaths = slot2[5][slot2[4]].Deaths + 1;
			local lastAttacker = v.clock() - theLastAttackerAt.LastAttackerAt <= 4 and theLastAttackerAt.LastAttacker or nil;
			local str = lastAttacker and " \194\183 last hit by " .. lastAttacker .. " (likely)" or "";
			callback(string.format("[%s] DIED%s", callback2(), str), string.format("%s  %s%s", getSetting(theTime.time, callback2()), getSetting(theTime.kill, "\226\152\160 You died"), getSetting(theTime.dim, str)));
		end;
	end

	local function fn79(env, arg, arg2)
		local convert = env[1];
		local slot2 = env[2];
		return function(arg3)
			local v, v2 = convert(arg3);
			if v2 then
				if slot2[arg3] == nil then
					slot2[arg3] = arg3.HoldDuration;
					pcall(function()
						arg3.HoldDuration = 0;
					end);
				end;
			end;
		end;
	end

	local function findFirstChildLeaderstats(env)
		local convert = env[1];
		return function(setting, arg)
			local leaderstats2 = setting:FindFirstChild("leaderstats");
			setting = leaderstats2 and (leaderstats2:FindFirstChild(arg));
			leaderstats2 = setting and convert(setting.Value) or 0;
			return leaderstats2;
		end;
	end

	local function repairs(arg, arg2, arg3, arg4, arg5)
		return function()
			pcall(function()
				arg3[1]:SetText("Repairs Done: " .. arg3[2][5][arg3[2][4]]);
				arg3[3]:SetText("Spent On Repairs: $" .. arg3[4](arg3[5][5][arg3[5][4]]));
			end);
		end;
	end

	local function fn80(arg, arg2, env, arg3, arg4, arg5)
		local callback = env[1];
		local convert = env[2];
		return function(arg6)
			local v = callback();
			if not(v) then
				return false;
			end;
			local n = #arg6;
			for i = 1, n, 1 do
				local v2 = arg6[i];
				if convert(v2) == "Instance" then
					if v2 == v then
						return true;
					end;
				elseif type(v2) == "table" then
					for i2 = 1, #v2, 1 do
						if v2[i2] == v then
							return true;
						end;
					end;
				end;
			end;
			return false;
		end;
	end

	local function fn81(env, arg)
		local convert = env[1];
		return function(arg2)
			convert(arg2);
		end;
	end

	local function enums(env2, env)
		local slot1 = env[1];
		local instance = env[2];
		local slot3 = env[3];
		local getSetting = env[4];
		local convert = env[5];
		local instance2 = env[6];
		local convert2 = env[7];
		local convert3 = env[8];
		local getSetting2 = env[9];
		return function()
			if not slot1[5][slot1[4]] then
				local packages2 = instance:FindFirstChild("Packages");
				local knit2 = packages2 and (packages2:FindFirstChild("Knit"));
				local ok, result = pcall(slot3, knit2);
				if ok then
					if type(result) ~= "table" then
						return;
					end;
				else
					return;
				end;
				packages2, ok = pcall(result.GetController, "TutorialController");
				if packages2 then
					if type(ok) ~= "table" then
						return;
					end;
				else
					return;
				end;
				slot1[5][slot1[4]] = {controller = ok, reason = result.Enums and result.Enums.TutorialEndReason};
			end;
			local controller2, reason = slot1[5][slot1[4]].controller, slot1[5][slot1[4]].reason;
			local ok, result = pcall(controller2.IsActive, controller2);
			if ok then
				if result then
					if not(reason) then
						return;
					end;
				else
					return;
				end;
			else
				return;
			end;
			if result == "BuggyCashRun" and getSetting("TutorialCashRun") and getSetting("AutoCompleteTycoon") then
				ok = convert4(instance2:GetAttributes());
				for k, v in convert(env2:Zm(ok)) do
					if convert2(v) == "Vector3" then
						if convert3(k):match("^TutorialCash%d+$") then
							return;
						end;
					end;
				end;
			end;
			result, ok = getSetting2("getthreadidentity") or getSetting2("getidentity"), getSetting2("setthreadidentity") or getSetting2("setidentity");
			local flag = type(result) == "function" and result();
			if flag then
				if type(ok) == "function" then
					ok(2);
				end;
			end;
			pcall(controller2.EndTutorial, controller2, reason.Canceled, nil, "Skip");
			if flag then
				if type(ok) == "function" then
					ok(flag);
				end;
			end;
		end;
	end

	local function held(env, arg, arg2)
		local theTeam = env[1];
		local callback = env[2];
		local convert = env[3];
		local callback2 = env[4];
		local convert2 = env[5];
		local callback3 = env[6];
		local convert3 = env[7];
		return function()
			local tbl, team2, v = {points = nil, held = nil, ours = nil, pos = nil, source = nil}, theTeam.Team, callback();
			if v and type(v.Objects) == "table" then
				local objects2 = v.Objects;
				for k, v2 in convert(objects2) do
					if type(v2) == "table" then
						if callback2(v2.Position) == "Vector3" then
							if v2.Position.Magnitude > 1 then
								tbl.pos = v2.Position;
								if type(v2.CapturePoints) == "number" then
									tbl.points = v2.CapturePoints;
								end;
								k = v2.CapturedBy;
								if k ~= nil then
									tbl.held = callback2(k) == "Instance" and k.Name or convert2(k);
									tbl.ours = k == team2 or k == theTeam;
								end;
								tbl.source = "module";
								break;
							end;
						end;
					end;
				end;
			end;
			local v2 = callback3();
			if v2 then
				if not(tbl.pos) then
					local ok, pos2 = pcall(function()
						local flagStand = v2:FindFirstChild("FlagStand");
						return flagStand and flagStand:GetPivot().Position or nil;
					end);
					if ok then
						tbl.pos = pos2;
					end;
				end;
				if not(tbl.held) then
					local ok, held2 = pcall(function()
						local capturedTeam = v2:FindFirstChild("Captured Team", true);
						if capturedTeam then
							if capturedTeam:IsA("StringValue") then
								if capturedTeam.Value ~= "" then
									return capturedTeam.Value;
								end;
							end;
						end;
						return nil;
					end);
					if ok then
						if held2 then
							tbl.held = held2;
							tbl.ours = team2 ~= nil and held2 == team2.Name;
						end;
					end;
				end;
				if tbl.points == nil then
					tbl.points = convert3(v2);
					if tbl.points ~= nil then
						tbl.source = tbl.source or "flag";
					end;
				end;
			end;
			return tbl;
		end;
	end

	local function ownedLaunchers(arg, env)
		local convert = env[1];
		local theOwnedLaunchers = env[2];
		return function()
			local ownedLaunchers2, v = theOwnedLaunchers.OwnedLaunchers;
			for k, v2 in convert(ownedLaunchers2()) do
				v = if v then if v2.score > v.score then v2 else v else v2;
			end;
			return v;
		end;
	end

	local function highlights(env, arg, arg2)
		local getSetting = env[1];
		local callback = env[2];
		return function(arg3)
			local Gun, Arms = getSetting("Gun"), getSetting("Arms");
			for k, part2 in callback(arg3.parts) do
				if k.Parent then
					arg3:paintPart(k, part2, part2.kind == "Arms" and Arms or Gun);
				else
					arg3.parts[k] = nil;
				end;
			end;
			for k, model2 in callback(arg3.models) do
				if k.Parent then
					arg3:highlight(k, "Gun", Gun);
				else
					model2:Disconnect();
					arg3.models[k] = nil;
				end;
			end;
			for k, highlight in callback(arg3.highlights) do
				if not(highlight.Parent) then
					arg3.highlights[k] = nil;
				end;
			end;
		end;
	end

	local function findGiver(env, arg)
		local slot1 = env[1];
		local callback = env[2];
		local convert = env[3];
		local convert2 = env[4];
		local theFindGiver = env[5];
		local getSetting = env[6];
		local textLabel = env[7];
		local convert3 = env[8];
		local table = env[9];
		return function(arg2)
			if slot1[5][slot1[4]] then
				return;
			elseif#arg2 == 0 then
				return;
			end;
			slot1[5][slot1[4]] = true;
			local v, v2 = callback();
			local cFrame2, tbl = v2 and v2.CFrame, {};
			for k, v3 in convert(arg2) do
				if not(convert2(v3)) then
					k = theFindGiver.findGiver(v3, getSetting("WeaponStealerSkipOwnTycoon"));
					if k then
						textLabel:SetText("Status: Taking " .. v3 .. "...");
						if theFindGiver.takeFromGiver(k, cFrame2) then
							tbl[#tbl + 1] = v3;
						else
							textLabel:SetText("Status: Timed out on " .. v3);
						end;
					else
						textLabel:SetText("Status: " .. v3 .. " not found");
					end;
				end;
			end;
			arg2, v2 = callback();
			if v2 then
				if cFrame2 then
					v2.CFrame = cFrame2;
				end;
			end;
			slot1[5][slot1[4]] = false;
			textLabel:SetText("Status: Done");
			if#tbl > 0 then
				convert3({Title = "Weapon Stealer", Description = "Took: " .. table.concat(tbl, ", "), Time = 3});
			end;
		end;
	end

	local function scanned(env2, arg, env, arg2)
		local theVehicle = env[1];
		local v = env[2];
		local convert = env[3];
		local convert2 = env[4];
		local slot5 = env[5];
		local convert3 = env[6];
		local table = env[7];
		return function(vehicle2)
			if theVehicle.vehicle == vehicle2 then
				if#theVehicle.guns > 0 then
					return theVehicle.guns;
				elseif v.clock() - theVehicle.scanned < 5 then
					return theVehicle.guns;
				end;
			end;
			local v2 = v.clock();
			theVehicle.vehicle = vehicle2;
			theVehicle.guns = {};
			theVehicle.scanned = v2;
			v2 = convert4(vehicle2:GetDescendants());
			for k, v3 in convert(env2:Zm(v2)) do
				if v3.Name == "Settings" then
					if v3:IsA("ModuleScript") then
						if v3.Parent then
							if convert2(v3.Parent) then
								k, vehicle2 = pcall(slot5, v3);
								if k then
									if type(vehicle2) == "table" then
										if convert3(vehicle2.BulletSpeed) then
											if not(vehicle2.BeamFire) then
												if not(vehicle2.FlamethrowerSettings) then
													table.insert(theVehicle.guns, {gun = v3.Parent, settings = vehicle2});
												end;
											end;
										end;
									end;
								end;
							end;
						end;
					end;
				end;
			end;
			return theVehicle.guns;
		end;
	end

	local function aliveDescendantAdded(env2, env, arg)
		local theTycoons = env[1];
		local task = env[2];
		local callback = env[3];
		local convert = env[4];
		local slot5 = env[5];
		return function()
			local v;
			for i = 1, 20, 1 do
				v = theTycoons.tycoons();
				if v then
					break;
				end;
				task.wait(0.5);
			end;
			if v then
				if not(theTycoons.alive) then
					return;
				end;
			else
				return;
			end;
			local v2 = convert2(v:GetChildren());
			for k, v3 in callback(env2:Zm(v2)) do
				k = v3:FindFirstChild("PurchasedObjects");
				v3 = k and k:GetDescendants() or {};
				for k2, v4 in callback(v3) do
					convert(v4);
				end;
			end;
			slot5:connect(v.DescendantAdded, convert);
		end;
	end

	local function keys(env, arg, arg2)
		local callback = env[1];
		local convert = env[2];
		return function()
			local v = callback();
			if not(v) then
				return nil;
			end;
			for k, key in convert(v.keys) do
				k = key.Name;
				if not(k:match("^Button")) then
					if not(k:match("^DPad")) then
						if not(k:match("^Thumbstick")) then
							return key;
						end;
					end;
				end;
			end;
			return nil;
		end;
	end

	local function ours(env, arg)
		local textLabel = env[1];
		local textLabel2 = env[2];
		local math = env[3];
		local textLabel3 = env[4];
		return function(arg2, captureStatus)
			if captureStatus then
				textLabel:SetText("Capture Status: " .. captureStatus);
			end;
			if not(arg2) then
				return;
			end;
			if arg2.points ~= nil then
				textLabel2:SetText(("Capture Progress: %d%%"):format(math.clamp(math.floor(arg2.points + 0.5), 0, 100)));
			else
				textLabel2:SetText("Capture Progress: ...");
			end;
			textLabel3:SetText("Held By: " .. (arg2.held or "Nobody") .. (arg2.ours and "  (your team)" or ""));
		end;
	end

	local function connectDied(arg, env, arg2)
		local slot1 = env[1];
		local slot2 = env[2];
		local callback = env[3];
		local callback2 = env[4];
		return function(instance)
			if slot1[5][slot1[4]] then
				pcall(function()
					slot1[5][slot1[4]]:Disconnect();
				end);
				slot1[5][slot1[4]] = nil;
			end;
			if not(instance) then
				return;
			end;
			local humanoid2 = instance:FindFirstChildOfClass("Humanoid") or instance:WaitForChild("Humanoid", 10);
			if not(humanoid2) then
				return;
			end;
			slot1[5][slot1[4]] = slot2:connect(humanoid2.Died, function()
				if callback() then
					callback2();
				end;
			end);
		end;
	end

	local function reloading(arg, arg2, arg3, env)
		local slot1 = env[1];
		local theAmmo = env[2];
		return function(arg4)
			local flag = arg4 ~= nil and arg4.weapon.Parent ~= nil and not slot1[arg4.weapon] and arg4.weapon:GetAttribute("reloading") ~= true and theAmmo.Ammo(arg4) > 0;
			return flag;
		end;
	end

	local function artilleryNames(env, arg, arg2)
		local getSetting = env[1];
		local convert = env[2];
		local string = env[3];
		local convert2 = env[4];
		local theArtilleryNames = env[5];
		return function(arg3, ...)
			if type(arg3) ~= "table" then
				return false;
			end;
			if arg3.DynamicAim then
				return true;
			end;
			if arg3.ShootStraight == false then
				return false;
			end;
			arg3 = getSetting("#", ...);
			for i = 1, arg3, 1 do
				local v = getSetting(i, ...);
				v = if convert(v) == "Instance" then v.Name else v;
				if type(v) == "string" then
					local v2, artilleryNames2 = string.lower(v), theArtilleryNames.ArtilleryNames;
					for k, v3 in convert2(artilleryNames2) do
						if string.find(v2, v3, 1, true) then
							return true;
						end;
					end;
				end;
			end;
			return false;
		end;
	end

	local function findFirstChildGetAttribute(env)
		local callback = env[1];
		local callback2 = env[2];
		local slot3 = env[3];
		return function(arg, arg2, arg3, arg4)
			local v = callback();
			for k, v2 in callback2(arg) do
				k = slot3[v2];
				local v3 = v and k and v:FindFirstChild(k.space);
				k = v3 and v3:GetChildren() or {};
				for k2, v4 in callback2(k) do
					k2 = v4:FindFirstChild("Health");
					if v4:GetAttribute("Owner") == arg2 then
						if k2 then
							if k2.Value > 0 then
								if arg3 then
									if (v4:GetPivot().Position - arg3).Magnitude <= (arg4 or 40) then
										return v4, v2;
									end;
								else
									return v4, v2;
								end;
							end;
						end;
					end;
				end;
			end;
		end;
	end

	local function gunsRelease(env, arg)
		local convert = env[1];
		local theGuns = env[2];
		return function(arg2, settings2, arg3)
			if convert(arg2) ~= "Instance" then
				return;
			end;
			if arg3 then
				local tbl = theGuns.guns[arg2];
				if tbl then
				else
					tbl = {owned = false, t0 = 0};
					theGuns.guns[arg2] = tbl;
				end;
				tbl.settings = settings2;
			else
				theGuns.release(arg2);
				theGuns.guns[arg2] = nil;
			end;
		end;
	end

	local function firing(arg, env)
		local convert = env[1];
		local string = env[2];
		return function(arg2)
			local str, v, v2 = convert(arg2);
			if not(str) then
				return "unloaded";
			end;
			if not(v2) then
				str = string.sub(v, 1, 5) == "Owns " and "unloaded" or "in vehicle";
				return str;
			end;
			if v ~= "Last Seen" then
				if v2 < 20 then
					return "firing";
				end;
			end;
			return "unloaded";
		end;
	end

	local function fn82(env, arg, arg2)
		local slot1 = env[1];
		return function(arg3)
			local v = slot1[arg3];
			return v ~= nil and v.Value == true;
		end;
	end

	local function fn83(env, arg, arg2)
		local callback = env[1];
		return function()
			return callback();
		end;
	end

	local function getObjects(arg, env, arg2, arg3)
		local callback = env[2];
		local convert = env[1];
		return function(arg4)
			local objects2;
			local ok = pcall(function()
				objects2 = game:GetObjects("rbxassetid://" .. convert(arg4));
			end);
			if ok then
				if type(objects2) ~= "table" then
					return nil;
				end;
			else
				return nil;
			end;
			ok = objects2;
			for k, v in callback(ok) do
				k = v:IsA("Accessory") and v or v:FindFirstChildWhichIsA("Accessory", true);
				if k then
					k.Parent = nil;
					local v2 = objects2;
					for k2, v3 in callback(v2) do
						if v3 ~= k then
							pcall(function()
								v3:Destroy();
							end);
						end;
					end;
					return k;
				end;
				pcall(function()
					v:Destroy();
				end);
			end;
			return nil;
		end;
	end

	local function fn84(arg, arg2, env, arg3)
		local task = env[1];
		local callback = env[2];
		local callback2 = env[3];
		local slot4 = env[4];
		local callback3 = env[5];
		return function()
			while true do
				task.wait(0.5);
				if callback() then
					if callback2() then
						if not slot4[5][slot4[4]] then
							callback3();
						end;
					end;
				end;
			end;
		end;
	end

	local function positionFindFirstChildWhichIsA(arg, arg2)
		return function(instance)
			local ok, result = pcall(function()
				return instance:GetPivot();
			end);
			if ok then
				if result then
					return result.Position;
				end;
			end;
			result = instance.PrimaryPart or instance:FindFirstChildWhichIsA("BasePart", true);
			return result and result.Position;
		end;
	end

	local function proximityPrompt(env2, env, arg, arg2)
		local player = env[1];
		local math = env[2];
		local convert = env[3];
		local slot4 = env[4];
		local callback = env[5];
		local convert2 = env[6];
		local instance = env[7];
		return function(arg3, arg4)
			local humanoidRootPart2, huge2, v = player.Character and player.Character:FindFirstChild("HumanoidRootPart"), math.huge;
			for k in convert(slot4) do
				if k.Parent then
					local huge3 = humanoidRootPart2 and callback(k, humanoidRootPart2) or math.huge;
					if huge3 < huge2 then
						huge2, v = huge3, k;
					else
					end;
				else
					slot4[k] = nil;
				end;
			end;
			if v then
			else
				if arg4 then
					local v2, v3, v4 = convert3(instance:GetDescendants()), huge2, v;
					for k, v5 in convert2(env2:Zm(v2)) do
						if v5:IsA("ProximityPrompt") then
							if v5.Name:lower():find("revive") then
								k = humanoidRootPart2 and callback(v5, humanoidRootPart2) or math.huge;
								if k < v3 then
									v3, v4 = k, v5;
								else
								end;
							else
							end;
						else
						end;
					end;
					v, huge2 = v4, v3;
				else
				end;
			end;
			if v then
				if huge2 <= arg3 then
					return v, huge2;
				end;
			end;
			return nil;
		end;
	end

	local function beam(arg)
		return function(arg2)
			if arg2.kind == "Line" then
				arg2.line:Remove();
				arg2.outline:Remove();
			else
				arg2.beam:Destroy();
				arg2.a0:Destroy();
				arg2.a1:Destroy();
			end;
		end;
	end

	local function getFocusedTextBox(env, arg)
		local slot1 = env[1];
		local theToggled = env[2];
		return function()
			if slot1:GetFocusedTextBox() then
				return true;
			end;
			local ok, result = pcall(function()
				return theToggled.Toggled;
			end);
			if ok then
				if result == true then
					return true;
				end;
			end;
			return false;
		end;
	end

	local function keyboardEnabled(arg, env, arg2)
		local theTouchEnabled = env[1];
		return function()
			if theTouchEnabled.TouchEnabled then
				if not(theTouchEnabled.KeyboardEnabled) then
					return true;
				end;
			end;
			if theTouchEnabled.TouchEnabled then
				if theTouchEnabled.MouseEnabled then
					if not(theTouchEnabled.KeyboardEnabled) then
						return true;
					end;
				end;
			end;
			return false;
		end;
	end

	local function fn85(env2, arg, env, arg2, arg3)
		local string = env[1];
		local convert = env[2];
		local math = env[3];
		return function(arg4)
			if arg4 >= 1000000000 then
				local format = string.format;
				return format("%.1fB", arg4 / 1000000000);
			elseif arg4 >= 1000000 then
				local format = string.format;
				return format("%.1fM", arg4 / 1000000);
			elseif arg4 >= 1000 then
				local format = string.format;
				return format("%.1fK", arg4 / 1000);
			else
				local v = convert2(math.floor(arg4));
				return convert(env2:Zm(v));
			end;
		end;
	end

	local function aim(arg, arg2, env, arg3, arg4)
		local convert = env[1];
		local theToken = env[2];
		local v = env[3];
		local callback = env[4];
		local theLookAt = env[5];
		local slot6 = env[6];
		return function(arg5, arg6, part, arg7, arg8, target2)
			local allSettings2 = arg6.controller.allSettings and arg6.controller.allSettings[arg7];
			if not(allSettings2) then
				return nil;
			end;
			if convert(target2) == "Instance" then
				theToken.Token = theToken.Token + 1;
				theToken.Target, theToken.ExpiresAt = target2, v.clock() + 0.6;
				theToken.Active = true;
			end;
			callback(arg6, arg7, arg8);
			target2 = theLookAt.lookAt(part.Position, arg8);
			local v2, v3 = arg6.aim.CastAimRay(arg6.controller, arg7, target2, target2.LookVector);
			if v2 then
				pcall(arg6.fire.FireGun, arg7, allSettings2, part, arg5, v2, v3, slot6);
			end;
			return allSettings2;
		end;
	end

	local function collisionGroup(env, arg)
		local slot1 = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		return function(object)
			if not(object:IsA("BasePart")) then
				return true;
			end;
			if object.MaterialVariant == "Water" then
				return true;
			end;
			if slot1[object.Name] then
				return false;
			end;
			if slot2[object.Name] then
				return true;
			end;
			if slot3[object.CollisionGroup] then
				return true;
			end;
			local model2 = object:FindFirstAncestorOfClass("Model");
			if model2 then
				if model2:FindFirstChild("Humanoid") then
					return object:FindFirstAncestorOfClass("Accessory") ~= nil;
				end;
			end;
			return object.CanCollide == false and object.Transparency == 1 and object.Material ~= Enum.Material.ForceField;
		end;
	end

	local function seatedVehicle(arg, arg2, env)
		local theParent = env[1];
		local theVehicle = env[2];
		local slot3 = env[3];
		return function()
			if not(theParent.Parent) then
				if theVehicle.vehicle == slot3 then
					theVehicle:setVehicle(theVehicle:seatedVehicle());
				end;
			end;
		end;
	end

	local function newWorldToViewportPoint(arg, arg2, arg3, env, arg4)
		local slot1 = env[1];
		local vector3 = env[2];
		return function(arg5)
			local v, v2 = slot1[5][slot1[4]]:WorldToViewportPoint(arg5);
			arg5 = vector3.new(v.X, v.Y);
			return arg5, v2, v.Z;
		end;
	end

	local function width(env, arg)
		local theLocal = env[1];
		local callback = env[2];
		local callback2 = env[3];
		local table = env[4];
		local slot5 = env[5];
		local vector3 = env[6];
		local theTerrain = env[7];
		local slot8 = env[8];
		local v = env[9];
		local theLaser = env[10];
		local slot11 = env[11];
		local slot12 = env[12];
		local slot13 = env[13];
		local theRenderStepped = env[14];
		local slot15 = env[15];
		return function(origin2, finish, arg2)
			local local_ = arg2 and theLocal.Local or theLocal.Enemy;
			if local_.Enabled then
				if callback() then
					if callback2(origin2) ~= "Vector3" then
						return;
					elseif callback2(finish) ~= "Vector3" then
						return;
					end;
				else
					return;
				end;
			else
				return;
			end;
			arg2 = local_.Type == "Line" and "Line" or "Beam";
			local tbl = table.remove(slot5[arg2]);
			if tbl then
			else
				tbl = {kind = arg2};
				if arg2 == "Line" then
					tbl.line, tbl.outline = vector3.new("Line"), vector3.new("Line");
					tbl.line.Thickness = 1;
					tbl.outline.Thickness = 3;
				else
					tbl.a0 = Instance.new("Attachment", theTerrain.Terrain);
					tbl.a1 = Instance.new("Attachment", theTerrain.Terrain);
					tbl.beam = Instance.new("Beam");
					tbl.beam.Attachment0 = tbl.a0;
					tbl.beam.Attachment1 = tbl.a1;
					tbl.beam.FaceCamera = true;
					tbl.beam.LightEmission = 1;
					tbl.beam.Brightness = 2.5;
					tbl.beam.TextureLength = 2;
					tbl.beam.Parent = slot8;
				end;
			end;
			tbl.born, tbl.lifetime = v.clock(), local_.Lifetime;
			if arg2 == "Line" then
				tbl.origin = origin2;
				tbl.finish = finish;
				tbl.fade = 0.3;
				tbl.line.Color = local_.Color;
				tbl.outline.Color = local_.Outline;
				tbl.line.Transparency = 1;
				tbl.outline.Transparency = 1;
			else
				tbl.fade, tbl.width = 0.2, local_.Width;
				tbl.a0.WorldPosition = origin2;
				tbl.a1.WorldPosition = finish;
				tbl.beam.Width0 = local_.Width;
				tbl.beam.Width1 = local_.Width;
				tbl.beam.Texture = theLaser[local_.Style] or theLaser.Laser;
				tbl.beam.TextureSpeed = local_.Style == "Flow" and 2.5 or 1.5;
				if local_.sequenceColor ~= local_.Color or local_.sequenceGradient ~= local_.Gradient or not local_.sequence then
					local_.sequenceColor, local_.sequenceGradient = local_.Color, local_.Gradient;
					local_.sequence = ColorSequence.new({ColorSequenceKeypoint.new(0, local_.Color), ColorSequenceKeypoint.new(1, local_.Gradient)});
				end;
				tbl.beam.Color = local_.sequence;
				tbl.beam.Enabled = true;
			end;
			slot11[#slot11 + 1] = tbl;
			slot12[5][slot12[4]] = slot12[5][slot12[4]] or slot13:connect(theRenderStepped.RenderStepped, slot15);
		end;
	end

	local function doneAt(env, arg)
		local v = env[1];
		local task = env[2];
		local slot3 = env[3];
		return function(arg2, arg3)
			local tbl = {Pos = arg2};
			tbl.Started = v.clock();
			tbl.Done = false;
			tbl.DoneAt = 0;
			task.spawn(function()
				pcall(function()
					slot3:RequestStreamAroundAsync(arg2, arg3);
				end);
				tbl.Done = true;
				tbl.DoneAt = v.clock();
			end);
			return tbl;
		end;
	end

	local function helicopter()
		return function(arg, arg2)
			local v = arg:classOf(arg2);
			return v == "Plane" or v == "UAV" or v == "Helicopter" or v == "Boat" or v == "Hover";
		end;
	end

	local function readyAt(arg, arg2, env, arg3, arg4)
		local theBusy = env[1];
		local theAirstrikeType = env[2];
		local slot3 = env[3];
		local textLabel = env[4];
		local v = env[5];
		local string = env[6];
		local math = env[7];
		local callback = env[8];
		local convert = env[9];
		local callback2 = env[10];
		local getSetting = env[11];
		local callback3 = env[12];
		local convert2 = env[13];
		local getSetting2 = env[14];
		local convert3 = env[15];
		return function(arg5)
			if theBusy.busy then
				return false;
			end;
			local value2 = theAirstrikeType.AirstrikeType and theAirstrikeType.AirstrikeType.Value;
			local v2 = value2 and slot3[value2];
			if not(v2) then
				textLabel:SetText("Airstrike: Pick a type");
				return false;
			end;
			local n = (theBusy.readyAt[value2] or 0) - v.clock();
			if n > 0 then
				textLabel:SetText(string.format("Airstrike: %s cooldown %ds", value2, math.ceil(n)));
				return false;
			end;
			n = callback();
			if n < v2.cost then
				textLabel:SetText(string.format("Airstrike: Need %d munitions (have %d)", v2.cost, n));
				return false;
			end;
			n = convert(arg5);
			if not n then
				textLabel:SetText("Airstrike: No valid target");
				return false;
			end;
			local v3, AirstrikeService = callback2(n, v2), getSetting("AirstrikeService");
			if if v3 then not AirstrikeService else not v3 then
				textLabel:SetText("Airstrike: Unavailable");
				return false;
			end;
			theBusy.busy = true;
			local v4, v5 = callback3(AirstrikeService:CallAirstrike(value2, v3), 8);
			theBusy.busy = false;
			if v4 then
				if v5 then
					AirstrikeService = convert2(v5);
					theBusy.readyAt[value2] = v.clock() + (AirstrikeService > 0 and AirstrikeService or v2.cooldown);
					textLabel:SetText("Airstrike: " .. value2 .. " on " .. n.Name);
					getSetting2("Airstrike", value2 .. " called on " .. n.Name, 4, nil, "success");
					return true;
				end;
			end;
			theBusy.readyAt[value2] = v.clock() + 5;
			textLabel:SetText("Airstrike: Refused (" .. convert3(v4 and "locked or cooldown" or v5) .. ")");
			return false;
		end;
	end

	local function getPropertyChangedSignal(env, arg)
		local convert = env[1];
		local slot2 = env[2];
		local theSeatHint = env[3];
		local table = env[5];
		local slot6 = env[6];
		local player = env[4];
		return function(arg2)
			local humanoid2 = slot2[5][slot2[4]];
			for k, v in convert(humanoid2) do
				v:Disconnect();
			end;
			slot2[5][slot2[4]] = {};
			theSeatHint:setVehicle(nil);
			theSeatHint.seatHint = nil;
			local function fn86(setting)
				if player.Character ~= arg2 then
					return;
				end;
				table.insert(slot2[5][slot2[4]], slot6:connect(setting:GetPropertyChangedSignal("SeatPart"), function()
					theSeatHint:setVehicle(theSeatHint:seatedVehicle());
				end));
				table.insert(slot2[5][slot2[4]], slot6:connect(setting.Seated, function(arg3, arg4)
					theSeatHint.seatHint = arg3 and arg4 or nil;
					theSeatHint:setVehicle(theSeatHint:seatedVehicle());
				end));
				theSeatHint:setVehicle(theSeatHint:seatedVehicle());
			end;
			humanoid2 = arg2:FindFirstChildOfClass("Humanoid");
			if humanoid2 then
				fn86(humanoid2);
			else
				local v;
				v = slot6:connect(arg2.ChildAdded, function(object)
					if object:IsA("Humanoid") then
						v:Disconnect();
						fn86(object);
					end;
				end);
				table.insert(slot2[5][slot2[4]], v);
			end;
		end;
	end

	local function characterGetPlayers(env, arg)
		local convert = env[1];
		local slot2 = env[2];
		local callback = env[3];
		local convert2 = env[4];
		local slot5 = env[5];
		return function()
			local tbl = {};
			for k, player in convert(slot2:GetPlayers()) do
				if player.Character then
					tbl[#tbl + 1] = player.Character;
				end;
			end;
			local v = callback();
			for k, v2 in convert2(slot5) do
				k = v and v:FindFirstChild(v2.space);
				if k then
					tbl[#tbl + 1] = k;
				end;
			end;
			return tbl;
		end;
	end

	local function fn86(env, arg)
		local slot1 = env[1];
		return function(arg2)
			slot1[arg2] = nil;
		end;
	end

	local function fn87(arg)
		return function(arg2)
			if type(arg2) == "table" then
				return arg2;
			end;
			return arg2 ~= nil and {arg2} or {};
		end;
	end

	local function triggerbotHitParts(env, arg)
		local theCurrentCamera = env[1];
		local player = env[2];
		local theTouchEnabled = env[3];
		local theFilterDescendantsInstances = env[4];
		local theMaxRange = env[5];
		local slot6 = env[6];
		local theTriggerbotHitParts = env[7];
		local callback = env[8];
		return function()
			local currentCamera2, character2 = theCurrentCamera.CurrentCamera, player.Character;
			if currentCamera2 then
				if not(character2) then
					return nil;
				end;
			else
				return nil;
			end;
			local v = if theTouchEnabled.TouchEnabled then if theTouchEnabled.MouseEnabled then (theTouchEnabled:GetMouseLocation()) else currentCamera2.ViewportSize / 2 else (theTouchEnabled:GetMouseLocation());
			local v2, filterDescendantsInstances2, v3 = currentCamera2:ViewportPointToRay(v.X, v.Y), {character2};
			for i = 1, 6, 1 do
				theFilterDescendantsInstances.FilterDescendantsInstances = filterDescendantsInstances2;
				currentCamera2 = theCurrentCamera:Raycast(v2.Origin, v2.Direction * theMaxRange.MaxRange, theFilterDescendantsInstances);
				if not currentCamera2 then
					return nil;
				end;
				i = currentCamera2.Instance;
				if i.CanCollide == false then
					if i.Transparency == 1 then
						filterDescendantsInstances2[#filterDescendantsInstances2 + 1] = i;
					else
						v3 = i;
						break;
					end;
				else
					v3 = i;
					break;
				end;
			end;
			if not(v3) then
				return nil;
			end;
			currentCamera2 = v3:FindFirstAncestorOfClass("Model");
			filterDescendantsInstances2 = currentCamera2 and (currentCamera2:FindFirstChildOfClass("Humanoid"));
			if filterDescendantsInstances2 then
				if filterDescendantsInstances2.Health <= 0 then
					return nil;
				end;
			else
				return nil;
			end;
			character2 = slot6:GetPlayerFromCharacter(currentCamera2);
			if character2 then
				if character2 == player then
					return nil;
				end;
			else
				return nil;
			end;
			if theMaxRange.TeamCheck then
				if player.Team then
					if character2.Team == player.Team then
						return nil;
					end;
				end;
			end;
			currentCamera2, filterDescendantsInstances2 = theTriggerbotHitParts.TriggerbotHitParts and theTriggerbotHitParts.TriggerbotHitParts.Value or {}, v3.Name;
			if not(currentCamera2[if filterDescendantsInstances2 == "Head" then "Head" else if filterDescendantsInstances2 == "HumanoidRootPart" then "Body" else if filterDescendantsInstances2:find("Torso") then "Body" else "Limbs"]) then
				return nil;
			end;
			currentCamera2 = theTriggerbotHitParts.TriggerbotIgnore and theTriggerbotHitParts.TriggerbotIgnore.Value or {};
			if callback(character2, currentCamera2) then
				return nil;
			end;
			return character2;
		end;
	end

	local function fieldOfView(arg)
		return function(arg2, fieldOfView2)
			arg2.FieldOfView = fieldOfView2;
		end;
	end

	local function goal(env)
		local textLabel = env[1];
		local callback = env[2];
		return function(arg, arg2)
			local str = arg2.kind == "drone" and "Drones Collected" or "Parts Found";
			textLabel:SetText(("%s: %d/%d"):format(str, callback(arg, arg2), arg2.goal or #arg2.parts));
		end;
	end

	local function fn88(env, arg, arg2)
		local slot1 = env[1];
		return function(arg3)
			local v = slot1[arg3];
			return v ~= nil and v.Value == true;
		end;
	end

	local function assemblyLinearVelocityZero(env)
		local vector3 = env[1];
		return function(part)
			local ok, result = pcall(function()
				return part.AssemblyLinearVelocity;
			end);
			local zero2 = ok and result or vector3.zero;
			return zero2;
		end;
	end

	local function fn89(arg, env, arg2, arg3, arg4)
		local task = env[1];
		local slot2 = env[2];
		return function()
			task.defer(slot2);
		end;
	end

	local function modDetectorCategories(env, arg)
		local slot1 = env[1];
		local theChecking = env[2];
		local task = env[3];
		local convert = env[4];
		local theModDetectorCategories = env[5];
		local callback = env[6];
		local getSetting = env[7];
		local callback2 = env[8];
		return function(object, arg2)
			if object == slot1 then
				return;
			elseif theChecking.checking[object] then
				return;
			elseif not(theChecking.alive) then
				return;
			end;
			theChecking.checking[object] = true;
			task.spawn(function()
				local v = convert(object);
				theChecking.checking[object] = nil;
				if theChecking.alive then
					if not(object.Parent) then
						return;
					end;
				else
					return;
				end;
				local tbl = theModDetectorCategories.ModDetectorCategories and theModDetectorCategories.ModDetectorCategories.Value or {};
				local flag = v and (tbl[v.category] or v.category == "Watchlist" or v.category == "Roblox Staff");
				if flag then
					tbl = theChecking.staff[object];
					theChecking.staff[object] = v;
					callback();
					if not tbl then
						if getSetting("ModDetector") then
							callback2(object, v, arg2);
						end;
					end;
				elseif theChecking.staff[object] then
					theChecking.staff[object] = nil;
					callback();
				end;
			end);
		end;
	end

	local function dPunchBase(arg, arg2, env, arg3, arg4)
		local slot1 = env[1];
		local callback = env[2];
		local convert2 = env[5];
		local slot6 = env[6];
		local callback2 = env[3];
		local convert = env[4];
		return function(arg5, arg6, arg7, arg8)
			local tbl, n = {}, 0;
			local v;
			for i = 1, 160, 1 do
				local ok, result = pcall(slot1, arg6, i);
				if not(ok) then
					break;
				end;
				n = i;
				tbl[i] = result;
				v = v or (if type(result) == "table" then if rawget(result, arg7) ~= nil then i else v else v);
			end;
			arg6 = callback(arg7:GetAttribute("FireRate")) or callback(arg8.FireRate);
			local n2 = arg6 and arg6 > 0 and 60 / arg6;
			local function fn90(arg9)
				if arg9 < 1 then
					return false;
				elseif arg9 + 8 > n then
					return false;
				elseif not(callback2(tbl[arg9], n2)) then
					return false;
				end;
				for i = 1, 8, 1 do
					if type(tbl[arg9 + i]) ~= "number" then
						return false;
					end;
				end;
				local tbl2 = {[4] = "VPunchBase", [5] = "HPunchBase", [6] = "DPunchBase"};
				for k, v2 in convert(tbl2) do
					if type(arg8[v2]) == "number" then
						if not(callback2(tbl[arg9 + k], arg8[v2])) then
							return false;
						end;
					end;
				end;
				return true;
			end;
			arg7 = v and fn90(v - 9) and v - 9;
			if arg7 then
			else
				for i = 1, n, 1 do
					if fn90(i) then
						arg7 = i;
						break;
					end;
				end;
			end;
			if not arg7 then
				return nil;
			end;
			fn90, arg6 = {}, {};
			for k, v2 in convert2(slot6) do
				fn90[v2] = arg7 + k - 1;
				arg6[v2] = tbl[arg7 + k - 1];
			end;
			return fn90, arg6, v and tbl[v];
		end;
	end

	local function begin(arg, env, arg2)
		local callback = env[1];
		local callback2 = env[2];
		return function(arg3)
			local v = callback();
			if not(v) then
				return false;
			end;
			local begin2 = arg3 and Enum.UserInputState.Begin or Enum.UserInputState.End;
			arg3 = {UserInputType = Enum.UserInputType.Keyboard, UserInputState = begin2, KeyCode = callback2() or Enum.KeyCode.Unknown};
			return pcall(v.callback, "giveUp", begin2, arg3);
		end;
	end

	local function valueNumber(env, arg, arg2)
		local slot1 = env[1];
		return function(arg3, arg4)
			local v = slot1[arg3];
			arg3 = v and v.Value;
			if type(arg3) ~= "number" then
				return arg4;
			end;
			return arg3;
		end;
	end

	local function closest(arg, env, arg2)
		local getSetting = env[1];
		local getSetting2 = env[2];
		local math = env[3];
		return function(value, humanoid, arg3, arg4)
			local TKRampagePriority = getSetting("TKRampagePriority", "Closest");
			if TKRampagePriority == "Lowest Health" then
				return humanoid and humanoid.Health or 100000;
			end;
			if TKRampagePriority == "Most Kills" then
				humanoid = getSetting2(value, "Kills");
				return-humanoid;
			end;
			if TKRampagePriority == "Richest" then
				humanoid = getSetting2(value, "Cash");
				return-humanoid;
			end;
			if TKRampagePriority == "Random" then
				value = math.random;
				return value();
			end;
			value = arg3 and arg4 and (arg3 - arg4).Magnitude or 4096;
			if TKRampagePriority == "Farthest" then
				return-value;
			end;
			return value;
		end;
	end

	local function tKStrafeReturn(env, arg, arg2, arg3)
		local theStrafing = env[1];
		local theAdornee = env[2];
		local getSetting = env[3];
		local callback = env[4];
		local vector3 = env[5];
		return function()
			theStrafing.Strafing = false;
			theStrafing.RandomCFrame = nil;
			theAdornee.Visible = false;
			theAdornee.Adornee = nil;
			if theStrafing.OriginCFrame then
				if getSetting("TKStrafeReturn", true) then
					local v, v2 = callback();
					if v2 then
						v2.CFrame = theStrafing.OriginCFrame;
						v2.AssemblyLinearVelocity = vector3.zero;
					end;
				end;
			end;
			theStrafing.OriginCFrame = nil;
		end;
	end

	local function driversSeat(arg)
		return function(object)
			if not(object) then
				return nil;
			end;
			local driveSeat = object:FindFirstChild("DriveSeat", true);
			if driveSeat then
				return driveSeat;
			end;
			driveSeat = object:FindFirstChild("Seats");
			if driveSeat then
				if driveSeat:FindFirstChild("DriversSeat") then
					return driveSeat.DriversSeat;
				end;
			end;
			driveSeat = object:FindFirstChild("Functionality");
			return driveSeat and (driveSeat:FindFirstChild("Pilot") or driveSeat:FindFirstChild("PilotSeat"));
		end;
	end

	local function vehicleFlyNoclip(env)
		local slot1 = env[1];
		local callback = env[2];
		local slot3 = env[3];
		local callback2 = env[4];
		local callback3 = env[5];
		local theCurrentCamera = env[6];
		local slot7 = env[7];
		local slot8 = env[8];
		local convert = env[9];
		local callback4 = env[10];
		local theVehicleFlyNoclip = env[11];
		local vector3 = env[12];
		local slot13 = env[13];
		local theVehicleFlySpeed = env[14];
		return function(arg, arg2)
			if not slot1[5][slot1[4]] then
				return;
			end;
			local v, n, v2 = callback();
			if not(v) then
				if slot3[5][slot3[4]] then
					slot3[5][slot3[4]] = nil;
					callback2();
					callback3();
				end;
				return;
			end;
			local currentCamera2 = theCurrentCamera.CurrentCamera;
			if not(currentCamera2) then
				return;
			end;
			if v ~= slot3[5][slot3[4]] or v2 ~= slot7[5][slot7[4]] or not slot8[5][slot8[4]] or not slot8[5][slot8[4]].Parent then
				callback3();
				slot3[5][slot3[4]] = v;
				convert(v2);
			end;
			callback4(n, v2, theVehicleFlyNoclip.VehicleFlyNoclip and theVehicleFlyNoclip.VehicleFlyNoclip.Value == true);
			local lookVector2, rightVector, zero2 = currentCamera2.CFrame.LookVector, currentCamera2.CFrame.RightVector, vector3.zero;
			zero2 = if slot13:IsKeyDown(Enum.KeyCode.W) then zero2 + lookVector2 else zero2;
			zero2 = if slot13:IsKeyDown(Enum.KeyCode.S) then zero2 - lookVector2 else zero2;
			zero2 = if slot13:IsKeyDown(Enum.KeyCode.A) then zero2 - rightVector else zero2;
			zero2 = if slot13:IsKeyDown(Enum.KeyCode.D) then zero2 + rightVector else zero2;
			zero2 = if zero2.Magnitude > 1 then zero2.Unit else zero2;
			n = theVehicleFlySpeed.VehicleFlySpeed and theVehicleFlySpeed.VehicleFlySpeed.Value or 250;
			n = if slot13:IsKeyDown(Enum.KeyCode.LeftShift) then n * 2 else n;
			n = if slot13:IsKeyDown(Enum.KeyCode.LeftAlt) then n * 0.25 else n;
			slot8[5][slot8[4]].Velocity = zero2 * n;
			v2.AssemblyAngularVelocity = vector3.zero;
		end;
	end

	local function getSave(arg, arg2, arg3, env, arg4)
		local convert = env[2];
		local theKnit = env[1];
		return function(arg5)
			local ok, result = pcall(function()
				local save = theKnit.knit().GetController("PlayerDataController"):GetSave();
				return save.Tycoon.Research.ResearchPoints;
			end);
			local v = ok and convert(result) or nil;
			return v;
		end;
	end

	local function mountInfo(env, arg)
		local callback = env[1];
		local instance = env[2];
		local convert = env[3];
		local convert2 = env[4];
		local convert3 = env[5];
		local table = env[6];
		return function(arg2, arg3)
			local v = callback();
			local configurations = instance:FindFirstChild("Configurations");
			local ok, tbl = configurations and (configurations:FindFirstChild(arg2)), {};
			arg2 = ok and ok:GetChildren() or {};
			for k, v2 in convert(arg2) do
				ok, configurations = pcall(function()
					local mountInfo2, name2 = v.MountInfo, v2.Name;
					return mountInfo2:PlayerOwnsMount(name2);
				end);
				k = ok and v.MountInfo:GetMountContentByName(v2.Name);
				if ok then
					if convert2(configurations):match("Owned$") then
						if (k and k:GetAttribute("IsLargeDrone") == true) == (arg3 == true) then
							tbl[#tbl + 1] = {name = v2.Name, cost = convert3(k and k:GetAttribute("PartCost")) or 0, resource = k and k:GetAttribute("PartResourceType") or "Land"};
						end;
					end;
				end;
			end;
			table.sort(tbl, function(arg4, arg5)
				return arg4.cost < arg5.cost;
			end);
			return tbl;
		end;
	end

	local function fn90(env)
		local task = env[1];
		local callback = env[2];
		local callback2 = env[3];
		local callback3 = env[4];
		return function()
			local flag = false;
			while true do
				task.wait(0.5);
				local v = callback();
				if callback2() then
					if flag then
						if v then
							callback3();
						end;
					end;
				end;
				flag = not v;
			end;
		end;
	end

	local function ragebotOnScreenOnly(arg, arg2, arg3, env, arg4, arg5)
		local callback = env[1];
		local callback2 = env[2];
		local theRagebotOnScreenOnly = env[3];
		local convert = env[4];
		local thePlayers = env[5];
		local convert2 = env[6];
		local convert3 = env[7];
		local slot8 = env[8];
		local table = env[9];
		return function(arg6)
			local tbl, magnitude2 = {}, callback();
			local humanoidRootPart2 = magnitude2 and (magnitude2:FindFirstChild("HumanoidRootPart"));
			if not(humanoidRootPart2) then
				return tbl;
			end;
			local v, value2, players2 = callback2(), theRagebotOnScreenOnly.RagebotOnScreenOnly and theRagebotOnScreenOnly.RagebotOnScreenOnly.Value, thePlayers.players;
			for k, v2 in convert(players2) do
				if convert2(v2) then
					k = v2.Character;
					local v3, humanoid2 = k and (convert3(k)), k and (k:FindFirstChildOfClass("Humanoid"));
					if v3 then
						if humanoid2 then
							magnitude2 = (v3.Position - humanoidRootPart2.Position).Magnitude;
							local flag = magnitude2 <= v;
							if flag then
								if value2 then
									if slot8[5][slot8[4]] then
										local v4, v5 = slot8[5][slot8[4]]:WorldToViewportPoint(v3.Position);
										flag = v5;
									else
									end;
								else
								end;
							else
							end;
							if flag then
								tbl[#tbl + 1] = {player = v2, part = v3, humanoid = humanoid2, dist = magnitude2};
							end;
						end;
					end;
				end;
			end;
			table.sort(tbl, function(arg7, arg8)
				return arg7.dist < arg8.dist;
			end);
			if arg6 and #tbl > arg6 then
				for i = #tbl, arg6 + 1, -1 do
					tbl[i] = nil;
				end;
			end;
			return tbl;
		end;
	end

	local function tKBreakShield(env, arg)
		local getSetting = env[1];
		return function()
			if not(getSetting("TKBreakShield", false)) then
				return false;
			end;
			if getSetting("TKRampage", false) then
				return getSetting("TKRampageBreakShield", false);
			end;
			return true;
		end;
	end

	local function kill(env, arg)
		local theLogKills = env[1];
		local slot2 = env[2];
		local v = env[3];
		local string = env[4];
		local convert = env[5];
		local callback = env[6];
		local callback2 = env[7];
		local getSetting = env[8];
		local theTime = env[9];
		return function(arg2)
			if theLogKills.Enabled then
				if not(theLogKills.LogKills) then
					return;
				end;
			else
				return;
			end;
			slot2[5][slot2[4]].Kills = slot2[5][slot2[4]].Kills + 1;
			local lastDealtName = v.clock() - theLogKills.LastDealtAt <= 4 and theLogKills.LastDealtName or nil;
			local str = (lastDealtName and " \194\183 " .. lastDealtName or "") .. (arg2 and string.format(" \194\183 +$%s", convert(arg2)) or "");
			callback(string.format("[%s] KILL%s", callback2(), str), string.format("%s  %s%s", getSetting(theTime.time, callback2()), getSetting(theTime.kill, "\226\152\160 Kill"), getSetting(theTime.dim, str)));
		end;
	end

	local function handPumpDryAt(env, arg)
		local v = env[1];
		local convert = env[2];
		local player = env[4];
		local theTravelTo = env[5];
		local vector3 = env[6];
		local slot7 = env[7];
		local callback2 = env[8];
		local vector32 = env[9];
		local task = env[10];
		local convert2 = env[11];
		local callback = env[3];
		return function(ctx, arg2, arg3)
			local character2, n, v2 = ctx:starterOil();
			if (if n then not v2 else not n) or not n.Enabled then
				ctx:status(arg2, "Waiting for the hand pump");
				return false;
			end;
			if v.clock() < (ctx.handPumpDryAt or 0) then
				return false;
			end;
			local v3 = ctx:baseService();
			if not v3 or not v3.ManualPumpStroke then
				return false;
			end;
			local generation2 = convert(character2);
			if not(generation2) then
				return false;
			end;
			local function fn91()
				local v4, v5 = callback(v2:GetAttribute("Operator")), callback(player.UserId);
				return v4 == v5;
			end;
			ctx:status(arg2, "Hand pumping oil");
			if not(fn91()) then
				if not(theTravelTo.travelTo(generation2 + vector3.new(0, 3, 0), {owner = arg2, snap = true, loadedTarget = v2})) then
					return false;
				end;
				local v4, n2 = v.clock(), 0;
				while true do
					character2 = fn91();
					local v5 = (if character2 then not character2 else v.clock() - v4 < 3) and slot7:_toggleOn(arg2);
					if not v5 then
						break;
					end;
					if v.clock() - n2 >= 0.2 then
						local v6, v7 = callback2();
						if v7 then
							v7.CFrame = vector32.new(generation2 + vector3.new(0, 1, 2));
							v7.AssemblyLinearVelocity = vector3.zero;
						end;
						pcall(fireproximityprompt, n);
						n2 = v.clock();
					else
					end;
					task.wait();
				end;
				if not(fn91()) then
					ctx:diagnosticFailure(arg2, "Hand pump did not accept you as operator");
					return false;
				end;
			end;
			character2, generation2, n = player.Character, ctx.generation, 0;
			while true do
				local flag = n < 150 and (fn91()) and (slot7:_toggleOn(arg2));
				if not(flag and (ctx:valid(arg2, character2, generation2))) then
					break;
				end;
				local ok, result = pcall(function()
					return v3:ManualPumpStroke(v2, true):expect();
				end);
				n += 1;
				if ok then
					if type(result) ~= "table" then
						break;
					end;
				else
					break;
				end;
				if result.Dry then
					ctx.handPumpDryAt = v.clock() + 20;
					break;
				end;
				if arg3 then
					if theTravelTo.cashValue() + ctx:pendingCash() >= arg3 then
						break;
					end;
				end;
				ctx:status(arg2, "Hand pumping oil | $" .. convert2(ctx:pendingCash()) .. " at collector");
				task.wait(0.82);
			end;
			pcall(function()
				v3.ManualPumpLeave:Fire(v2);
			end);
			task.wait(0.2);
			return n > 0;
		end;
	end

	local function cws(arg, arg2, env, arg3, arg4)
		local slot1 = env[1];
		local theCws = env[2];
		local vector3 = env[3];
		local slot4 = env[4];
		local slot5 = env[5];
		return function()
			slot1[5][slot1[4]] = false;
			theCws.cws = false;
			slot4[5][slot4[4]] = vector3.zero;
			if slot5[5][slot5[4]] then
				slot5[5][slot5[4]]:Disconnect();
				slot5[5][slot5[4]] = nil;
			end;
		end;
	end

	local function fn91(arg, arg2, env, arg3, arg4, arg5)
		local slot1 = env[1];
		local slot2 = env[2];
		return function()
			if slot1[5][slot1[4]] then
				slot1[5][slot1[4]]:Destroy();
				slot1[5][slot1[4]] = nil;
			end;
			slot2[5][slot2[4]] = nil;
		end;
	end

	local function could(env, arg, arg2)
		local callback = env[1];
		local theName = env[2];
		local convert = env[3];
		local callback2 = env[4];
		local convert2 = env[5];
		return function(arg3, arg4, arg5)
			local v = callback(arg3, theName.Name);
			v = v and (if arg5 then if v.Name ~= arg5 then nil else v else v);
			local v2;
			if v then
			else
				for k, v3 in convert(arg3) do
					local v4, v5 = callback2(v3, arg4, arg5);
					if v4 then
						v, v2 = v4, v5;
						break;
					end;
					v, v2 = v4, v5;
				end;
			end;
			if not(v) then
				return nil, v2;
			end;
			if not(convert2(v)) then
				return nil, "could not get in the " .. v.Name;
			end;
			return v;
		end;
	end

	local function revivePart(env, arg)
		local convert = env[1];
		local instance = env[2];
		return function(part)
			local v, v2;
			for k, child in convert(instance:GetChildren()) do
				k = child.Name == "RevivePart" and child:IsA("BasePart") and child:FindFirstChild("RevivePrompt");
				if k then
					if k:IsA("ProximityPrompt") then
						local magnitude2 = (child.Position - part.Position).Magnitude;
						if magnitude2 < 20 then
							if v then
								if magnitude2 < v then
									v, v2 = magnitude2, k;
								else
								end;
							else
								v, v2 = magnitude2, k;
							end;
						else
						end;
					else
					end;
				else
				end;
			end;
			return v2;
		end;
	end

	local function fn92(arg, env, arg2, arg3)
		local slot1 = env[1];
		local slot2 = env[2];
		local task = env[3];
		local slot4 = env[4];
		return function(arg4)
			slot1[5][slot1[4]], slot2[5][slot2[4]] = false, false;
			task.defer(slot4, arg4);
		end;
	end

	local function loadingBoundsAt(env)
		local v = env[1];
		local instance = env[2];
		local vector3 = env[3];
		local vector32 = env[4];
		local math = env[5];
		return function(arg, player, arg2)
			if not(player) then
				return false;
			end;
			if player.Team then
				if player.Team.Name == "Loading" then
					return true;
				end;
			end;
			arg2 = arg2 or player.Character;
			player = arg2 and (arg2:FindFirstChild("HumanoidRootPart") or arg2:FindFirstChild("Torso") or arg2:FindFirstChild("Head"));
			if player then
				if not(player:IsA("BasePart")) then
					return false;
				end;
			else
				return false;
			end;
			local loadingBoxCFrame, loadingBoundsAt2 = v.clock(), arg.LoadingBoundsAt;
			if if loadingBoundsAt2 then loadingBoxCFrame - arg.LoadingBoundsAt >= 1 else not loadingBoundsAt2 then
				arg.LoadingBoundsAt = loadingBoxCFrame;
				local gameSystems = instance:FindFirstChild("Game Systems");
				local defaultSpawn = gameSystems and (gameSystems:FindFirstChild("Default Spawn"));
				if defaultSpawn then
					if defaultSpawn:IsA("Model") then
						if defaultSpawn:FindFirstChild("SpawnLocation") then
							arg.LoadingBoxCFrame, arg.LoadingBoxSize = defaultSpawn:GetBoundingBox();
						end;
					end;
				end;
			end;
			loadingBoxCFrame, loadingBoundsAt2 = arg.LoadingBoxCFrame or vector3.new(-1437.5751, -317.4738, -1502.494), arg.LoadingBoxSize or vector32.new(44, 51.2, 42);
			arg = loadingBoxCFrame:PointToObjectSpace(player.Position);
			loadingBoxCFrame = math.abs(arg.X) <= loadingBoundsAt2.X * 0.5 + 4 and math.abs(arg.Y) <= loadingBoundsAt2.Y * 0.5 + 4 and math.abs(arg.Z) <= loadingBoundsAt2.Z * 0.5 + 4;
			return loadingBoxCFrame;
		end;
	end

	local function readySince(arg, arg2, env)
		local v = env[1];
		local thePriorityJob = env[2];
		local theQueue = env[3];
		local getSetting = env[4];
		local callback = env[6];
		local convert = env[5];
		return function(arg3)
			local v2 = v.clock();
			local selectionCache = thePriorityJob.priorityJob();
			if selectionCache then
				return selectionCache;
			end;
			if thePriorityJob.heldJob() then
				return nil;
			end;
			local function fn93(arg4)
				local v3 = arg3.jobs[arg4];
				local flag = theQueue:_toggleOn(arg4) and not theQueue:OnCooldown(arg4) and (if v3 then v2 >= v3.nextRun else not v3);
				return flag and v2 >= (arg3.probeRetryAt[arg4] or 0) and v2 >= (arg3.carryRetryAt[arg4] or 0);
			end;
			if arg3.sweepPending then
				if getSetting("BuyPadsAfterFarm", true) then
					if not(theQueue:_toggleOn("tycoon")) then
						arg3.sweepPending = false;
					end;
				else
					arg3.sweepPending = false;
				end;
			end;
			selectionCache = arg3.selectionCache;
			if selectionCache then
				if selectionCache.name then
					if v2 < selectionCache.untilTime then
						if fn93(selectionCache.name) then
							return selectionCache.name;
						end;
					end;
				end;
			end;
			local tbl, tbl2 = {}, {};
			local function fn94(arg4)
				if tbl2[arg4] then
					return;
				end;
				tbl2[arg4] = true;
				if not(fn93(arg4)) then
					arg3.readySince[arg4] = nil;
					return;
				end;
				local tbl3, probes, tbl4 = coroutine.running(), arg3.probes, {name = arg4};
				tbl4.started, probes[tbl3] = v.clock(), tbl4;
				probes, tbl4 = pcall(arg3.jobDistance, arg3, arg4);
				arg3.probes[tbl3] = nil;
				if not probes then
					arg3.probeRetryAt[arg4] = v.clock() + 5;
					arg3.readySince[arg4] = nil;
					warn("[Farming/" .. arg4 .. " target] " .. convert(tbl4));
					return;
				end;
				if tbl4 == nil then
					arg3.readySince[arg4] = nil;
					return;
				end;
				arg3.readySince[arg4] = arg3.readySince[arg4] or v2;
				probes, tbl3 = #tbl + 1, {name = arg4, distance = tbl4};
				tbl3.since, tbl[probes] = arg3.readySince[arg4], tbl3;
			end;
			for k, v3 in callback(arg3.order) do
				fn94(v3);
			end;
			for k, v3 in callback(theQueue.queue) do
				fn94(v3);
			end;
			selectionCache, fn94 = nil;
			for k, v3 in callback(tbl) do
				if v3.name == "tycoon" then
					selectionCache = v3;
				else
					fn94 = if fn94 then if v3.distance < fn94.distance then v3 else if v3.distance == fn94.distance then if v3.since < fn94.since then v3 else fn94 else fn94 else v3;
				end;
			end;
			local padAffordable, flag = selectionCache ~= nil and arg3.padAffordable, v2 >= (arg3.tycoonLastTurn or arg3.stats.started) + 30;
			fn94 = if selectionCache then if padAffordable then selectionCache else if fn94 then if flag then selectionCache else fn94 else selectionCache else fn94;
			selectionCache = fn94 and fn94.name == "tycoon" and (padAffordable or flag);
			if selectionCache then
			else
				for k, v3 in callback(tbl) do
					if not(arg3.jobs[v3.name]) then
						if v2 - v3.since >= 60 then
							fn94 = v3;
							break;
						end;
					end;
				end;
			end;
			arg3.selectionCache = {name = fn94 and fn94.name, untilTime = v.clock() + 0.5};
			return fn94 and fn94.name;
		end;
	end

	local function count(arg, env, arg2, arg3)
		local v = env[1];
		local theLastFeedback = env[2];
		local getSetting = env[3];
		local getSetting2 = env[4];
		local callback = env[5];
		local slot6 = env[6];
		local task = env[7];
		local slot8 = env[8];
		return function(arg4, arg5)
			local lastFeedback = v.clock();
			if lastFeedback - (theLastFeedback.lastFeedback or 0) > 0.04 then
				theLastFeedback.lastFeedback = lastFeedback;
				if getSetting("HitSoundsEnabled") then
					theLastFeedback.play(getSetting2("HitSoundSelect", "Bubble"), getSetting2("HitSoundVolume", 5));
				end;
				theLastFeedback.marker("hit");
			end;
			local v2, v3;
			if callback(arg5) == "Vector3" then
				v2, v3 = theLastFeedback.resolve(arg5);
			else
			end;
			if v3 then
				if getSetting("HitEffectEnabled") then
					theLastFeedback.burst(v3, arg5);
				end;
			end;
			lastFeedback = v2 or "object";
			local tbl = theLastFeedback.pending[lastFeedback];
			if tbl then
			else
				local position2 = slot6[5][slot6[4]] and slot6[5][slot6[4]].CFrame.Position;
				tbl = {player = v2, name = v2 and v2.Name or "Object / Vehicle", count = 0, position = arg5, part = v3 and theLastFeedback.kindNames[v3.Name], distance = position2 and callback(arg5) == "Vector3" and (position2 - arg5).Magnitude or nil};
				theLastFeedback.pending[lastFeedback] = tbl;
				task.delay(0.09, slot8, lastFeedback);
			end;
			tbl.count = tbl.count + 1;
			if type(arg4) == "number" then
				tbl.damage = (tbl.damage or 0) + arg4;
			end;
			if v3 then
				if v3.Name == "Head" then
					tbl.part = "Head";
				end;
			end;
		end;
	end

	local function getPlayer(arg, env, arg2)
		local slot1 = env[1];
		local slot2 = env[2];
		local theTarget = env[3];
		return function()
			local player = slot1:GetPlayer();
			player = if player == slot2 then nil else player;
			theTarget.Target = player;
			theTarget.TargetName = player and player.Name or nil;
			if not(player) then
				return nil, nil, nil;
			end;
			local character2 = player.Character;
			if character2 then
				if not(character2.Parent) then
					return player, nil, nil;
				end;
			else
				return player, nil, nil;
			end;
			return player, character2, character2:FindFirstChildOfClass("Humanoid");
		end;
	end

	local function nextRun(arg, env, arg2)
		local slot1 = env[1];
		local theCancelMovement = env[2];
		local callback = env[3];
		local math = env[4];
		local v = env[5];
		local getSetting = env[6];
		local callback2 = env[7];
		return function(ctx)
			local v2 = ctx:chooseJob();
			local v3 = v2 and ctx.jobs[v2];
			if not(v3) then
				return;
			end;
			local n = slot1:BeginSide(v2);
			if not(n) then
				return;
			end;
			v3.thread = coroutine.running();
			local ok, result = xpcall(function()
				ctx:runJob(v2);
			end, debug.traceback);
			theCancelMovement.cancelMovement(v2);
			theCancelMovement.recoverMovement();
			n();
			ctx.selectionCache = nil;
			n = ok and callback(v3.delayId, v3.delay, v2 == "tycoon" and 0 or 0.25, 30) or 5;
			if v2 == "tycoon" then
				if ok then
					if ctx.padAffordable then
						local tycoonTurnBought = ctx.tycoonTurnBought;
						n = if tycoonTurnBought then if tycoonTurnBought > 0 then 0 else n else n;
					else
					end;
				else
				end;
			else
			end;
			v3.nextRun = math.max(v3.nextRun, v.clock() + n);
			if ok then
				if v2 ~= "tycoon" then
					if ctx.jobs.tycoon then
						if getSetting("BuyPadsAfterFarm", true) then
							ctx.sweepPending = true;
							ctx.jobs.tycoon.nextRun = 0;
						end;
					end;
				end;
			end;
			if not(ok) then
				if theCancelMovement.heldJob() == v2 then
					ctx.carryRetryAt[v2] = v.clock() + 5;
				end;
				ctx:diagnosticFailure(v2, "Farm error: " .. callback2(result));
				ctx:status(v2, "Error; retry in 5s");
				warn("[Farming/" .. v2 .. "] " .. callback2(result));
			end;
		end;
	end
end

do
	local function positionGetPivot(env)
		local math = env[1];
		return function(object, part)
			local ok, result = pcall(function()
				local parent2 = object.Parent;
				if parent2 then
					if parent2:IsA("BasePart") then
						return parent2.Position;
					end;
				end;
				parent2 = object:FindFirstAncestorOfClass("Model");
				if parent2 then
					return parent2:GetPivot().Position;
				end;
				return nil;
			end);
			if ok then
				if result then
					return (part.Position - result).Magnitude;
				end;
			end;
			return math.huge;
		end;
	end

	local function dead(env, arg, arg2)
		local theStreamRequest = env[1];
		local task = env[2];
		local theRequestStreamAroundAsync = env[3];
		return function(arg3)
			local streamRequest2 = theStreamRequest.streamRequest;
			if streamRequest2 then
				if streamRequest2.thread then
					if coroutine.status(streamRequest2.thread) ~= "dead" then
						return;
					end;
				end;
			end;
			local streamRequest3 = {};
			theStreamRequest.streamRequest = streamRequest3;
			streamRequest3.thread = task.spawn(function()
				pcall(theRequestStreamAroundAsync.RequestStreamAroundAsync, theRequestStreamAroundAsync, arg3, 3);
				if theStreamRequest.streamRequest == streamRequest3 then
					theStreamRequest.streamRequest = nil;
				end;
			end);
		end;
	end

	local function machineGuns(env, arg)
		local convert = env[1];
		local convert2 = env[2];
		local convert3 = env[3];
		local math = env[4];
		return function(arg2, arg3, object)
			local pc = arg2.machineGuns[object];
			if pc ~= nil then
				return pc or nil;
			end;
			local allSettings2, weaponBinds = arg3.allSettings and arg3.allSettings[object], arg3.WeaponBinds and arg3.WeaponBinds[object];
			pc = weaponBinds and type(weaponBinds.Trigger) == "table" and (weaponBinds.Trigger[arg3.device] or weaponBinds.Trigger.PC);
			weaponBinds = type(allSettings2) == "table" and not allSettings2.BeamFire and not allSettings2.Charged and not object:FindFirstChild("RocketSettings") and type(allSettings2.BulletSpeed) == "number" and type(allSettings2.FireRate) == "number" and type(allSettings2.OverheatCount) == "number" and allSettings2.OverheatCount > 3 and convert(pc) == "EnumItem";
			local gunList = weaponBinds and arg3.mainSettings and arg3.mainSettings.GunList;
			local tbl, flag = type(gunList) == "table" and gunList or {}, false;
			for k, v in convert2(tbl) do
				flag = if type(v) == "table" then if v.Gun == object then if v.PCSwitch then true else flag else flag else flag;
			end;
			gunList = weaponBinds and (convert3(allSettings2));
			tbl = gunList and gunList.FireRate or weaponBinds and allSettings2.FireRate;
			gunList = weaponBinds and math.max(60, math.min(tbl * 1.6, 1200)) or nil;
			arg2.machineGuns[object] = weaponBinds and {gun = object, settings = allSettings2, trigger = pc, switch = flag, cap = gunList} or false;
			return arg2.machineGuns[object] or nil;
		end;
	end

	local function knitProbe(arg, env, arg2)
		local theKnit = env[1];
		local v = env[2];
		local instance = env[3];
		local slot4 = env[4];
		return function()
			if theKnit.knit then
				return theKnit.knit;
			end;
			if v.clock() < (theKnit.knitProbe or 0) then
				return nil;
			end;
			theKnit.knitProbe = v.clock() + 5;
			local packages2 = instance:FindFirstChild("Packages");
			local knit2 = packages2 and (packages2:FindFirstChild("Knit"));
			if knit2 then
				local ok, knit3 = pcall(slot4, knit2);
				if ok then
					theKnit.knit = knit3;
				end;
			end;
			return theKnit.knit;
		end;
	end

	local function proximityPart(env, arg, arg2)
		local convert = env[1];
		return function(instance)
			local stages = instance and (instance:FindFirstChild("Stages"));
			instance = stages and (stages:FindFirstChild("Stage0"));
			if not instance then
				return nil;
			end;
			stages = nil;
			for k, child in convert(instance:GetChildren()) do
				k = child.Name == "ProximityPart" and child:FindFirstChildWhichIsA("ProximityPrompt");
				if k then
					if k.Enabled then
						return k;
					end;
					stages = stages or k;
				else
				end;
			end;
			return stages;
		end;
	end

	local function waitForChildKnit(env2, env, arg)
		local convert = env[1];
		local instance = env[2];
		return function()
			local v = convert2(instance:WaitForChild("Packages", 5):WaitForChild("Knit", 5));
			return convert(env2:Zm(v));
		end;
	end

	local function fn93(env, arg)
		local convert = env[1];
		return function(arg2)
			convert(arg2);
		end;
	end

	local function radius(arg, env, arg2)
		local convert = env[1];
		return function(arg3, arg4, part)
			local v = arg3[arg4];
			if v then
				if not(v.Main) then
					return;
				end;
			else
				return;
			end;
			if part then
				if not(part.Enabled) then
					arg3:Hide(arg4);
					return;
				end;
			else
				arg3:Hide(arg4);
				return;
			end;
			if convert(part.Position) ~= "Vector2" then
				arg3:Hide(arg4);
				return;
			elseif part.Radius == nil then
				arg3:Hide(arg4);
				return;
			end;
			v.Hidden = false;
			if part.Spinning then
				v.Rotation = v.Rotation + (part.SpinSpeed or 2) * (part.DeltaTime or 0.016666666666666666) * 0.3;
			else
				v.Rotation = 0;
			end;
			if part.Shape == "Circle" then
				arg3:ClearShapes(arg4);
				v.Main.Visible = true;
				v.Main.Radius = part.Radius;
				v.Main.Color = part.Color;
				v.Main.Position = part.Position;
				v.Main.NumSides = 60;
			else
				v.Main.Visible = false;
				if part.Shape == "Square" then
					arg3:DrawPolygon(arg4, part.Position, part.Radius, 4, v.Rotation, part.Color);
				elseif part.Shape == "Hexagon" then
					arg3:DrawPolygon(arg4, part.Position, part.Radius, 6, v.Rotation, part.Color);
				elseif part.Shape == "Triangle" then
					arg3:DrawPolygon(arg4, part.Position, part.Radius, 3, v.Rotation, part.Color);
				elseif part.Shape == "Octagon" then
					arg3:DrawPolygon(arg4, part.Position, part.Radius, 8, v.Rotation, part.Color);
				elseif part.Shape == "Pentagon" then
					arg3:DrawPolygon(arg4, part.Position, part.Radius, 5, v.Rotation, part.Color);
				elseif part.Shape == "Dot Circle" then
					arg3:DrawDotCircle(arg4, part.Position, part.Radius, part.DotCount or 24, v.Rotation, part.Color);
				else
					arg3:ClearShapes(arg4);
				end;
			end;
		end;
	end

	local function silentBallistics(arg, arg2, env, arg3)
		local theIsTargeting = env[1];
		local theActive = env[2];
		local theAimGun = env[3];
		local callback = env[4];
		local slot5 = env[5];
		local slot6 = env[6];
		local v = env[7];
		local callback2 = env[8];
		local theSilentBulletTP = env[9];
		local convert = env[10];
		local callback3 = env[11];
		local player = env[12];
		local callback4 = env[13];
		local callback5 = env[14];
		local callback6 = env[15];
		local callback7 = env[16];
		local callback8 = env[17];
		local slot18 = env[18];
		local callback9 = env[19];
		local convert2 = env[20];
		local convert3 = env[21];
		local theSilentLead = env[22];
		local callback10 = env[23];
		local math = env[24];
		local slot25 = env[25];
		return function(arg4, arg5, arg6, arg7)
			local target2 = theIsTargeting.Enabled and theIsTargeting.IsTargeting and theIsTargeting.Target;
			if not(target2) then
				if not(theActive.Active) then
					return;
				end;
			end;
			if checkcaller() then
				if not(theActive.Active) then
					local aimGun = theAimGun.AimGun;
					local value2 = type(aimGun.controller) == "table" and rawget(aimGun.controller, "overrideAim");
					if aimGun.gun then
						if type(value2) == "table" then
							if value2[aimGun.gun] then
								return;
							end;
						end;
					else
						return;
					end;
				end;
			end;
			if callback(arg5) ~= "Vector3" then
				return;
			elseif callback(arg6) ~= "Vector3" then
				return;
			end;
			local magnitude2 = arg6.Magnitude;
			if magnitude2 < 1.0E-6 then
				return;
			end;
			if not(arg4 == slot5) then
				if not(arg4 == slot6) then
					if callback(arg4) == "Instance" then
						if not(arg4.Name == "Workspace") then
							return;
						end;
					else
						return;
					end;
				end;
			end;
			local flag = theActive.Active and v.clock() <= theActive.ExpiresAt and callback(theActive.Target) == "Instance" and theActive.Target.Parent ~= nil;
			if flag then
			elseif target2 then
			else
				return;
			end;
			if not(callback2(arg7, arg6)) then
				return;
			end;
			local flag2, flag3 = flag or (theSilentBulletTP.SilentBulletTP and theSilentBulletTP.SilentBulletTP.Value) == true, false;
			if if flag2 then not flag2 else magnitude2 < 250000 then
				target2 = arg7.FilterDescendantsInstances;
				if convert(target2) then
					if callback3(target2, player.Character) then
						local v2, v3 = callback4(target2, #target2, callback5(), callback6(), player.Character);
						if v3 then
							return;
						else
							local flag4 = flag3;
							for k, v4 in callback7(target2) do
								if callback(v4) == "Instance" and callback8(v4) then
									flag4 = true;
									break;
								elseif type(v4) == "table" then
									for k2, v5 in callback7(v4) do
										if callback(v5) == "Instance" and callback8(v5) then
											flag4 = true;
											break;
										end;
									end;
									if flag4 then
										break;
									end;
								else
								end;
							end;
							if not(flag4) then
								return;
							end;
						end;
						else
							return;
						end;
						else
							return;
						end;
					end;
					local target3 = flag and theActive.Target or theIsTargeting.Target;
					if callback(target3) ~= "Instance" then
						return;
					elseif target3:IsA("BasePart") then
						if not(target3.Parent) then
							return;
						end;
					else
						return;
					end;
					if slot18:isLoadingTarget(target3) then
						return;
					end;
					if callback9(arg7, target3) then
						return;
					end;
					local v2;
					if flag2 or (callback8(target3)) then
						target3 = convert2(target3);
						if callback(target3) ~= "Instance" then
							return;
						elseif target3:IsA("BasePart") then
							if target3.Parent then
								if convert3(target3) then
									if callback9(arg7, target3) then
										return;
									end;
								else
									return;
								end;
							else
								return;
							end;
						else
							return;
						end;
						v2 = target3;
					else
						v2 = target3;
					end;
					target2 = v2.Position;
					if not(flag) then
						if magnitude2 >= 250000 then
							if theAimGun.AimGun.gun then
								if theSilentBulletTP.SilentBallistics then
									if theSilentBulletTP.SilentBallistics.Value then
										flag3 = if theIsTargeting.AimOffset then if theIsTargeting.AimOffsetPart == v2 then v2.CFrame:PointToWorldSpace(theIsTargeting.AimOffset) else target2 else target2;
										local v3 = theAimGun.SolveTurret(v2, flag3, theSilentLead.SilentLead and theSilentLead.SilentLead.Value or 0);
										local n = v3 and v3 - arg5;
										if n then
											if n.Magnitude > 1.0E-6 then
												local tbl = {Position = v3, Normal = -n.Unit, Distance = n.Magnitude, Instance = (slot5 or slot6).Terrain, Material = Enum.Material.Plastic};
												return true, tbl;
											end;
										end;
									end;
								end;
							end;
						end;
					end;
					if flag2 then
						flag = RaycastParams.new();
						flag.FilterType = Enum.RaycastFilterType.Include;
						flag.FilterDescendantsInstances = {v2};
						flag.IgnoreWater = arg7.IgnoreWater;
						flag.CollisionGroup = arg7.CollisionGroup;
						flag.RespectCanCollide = arg7.RespectCanCollide;
						local function fn94(arg8)
							local flag4 = arg8 ~= nil and arg8.Instance == v2 and not callback9(arg7, arg8.Instance);
							return flag4;
						end;
						flag3 = target2 - arg5;
						local magnitude3 = flag3.Magnitude;
						local unit2 = magnitude3 > 1.0E-6 and flag3.Unit or arg6.Unit;
						if magnitude3 > 1.0E-6 then
							local v3 = callback10(arg4, arg5, unit2 * (magnitude3 + 50), flag);
							if fn94(v3) then
								return true, v3;
							end;
						end;
						local v3 = math.max(4, v2.Size.Magnitude + 1);
						local v4 = callback10(arg4, arg5 - unit2 * v3, unit2 * (magnitude3 + v3 + 50), flag);
						if fn94(v4) then
							return true, v4;
						end;
						return;
					end;
					flag3, flag = if theIsTargeting.AimOffset then if theIsTargeting.AimOffsetPart == v2 then v2.CFrame:PointToWorldSpace(theIsTargeting.AimOffset) else target2 else target2;
					if theSilentBulletTP.SilentBallistics then
						if theSilentBulletTP.SilentBallistics.Value then
							if slot25[5][slot25[4]] then
								if (arg5 - slot25[5][slot25[4]].CFrame.Position).Magnitude < 8 then
									arg6 = theAimGun.Solve(v2, arg5, theSilentLead.SilentLead and theSilentLead.SilentLead.Value or 0);
									flag = arg6 and arg6 + (flag3 - target2) or flag3;
								else
									flag = flag3;
								end;
							else
								flag = flag3;
							end;
						else
							flag = flag3;
						end;
					else
						flag = flag3;
					end;
					target2 = flag - arg5;
					if target2.Magnitude < 1.0E-6 then
						return;
					end;
					flag2 = callback10(arg4, arg5, target2.Unit * magnitude2, arg7);
					if flag2 == nil then
						if flag ~= flag3 then
							arg6 = flag3 - arg5;
							flag2 = if arg6.Magnitude > 1.0E-6 then callback10(arg4, arg5, arg6.Unit * magnitude2, arg7) else flag2;
						else
						end;
					else
					end;
					return true, flag2;
				end;
			end

	local function waypoint(env2, env, arg)
		local convert = env[1];
		local convert2 = env[2];
		local convert3 = env[3];
		local slot4 = env[4];
		local slot5 = env[5];
		local theTried = env[6];
		local vector3 = env[7];
		local math = env[8];
		local callback = env[9];
		local player = env[10];
		local theTerrain = env[11];
		local callback2 = env[12];
		local vector32 = env[13];
		local task = env[14];
		local instance = env[15];
		return function(arg2)
			local v, magnitude2 = convert({"Vehicle", "Tank", "Hovercraft"});
			if not(v) then
				return magnitude2;
			end;
			if convert2(v) then
				return;
			end;
			local position2, hit = v:GetPivot().Position, convert4(slot4:GetTagged("Obstacle"));
			local v2, v3;
			for k, v4 in convert3(env2:Zm(hit)) do
				if v4:IsA("Model") then
					if v4.Parent then
						if slot5:GetPlayerFromCharacter(v4) then
						else
							if v4:GetAttribute("AlreadyHit") then
							else
								if theTried.tried[v4] then
								else
									if (v4:GetAttribute("ObstaclePowerRequirement") or 0) <= 0 then
										magnitude2 = (v4:GetPivot().Position - position2).Magnitude;
										if v2 then
											if magnitude2 < v2 then
												v2, v3 = magnitude2, v4;
											else
											end;
										else
											v2, v3 = magnitude2, v4;
										end;
									else
									end;
								end;
							end;
						end;
					else
					end;
				else
				end;
			end;
			if not(v3) then
				theTried.waypoint = theTried.waypoint % 81 + 1;
				position2 = vector3.new(-4800 + (theTried.waypoint - 1) % 9 * 1200, 400, -4800 + math.floor((theTried.waypoint - 1) / 9) * 1200);
				callback("Looking for obstacles (area " .. theTried.waypoint .. ")");
				pcall(player.RequestStreamAroundAsync, player, position2, 5);
				magnitude2 = RaycastParams.new();
				magnitude2.FilterType = Enum.RaycastFilterType.Exclude;
				magnitude2.FilterDescendantsInstances = {v, player.Character};
				hit = theTerrain:Raycast(position2 + vector3.new(0, 1000, 0), vector3.new(0, -2000, 0), magnitude2);
				if hit then
					if hit.Instance ~= theTerrain.Terrain then
						return;
					elseif hit.Material == Enum.Material.Water then
						return;
					end;
				else
					return;
				end;
				callback2(v, vector32.new(hit.Position + vector3.new(0, 6, 0)));
				task.wait(0.8);
				return;
			end;
			theTried.tried[v3] = true;
			callback2(v, vector32.new(v3:GetPivot().Position + vector3.new(0, 4, 10)));
			position2 = v.PrimaryPart or v:FindFirstChildWhichIsA("BasePart", true);
			for i = 1, 4, 1 do
				position2.AssemblyLinearVelocity = vector3.new(0, 0, -60);
				task.wait();
			end;
			hit = instance:FindFirstChild("Remotes");
			magnitude2 = hit and hit:FindFirstChild("ObstacleRemotes") and hit.ObstacleRemotes:FindFirstChild("HitObstacleRemote");
			if not magnitude2 then
				return "obstacle remote missing";
			end;
			magnitude2:FireServer(v, v3);
			callback("Knocking over " .. v3.Name);
			task.wait(0.3);
		end;
	end

	local function currentVehicle(arg, env, arg2)
		local theCurrentVehicle = env[1];
		local callback = env[2];
		local slot3 = env[3];
		local callback2 = env[4];
		return function()
			local tbl, v = {}, theCurrentVehicle.CurrentVehicle();
			local misc = v and (v:FindFirstChild("Misc"));
			local turrets = misc and (misc:FindFirstChild("Turrets"));
			misc = turrets and turrets:GetDescendants() or {};
			for k, v2 in callback(misc) do
				if v2:FindFirstChild("RocketSettings") then
					k = false;
					for k2, v3 in callback(slot3) do
						if v2.Name:find(v3, 1, true) then
							k = true;
							break;
						end;
					end;
					turrets = if k then not k else callback2(v2, v, false);
					if turrets then
						tbl[#tbl + 1] = turrets;
					end;
				end;
			end;
			return tbl;
		end;
	end

	local function give(env)
		local slot1 = env[1];
		local callback = env[2];
		local task = env[3];
		local callback2 = env[4];
		local v = env[5];
		local callback3 = env[6];
		local callback4 = env[7];
		local callback5 = env[8];
		local callback6 = env[9];
		local slot10 = env[10];
		return function()
			if slot1[5][slot1[4]] then
				return;
			elseif not(callback()) then
				return;
			end;
			slot1[5][slot1[4]] = true;
			task.spawn(function()
				callback2({Title = "Auto Give Up", Description = "Downed! Giving up so Auto Respawn can redeploy you.", Time = 3});
				local v2 = v.clock();
				while true do
					local v3 = callback3();
					local v4 = if v3 then not v3 else v.clock() - v2 < 5;
					if not v4 then
						break;
					end;
					if callback4() then
						if not(callback()) then
							slot1[5][slot1[4]] = false;
							return;
						end;
					else
						slot1[5][slot1[4]] = false;
						return;
					end;
					task.wait(0.2);
				end;
				local function fn94(arg)
					local v3, flag, n, flag2 = v.clock(), false, 0, false;
					while true do
						local clock2 = v.clock;
						if not(clock2() - v3 < arg) then
							break;
						end;
						clock2 = callback4();
						if if clock2 then not callback() else not clock2 then
							flag = true;
							break;
						end;
						clock2 = v.clock();
						if clock2 - n >= 2 then
							if callback5(true) then
								n, flag2 = clock2, "callback";
							else
								if callback6() then
									n, flag2 = clock2, "gui";
								else
								end;
							end;
						else
						end;
						task.wait(0.25);
					end;
					callback5(false);
					return flag2, flag;
				end;
				v2 = fn94(12);
				if not v2 then
					if not slot10[5][slot10[4]] then
						slot10[5][slot10[4]] = true;
						callback2({Title = "Auto Give Up", Description = "Could not trigger the give-up action this life; give up manually.", Time = 5, Type = "error"});
					end;
				end;
				slot1[5][slot1[4]] = false;
			end);
		end;
	end

	local function collector(env, arg)
		local callback = env[1];
		local callback2 = env[2];
		return function(arg2)
			local collectorParts = callback();
			local essentials = collectorParts and (collectorParts:FindFirstChild("Essentials"));
			collectorParts = essentials and (essentials:FindFirstChild("CollectorParts") or essentials:FindFirstChild("CashCollectors"));
			local collector2 = collectorParts and collectorParts:FindFirstChild("Collector") or essentials and essentials:FindFirstChild("Collector");
			if collector2 then
			else
				if essentials then
					collectorParts = collector2;
					for k, child in callback2(essentials:GetChildren()) do
						if child.Name:sub(1, 9) == "CashGiver" then
							k = child:FindFirstChild("CashCollector");
							collectorParts = k and k:FindFirstChild("Collector") or child:FindFirstChild("Collector", true);
							if collectorParts then
								break;
							end;
						else
						end;
					end;
					collector2 = collectorParts;
					else
					end;
				end;
				if not(collector2) then
					return nil;
				end;
				for k, descendant in callback2(collector2:GetDescendants()) do
					if descendant:IsA("BasePart") then
						if descendant.CanTouch then
							if descendant:FindFirstChildOfClass("TouchTransmitter") then
								return descendant;
							end;
						end;
					end;
				end;
				essentials = collector2:FindFirstChild("Bottom");
				if essentials then
					if essentials:IsA("BasePart") then
						if essentials.CanTouch then
							return essentials;
						end;
					end;
				end;
				if collector2:IsA("BasePart") then
					if collector2.CanTouch then
						return collector2;
					end;
				end;
				for k, descendant in callback2(collector2:GetDescendants()) do
					if descendant:IsA("BasePart") then
						if descendant.CanTouch then
							return descendant;
						end;
					end;
				end;
				return nil;
			end;
		end

	local function blocked(arg, env)
		local callback = env[1];
		local callback2 = env[2];
		local theActive = env[3];
		local theSilentMagicAimedOnly = env[4];
		local theAllowed = env[5];
		local table = env[6];
		local slot7 = env[7];
		local convert = env[8];
		local string = env[9];
		return function(arg2)
			local v = callback();
			if not(v) then
				return nil;
			end;
			local v2 = arg2[4];
			if type(v2) ~= "table" then
				return nil;
			end;
			if v2.UseSmartFlak then
				return nil;
			end;
			local origin2, direction = v2.origin, v2.direction;
			if callback2(origin2) ~= "Vector3" then
				return nil;
			elseif callback2(direction) ~= "Vector3" then
				return nil;
			end;
			if direction.Magnitude < 1.0E-6 then
				return nil;
			end;
			local hitPart = v2.hitPart;
			if callback2(hitPart) == "Instance" then
				if hitPart == v then
					return nil;
				end;
				local model2 = v:FindFirstAncestorOfClass("Model");
				if model2 then
					if hitPart:IsDescendantOf(model2) then
						return nil;
					end;
				end;
			end;
			hitPart = v.Position - origin2;
			origin2 = hitPart.Magnitude;
			if origin2 < 5 then
				return nil;
			end;
			local unit2 = hitPart.Unit;
			if direction.Unit:Dot(unit2) < 0.5 then
				return nil;
			end;
			hitPart = theActive.Active and v == theActive.Target;
			if not hitPart then
				if theSilentMagicAimedOnly.SilentMagicAimedOnly then
					if theSilentMagicAimedOnly.SilentMagicAimedOnly.Value then
						if not(theAllowed.allowed(direction, v)) then
							theAllowed.blocked = theAllowed.blocked + 1;
							return nil;
						end;
					end;
				end;
			end;
			direction, hitPart = table.clone(arg2), table.clone(v2);
			hitPart.hitPart = v;
			hitPart.hitPoint = v.Position;
			hitPart.normal = -unit2;
			hitPart.direction = unit2;
			direction[4] = hitPart;
			slot7[5][slot7[4]] += 1;
			convert(string.format("[SilentAim DBG] turret magic hit target=%s travel=%.0f", v.Name, origin2));
			return direction;
		end;
	end

	local function textUpdateThread(arg, arg2, arg3)
		return function(arg4, arg5, arg6)
			local setText2, v, v2 = arg5.SetText, arg6, arg6;
			local function fn94()
				local v3 = v2;
				if v3 == v then
					return;
				end;
				setText2(arg5, v3);
				v = v3;
			end;
			arg5.SetText = function(arg7, arg8)
				if not(arg2[1].alive) then
					return;
				end;
				v2 = arg8;
				if arg8 == v then
					arg2[1].textUpdates[arg7] = nil;
					return;
				end;
				arg2[1].textUpdates[arg7] = fn94;
				if not(arg2[1].textUpdateThread) then
					arg2[1].textUpdateThread = arg2[2].defer(arg2[1].flushTextUpdates, arg2[1]);
				end;
			end;
			return arg5;
		end;
	end

	local function knownWeapons(env, arg, arg2, arg3)
		local convert = env[1];
		local theKnownSet = env[2];
		local table = env[3];
		local textLabel = env[4];
		local theWeaponStealerList = env[5];
		local callback = env[6];
		return function(arg4)
			if arg4.Name:sub(-6) ~= " Giver" then
				return;
			end;
			local v = convert(arg4);
			if theKnownSet.knownSet[v] then
				return;
			end;
			theKnownSet.knownSet[v] = true;
			table.insert(theKnownSet.knownWeapons, v);
			table.sort(theKnownSet.knownWeapons);
			textLabel:SetText("Known Weapons: " .. #theKnownSet.knownWeapons);
			if theWeaponStealerList.WeaponStealerList then
				callback(theWeaponStealerList.WeaponStealerList, table.clone(theKnownSet.knownWeapons));
			end;
		end;
	end

	local function clickVisual(arg, arg2, env, arg3, arg4)
		local theFind = env[1];
		local slot2 = env[2];
		return function(arg5, arg6)
			local name2 = arg5.Name;
			if theFind.find(name2, "ClickVisual", 1, true) then
				return true;
			elseif theFind.find(name2, "Ejection", 1, true) then
				return true;
			end;
			if slot2[arg6] then
				if arg5:GetAttribute("Owner") == nil then
					if arg5:GetAttribute("ConfigName") == nil then
						if arg5:GetAttribute("VehicleType") == nil then
							return true;
						end;
					end;
				end;
			end;
			return false;
		end;
	end

	local function bestDealt(arg, env, arg2, arg3, arg4)
		local theLogDealt = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local callback = env[4];
		local slot5 = env[5];
		local v = env[6];
		local string = env[7];
		local table = env[8];
		local callback2 = env[9];
		local callback3 = env[10];
		local callback4 = env[11];
		local theTime = env[12];
		return function(lastDealtName, bestDealt2, arg5, arg6)
			if theLogDealt.Enabled then
				if theLogDealt.LogDealt then
					if bestDealt2 < theLogDealt.MinDamage then
						return;
					end;
				else
					return;
				end;
			else
				return;
			end;
			slot2[5][slot2[4]].Dealt = slot2[5][slot2[4]].Dealt + bestDealt2;
			slot2[5][slot2[4]].HitsDealt = slot2[5][slot2[4]].HitsDealt + 1;
			if bestDealt2 > slot2[5][slot2[4]].BestDealt then
				slot2[5][slot2[4]].BestDealt = bestDealt2;
			end;
			slot3[5][slot3[4]][lastDealtName] = (slot3[5][slot3[4]][lastDealtName] or 0) + bestDealt2;
			callback(slot5[5][slot5[4]].dealt, bestDealt2);
			theLogDealt.LastDealtName, theLogDealt.LastDealtAt = lastDealtName, v.clock();
			local tbl = {};
			if arg5 then
				tbl[#tbl + 1] = string.format("%.0f studs", arg5);
			end;
			if arg6 then
				tbl[#tbl + 1] = string.format("HP %.0f", arg6);
			end;
			arg5 = #tbl > 0 and " \194\183 " .. table.concat(tbl, " \194\183 ") or "";
			callback2(string.format("[%s] DEALT +%.0f to %s%s", callback3(), bestDealt2, lastDealtName, arg5), string.format("%s  %s  %s%s", callback4(theTime.time, callback3()), callback4(theTime.dealt, string.format("\226\150\178 +%.0f", bestDealt2)), lastDealtName, callback4(theTime.dim, arg5)));
		end;
	end

	local function fn94(arg, env, arg2)
		local callback = env[1];
		local slot2 = env[2];
		return function()
			slot2[5][slot2[4]] = callback();
		end;
	end

	local function engine(env, arg, arg2)
		local theAlive = env[1];
		local textLabel = env[2];
		local callback = env[3];
		return function()
			if not(theAlive.alive) then
				return;
			end;
			local ok, result = pcall(theAlive.step, theAlive);
			if not(ok) then
				theAlive.equip = nil;
				textLabel:SetText("Engine error: " .. callback(result));
				warn("[Weapon Engine] " .. callback(result));
			end;
		end;
	end

	local function enemyInfoColor(env)
		local theLimitDistance = env[1];
		local theMaxDistance = env[2];
		local vector3 = env[3];
		local callback = env[4];
		local math = env[5];
		local getSetting = env[6];
		local vector32 = env[7];
		local getSetting2 = env[8];
		local callback2 = env[9];
		local theFromRGB = env[10];
		local getSetting3 = env[11];
		local slot12 = env[12];
		local getSetting4 = env[13];
		local string = env[14];
		local theEnemyInfoColor = env[15];
		local convert = env[16];
		local callback3 = env[17];
		return function(arg, part, arg2, arg3, arg4)
			local hum, position2 = arg.hum, arg.root.Position;
			local magnitude2 = (part.CFrame.Position - position2).Magnitude;
			if theLimitDistance.LimitDistance then
				if magnitude2 > theMaxDistance.MaxDistance then
					return false;
				end;
			end;
			local v, n = part:WorldToViewportPoint(position2 - vector3.new(0, 0.2, 0));
			if if n then v.Z <= 0 else not n then
				if theLimitDistance.EnemyOffScreenArrow then
					callback(arg, part, arg2, position2);
				end;
				return true;
			end;
			n = arg3 / v.Z;
			arg3, position2 = math.max(6 * n, 6), math.max(3.8 * n, 4);
			local n2, n3, n4 = v.X - position2 * 0.5, v.Y - arg3 * 0.5, theMaxDistance.TextSize + 1;
			if theLimitDistance.EnemyBoxFill then
				local v2 = getSetting(arg, "fill", "Square");
				v2.Filled = true;
				v2.Transparency = 0.25;
				v2.Position, v2.Size, v2.Color = vector32.new(n2, n3), vector32.new(position2, arg3), getSetting2(arg, "EnemyBoxFillColor");
			end;
			if theLimitDistance.EnemyBox then
				callback2(arg, n2, n3, position2, arg3);
			end;
			local tags = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1);
			local n5 = theFromRGB.fromRGB(255, 60, 60):Lerp(theFromRGB.fromRGB(80, 255, 100), tags);
			if theLimitDistance.EnemyHealthBar then
				getSetting3(arg, "barBack", vector32.new(n2 - 6, n3 - 1), vector32.new(n2 - 6, n3 + arg3 + 1), slot12, 4);
				getSetting3(arg, "bar", vector32.new(n2 - 6, n3 + arg3), vector32.new(n2 - 6, n3 + arg3 * (1 - tags)), n5, 2);
			end;
			if theLimitDistance.EnemyHealthText then
				getSetting4(arg, "health", string.format("%.0f", hum.Health), vector32.new(n2 - 22, n3 + arg3 * (1 - tags) - n4 * 0.5), n5, true);
			end;
			if theLimitDistance.EnemyName then
				getSetting4(arg, "name", arg.name, vector32.new(v.X, n3 - n4 - 3), getSetting2(arg, "EnemyNameColor"), true);
			end;
			n5 = n3 + arg3 + 2;
			if theLimitDistance.EnemyWeapon then
				if arg.weapon then
					getSetting4(arg, "weapon", arg.weapon, vector32.new(v.X, n5), theEnemyInfoColor.EnemyInfoColor, true);
					n5 += n4;
				else
				end;
			else
			end;
			if theLimitDistance.EnemyVehicle then
				if arg.vehicle then
					getSetting4(arg, "vehicle", arg.vehicle, vector32.new(v.X, n5), theEnemyInfoColor.EnemyInfoColor, true);
					n5 += n4;
				else
				end;
			else
			end;
			if theLimitDistance.EnemyDistance then
				getSetting4(arg, "distance", string.format("%.0f studs", magnitude2), vector32.new(v.X, n5), theEnemyInfoColor.EnemyInfoColor, true);
			end;
			tags = arg.tags;
			for k, tag in convert(tags) do
				getSetting4(arg, "tag" .. k, tag, vector32.new(n2 + position2 + 5, n3 + (k - 1) * n4), theEnemyInfoColor.EnemyInfoColor, false);
			end;
			if theLimitDistance.EnemyTracer then
				n2 = vector32.new(arg2.X * 0.5, arg2.Y);
				n2 = if theMaxDistance.TracerOrigin == "Top" then vector32.new(arg2.X * 0.5, 0) else if theMaxDistance.TracerOrigin == "Middle" then arg2 * 0.5 else if theMaxDistance.TracerOrigin == "Mouse" then arg4 else n2;
				getSetting3(arg, "tracer", n2, vector32.new(v.X, n3 + arg3), getSetting2(arg, "EnemyTracerColor"));
			end;
			callback3(arg, part, n, magnitude2);
			return true;
		end;
	end

	local function fn95(arg, env)
		local slot1 = env[1];
		return function(arg2)
			local tbl = slot1[arg2];
			if tbl then
			else
				tbl = {Seen = nil, SeenAt = 0};
				slot1[arg2] = tbl;
			end;
			return tbl;
		end;
	end

	local function multi(env)
		local convert = env[1];
		local theFind = env[2];
		local convert2 = env[3];
		local callback = env[4];
		local convert3 = env[5];
		return function(setting, values, arg)
			if type(setting) ~= "table" then
				return;
			elseif type(values) ~= "table" then
				return;
			end;
			local value2, tbl, v = setting.Value;
			if setting.Multi then
				tbl = {};
				if type(value2) == "table" then
					for k, value3 in convert(values) do
						if value2[value3] then
							tbl[value3] = true;
						end;
					end;
				end;
				v = tbl;
			else
				local v2 = theFind.find(values, value2) and value2;
				if v2 then
					tbl = v2;
				else
					tbl = arg or values[1];
				end;
				if tbl then
					if theFind.find(values, tbl) then
					else
						local v3 = values[1];
						tbl = v3;
					end;
				else
				end;
				v = tbl;
			end;
			arg = value2 ~= v;
			if setting.Multi then
				if type(value2) == "table" then
					local flag = false;
					for k, v2 in convert2(value2) do
						if v2 and not v[k] then
							flag = true;
							break;
						end;
					end;
					arg = flag;
				else
				end;
			else
			end;
			local v2 = callback(convert3(setting), values);
			if v2 then
				if not arg then
					return;
				end;
			end;
			if not(v2) then
				if type(setting.SetValues) == "function" then
					pcall(function()
						setting:SetValues(values);
					end);
				else
					setting.Values = values;
				end;
			end;
			if arg or setting.Value ~= value2 then
				if type(setting.SetValue) == "function" then
					pcall(function()
						setting:SetValue(v);
					end);
				else
					setting.Value = v;
				end;
			end;
		end;
	end

	local function fn96(arg, arg2, env, arg3, arg4)
		local callback = env[1];
		local callback2 = env[2];
		return function(arg5)
			if arg5 then
				callback();
			else
				callback2();
			end;
		end;
	end

	local function easingStyle(env, arg)
		local v = env[1];
		local slot2 = env[2];
		local theNobulemStatusOverlay = env[3];
		local theEnabled = env[4];
		local convert = env[5];
		local slot6 = env[6];
		local theTarget = env[7];
		local callback = env[8];
		local slot9 = env[9];
		local slot10 = env[10];
		local textLabel = env[11];
		local task = env[12];
		local slot13 = env[13];
		local theTextSize = env[14];
		local theBackgroundTransparency = env[15];
		return function()
			local v2 = v.clock();
			if v2 - slot2[5][slot2[4]] < 0.1 then
				return;
			end;
			slot2[5][slot2[4]] = v2;
			local nobulemStatusOverlay = theNobulemStatusOverlay.NobulemStatusOverlay;
			local v3 = if nobulemStatusOverlay then theNobulemStatusOverlay.NobulemStatusOverlay.Value else not nobulemStatusOverlay;
			theEnabled.Enabled = v3;
			if not(v3) then
				return;
			end;
			nobulemStatusOverlay, v3 = 0;
			for k, v4 in convert(slot6) do
				k = theNobulemStatusOverlay[v4[1]];
				if k then
					if k.Value then
						local n = nobulemStatusOverlay + 1;
						nobulemStatusOverlay, v3 = n, v3 or v4[2];
					else
					end;
				else
				end;
			end;
			local str = v3 or "idle";
			str = if theTarget.Enabled then theTarget.Target and "ragebot \226\128\162 locked " .. callback(theTarget.Target.Name) or "ragebot \226\128\162 searching" else str;
			local text2 = str .. (nobulemStatusOverlay > 1 and "  +" .. callback(nobulemStatusOverlay - 1) .. " active" or "");
			if text2 ~= slot9[5][slot9[4]] then
				slot9[5][slot9[4]] = text2;
				slot10:Create(textLabel, TweenInfo.new(0.09, Enum.EasingStyle.Linear), {TextTransparency = 0.65}):Play();
				task.delay(0.07, function()
					if textLabel then
						textLabel.Text = text2;
						slot10:Create(textLabel, TweenInfo.new(0.09, Enum.EasingStyle.Linear), {TextTransparency = 0.3}):Play();
					end;
				end);
			end;
			if v2 - slot13[5][slot13[4]] > 0.8 then
				slot13[5][slot13[4]] = v2;
				theTextSize.TextSize = 9;
				theBackgroundTransparency.Size = UDim2.fromOffset(9, 9);
				theBackgroundTransparency.BackgroundTransparency = 0.35;
				pcall(function()
					local tweenInfo, easingStyle2 = TweenInfo.new, Enum.EasingStyle;
					local v4, tbl = tweenInfo(0.5, easingStyle2.Linear), {};
					tbl.Size, tbl.BackgroundTransparency = UDim2.fromOffset(24, 24), 1;
					slot10:Create(theBackgroundTransparency, v4, tbl):Play();
				end);
				task.delay(0.08, function()
					if theTextSize then
						if theTextSize.Parent then
							theTextSize.TextSize = 11;
						end;
					end;
				end);
			end;
		end;
	end

	local function onVehicleType(env2, arg, env, arg2)
		local callback = env[1];
		local callback2 = env[2];
		local slot3 = env[3];
		local table = env[4];
		local callback3 = env[5];
		local callback4 = env[6];
		local callback5 = env[7];
		local slot8 = env[8];
		local callback6 = env[9];
		return function(arg3)
			local type_, modifiers = arg3.Type, arg3.Modifiers or {};
			if type_ == "DestroyVehicle" or type_ == "DamageVehicle" then
				local tbl, tbl2 = {}, callback7(callback2(modifiers.OnVehicleType));
				for k, v in callback(env2:Zm(tbl2)) do
					arg3 = slot3[v];
					if arg3 then
						if arg3.land then
							tbl[#tbl + 1] = arg3.folder;
						elseif v == "Helicopter" then
							tbl[#tbl + 1] = arg3.folder;
						end;
					end;
				end;
				tbl = if modifiers.OnVehicleType == nil then {"Vehicle", "Tank", "Hovercraft"} else tbl;
				if#tbl == 0 then
					if table.find(callback2(modifiers.OnVehicleType), "Drone") then
						return nil, "drone kills are not credited yet";
					end;
				end;
				if#tbl == 0 then
					if table.find(callback2(modifiers.OnVehicleType), "Plane") then
						if modifiers.FromVehicleType == nil then
							if modifiers.FromWeaponType == nil then
								return {kind = "kill", duo = true, targets = {"Plane"}, weapon = "rpg", inPlace = true};
							end;
						end;
					end;
				end;
				if#tbl == 0 then
					return nil, "targets are aircraft or boats";
				end;
				local v, tbl3 = callback3(modifiers);
				if not(v) then
					return nil, tbl3;
				end;
				tbl2 = callback2(modifiers.FromVehicleType);
				if table.find(tbl2, "UAV") then
					return {kind = "kill", duo = true, targets = tbl, remote = "UAV"};
				end;
				if table.find(tbl2, "Boat") then
					tbl3 = modifiers.OnVehicleType == nil and {"Hovercraft"} or tbl;
					if table.find(tbl3, "Hovercraft") then
						tbl = {"Hovercraft"};
					else
						if table.find(tbl3, "Helicopter") then
							tbl = {"Helicopter"};
						else
							return nil, "boat targets would sink";
						end;
					end;
				else
				end;
				if v.mount then
					tbl2 = {};
					tbl3 = v.mount;
					env2:Wm(tbl2, 0, callback4(tbl3));
				else
				end;
				if#tbl2 == 0 or v.weapon == "rpg" then
					if#tbl2 > 0 then
						tbl3 = table.concat(tbl2, "/");
						return nil, "must be fired from a " .. tbl3;
					end;
					return {kind = "kill", duo = true, targets = tbl, weapon = "rpg", range = v.range};
				end;
				tbl3 = callback5(tbl2);
				if#tbl3 == 0 then
					local v2 = table.concat(tbl2, "/");
					return nil, "must be fired from a " .. v2;
				end;
				return {kind = "kill", duo = true, targets = tbl, weapon = "vehicle", from = tbl3, range = v.range, mount = v.mount};
			elseif type_ == "ReceiveDamage" then
				local tbl, onVehicleType2 = {}, modifiers.OnVehicleType or "Vehicle";
				local v = callback7(callback2(onVehicleType2));
				for k, v2 in callback(env2:Zm(v)) do
					k = slot3[v2];
					if k then
						if k.land then
							tbl[#tbl + 1] = k.folder;
						end;
					end;
				end;
				if#tbl == 0 then
					return nil, "repair zones do not fix that vehicle type";
				end;
				return {kind = "soak", duo = true, types = tbl};
			elseif type_ == "Knockdown" then
				return {kind = "knock"};
			elseif type_ == "SpendTime" then
				local v = callback2(modifiers.OnVehicleType or "Vehicle")[1];
				local v2 = slot3[v];
				if not(v2) then
					return nil, "unknown vehicle type";
				end;
				return {kind = "time", types = {v2.folder}, land = v2.land, remote = v2.remote};
			elseif type_ == "Collect" or type_ == "Steal" then
				local itemType = modifiers.ItemType or type_ == "Steal" and "PartCrate";
				local str = slot8[itemType];
				if str then
					return {kind = "delegate", delegate = str};
				end;
				str = callback6(itemType) .. " by hand";
				return nil, "collect " .. str;
			elseif type_ == "Kill" then
				local v, tbl = callback3(modifiers);
				if not(v) then
					return nil, tbl;
				end;
				tbl = callback2(modifiers.FromVehicleType);
				if table.find(tbl, "Drone") then
					return {kind = "frag", duo = true, remote = "Drone"};
				end;
				if table.find(tbl, "UAV") then
					return {kind = "frag", duo = true, remote = "UAV"};
				end;
				if v.weapon == "rpg" then
					if#tbl > 0 then
						local v2 = table.concat(tbl, "/");
						return nil, "must be done from a " .. v2;
					end;
					return {kind = "frag", duo = true, weapon = "rpg", range = v.range};
				end;
				if v.mount then
					tbl = {};
					local mount2 = v.mount;
					env2:Wm(tbl, 0, callback4(mount2));
				else
				end;
				tbl = if#tbl == 0 then v.close and {"Hovercraft", "Tank", "Vehicle"} or {"Helicopter", "Hovercraft", "Tank"} else tbl;
				local v2 = callback5(tbl);
				if#v2 == 0 then
					local v3 = table.concat(tbl, "/");
					return nil, "must be done from a " .. v3;
				end;
				return {kind = "frag", duo = true, from = v2, range = v.range, mount = v.mount};
			elseif type_ == "Revive" then
				return {kind = "revive", duo = true};
			elseif type_ == "CapturePoint" then
				return {kind = "hold"};
			elseif type_ == "SpendParts" then
				local v = slot3[modifiers.ItemType];
				if if v then v.remote == "Drone" else not v then
					local v2 = callback6(modifiers.ItemType);
					return nil, "no spawner for " .. v2;
				end;
				return {kind = "spend", vtype = modifiers.ItemType};
			elseif type_ == "Scavenger" then
				return nil, "use the Auto Quest box";
			elseif type_ == "PlaneHoops" then
				return nil, "fly through the rings by hand";
			end;
			modifiers = callback6(type_) .. ")";
			return nil, "not automated (" .. modifiers;
		end;
	end

	local function cancelMovement(env, arg)
		local theMove = env[1];
		local theActiveLease = env[2];
		local theCancelMovement = env[3];
		return function()
			local move = theMove.move;
			if not(move) then
				return;
			end;
			local activeLease2 = theActiveLease.activeLease;
			local owner2, flag = move.thread and coroutine.status(move.thread) == "dead" or move.owner and (if activeLease2 then activeLease2.name ~= move.owner else not activeLease2);
			if owner2 then
				flag = owner2;
			else
				local owner3 = move.owner;
				flag = (if owner3 then not owner3 else not theMove.manualCash) and not activeLease2;
			end;
			if flag then
				theCancelMovement.cancelMovement(nil, false);
			end;
		end;
	end

	local function broken(arg, env)
		local slot1 = env[1];
		local callback = env[2];
		local convert = env[3];
		return function(setting)
			local tbl = slot1[setting];
			if tbl == nil then
				tbl = {model = setting};
				slot1[setting] = tbl;
			else
			end;
			setting = tbl.broken;
			if setting ~= nil then
				if not(setting.Parent ~= nil) then
					return callback(tbl);
				end;
			else
				return callback(tbl);
			end;
			if setting.Value then
				local prompt2 = tbl.prompt;
				if prompt2 ~= nil then
					if prompt2.Parent ~= nil then
						if not(convert(prompt2.ActionText or ""):lower():find("repair", 1, true) ~= nil) then
							return callback(tbl);
						end;
					else
						return callback(tbl);
					end;
				else
					return callback(tbl);
				end;
			end;
			return tbl;
		end;
	end

	local function setups(env, arg, arg2)
		local slot1 = env[1];
		local convert = env[2];
		local convert2 = env[3];
		local slot4 = env[4];
		local getSetting = env[5];
		local convert3 = env[6];
		return function(arg3, arg4, arg5)
			local v = arg3.setups[arg4];
			if v ~= nil then
				return v or nil;
			end;
			if not slot1 then
				arg3.setups[arg4] = false;
				return nil;
			end;
			local fullName = arg4:GetFullName();
			local v2;
			pcall(function()
				local function fn97(arg6)
					for k, v3 in convert(arg6) do
						k = type(v3) == "function" and (if convert2 then convert2(v3) else not convert2);
						if k then
							local ok, result = pcall(debug.info, v3, "n");
							if ok and result == "Setup" then
								local ok2, result2 = pcall(debug.info, v3, "s");
								if ok2 and result2 == fullName then
									for i = 1, 8, 1 do
										local ok3, result3 = pcall(slot4, v3, i);
										if not(ok3) then
											break;
										end;
										if rawequal(result3, arg5) then
											v2 = v3;
											break;
										end;
									end;
									if v2 then
										return;
									end;
								end;
							end;
						end;
					end;
				end;
				local filtergc_ = filtergc or getSetting("filtergc");
				if type(filtergc_) == "function" then
					local ok, result = pcall(filtergc_, "function", {Name = "Setup", IgnoreExecutor = true}, false);
					if ok then
						if type(result) == "table" then
							fn97(result);
						end;
					end;
				end;
				if not(v2) then
					fn97(convert3(false));
				end;
			end);
			arg3.setups[arg4] = v2 or false;
			return v2;
		end;
	end

	local function giver(env, arg, arg2)
		local slot1 = env[1];
		return function(arg3)
			local parent2 = arg3;
			while true do
				arg3 = parent2 and parent2 ~= slot1;
				if not arg3 then
					break;
				end;
				if parent2:IsA("Model") then
					if parent2.Name:sub(-6) == " Giver" then
						return parent2, parent2.Name:sub(1, -7);
					end;
				end;
				parent2 = parent2.Parent;
			end;
			return nil, nil;
		end;
	end

	local function findFirstChildCFrame(arg, env, arg2)
		local slot1 = env[1];
		local vector3 = env[2];
		local vector32 = env[3];
		return function(part, object, part2)
			if part then
				if slot1[5][slot1[4]] then
					local smokePart2 = slot1[5][slot1[4]]:FindFirstChild(part.Name);
					local z = smokePart2 and smokePart2:FindFirstChild(part.Name);
					smokePart2 = z and (z:FindFirstChild("SmokePart"));
					if smokePart2 then
						if smokePart2:IsA("BasePart") then
							if part2 then
								z = smokePart2.CFrame:ToObjectSpace(part2.CFrame).Z;
								local n = smokePart2.CFrame * vector3.new(0, 0, z + 0.5);
								return n.Position;
							end;
						end;
					end;
				end;
			end;
			part = object and (object:FindFirstChild("SmokePart", true));
			if part then
				if part:IsA("BasePart") then
					return part.Position;
				end;
			end;
			object = part2 and part2.Position + vector32.new(0, 1.5, 0) or nil;
			return object;
		end;
	end

	local function fn97(arg, env, arg2, arg3)
		local callback = env[1];
		local convert = env[2];
		local slot3 = env[3];
		local slot4 = env[4];
		return function(arg4, arg5, ...)
			if arg5 == "Raycast" then
				return callback(arg4, ...);
			end;
			if type(convert) == "function" then
				if not slot3 then
					convert(arg5);
					local v = slot4[5][slot4[4]];
					return v(arg4, ...);
				end;
			end;
			return arg4[arg5](arg4, ...);
		end;
	end

	local function nobulem(env, arg)
		local slot1 = env[1];
		return function(arg2, arg3)
			slot1:Notify({Title = "nobulem.wtf", Description = arg3, Time = 3, BigIcon = "rbxassetid://138831083704120"});
		end;
	end

	local function models(env2, arg, env)
		local callback = env[1];
		local getSetting = env[2];
		local callback2 = env[3];
		local theModels = env[4];
		local callback3 = env[5];
		local convert = env[6];
		local instance = env[7];
		local v = env[8];
		return function(arg2)
			local v2, v3 = callback();
			if not v3 then
				return nil;
			end;
			local tbl, v4;
			local function fn98(arg3, arg4, arg5, arg6)
				if arg4 then
					if arg4.Enabled then
						if not(arg5) then
							return;
						end;
					else
						return;
					end;
				else
					return;
				end;
				local magnitude2 = (arg5 - v3.Position).Magnitude;
				if if v4 then magnitude2 < v4 else not v4 then
					tbl, v4 = {model = arg3, prompt = arg4, position = arg5, type = arg6}, magnitude2;
				end;
			end;
			if getSetting("AirDropFarmRewards", true) then
				local tbl2 = {"CashPile", "ResearchPile", "MedalBox", "ResearchDocument", "OilBarrel"};
				for k, v5 in callback2(tbl2) do
					k = callback4(theModels.models(v5));
					for k2, v6 in callback2(env2:Zm(k)) do
						if v6.Name:sub(1, 8) == "Airdrop_" then
							if not(callback3(v6, v5)) then
								k2 = theModels.pickupPrompt(v6);
								fn98(v6, k2, k2 and convert(k2.Parent), v5);
							end;
						end;
					end;
				end;
			end;
			local gameSystems = instance:FindFirstChild("Game Systems");
			local airdropWorkspace = gameSystems and (gameSystems:FindFirstChild("Airdrop Workspace"));
			if airdropWorkspace and (getSetting("AirDropFarmPallets", true)) then
				gameSystems = callback4(airdropWorkspace:GetChildren());
				for k, v5 in callback2(env2:Zm(gameSystems)) do
					k = v5:FindFirstChild("MainPart");
					local AirDropCollectAirborne = k and v.clock() >= (arg2.failures[v5] or 0) and (getSetting("AirDropCollectAirborne") or k.AssemblyLinearVelocity.Magnitude <= 3);
					if AirDropCollectAirborne then
						fn98(v5, k:FindFirstChild("AirDropPrompt"), k.Position, "Pallet");
					end;
				end;
			end;
			airdropWorkspace, arg2 = tbl, v4;
			return airdropWorkspace, arg2;
		end;
	end

	local function brokenParent(env)
		local callback = env[1];
		local convert = env[2];
		local task = env[3];
		return function(arg, setting)
			local n, n2 = callback() + (setting or 4), 0;
			while true do
				n2 = 0;
				for k, v in convert(arg) do
					setting = v.broken;
					n2 = if setting == nil then n2 + 1 else if setting.Parent == nil then n2 + 1 else if setting.Value then n2 else n2 + 1;
				end;
				if n2 >= #arg then
					return n2;
				end;
				task.wait(0.15);
				local v = callback();
				if v >= n then
					break;
				end;
			end;
			return n2;
		end;
	end

	local function cos(env, arg)
		local math = env[1];
		local vector3 = env[2];
		return function(arg2, points2, arg3, arg4, arg5, arg6, color2)
			arg2:EnsureShapes(points2, arg5);
			arg2:ClearShapes(points2, arg5);
			local v = arg2[points2];
			points2 = v.Points;
			if points2 then
			else
				points2 = {};
				v.Points = points2;
			end;
			local n, n2, n3 = math.pi * 2 / arg5, arg5 - 1, 0;
			for i = 0, n2, 1 do
				arg2 = i * n + arg6;
				n3 += 1;
				points2[n3] = vector3.new(arg3.X + math.cos(arg2) * arg4, arg3.Y + math.sin(arg2) * arg4);
			end;
			for i = 1, n3, 1 do
				n = v.Shapes[i];
				if n then
					n.From = points2[i];
					n.To = points2[i % n3 + 1];
					n.Color = color2;
					n.Thickness = 2;
					n.Visible = true;
				end;
			end;
		end;
	end

	local function rampageLeft(env)
		local theRampageVictim = env[1];
		local table = env[2];
		local slot3 = env[3];
		return function()
			theRampageVictim.RampageVictim = nil;
			theRampageVictim.RampageDone = 0;
			theRampageVictim.RampageLeft = 0;
			theRampageVictim.RampageSince = 0;
			theRampageVictim.RampageAt = 0;
			table.clear(slot3);
		end;
	end

	local function focused(arg, env, arg2)
		local theFocused = env[1];
		return function()
			theFocused.focused = false;
			theFocused:apply();
		end;
	end

	local function waitFor(env, arg)
		local callback = env[1];
		local convert = env[2];
		local callback2 = env[3];
		local textLabel = env[4];
		local ctx = env[5];
		local vector3 = env[7];
		local theTravelTo = env[8];
		local slot6 = env[6];
		local callback3 = env[9];
		local convert2 = env[10];
		return function(arg2, arg3, arg4)
			local v = callback(arg3, arg4);
			if not v then
				return false;
			end;
			local collection = v:FindFirstChild("Collection", true);
			local collectOperation, v2 = v:FindFirstChild("CollectOperation", true), convert(collection or v);
			local v3, v4 = callback2();
			if v4 then
				if not v2 then
					return false;
				end;
			else
				return false;
			end;
			textLabel:SetText("Quest Status: Collecting " .. arg4);
			ctx:diagnosticTarget("quest", collection or v, "Collect " .. arg4);
			pcall(function()
				slot6:RequestStreamAroundAsync(v2, 3);
			end);
			v4.AssemblyLinearVelocity = vector3.zero;
			if not(theTravelTo.travelTo(v2 + vector3.new(0, 3, 0), {owner = "quest"})) then
				return false;
			end;
			local generation2 = ctx.generation;
			local function fn98()
				local v5 = callback3(arg2, arg3);
				local v6 = convert2(v5);
				return v6[arg4] == true or v5 ~= nil and v5.Completed == true;
			end;
			local function fn99()
				local alignTarget = theTravelTo.alignTarget;
				return alignTarget(collection or v, "quest", v3, generation2, 3);
			end;
			if collectOperation and (collectOperation:IsA("ProximityPrompt")) then
				if theTravelTo.fire(collectOperation, "quest", fn98, {confirmTimeout = 1.25}) then
					return true;
				end;
			elseif ctx:waitFor(fn98, 1.25, "quest", fn99) then
				return true;
			end;
			if not(ctx:valid("quest", v3, generation2)) then
				return false;
			end;
			if not(pcall(function()
				arg2:CollectScavengerPart(arg3.category, arg3.id, arg4):expect();
			end)) then
				return false;
			end;
			return ctx:waitFor(fn98, 3, "quest", fn99);
		end;
	end

	local function nextScan(arg, env, arg2, arg3)
		local callback = env[1];
		local theOwner = env[2];
		local slot3 = env[3];
		local convert = env[4];
		local math = env[5];
		local getSetting = env[6];
		return function(arg4, arg5)
			if arg5 < arg4.errorUntil then
				return;
			end;
			local v, v2, tycoon2 = callback();
			if not(tycoon2) then
				arg4:setStatus("Waiting for respawn");
				return;
			end;
			if arg5 >= arg4.nextScan then
				arg4.nextScan = arg5 + 1;
				arg4:scan();
			end;
			tycoon2 = arg4.tycoon;
			if if tycoon2 then theOwner.owner(arg4.tycoon) ~= slot3 else not tycoon2 then
				arg4.weapons = {};
				arg4:setStatus("Claim a base first");
				return;
			end;
			if#arg4.weapons == 0 then
				arg4:setStatus("Buy or stream in your C-RAM");
				return;
			end;
			if arg4.fireRemote then
				if not(arg4.hitRemote) then
					arg4:setStatus("Turret remotes unavailable");
					return;
				end;
			else
				arg4:setStatus("Turret remotes unavailable");
				return;
			end;
			tycoon2 = arg5 >= arg4.nextTargets;
			if tycoon2 then
				arg4.nextTargets = arg5 + 0.1;
			end;
			local weapons2, n, v3 = arg4.weapons, 0;
			local n2 = 4;
			for k, v4 in convert(weapons2) do
				local health2, broken2 = v4.vehicle:FindFirstChild("Health"), v4.vehicle:FindFirstChild("Broken");
				if v4.gun.Parent then
					if v4.smoke.Parent then
						if v4.vehicle:IsDescendantOf(arg4.tycoon) then
							if health2 and health2.Value <= 0 then
							else
								if broken2 and broken2.Value then
								else
									k = n + 1;
									if tycoon2 then
										arg4:selectTarget(v4);
									end;
									local target2 = v4.target;
									if target2 then
										if arg4:validTarget(v4.player, v4) == target2 then
											local player = v4.player;
											if arg5 >= v4.nextShot then
												if n2 > 0 then
													v4.nextShot = arg5 + 60 / math.max(60, math.min(v4.settings.FireRate * getSetting("CramAuraRateMult", 1, 1, 6), getSetting("CramAuraRPM", 1800, 60, 6000)));
													local n3 = n2 - 1;
													arg4:fire(v4, target2);
													n2 = n3;
												else
												end;
											else
											end;
											v3 = player;
										else
										end;
									else
									end;
									n = k;
								end;
							end;
						else
						end;
					else
					end;
				else
				end;
			end;
			arg4:setStatus(n == 0 and "C-RAM destroyed or not streamed in" or v3 and "Firing at " .. v3.Name .. " \194\183 " .. arg4.shots .. " shots" or "No enemies in range");
		end;
	end

	local function autoPumpMultiplier(env)
		local callback = env[1];
		local textLabel = env[2];
		local convert = env[3];
		local slot4 = env[4];
		local string = env[5];
		local convert2 = env[6];
		local theAutoPumpMultiplier = env[7];
		local v = env[8];
		local theNextTry = env[9];
		local callback2 = env[10];
		local getSetting = env[11];
		local callback3 = env[12];
		return function()
			local BaseService = callback();
			if not(BaseService) then
				textLabel:SetText("Pump Multiplier: Buy the hand pump first");
				return;
			end;
			local v2 = convert(BaseService);
			if v2 >= #slot4 then
				textLabel:SetText("Pump Multiplier: Maxed (x1.5)");
				return;
			end;
			BaseService = slot4[v2 + 1];
			textLabel:SetText(string.format("Pump Multiplier: Level %d/10 | Next $%s", v2, convert2(BaseService)));
			if theAutoPumpMultiplier.AutoPumpMultiplier then
				if theAutoPumpMultiplier.AutoPumpMultiplier.Value then
					if v.clock() < theNextTry.nextTry then
						return;
					elseif callback2() < BaseService then
						return;
					end;
				else
					return;
				end;
			else
				return;
			end;
			BaseService = getSetting("BaseService");
			if not BaseService then
				return;
			end;
			local v3, v4 = callback3(BaseService:BuyButtonUpgrade("PumpMultiplier"), 8);
			theNextTry.nextTry = v.clock() + (v3 and v4 == true and 0.5 or 15);
		end;
	end

	local function killCamSkipEvent(env)
		local instance = env[1];
		return function()
			local remotes = instance:FindFirstChild("Remotes");
			local killCamSkipEvent2 = remotes and (remotes:FindFirstChild("KillCamSkipEvent"));
			if killCamSkipEvent2 then
				if killCamSkipEvent2:IsA("RemoteEvent") then
					return killCamSkipEvent2;
				end;
			end;
			return nil;
		end;
	end

	local function findFirstChildHealth(env)
		local callback = env[1];
		local player = env[2];
		local task = env[3];
		return function(instance, arg)
			local n = callback() + (arg or 8);
			while true do
				if instance ~= player.Character then
					return nil;
				elseif not(instance.Parent) then
					return nil;
				end;
				local humanoid2, head2, humanoidRootPart2 = instance:FindFirstChildOfClass("Humanoid"), instance:FindFirstChild("Head"), instance:FindFirstChild("HumanoidRootPart");
				if humanoid2 then
					if head2 then
						if humanoidRootPart2 then
							if humanoid2.Health > 0 then
								return humanoid2;
							end;
						end;
					end;
				end;
				task.wait(0.05);
				humanoidRootPart2 = callback();
				if humanoidRootPart2 >= n then
					break;
				end;
			end;
			return nil;
		end;
	end

	local function playerHasCompletedOperation(env, arg)
		local callback = env[1];
		local slot2 = env[2];
		return function(arg2, arg3)
			local v = callback(arg2, arg3);
			if v then
				if v.Completed then
					return true;
				end;
			end;
			local ok, result = pcall(function()
				local v2 = arg2:PlayerHasCompletedOperation(slot2, arg3.id);
				return v2:expect();
			end);
			return ok and result == true;
		end;
	end

	local function findFirstChildTeam(env, arg, arg2)
		local callback = env[1];
		local convert = env[2];
		return function(arg3)
			local v = callback();
			if not(v) then
				return nil;
			end;
			local name2 = arg3.Team and arg3.Team.Name or nil;
			local attribute = name2 and v:FindFirstChild(name2) or v:FindFirstChild(arg3.Name);
			if attribute then
				return attribute;
			end;
			for k, child in convert(v:GetChildren()) do
				attribute, name2 = child:GetAttribute("Owner"), child:FindFirstChild("Owner");
				attribute = if attribute == nil then if name2 then name2.Value else attribute else attribute;
				if attribute == arg3 then
					return child;
				elseif attribute == arg3.Name then
					return child;
				end;
			end;
			return nil;
		end;
	end

	local function changeState(env)
		local player = env[1];
		local thePause = env[2];
		return function()
			local character2 = player.Character;
			local humanoid2 = character2 and (character2:FindFirstChildOfClass("Humanoid"));
			if not humanoid2 then
				return false, "character unavailable";
			end;
			thePause.pause(5);
			humanoid2.Health = 0;
			pcall(function()
				humanoid2:ChangeState(Enum.HumanoidStateType.Dead);
			end);
			return true;
		end;
	end

	local function seatSince(env, arg)
		local theSeatSince = env[1];
		local callback = env[2];
		local v = env[3];
		local getSetting = env[4];
		local callback2 = env[5];
		return function(arg2)
			if not(theSeatSince.seatSince) then
				if callback(arg2) then
					theSeatSince.seatSince = v.clock();
				end;
			end;
			if theSeatSince.seatSince then
				if callback(arg2) then
					if v.clock() - theSeatSince.seatSince > 150 then
						getSetting("Banking vehicle time");
						callback2();
						theSeatSince.seatSince = nil;
						return true;
					end;
				end;
			end;
			return false;
		end;
	end

	local function fn98(env, arg, arg2)
		local slot1 = env[1];
		return function(arg3, arg4)
			local v = slot1[arg3];
			if v == nil then
				return arg4;
			elseif v.Value == nil then
				return arg4;
			end;
			return v.Value;
		end;
	end

	local function killAllRocketSource(env)
		local theKillAllRocketSource = env[1];
		local theSelectWeapon = env[2];
		local theGetRPG = env[3];
		return function()
			local str = theKillAllRocketSource.KillAllRocketSource and theKillAllRocketSource.KillAllRocketSource.Value or "Auto (strongest)";
			local str2 = str == "Own launcher" and "Own Launcher" or str == "Vehicle turret" and "Vehicle Turret" or "Auto";
			str = theSelectWeapon.SelectWeapon(str2);
			str = str or (if str2 ~= "Vehicle Turret" then if theGetRPG.getRPG() then theSelectWeapon.SelectWeapon(str2) else str else str);
			return str;
		end;
	end

	local function currentRatio(arg, arg2, arg3, env)
		local theRatioToken = env[1];
		local slot2 = env[2];
		local math = env[3];
		local v = env[4];
		local slot5 = env[5];
		local slot6 = env[6];
		local slot7 = env[7];
		local theHeartbeat = env[8];
		return function()
			while true do
				local ratioToken = theRatioToken.RatioToken;
				if not(ratioToken == slot2) then
					break;
				end;
				ratioToken = math.clamp((v.clock() - slot5) / 0.16, 0, 1);
				theRatioToken.CurrentRatio = slot6 + (slot7 - slot6) * (1 - (1 - ratioToken) ^ 3);
				if ratioToken >= 1 then
					theRatioToken.CurrentRatio = slot7;
					break;
				end;
				theHeartbeat.Heartbeat:Wait();
			end;
		end;
	end

	local function torso(arg, env, arg2)
		local theTarget = env[1];
		return function()
			local character2 = theTarget.Target and theTarget.Target.Character;
			if not(character2) then
				return nil, nil;
			end;
			local humanoid2 = character2:FindFirstChildOfClass("Humanoid");
			return character2:FindFirstChild("HumanoidRootPart") or character2:FindFirstChild("UpperTorso") or character2:FindFirstChild("Torso"), humanoid2, character2;
		end;
	end

	local function modifiers(arg, arg2, env, arg3, arg4)
		local convert = env[1];
		local table = env[2];
		local convert2 = env[3];
		local convert3 = env[4];
		return function(arg5)
			local modifiers2, tbl, tbl2 = arg5.Modifiers or {}, {}, {"OnVehicleType", "FromVehicleType", "FromVehicleId", "ItemType", "FromWeaponType", "Distance", "WithinDistance"};
			for k, v in convert(tbl2) do
				if modifiers2[v] ~= nil then
					tbl[#tbl + 1] = v:gsub("Vehicle", ""):gsub("Type", "") .. " " .. table.concat(convert2(modifiers2[v]), "/");
				end;
			end;
			tbl2, modifiers2 = convert3(arg5.Type), #tbl > 0 and " (" .. table.concat(tbl, ", ") .. ")" or "";
			return tbl2 .. modifiers2;
		end;
	end

	local function date(arg, arg2, env, arg3)
		local v = env[1];
		return function()
			local date2 = v.date;
			return date2("%H:%M:%S");
		end;
	end

	local function healthCharacter(env, arg, arg2, arg3)
		local slot1 = env[1];
		local slot2 = env[2];
		local callback = env[3];
		local theReady = env[4];
		local task = env[5];
		return function(player)
			local character2 = player and player ~= slot1 and player.Character;
			local humanoidRootPart2, humanoid2 = character2 and (character2:FindFirstChild("HumanoidRootPart")), character2 and (character2:FindFirstChildOfClass("Humanoid"));
			if humanoidRootPart2 then
				if humanoid2 then
					if humanoid2.Health <= 0 then
						return false;
					elseif slot2:isPlayerLoading(player) then
						return false;
					end;
				else
					return false;
				end;
			else
				return false;
			end;
			player = callback();
			if not player then
				return false;
			end;
			local flag = false;
			for i = 1, 4, 1 do
				if humanoid2.Health <= 0 then
					break;
				elseif character2:GetAttribute("Downed") then
					break;
				elseif not(humanoidRootPart2.Parent) then
					break;
				end;
				if not(theReady.Ready(player)) then
					if not(theReady.ReloadNow(player)) then
						break;
					end;
				end;
				if theReady.Detonate(humanoidRootPart2.Position, humanoidRootPart2, player.weapon, player.vehicle) then
					flag = true;
				else
					break;
				end;
				task.wait(0.6);
			end;
			return flag;
		end;
	end

	local function scriptKey(arg, arg2, env, arg3, arg4)
		local callback = env[1];
		return function()
			local tbl = callback and callback() or {};
			local scriptKey2 = tbl.script_key or rawget(_G, "script_key");
			return type(scriptKey2) == "string" and #scriptKey2 == 32 and scriptKey2:match("^%w+$") and scriptKey2 or nil;
		end;
	end

	local function baseSpawn(arg, env, arg2)
		local instance = env[1];
		local vector3 = env[2];
		local vector32 = env[3];
		return function(arg3, part)
			if type(part) ~= "string" then
				return nil;
			elseif part == "" then
				return nil;
			elseif part == "Loading" then
				return nil;
			end;
			local tycoon2 = instance:FindFirstChild("Tycoon");
			if not(tycoon2) then
				return nil;
			end;
			local tycoons2 = tycoon2:FindFirstChild("Tycoons");
			local baseSpawn2 = tycoons2 and (tycoons2:FindFirstChild(part));
			tycoons2 = baseSpawn2 and (baseSpawn2:FindFirstChild("Essentials"));
			baseSpawn2 = tycoons2 and (tycoons2:FindFirstChild("BaseSpawn"));
			if baseSpawn2 then
				if baseSpawn2:IsA("BasePart") then
					local cFrame2, v = baseSpawn2.CFrame, vector3.new(0, 3, 0);
					return cFrame2 + v;
				end;
			end;
			baseSpawn2 = tycoon2:FindFirstChild("TycoonFloor");
			tycoons2 = baseSpawn2 and (baseSpawn2:FindFirstChild(part));
			part = tycoons2 and (tycoons2:IsA("BasePart") and tycoons2 or tycoons2.PrimaryPart);
			if part then
				tycoons2, baseSpawn2 = part.CFrame, vector32.new(45.606, 12.17, -53.861);
				return tycoons2 * baseSpawn2;
			end;
			return nil;
		end;
	end

	local function promptConnection(arg, env)
		local theSelectionCache = env[1];
		local v = env[2];
		local task = env[3];
		local theCancelMovement = env[4];
		return function(arg2, arg3, arg4)
			if arg3 then
				arg2:_removeQueued(arg3);
			end;
			local activeLease2 = arg2.activeLease;
			local flag = activeLease2 and (arg3 == nil or activeLease2.name == arg3);
			if flag then
				arg2.activeLease = nil;
				arg2.side = nil;
				arg2.phase = "idle";
				theSelectionCache.selectionCache = nil;
				if not(arg4) then
					arg2._endTime[activeLease2.name] = v.clock();
				end;
				if activeLease2.thread ~= coroutine.running() then
					pcall(task.cancel, activeLease2.thread);
				end;
				pcall(theCancelMovement.cancelMovement, activeLease2.name);
				if activeLease2.name == "armor" then
					if theSelectionCache.finishArmorTrip then
						theSelectionCache:finishArmorTrip();
					end;
				end;
				if theSelectionCache.prompt then
					pcall(function()
						theSelectionCache.prompt:InputHoldEnd();
					end);
					theSelectionCache.prompt = nil;
				end;
				if theSelectionCache.promptConnection then
					pcall(function()
						theSelectionCache.promptConnection:Disconnect();
					end);
					theSelectionCache.promptConnection = nil;
				end;
			end;
		end;
	end

	local function tokens(arg, env, arg2)
		local theLocal = env[1];
		local theAlive = env[2];
		local callback = env[3];
		local callback2 = env[4];
		local slot5 = env[5];
		local v = env[6];
		local math = env[7];
		local player = env[8];
		local slot9 = env[9];
		local slot10 = env[10];
		local convert = env[11];
		local callback3 = env[12];
		local slot13 = env[13];
		local callback4 = env[14];
		return function(arg3, arg4, arg5)
			local local_ = arg5 and theLocal.Local or theLocal.Enemy;
			if theAlive.alive then
				if local_.Enabled then
					if not(callback()) then
						return;
					end;
				else
					return;
				end;
			else
				return;
			end;
			if callback2(arg4) ~= "Vector3" then
				return;
			elseif type(arg3) ~= "table" then
				return;
			end;
			local v2, updated = slot5[arg5], v.clock();
			v2.tokens = math.min(60, v2.tokens + math.max(0, updated - v2.updated) * 60);
			v2.updated = updated;
			if v2.tokens < 1 then
				return;
			end;
			local_ = RaycastParams.new();
			local_.FilterType = Enum.RaycastFilterType.Exclude;
			local filterDescendantsInstances2, character2 = {}, player.Character;
			H:Wm(filterDescendantsInstances2, 0, character2, slot9[5][slot9[4]], slot10);
			local_.FilterDescendantsInstances = filterDescendantsInstances2;
			for k, v3 in convert(arg3) do
				if k > 16 then
					break;
				elseif v2.tokens < 1 then
					break;
				elseif not(callback()) then
					break;
				end;
				if callback2(v3) == "Vector3" then
					if v3.Magnitude > 0 then
						if v3.Magnitude < math.huge then
							v2.tokens = v2.tokens - 1;
							updated = v3.Unit * 5000;
							character2 = callback3(slot13, arg4, updated, local_);
							callback4(arg4, character2 and character2.Position or arg4 + updated, arg5);
						end;
					end;
				end;
			end;
		end;
	end

	local function fn99(env, arg, arg2, arg3)
		local slot1 = env[1];
		local slot2 = env[2];
		return function()
			local n = 0;
			while true do
				if n <= 0 then
					slot1[5][slot1[4]](slot2[5][slot2[4]]);
					n = 1;
				else
					return;
				end;
			end;
		end;
	end

	local function fn119(arg, arg2)
		return function()
			local ok, result = pcall(game.GetService, game, "VirtualInputManager");
			if ok then
				if not result then
					return false;
				end;
			else
				return false;
			end;
			return pcall(function()
				local keyCode2, keyCode3 = Enum.KeyCode, game;
				result:SendKeyEvent(true, keyCode2.F15, false, keyCode3);
				keyCode3, keyCode2 = Enum.KeyCode, game;
				result:SendKeyEvent(false, keyCode3.F15, false, keyCode2);
			end);
		end;
	end

	local function locks(env2, env, arg)
		local slot1 = env[1];
		local slot2 = env[2];
		local getSetting = env[3];
		local slot4 = env[4];
		local callback = env[5];
		local callback2 = env[6];
		local callback3 = env[7];
		local slot8 = env[8];
		local convert = env[9];
		local slot10 = env[10];
		local convert2 = env[11];
		local callback4 = env[12];
		return function(arg2, arg3)
			if type(slot1) ~= "function" then
				if type(slot2) ~= "function" then
					return;
				elseif not(arg2.vehicle) then
					return;
				end;
			elseif not(arg2.vehicle) then
				return;
			end;
			local vehicle2 = arg2.vehicle;
			local VL_MissileInstantLock = getSetting("VL_MissileInstantLock") or getSetting("VL_MissileLockAny");
			local flag = not arg3;
			local v = if arg3 then flag else (getSetting("VL_FastTraverse"));
			local VL_Cannon = (if arg3 then flag else not slot4[5][slot4[4]]) and (getSetting("VL_Cannon") or getSetting("VL_InstantCharge") or getSetting("VL_MGOverdrive"));
			local flag2 = not arg3;
			local controller2 = arg3 and arg2.controller or nil;
			local movers2, locks2, targetLists, tbl = arg3 and arg2.movers or {}, {}, {}, {};
			pcall(function()
				local v2 = convert3(callback2(flag2, v, VL_MissileInstantLock, VL_Cannon));
				for k, v3 in callback(env2:Zm(v2)) do
					if type(v3) == "table" then
						if flag2 and rawget(v3, "vehicle") == vehicle2 and rawget(v3, "turretGui") ~= nil and not rawget(v3, "disabled") then
							k = rawget(v3, "turretGui");
							if callback3(k) == "Instance" then
								if k:IsDescendantOf(slot8) then
									controller2 = v3;
								end;
							end;
						elseif v and rawget(v3, "LerpAlpha") ~= nil and type(rawget(v3, "AngularSpeed")) == "number" then
							local value2 = rawget(v3, "Turret");
							if callback3(value2) == "Instance" then
								if value2:IsDescendantOf(vehicle2) then
									movers2[#movers2 + 1] = v3;
								end;
							end;
						elseif VL_MissileInstantLock and rawget(v3, "seeker") ~= nil and type(rawget(v3, "TargetList")) == "table" and rawget(v3, "vehicle") == vehicle2 then
							locks2[#locks2 + 1] = v3;
						elseif VL_Cannon then
							if not slot4[5][slot4[4]] then
								if type(rawget(v3, "FireGun")) == "function" then
									if type(rawget(v3, "OverheatMonitor")) == "function" then
										slot4[5][slot4[4]] = v3;
									end;
								end;
							end;
						end;
					end;
				end;
				if VL_MissileInstantLock then
					for k in convert(slot10) do
						if not(tbl[k]) then
							if convert2(k) then
								tbl[k] = true;
								targetLists[#targetLists + 1] = k;
							end;
						end;
					end;
					if controller2 then
						callback4(controller2, targetLists, tbl);
					end;
				end;
			end);
			arg2:releaseLocks();
			arg2.controller = controller2;
			arg2.movers = movers2;
			arg2.locks = locks2;
			arg2.targetLists = targetLists;
			if not(arg3) then
				for k, v2 in callback(movers2) do
					if arg2.moverStock[v2] == nil then
						arg2.moverStock[v2] = v2.AngularSpeed;
					end;
				end;
				arg2:traverse();
			end;
		end;
	end

	local function findFirstChildGmatch(arg)
		return function(arg2, object)
			local attribute, flag = arg2:GetAttribute("Objects"), false;
			if type(attribute) == "string" then
				for match in attribute:gmatch("[^,]+") do
					match = match:match("^%s*(.-)%s*$");
					if match ~= "" then
						if not(object:FindFirstChild(match)) then
							return false;
						end;
						flag = true;
					else
					end;
				end;
				if flag then
					return true;
				end;
			end;
			return object:FindFirstChild(arg2.Name) ~= nil;
		end;
	end

	local function paintWorld(arg, arg2, env, arg3, arg4)
		local table = env[1];
		local theConnections = env[2];
		local slot3 = env[3];
		local getSetting = env[4];
		local convert = env[5];
		local task = env[6];
		return function(arg5)
			if not arg5 then
				return;
			end;
			table.insert(theConnections.connections, slot3:connect(arg5.ChildAdded, function(object)
				if object:IsA("Model") then
					if object.Name:sub(1, 1) == "S" then
						if getSetting("SK_Enable") then
							if not(getSetting("SK_World")) then
								return;
							end;
						else
							return;
						end;
					else
						return;
					end;
				else
					return;
				end;
				local tbl = {0.1, 0.6};
				for k, v in convert(tbl) do
					task.delay(v, function()
						if theConnections.alive then
							if object.Parent == arg5 then
								theConnections:paintWorld(object);
							end;
						end;
					end);
				end;
			end));
		end;
	end

	local function fn100(arg, env, arg2, arg3, arg4)
		local slot1 = env[1];
		local convert = env[2];
		local math = env[3];
		return function(value, arg5, arg6, arg7)
			local v = slot1[value] and convert(slot1[value].Value) or arg5;
			v = if v then if v ~= v then arg5 else v else arg5;
			value = math.clamp;
			return value(v, arg6, arg7);
		end;
	end

	local function style(arg, arg2, env, arg3)
		local convert = env[1];
		local math = env[2];
		return function(adornee2, object, object2, arg4)
			local str = object2 .. "|" .. convert(object);
			local highlight, flag = adornee2.highlights[str], arg4 and arg4.style ~= "Material";
			if if flag then object2 == "Arms" else not flag then
				if highlight then
					highlight:Destroy();
					adornee2.highlights[str] = nil;
				end;
				return;
			end;
			if if highlight then not highlight.Parent else not highlight then
				highlight = Instance.new("Highlight");
				highlight.Name = "NobulemWeaponGlow";
				highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
				highlight.Parent = object;
				adornee2.highlights[str] = highlight;
			else
			end;
			object2 = object:FindFirstChild(object.Name);
			adornee2 = object2 and object2:IsA("Model") and object2 or object;
			if highlight.Adornee ~= adornee2 then
				highlight.Adornee = adornee2;
			end;
			highlight.FillColor, highlight.OutlineColor = arg4.color, arg4.color;
			highlight.FillTransparency = math.clamp(arg4.transparency, 0, 1);
			highlight.OutlineTransparency = 0;
		end;
	end

	local function fn101(env, arg, arg2)
		local slot1 = env[1];
		return function(arg3)
			local v = slot1[arg3];
			if v == nil then
				return;
			end;
			slot1[arg3] = nil;
			pcall(function()
				arg3.HoldDuration = v;
			end);
		end;
	end

	local function positionGetDescendants(env2, arg, env, arg2, arg3, arg4)
		local callback = env[1];
		local convert = env[2];
		local slot3 = env[3];
		local callback2 = env[4];
		local convert2 = env[5];
		return function(part)
			if callback(part) ~= "Instance" then
				return part;
			end;
			local model2, v = convert(part) or part:FindFirstAncestorOfClass("Model"), slot3[part];
			if v == true then
				if callback2(part) then
					return part;
				end;
			end;
			if callback(v) == "Instance" then
				if v.Parent then
					if model2 then
						if v:IsDescendantOf(model2) then
							if callback2(v) then
								return v;
							end;
						end;
					end;
				end;
			end;
			if callback2(part) then
				slot3[part] = true;
				return part;
			end;
			if not(model2) then
				return part;
			end;
			v = convert3(model2:GetDescendants());
			local v2, v3;
			for k, v4 in convert2(env2:Zm(v)) do
				if callback2(v4) then
					model2 = (v4.Position - part.Position).Magnitude;
					if v2 then
						if model2 < v2 then
							v2, v3 = model2, v4;
						else
						end;
					else
						v2, v3 = model2, v4;
					end;
				else
				end;
			end;
			slot3[part] = v3;
			return v3 or part;
		end;
	end

	local function hideAll(arg, env, arg2)
		local theEnabled = env[1];
		local slot2 = env[2];
		local callback = env[3];
		local slot4 = env[4];
		local slot5 = env[5];
		local callback2 = env[6];
		local callback3 = env[7];
		return function()
			if not(theEnabled.enabled) then
				if slot2[5][slot2[4]] then
					for k, v in callback(slot4) do
						v:hideAll();
					end;
					slot2[5][slot2[4]] = false;
				end;
				return;
			end;
			slot2[5][slot2[4]] = true;
			if not slot5[5][slot5[4]] then
				return;
			end;
			local position2, viewportSize = slot5[5][slot5[4]].CFrame.Position, slot5[5][slot5[4]].ViewportSize;
			for k, v in callback(slot4) do
				if k then
					if k.Parent then
						callback3(v, position2, viewportSize);
					else
						callback2(k);
					end;
				else
					callback2(k);
				end;
			end;
		end;
	end

	local function lastGameWrite(arg, arg2, env)
		local theFOVEnabled = env[1];
		local theCamera = env[2];
		local v = env[3];
		local convert = env[4];
		local slot5 = env[5];
		return function(arg3, arg4, base2)
			if arg4 == "FieldOfView" then
				if theFOVEnabled.FOVEnabled then
					if arg3 == theCamera.Camera then
						if not(checkcaller()) then
							if type(base2) == "number" then
								theCamera.Base = base2;
								theCamera.LastGameWrite = v.clock();
								local v2 = convert(base2);
								theCamera.Applied = v2;
								local v3 = slot5[5][slot5[4]];
								return v3(arg3, arg4, v2);
							end;
						end;
					end;
				end;
			end;
			local v2 = slot5[5][slot5[4]];
			return v2(arg3, arg4, base2);
		end;
	end

	local function fn102(env, arg, arg2, arg3)
		local slot1 = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		return function()
			local flag = slot1[5][slot1[4]] and #slot2 < slot3;
			return flag;
		end;
	end

	local function dimSetText(env, arg, arg2, arg3)
		local convert = env[1];
		local table = env[2];
		local getSetting = env[3];
		local theDim = env[4];
		local string = env[5];
		return function(arg4, arg5, arg6, arg7)
			local tbl = {};
			for k, v in convert(arg4) do
				tbl[#tbl + 1] = {k, v};
			end;
			table.sort(tbl, function(arg8, arg9)
				return arg8[2] > arg9[2];
			end);
			arg4 = #arg5;
			for i = 1, arg4, 1 do
				local v, str = tbl[i];
				if i == 1 then
					str = getSetting(theDim.dim, arg6) .. (v and "" or getSetting(theDim.dim, "  none yet"));
					str = if v then str .. "\10" .. string.format("%s  %s", v[1], getSetting(arg7, string.format("%.0f", v[2]))) else str;
				else
					str = v and string.format("%s  %s", v[1], getSetting(arg7, string.format("%.0f", v[2]))) or "";
				end;
				arg5[i]:SetText(str);
			end;
		end;
	end

	local function findFirstChildAllTycoons(arg, env, arg2)
		local convert = env[1];
		local theAllTycoons = env[2];
		return function(object, arg3)
			local str, allTycoons2 = object .. " Giver", theAllTycoons.allTycoons;
			for k, v in convert(allTycoons2(arg3)) do
				object = v:FindFirstChild("PurchasedObjects");
				k = object and (object:FindFirstChild(str, true));
				if k then
					return k, v;
				end;
			end;
		end;
	end

	local function codeBusy(arg, env, arg2, arg3)
		local theCodeBusy = env[1];
		local getSetting = env[2];
		local convert = env[3];
		local theAlive = env[4];
		local theUnloaded = env[5];
		local textLabel = env[6];
		local callback = env[7];
		local slot8 = env[8];
		local convert2 = env[9];
		local getSetting2 = env[10];
		local task = env[11];
		return function(arg4)
			if theCodeBusy.codeBusy then
				return;
			end;
			theCodeBusy.codeBusy = true;
			local PromoService = getSetting("PromoService");
			local redeemPromoCode, n = PromoService and (PromoService:FindFirstChild("RedeemPromoCode")), 0;
			for k, v in convert(arg4) do
				if theAlive.alive then
					if theUnloaded.Unloaded then
						break;
					end;
				else
					break;
				end;
				textLabel:SetText("Codes: " .. v .. " (" .. k .. "/" .. #arg4 .. ")");
				local v2, v3 = callback(redeemPromoCode, function()
					return theAlive.alive;
				end, v);
				PromoService = nil;
				if v2 then
					local flag = slot8[v3] or type(v3) == "string" and v3;
					PromoService = flag or "Invalid";
				else
					PromoService = v2;
				end;
				local v4 = PromoService or (convert2(v3));
				n = if v2 then if v3 == 201 then n + 1 else n else n;
				getSetting2("Codes", v .. ": " .. v4, 3, nil, v2 and v3 == 201 and "success" or nil);
				if k < #arg4 then
					task.wait(3);
				end;
			end;
			textLabel:SetText("Codes: " .. n .. " new / " .. #arg4 .. " tried");
			theCodeBusy.codeBusy = false;
		end;
	end

	local function fn103(arg, arg2, env, arg3, arg4)
		local convert = env[1];
		local convert2 = env[2];
		return function(arg5, arg6)
			local v, v2, v3, v4 = convert(arg5);
			arg5 = v4 * convert2(arg6);
			return arg5 * v2;
		end;
	end

	local function restore(env)
		local callback = env[1];
		local table = env[2];
		local slot3 = env[3];
		local instance = env[4];
		local callback2 = env[5];
		return function(arg, arg2, arg3)
			if arg.enabled[arg2] == arg3 then
				return;
			end;
			arg.enabled[arg2] = arg3;
			local flag = false;
			for k, v in callback(arg.enabled) do
				flag = if v then true else flag;
			end;
			if arg3 then
				if#arg.connections == 0 then
					table.insert(arg.connections, slot3:connect(instance.DescendantAdded, function(arg4)
						arg:track(arg4);
					end));
					table.insert(arg.connections, slot3:connect(instance.DescendantRemoving, function(arg4)
						arg:restore(arg4);
					end));
				end;
				local tycoon2 = instance:FindFirstChild("Tycoon");
				local tycoons2 = tycoon2 and (tycoon2:FindFirstChild("Tycoons"));
				if tycoons2 then
					for k, v in callback2(tycoons2:QueryDescendants("#OwnerOnly, #MeshNet")) do
						arg:track(v);
					end;
				end;
			else
				local tbl = {};
				for k, record in callback(arg.records) do
					if record.kind == arg2 then
						tbl[#tbl + 1] = k;
					end;
				end;
				for k, v in callback2(tbl) do
					arg:restore(v);
				end;
				if not(flag) then
					for k, connection2 in callback2(arg.connections) do
						connection2:Disconnect();
					end;
					table.clear(arg.connections);
				end;
			end;
		end;
	end

	local function baseFOVEnabled(arg, arg2, env, arg3, arg4)
		local theBase = env[1];
		local theFOVEnabled = env[2];
		local callback = env[3];
		local callback2 = env[4];
		return function(base2)
			if type(base2) ~= "number" then
				return;
			end;
			theBase.Base = base2;
			if theFOVEnabled.FOVEnabled then
				callback();
			else
				callback2();
			end;
		end;
	end

	local function flag(arg, arg2, arg3)
		return function(arg4)
			local ok, result = pcall(function()
				local pole = arg4.FlagStand.Pole;
				local y, y2 = pole.FlagBottom.WorldPosition.Y, pole.FlagTop.WorldPosition.Y;
				if y2 <= y then
					return nil;
				end;
				pole = arg4.Flag:GetPivot().Position.Y;
				local v = arg3[1].clamp((pole - y) / (y2 - y), 0, 1);
				return v * 100;
			end);
			if ok then
				return result;
			end;
			return nil;
		end;
	end

	local function fn104(arg, env, arg2)
		local callback = env[1];
		local callback2 = env[2];
		return function()
			local v = callback() or callback2();
			return v;
		end;
	end

	local function wireCopy(env, arg, arg2, arg3)
		local callback = env[1];
		local convert = env[2];
		local slot3 = env[3];
		local theHistory = env[4];
		local convert2 = env[5];
		local table = env[6];
		local slot7 = env[7];
		return function(arg4, arg5)
			if not(callback(arg4, arg5[1])) then
				return;
			end;
			local v = convert(arg5[1]);
			if arg4 == slot3 and type(arg5[6]) == "table" then
				local v2 = theHistory.history[v];
				local tbl, v3 = v2 or {};
				for k, v4 in convert2(tbl) do
					if arg5[6][k] ~= nil then
						if arg5[6][k] ~= v4.original then
							v2 = v3 or table.clone(arg5[6]);
							v2[k] = v4.original;
							v3 = v2;
						else
						end;
					else
					end;
				end;
				if not(v3) then
					return;
				end;
				tbl = table.clone(arg5);
				tbl[6] = v3;
				return tbl;
			elseif arg4 == slot7 then
				if type(arg5[2]) == "table" then
					local v2 = table.clone(arg5);
					v2[2] = theHistory:wireCopy(arg5[2]);
					return v2;
				end;
			end;
		end;
	end

	local function baitCFrame(env, arg, arg2)
		local math = env[1];
		local getSetting = env[2];
		local v = env[3];
		local theLastBait = env[4];
		local vector3 = env[5];
		local vector32 = env[6];
		return function(arg3)
			local v2, v3, v4, v5 = math.max(50, math.floor(getSetting("TKBaitDistance", 350))), math.max(0.05, getSetting("TKBaitCooldown", 0.5)), math.max(0.01, getSetting("TKBaitTime", 0.06)), v.clock();
			local n = v5 - theLastBait.LastBait;
			if n > v3 then
				theLastBait.LastBait = v5;
				theLastBait.BaitCFrame = vector3.new((arg3 or vector32.zero) + vector32.new(math.random(-v2, v2), math.random(-120, 220), math.random(-v2, v2)));
				return nil;
			end;
			if n < v4 then
				if theLastBait.BaitCFrame then
					return theLastBait.BaitCFrame;
				end;
			end;
			return nil;
		end;
	end

	local function fn105(env2, env, arg)
		local slot1 = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		return function()
			local n, v, v2, v3, n2, n3, v4, v5, v6, v7, v8, v9, v10, v11, n4 = 3;
			while true do
				local n5, n6;
				if n <= 5 then
					if n <= 2 then
						if n <= 0 then
							local v12 = v[3];
							n, v = 8, v12;
						elseif n <= 1 then
							local v12 = callback8(v3 + v7[v11], 255);
							v7[v11], v7[v12] = v7[v12], v7[v11];
							local v13;
							v3, n, v13 = callback4(v7[callback8(v7[v11] + v7[v12], 255)], 16), 6, callback8(v11 + 1, 255);
							v11, n4 = v13, v12 + v7[v13];
						else
							local v12 = callback8(n3, 255);
							local v13 = callback8(v3 + v7[v12], 255);
							v7[v12], v7[v13] = v7[v13], v7[v12];
							local v14;
							n3, n, v3, v14 = callback4(v7[callback8(v7[v12] + v7[v13], 255)], 8), 1, v13, callback8(v12 + 1, 255);
							v11 = v14;
						end;
					elseif n <= 3 then
						local v12, v13 = slot1[5][slot1[4]], slot2[5][slot2[4]];
						local n7, v14, v15, n8 = convert2(v12) - v13;
						v14, n5, n6, v15, n8 = slot3[5][slot3[4]], 0, 0, convert(n7), n7 - n7 % 4;
						local n9, n10 = n8 - 1, 4 + 0;
						local n11, tbl = 0 - n10;
						tbl, n = {n9 + 0, n10, n11, nil, v}, 9;
						v, n2, n3, v4, v5, v6, v7, v8, v9 = tbl, 0, 0, v12, v13, n7, v14, v15, n8;
					elseif n <= 4 then
						local n7, n8 = v6 - 1, 1 + 0;
						local n9 = v9 - n8;
						local tbl = {nil, n7 + 0, v, n9, n8};
						n, v = 5, tbl;
					else
						local flag2, flag3, flag4 = v[4], v[5], v[2];
						local n7, flag5 = flag2 + flag3, flag3 <= 0;
						flag2, flag3 = n7 >= flag4, n7 <= flag4;
						flag4 = flag5 and flag2 or not flag5 and flag3;
						v[4] = n7;
						if flag4 then
							n, v2 = 10, n7;
						else
							n = 0;
						end;
					end;
				elseif n <= 8 then
					if n <= 6 then
						local v12 = callback8(n4, 255);
						v7[v11], v7[v12] = v7[v12], v7[v11];
						local v13 = callback6(v2, n2, n3, v3, (callback4(v7[callback8(v7[v11] + v7[v12], 255)], 24)));
						callback3(v8, v10, (callback(callback5(v4, v5 + v10), v13)));
						n, v2, v3, n2, n3 = 9, v11, v12, v11, v12;
					elseif n <= 7 then
						local n7, v12 = 0, callback8(n2 + 1, 255);
						local v13 = callback8(n3 + v7[v12], 255);
						v7[v12], v7[v13] = v7[v13], v7[v12];
						n, v2, v3, n2, n3 = 2, n7, v13, callback4(v7[callback8(v7[v12] + v7[v13], 255)], 0), v12 + 1;
					else
						return v8;
					end;
				elseif n <= 9 then
					local flag2, flag3, flag4 = v[3], v[2], v[1];
					local n7, flag5 = flag2 + flag3, flag3 <= 0;
					flag2, flag3 = n7 >= flag4, n7 <= flag4;
					flag4 = flag5 and flag2 or not flag5 and flag3;
					v[3] = n7;
					if flag4 then
						n, v10 = 7, n7;
					else
						n = 11;
					end;
				elseif n <= 10 then
					n5 = callback8(n2 + 1, 255);
					n6 = callback8(n3 + v7[n5], 255);
					v7[n5], v7[n6] = v7[n6], v7[n5];
					local v12 = v7[callback8(v7[n5] + v7[n6], 255)];
					callback2(v8, v2, (callback(callback7(v4, v5 + v2), v12)));
					n, n2, n3 = 5, n5, n6;
				else
					local v12 = v[5];
					n, v = 4, v12;
				end;
			end;
		end;
	end

	local function subName(arg)
		return function(arg2)
			local name2 = arg2.Name;
			return name2:sub(-6) == " Giver" and name2:sub(1, -7) or name2;
		end;
	end

	local function priorityHighlightColor(env, arg)
		local theAlive = env[1];
		local theSilentCham = env[2];
		local thePriority = env[3];
		local instance = env[4];
		local theFillColor = env[5];
		local thePriorityHighlightColor = env[6];
		local convert = env[7];
		local task = env[8];
		return function()
			while theAlive.alive do
				local silentCham = theSilentCham.SilentCham or theSilentCham.AimbotCham or thePriority.priority;
				local v = silentCham and (instance:FindFirstChild(silentCham));
				silentCham = v and v.Character;
				theFillColor.FillColor = thePriorityHighlightColor.PriorityHighlightColor;
				theFillColor.OutlineColor = thePriorityHighlightColor.PriorityHighlightColor;
				theFillColor.Adornee = silentCham and convert(silentCham) or nil;
				theFillColor.Enabled = silentCham ~= nil;
				task.wait(0.1);
			end;
		end;
	end

	local function characterGetAttribute(arg, arg2, env, arg3, arg4)
		local player = env[1];
		return function()
			local character2 = player.Character;
			if character2 then
				if not(character2.Parent) then
					return false;
				end;
			else
				return false;
			end;
			return character2:GetAttribute("Downed") == true;
		end;
	end

	local function traceback(env)
		local theThreads = env[1];
		local task = env[3];
		local convert = env[2];
		return function(arg, ...)
			local thread2 = coroutine.create(function(...)
				local ok, result = xpcall(arg, debug.traceback, ...);
				theThreads.threads[coroutine.running()] = nil;
				if not(ok) then
					if theThreads.alive then
						warn("[Farming] " .. convert(result));
					end;
				end;
			end);
			theThreads.threads[thread2] = true;
			task.spawn(thread2, ...);
			return thread2;
		end;
	end

	local function skipTeam(arg, arg2, env, arg3, arg4)
		local theUserId = env[1];
		local theSkipTeam = env[2];
		local instance = env[3];
		return function(instance2, setting)
			if instance2.Parent then
				if instance2 == setting.vehicle then
					return false;
				elseif instance2:GetAttribute("Destroyed") then
					return false;
				end;
			else
				return false;
			end;
			setting = instance2:FindFirstChild("Broken");
			if setting then
				if setting:IsA("BoolValue") then
					if setting.Value then
						return false;
					end;
				end;
			end;
			setting = instance2:FindFirstChild("Health");
			if setting then
				if setting:IsA("NumberValue") then
					if setting.Value <= 0 then
						return false;
					end;
				elseif setting:IsA("IntValue") then
					if setting.Value <= 0 then
						return false;
					end;
				end;
			end;
			setting = instance2:GetAttribute("Owner");
			if setting == theUserId.Name then
				return false;
			elseif setting == theUserId.UserId then
				return false;
			end;
			if theSkipTeam.skipTeam then
				if theUserId.Team then
					local attribute = instance2:GetAttribute("Team");
					if attribute == theUserId.Team.Name then
						return false;
					end;
					attribute = type(setting) == "string" and instance:FindFirstChild(setting);
					if attribute then
						if attribute.Team == theUserId.Team then
							return false;
						end;
					end;
				end;
			end;
			return true;
		end;
	end

	local function launchers(env2, arg, env, arg2, arg3, arg4)
		local slot1 = env[1];
		local v = env[2];
		local slot3 = env[3];
		local convert = env[4];
		local theLaunchers = env[5];
		return function(arg5, arg6)
			if arg5 then
			elseif arg6 then
			elseif slot1[5][slot1[4]] then
				if v.clock() - slot3[5][slot3[4]] < 1 then
					local weapon2 = slot1[5][slot1[4]].weapon;
					if weapon2 then
						if weapon2.Parent then
							local v2 = slot1[5][slot1[4]];
							return v2;
						end;
					end;
					slot1[5][slot1[4]] = nil;
				end;
			end;
			arg5 = convert2(theLaunchers.Launchers(arg6));
			local v2, v3;
			for k, v4 in convert(env2:Zm(arg5)) do
				v2, v3 = v2 or v4, v3 or (if theLaunchers.Ready(v4) then v4 else v3);
			end;
			v2 = v3 or v2;
			if not(arg6) then
				slot1[5][slot1[4]], slot3[5][slot3[4]] = v2, v.clock();
			end;
			return v2;
		end;
	end

	local function fn106(arg, arg2, env, arg3)
		local theMouseHeld = env[1];
		return function()
			theMouseHeld.mouseHeld = false;
		end;
	end

	local function currentGun(arg, env)
		local callback = env[1];
		local math = env[2];
		local convert = env[3];
		local convert2 = env[4];
		local callback2 = env[5];
		return function()
			local v = callback();
			if not(v) then
				return nil;
			end;
			local value2, tbl, tbl2, n, v2, v3, v4 = rawget(v, "currentGun"), rawget(v, "activeGuns") or {}, rawget(v, "allSettings") or {}, -math.huge;
			for k, v5 in convert(tbl2) do
				if convert2(k) == "Instance" then
					if k.Parent then
						if tbl[k] ~= false then
							local v6, v7 = callback2(k, v5, value2);
							if v6 then
								if v6 > n then
									n, v2, v3, v4 = v6, k, v5, v7;
								else
								end;
							else
							end;
						else
						end;
					else
					end;
				else
				end;
			end;
			if not(v2) then
				return nil;
			end;
			return {controller = v, vehicle = rawget(v, "vehicle"), gun = v2, settings = v3, smoke = v4};
		end;
	end

	local function fn107(env)
		local slot1 = env[1];
		return function(arg)
			local flag2 = slot1[arg] and slot1[arg].Value == true;
			return flag2;
		end;
	end
end

do
	local function activatedFire(env2, arg, arg2, env, arg3)
		local callback = env[1];
		local callback2 = env[2];
		local convert = env[3];
		return function()
			local v = callback();
			if v then
				if pcall(function()
					v:FireServer();
				end) then
					return true;
				end;
			end;
			local v2 = callback2();
			if not v2 then
				return false;
			end;
			local flag2 = false;
			pcall(function()
				local v3 = convert2(getconnections(v2.Activated));
				for k, v4 in convert(env2:Zm(v3)) do
					v4:Fire();
					flag2 = true;
				end;
			end);
			if not flag2 then
				flag2 = pcall(function()
					firesignal(v2.Activated);
				end);
			else
			end;
			return flag2;
		end;
	end

	local function fn108(arg, arg2, env, arg3)
		local convert = env[1];
		return function(arg4)
			convert(arg4);
		end;
	end

	local function dryFor(env)
		local instance = env[1];
		local theTeam = env[2];
		local theVictimSpot = env[3];
		local callback = env[6];
		local callback2 = env[7];
		local slot8 = env[8];
		local callback3 = env[9];
		local vector3 = env[10];
		local math = env[11];
		local callback4 = env[12];
		local getSetting = env[13];
		local task = env[14];
		local callback5 = env[15];
		local callback6 = env[16];
		local callback7 = env[17];
		local convert3 = env[18];
		local convert4 = env[19];
		local callback8 = env[20];
		local convert5 = env[21];
		local convert6 = env[22];
		local convert7 = env[23];
		local callback9 = env[24];
		local theBoat = env[25];
		local callback10 = env[26];
		local callback11 = env[27];
		local convert8 = env[28];
		local convert = env[4];
		local convert2 = env[5];
		return function(victimSpot2, arg)
			local flag2 = instance:FindFirstChild(arg);
			if flag2 then
				if flag2.Team ~= nil then
					if flag2.Team == theTeam.Team then
						return "the helper is on your team";
					end;
				end;
			end;
			local function fn109()
				if theVictimSpot.victimSpot then
					convert({role = "quest", partner = arg, task = "victim", stand = convert2(theVictimSpot.victimSpot)});
				end;
			end;
			fn109();
			local character2 = flag2 and flag2.Character;
			local upperTorso, humanoid2 = character2 and (character2:FindFirstChild("UpperTorso") or character2:FindFirstChild("HumanoidRootPart")), character2 and (character2:FindFirstChildOfClass("Humanoid"));
			flag2 = upperTorso and humanoid2 and humanoid2.Health > 0 and not character2:GetAttribute("Downed") and not character2:FindFirstChildOfClass("ForceField");
			if victimSpot2.weapon == "rpg" then
				callback();
				theVictimSpot.victimSpot = callback2(slot8, callback3()) + vector3.new(0, 3, 0);
				fn109();
				local n = theVictimSpot.victimSpot + vector3.new(0, 1, math.max(55, victimSpot2.range or 0));
				callback4(n, theVictimSpot.victimSpot);
				if if flag2 then (upperTorso.Position - theVictimSpot.victimSpot).Magnitude > 15 else not flag2 then
					getSetting("Waiting for the helper in the field");
					task.wait(0.2);
					return;
				end;
				local v = callback5();
				if not(v) then
					return "needs an RPG Giver in your base";
				end;
				callback4(n, theVictimSpot.victimSpot);
				getSetting("Rocketing " .. arg .. " (" .. math.floor(humanoid2.Health) .. " HP)");
				callback6(character2, v);
				task.wait(0.35);
				return;
			end;
			local v, v2 = callback7(victimSpot2.from, nil, victimSpot2.mount);
			if not(v) then
				return v2;
			end;
			convert3(v);
			v2 = convert4(v);
			if not v2 then
				getSetting("Finding the vehicle's gun");
				task.wait(0.5);
				return;
			end;
			local v3, v4, v5 = callback8(v, v2);
			if not(v4) then
				getSetting("Finding the gun's muzzle");
				task.wait(0.5);
				return;
			end;
			character2 = victimSpot2.range or 45;
			victimSpot2 = convert5(v) and convert6(character2) + vector3.new(0, 3, 0) or v4.Position + v4.CFrame.LookVector * character2 - vector3.new(0, 1, 0);
			if convert7(v) then
				if theVictimSpot.dryFor ~= v then
					theVictimSpot.dryFor, theVictimSpot.drySpot = v, callback9(v, v4, character2);
				end;
				local drySpot = v.Parent.Name == theBoat.Boat.space and theVictimSpot.drySpot;
				if v.Parent.Name == theBoat.Boat.space then
					if not(drySpot) then
						return "no dry land in the boat's arc";
					end;
				end;
				victimSpot2 = (drySpot or callback10(v, v4, character2)) + vector3.new(0, 3, 0);
			else
			end;
			if theVictimSpot.victimSpot then
				if (theVictimSpot.victimSpot - victimSpot2).Magnitude > 8 then
					theVictimSpot.victimSpot = victimSpot2;
				end;
			else
				theVictimSpot.victimSpot = victimSpot2;
			end;
			fn109();
			if if flag2 then (upperTorso.Position - theVictimSpot.victimSpot).Magnitude > 15 else not flag2 then
				getSetting("Waiting for the helper on the gun line");
				task.wait(0.2);
				return;
			end;
			flag2 = callback11(v, v2, v4, v5, upperTorso.Position, upperTorso);
			if not flag2 then
				return "the current gun has no settings";
			end;
			getSetting(("Firing %s at %s from %d studs (%d HP)"):format(v5.Name, arg, math.floor((upperTorso.Position - v4.Position).Magnitude), math.floor(humanoid2.Health)));
			task.wait(math.max(60 / (convert8(flag2.FireRate) or 600), 0.03));
		end;
	end

	local function lastSkip(env)
		local v = env[1];
		local theLastSkip = env[2];
		local instance = env[3];
		return function()
			if v.clock() - (theLastSkip.lastSkip or 0) < 0.5 then
				return;
			end;
			theLastSkip.lastSkip = v.clock();
			local remotes = instance:FindFirstChild("Remotes");
			local killCamSkipEvent2 = remotes and (remotes:FindFirstChild("KillCamSkipEvent"));
			if killCamSkipEvent2 then
				pcall(killCamSkipEvent2.FireServer, killCamSkipEvent2);
			end;
		end;
	end

	local function sin(arg, arg2, env, arg3, arg4, arg5)
		local math = env[1];
		return function(arg6, arg7, arg8, arg9, arg10, arg11)
			local n, n2, n3, n4, n5, n6, flag2 = 0.02, arg7 * math.cos(arg6), arg7 * math.sin(arg6), 0, 0, 0, false;
			for i = 1, 6000, 1 do
				if arg9 > 0 then
					i = math.sqrt(n2 * n2 + n3 * n3);
					if i > 1.0E-6 then
						if i < arg10 then
							arg7 = math.min(i + arg9 * n, arg10) / i;
							local n7, n8 = n2 * arg7, n3 * arg7;
							n2, n3 = n7, n8;
						else
						end;
					else
					end;
				else
				end;
				n3 -= arg8 * n;
				i, arg6 = n4 + n2 * n, n5 + n3 * n;
				n6 += n;
				flag2 = if n3 < 0 then true else flag2;
				if flag2 then
					if arg6 <= arg11 then
						local n7 = (n5 - arg11) / math.max(n5 - arg6, 1.0E-6);
						return n4 + (i - n4) * n7, n6 - n + n * n7;
					end;
				end;
				if n6 > 120 then
					return nil;
				end;
				n4, n5 = i, arg6;
			end;
			return nil;
		end;
	end

	local function dirtyIsA(arg, arg2, env, arg3)
		local convert = env[1];
		local theDirty = env[2];
		return function(object)
			if object:IsA("Backpack") then
				convert(object);
				theDirty.dirty = true;
			end;
		end;
	end

	local function teamGetAttribute(arg, env, arg2, arg3)
		local theTeam = env[1];
		return function(arg4)
			local name2, attribute = theTeam.Team and theTeam.Team.Name, arg4:GetAttribute("Team");
			return name2 and attribute and name2 == attribute;
		end;
	end

	local function pickupPrompt(env2, arg, env)
		local slot1 = env[1];
		local callback = env[2];
		local convert = env[3];
		local theModels = env[4];
		local convert2 = env[5];
		local callback2 = env[6];
		return function(arg2, arg3)
			local type_, v, v2 = slot1[arg3].type, callback();
			if not(v2) then
				return nil;
			end;
			arg3 = convert3(theModels.models(type_));
			local v3, v4;
			for k, v5 in convert(env2:Zm(arg3)) do
				k = theModels.pickupPrompt(v5);
				local v6 = k and convert2(k.Parent);
				if v6 then
					if k then
						if k.Enabled then
							if callback2(v5, type_) then
							else
								local magnitude2 = (v2.Position - v6).Magnitude;
								if v3 then
									if magnitude2 < v3 then
										v3, v4 = magnitude2, v5;
									else
									end;
								else
									v3, v4 = magnitude2, v5;
								end;
							end;
						else
						end;
					else
					end;
				else
				end;
			end;
			return v4, v3;
		end;
	end

	local function disabled(arg, arg2, env, arg3)
		local theAntiAFK = env[1];
		local instance = env[2];
		return function()
			if theAntiAFK.AntiAFK then
				if not(theAntiAFK.AntiAFK.Value) then
					pcall(function()
						theAntiAFK.AntiAFK:SetValue(true);
					end);
				end;
			end;
			local playerScripts = instance:FindFirstChild("PlayerScripts");
			local afkDetection = playerScripts and (playerScripts:FindFirstChild("AFKDetection"));
			if afkDetection and not afkDetection.Disabled then
				pcall(function()
					afkDetection.Disabled = true;
				end);
			end;
		end;
	end

	local function getLiveResearching()
		return function(arg)
			local ok, result = pcall(function()
				return arg.controller:_getLiveResearching();
			end);
			return ok and type(result) == "table" and result or {};
		end;
	end

	local function nameFindFirstAncestorOfClass(arg, env)
		local callback = env[1];
		return function(arg2, arg3)
			if callback(arg2) ~= "Instance" then
				return nil;
			end;
			local name2;
			if callback(arg3) == "Instance" then
				name2 = arg3.Name;
			else
				local model2 = arg2:FindFirstAncestorOfClass("Model");
				name2 = model2 and model2.Name;
			end;
			if not(name2) then
				return nil;
			end;
			return name2 .. arg2.Name;
		end;
	end

	local function isAModel(arg, env)
		local task = env[1];
		local callback = env[2];
		local slot3 = env[3];
		return function(object)
			if object:IsA("Model") then
				task.wait(0.05);
				callback(object, slot3);
			end;
		end;
	end

	local function findFirstChildOperations(arg, env, arg2)
		local instance = env[1];
		local instance2 = env[2];
		return function(arg3, arg4)
			local gameSystems = instance:FindFirstChild("Game Systems");
			local operations2 = gameSystems and (gameSystems:FindFirstChild("Operations"));
			gameSystems = operations2 and operations2:FindFirstChild(arg3.id);
			operations2 = gameSystems and (gameSystems:FindFirstChild(arg4));
			if operations2 then
				return operations2;
			end;
			operations2 = instance2:FindFirstChild("Operations");
			gameSystems = operations2 and operations2:FindFirstChild(arg3.id);
			return gameSystems and (gameSystems:FindFirstChild(arg4));
		end;
	end

	local function waitForChildPackages(env2, env, arg, arg2)
		local convert = env[1];
		local instance = env[2];
		return function()
			local v = convert2(instance:WaitForChild("Packages", 5):WaitForChild("Knit", 5));
			return convert(env2:Zm(v));
		end;
	end

	local function collectibleTypes(env, arg)
		local callback = env[1];
		local callback2 = env[2];
		local convert = env[3];
		local slot4 = env[4];
		local slot5 = env[5];
		local v = env[6];
		local theFailures = env[7];
		local convert2 = env[8];
		local getSetting = env[9];
		local convert3 = env[10];
		return function(arg2)
			local v2, v3, v4 = callback(), callback2();
			if v2 then
				if not(v4) then
					return nil;
				end;
			else
				return nil;
			end;
			local v5, v6;
			for k, v7 in convert(slot4) do
				if k.Parent then
					if k:IsDescendantOf(slot5) then
						if k:GetAttribute("Disabled") then
						else
							if k:GetAttribute("IsUsed") then
							else
								if v.clock() >= (theFailures.failures[k] or 0) then
									local attribute, flag2 = k:GetAttribute("CollectibleTypes"), false;
									if type(attribute) == "string" then
										for match in attribute:gmatch("[^,]+") do
											flag2 = if match:match("^%s*(.-)%s*$") == arg2 then true else flag2;
										end;
									else
									end;
									local v8, n, flag3 = k:IsDescendantOf(v2), convert2(k:GetAttribute("DepositHandlerId") or ""), v7 == "CollectibleStore";
									attribute = n:lower():find("factory", 1, true) ~= nil;
									local flag4 = (if flag3 then getSetting("AllowWarehouseStore") else not flag3) and (if attribute then getSetting("AllowFactoryDeposit") else not attribute);
									local MunitionSellForCash = flag4 and (arg2 ~= "MunitionBackpack" or n == "Munitions" or getSetting("MunitionSellForCash", false));
									flag4 = flag2 and MunitionSellForCash and (v8 or not k:GetAttribute("TycoonOwned"));
									if flag4 then
										local v9, attribute2, depositPrompt = convert3(k), k:GetAttribute("ActionType"), k:FindFirstChild("DepositPrompt");
										if v9 and (attribute2 == "Touch" or depositPrompt and depositPrompt.Parent) then
											local n2, n3 = v8 and 0 or 100000, flag3 and 20000 or attribute and 10000;
											n = n2 + (n3 or 0) + (v4.Position - v9).Magnitude;
											if if v5 then n < v5 else not v5 then
												n2 = {inst = k, prompt = depositPrompt, position = v9, action = attribute2, storage = flag3, factory = attribute};
												v5, v6 = n, n2;
											else
											end;
										else
										end;
									else
									end;
								else
								end;
							end;
						end;
					else
					end;
				else
				end;
			end;
			return v6;
		end;
	end

	local function fn109(env, arg)
		local slot1 = env[1];
		return function(arg2, arg3)
			local v = slot1[arg2];
			if v == nil then
				return arg3;
			elseif v.Value == nil then
				return arg3;
			end;
			return v.Value;
		end;
	end

	local function carryEvidence(env, arg)
		local theInventory = env[1];
		local callback = env[2];
		local convert = env[3];
		local convert2 = env[4];
		local slot5 = env[5];
		local theUserId = env[6];
		local convert3 = env[7];
		local convert4 = env[8];
		local theCarryEvidence = env[9];
		local v = env[10];
		return function(arg2)
			local v2, v3, v4 = theInventory.inventory(arg2), callback();
			if type(v2) == "table" and v4 then
				for k, v5 in convert(v2) do
					k = type(v5) == "table" and v5.Instance;
					if convert2(k) == "Instance" then
						if k:IsDescendantOf(slot5) then
							if k:GetAttribute("Claimed") == true then
								local attribute = k:GetAttribute("LastClaimedPlayer");
								local flag2 = attribute == nil or attribute == theUserId.Name or attribute == theUserId.UserId or attribute == convert3(theUserId.UserId);
								if arg2 == "Drone" then
									if flag2 then
										return k;
									end;
								end;
								local v6, v7 = convert4(k), theCarryEvidence.carryEvidence[v5];
								if flag2 then
									if v6 then
										if (v6 - v4.Position).Magnitude <= 16 then
											local carryEvidence2, tbl = theCarryEvidence.carryEvidence, {character = v3};
											tbl.seen, carryEvidence2[v5] = v.clock(), tbl;
											return k;
										end;
									end;
								end;
								if flag2 then
									if v6 then
										if v7 then
											if v7.character == v3 then
												if v.clock() - v7.seen <= 0.75 then
													return k;
												end;
											end;
										end;
									end;
								end;
							end;
						end;
					end;
					if type(v5) == "table" then
						theCarryEvidence.carryEvidence[v5] = nil;
					end;
				end;
			end;
			v2 = theCarryEvidence.carryOwner[arg2];
			theCarryEvidence.carryOwner[arg2] = nil;
			if v2 then
				theCarryEvidence.carryRetryAt[v2] = nil;
			end;
			return nil;
		end;
	end

	local function cameraInit(arg, env, arg2, arg3)
		local callback = env[1];
		local theVoided = env[2];
		local table = env[3];
		local slot4 = env[4];
		local getSetting = env[5];
		local task = env[6];
		local slot7 = env[7];
		local callback2 = env[8];
		return function()
			callback();
			theVoided.Voided = false;
			theVoided.HardVoided = false;
			theVoided.Strafing = false;
			theVoided.SavedCFrame = nil;
			theVoided.SavedVelocity = nil;
			theVoided.HoldCFrame = nil;
			theVoided.OriginCFrame = nil;
			theVoided.RandomCFrame = nil;
			theVoided.BaitCFrame = nil;
			theVoided.CameraInit = false;
			theVoided.Streaming = false;
			theVoided.StreamRound = 0;
			theVoided.StreamOrigin = nil;
			theVoided.StreamPlace = nil;
			theVoided.StreamHold = nil;
			theVoided.StreamBusy = false;
			table.clear(slot4);
			local TKPlayerSpectate = theVoided.Target and (getSetting("TKPlayerSpectate", false) or theVoided.Enabled and getSetting("TKSpectate", true));
			if TKPlayerSpectate then
				task.delay(0.6, function()
					local TKPlayerSpectate2 = theVoided.Target and not theVoided.CameraBound and (getSetting("TKPlayerSpectate", false) or theVoided.Enabled and getSetting("TKSpectate", true));
					if TKPlayerSpectate2 then
						local target2 = theVoided.Target;
						if not(slot7:isPlayerLoading(target2)) then
							callback2();
						end;
					end;
				end);
			end;
		end;
	end

	local function fn110(arg, env)
		local v = env[1];
		local table = env[2];
		return function(arg2, arg3)
			local v2 = v.clock();
			arg2[#arg2 + 1] = {v2, arg3};
			while arg2[1] and v2 - arg2[1][1] > 10 do
				table.remove(arg2, 1);
			end;
		end;
	end

	local function tKProtection(env, arg, arg2)
		local theTKProtection = env[1];
		return function(arg3)
			local value2 = theTKProtection.TKProtection and theTKProtection.TKProtection.Value;
			if type(value2) ~= "table" then
				return false;
			end;
			return value2[arg3] == true;
		end;
	end

	local function left(env)
		local callback = env[1];
		local theHeartbeat = env[2];
		return function(arg, object, arg2)
			local v, v2 = callback();
			if v2 then
				if object then
					if object:IsA("BasePart") then
						if object.CanTouch then
							if type(firetouchinterest) == "function" then
								local leftFoot = arg2 and (v:FindFirstChild("LeftFoot") or v:FindFirstChild("Left Leg")) or nil;
								if leftFoot then
									if leftFoot:IsA("BasePart") then
										if leftFoot ~= v2 then
											pcall(firetouchinterest, leftFoot, object, 0);
										end;
									end;
								end;
								pcall(firetouchinterest, v2, object, 0);
								if arg2 then
									theHeartbeat.Heartbeat:Wait();
								end;
								if leftFoot then
									if leftFoot:IsA("BasePart") then
										if leftFoot ~= v2 then
											pcall(firetouchinterest, leftFoot, object, 1);
										end;
									end;
								end;
								pcall(firetouchinterest, v2, object, 1);
							end;
						end;
					end;
				end;
			end;
		end;
	end

	local function include(arg, arg2, env, arg3)
		local callback = env[1];
		local theDescribe = env[2];
		local vector3 = env[3];
		local slot4 = env[4];
		return function(instance, arg4)
			local v, unit2 = callback();
			local v2 = unit2 and arg4 and theDescribe.Describe(arg4, arg4, true);
			if not(v2) then
				return false;
			end;
			if not(theDescribe.Ready(v2)) then
				if not(theDescribe.ReloadNow(v2)) then
					return false;
				end;
			end;
			arg4 = instance:FindFirstChildOfClass("Humanoid") and (instance:FindFirstChild("HumanoidRootPart") or instance.PrimaryPart);
			if arg4 then
				local launch2 = theDescribe.Launch;
				return launch2(v2, arg4);
			end;
			arg4 = RaycastParams.new();
			arg4.FilterType = Enum.RaycastFilterType.Include;
			arg4.FilterDescendantsInstances = {instance};
			local n = unit2.Position + vector3.new(0, 1.5, 0);
			unit2 = (instance:GetPivot().Position - n).Unit;
			instance = slot4:Raycast(n, unit2 * 600, arg4);
			if not instance then
				return false;
			end;
			unit2 = theDescribe.Launch;
			return unit2(v2, instance.Instance, instance.Position);
		end;
	end

	local function fn111()
		return function()
			return type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function";
		end;
	end

	local function rocketName(arg, arg2, arg3, env)
		local callback = env[1];
		local convert = env[2];
		local callback2 = env[3];
		return function(instance, arg4, arg5)
			local v = callback();
			if not(v) then
				return nil;
			end;
			if instance:IsA("Tool") then
				local rpgRocket = v:FindFirstChild(instance.Name .. " Rocket");
				if rpgRocket then
					return rpgRocket.Name, false;
				end;
				rpgRocket = v:FindFirstChild(instance.Name .. " G-Rocket");
				if rpgRocket then
					rpgRocket = if rpgRocket:IsA("ObjectValue") then rpgRocket.Value else rpgRocket;
					if convert(rpgRocket) == "Instance" then
						return rpgRocket.Name, true;
					end;
				end;
				rpgRocket = v:FindFirstChild("RPG Rocket");
				return rpgRocket and rpgRocket.Name, false;
			end;
			if not(arg4) then
				return nil;
			end;
			local flag2 = instance:FindFirstChild("Seeker") ~= nil;
			local str = flag2 and "G-Rocket" or "Rocket";
			local str2 = type(arg5.RocketName) == "string" and arg4.Name .. " " .. arg5.RocketName .. " " .. str;
			arg5 = str2 and v:FindFirstChild(str2) or v:FindFirstChild(arg4.Name .. " " .. str) or v:FindFirstChild(arg4.Name .. " " .. str .. " H");
			return callback2(arg5, instance), flag2;
		end;
	end

	local function airborne(env2, arg, arg2, env, arg3)
		local theTargets = env[1];
		local instance = env[2];
		local callback = env[3];
		local theFilterDescendantsInstances = env[4];
		local vector3 = env[5];
		local math = env[6];
		local table = env[7];
		local convert = env[8];
		local convert2 = env[9];
		return function()
			theTargets.targets = {};
			local tbl, gameSystems, tbl2, tbl3, tbl4 = {}, instance:FindFirstChild("Game Systems"), {}, {"Plane Workspace", theTargets.planes}, {"Helicopter Workspace", theTargets.helis};
			env2:Wm(tbl2, 0, tbl3, tbl4);
			for k, v in callback(tbl2) do
				tbl3 = gameSystems and v[2] and gameSystems:FindFirstChild(v[1]);
				if tbl3 then
					v = convert3(tbl3:GetChildren());
					for k2, v2 in callback(env2:Zm(v)) do
						if v2:IsA("Model") then
							tbl4 = v2.PrimaryPart or v2:FindFirstChild("MainPart") or v2:FindFirstChild("RootPart");
							if tbl4 then
								if tbl4:IsA("BasePart") then
									k2 = true;
									if theTargets.airborne then
										theFilterDescendantsInstances.FilterDescendantsInstances = {v2};
										k = instance:Raycast(tbl4.Position, vector3.new(0, -math.max(12, tbl4.Size.Y * 0.5 + 5), 0), theFilterDescendantsInstances);
										k2 = k == nil;
									else
									end;
									tbl[v2] = true;
									table.insert(theTargets.targets, {model = v2, root = tbl4, airborne = k2});
								end;
							end;
						end;
					end;
				end;
			end;
			tbl3 = theTargets.objects;
			for k in convert(tbl3) do
				if not(tbl[k]) then
					convert2(k);
				end;
			end;
		end;
	end

	local function mgSuppressedActiveGuns()
		return function(arg, arg2)
			local v = arg.mgSuppressed[arg2];
			if not(v) then
				return;
			end;
			arg.mgSuppressed[arg2] = nil;
			arg = v.controller.activeGuns;
			if arg then
				if arg[arg2] == false then
					arg[arg2] = v.previous;
				end;
			end;
		end;
	end

	local function alignTarget(arg, env, arg2)
		local callback = env[1];
		local theSide = env[2];
		local ctx = env[3];
		local theAlignTarget = env[4];
		local math = env[5];
		local v = env[6];
		local theHeartbeat = env[7];
		return function(object, arg3, value, arg4)
			local tbl = arg4 or {};
			local v2, v3, promptConnection2 = callback();
			if not v2 or not object then
				return false;
			elseif not(object.Parent) then
				return false;
			end;
			local side = arg3 or theSide.side;
			local generation2 = ctx.generation;
			local ok = ctx.diagnostics.jobs[side or "cash"];
			if (if ok then not ok.target else not ok) or not ok.target.Parent then
				ctx:diagnosticTarget(side, object.Parent, "Interaction");
			end;
			local function fn112()
				local alignTarget2, parent2, v4 = theAlignTarget.alignTarget, object.Parent, math.min(2, object.MaxActivationDistance * 0.5);
				return alignTarget2(parent2, side, v2, generation2, v4, tbl.shouldRun);
			end;
			if value and (value()) then
				return true;
			end;
			if object.Enabled then
				if not(fn112()) then
					return false;
				end;
			else
				return false;
			end;
			promptConnection2:UnequipTools();
			local flag2, flag3 = false, false;
			promptConnection2 = ctx:connect(object.Triggered, function()
				flag2 = true;
			end);
			ctx.promptConnection = promptConnection2;
			ctx.prompt = object;
			ok = pcall(function()
				object:InputHoldBegin();
				local n = v.clock() + math.max(object.HoldDuration, 0.05) + 0.35;
				local n2 = n + (value and (tbl.confirmTimeout or 3) or 0);
				while true do
					if value then
						if value() then
							return;
						elseif not(value) then
							if flag2 then
								return;
							end;
						end;
					elseif not(value) then
						if flag2 then
							return;
						end;
					end;
					if not(fn112()) then
						return;
					end;
					if not(object.Parent) then
						return;
					end;
					if object.Enabled then
						if not(flag2) then
							if not(flag3) then
								if v.clock() >= n then
									if type(fireproximityprompt) == "function" then
										flag3 = true;
										fireproximityprompt(object);
									end;
								end;
							end;
						end;
					end;
					theHeartbeat.Heartbeat:Wait();
					local v4 = v.clock();
					if v4 >= n2 then
						break;
					end;
				end;
			end);
			promptConnection2:Disconnect();
			if ctx.promptConnection == promptConnection2 then
				ctx.promptConnection = nil;
			end;
			pcall(function()
				object:InputHoldEnd();
			end);
			if ctx.prompt == object then
				ctx.prompt = nil;
			end;
			promptConnection2 = ok and ctx:valid(side, v2, generation2) and (value and value() == true or not value and flag2);
			return promptConnection2;
		end;
	end

	local function operationService(env)
		local slot1 = env[1];
		local instance = env[2];
		local convert = env[3];
		return function()
			if slot1[5][slot1[4]] then
				local v = slot1[5][slot1[4]];
				return v;
			end;
			local ok, result = pcall(function()
				local getService2 = convert(instance:WaitForChild("Packages", 5):WaitForChild("Knit", 5)).GetService;
				return getService2("OperationService");
			end);
			if ok then
				slot1[5][slot1[4]] = result;
			end;
			result = slot1[5][slot1[4]];
			return result;
		end;
	end

	local function canStart()
		return function(arg, arg2)
			arg:Enqueue(arg2);
			return arg:CanStart(arg2);
		end;
	end

	local function vehicleFlyEnabled(env)
		local callback = env[1];
		local slot2 = env[2];
		local theVehicleFlyEnabled = env[3];
		local slot4 = env[4];
		local theFly = env[5];
		local slot6 = env[6];
		local slot7 = env[7];
		local theHeartbeat = env[8];
		local slot9 = env[9];
		local slot10 = env[10];
		local callback2 = env[11];
		local slot12 = env[12];
		local vector3 = env[13];
		local slot14 = env[14];
		local theCurrentCamera = env[15];
		local math = env[16];
		local theFlySpeed = env[17];
		return function()
			local v, v2, v3 = callback();
			if v2 then
				if not(v3) then
					return;
				end;
			else
				return;
			end;
			if slot2[5][slot2[4]] then
				if theVehicleFlyEnabled.VehicleFlyEnabled then
					theVehicleFlyEnabled.VehicleFlyEnabled:SetValue(false);
				end;
			end;
			slot4[5][slot4[4]] = true;
			theFly.fly = true;
			if slot6[5][slot6[4]] then
				slot6[5][slot6[4]]:Disconnect();
			end;
			slot6[5][slot6[4]] = slot7:connect(theHeartbeat.Heartbeat, function(arg)
				if not slot4[5][slot4[4]] then
					return;
				end;
				local v4, currentCamera2 = slot9[5][slot9[4]], slot10[5][slot10[4]];
				if v4 then
					if v4.Parent then
						if currentCamera2 then
							if currentCamera2.Health <= 0 then
								callback2();
								return;
							end;
						else
							callback2();
							return;
						end;
					else
						callback2();
						return;
					end;
				else
					callback2();
					return;
				end;
				arg = if arg > 0.03333333333333333 then 0.03333333333333333 else arg;
				local moveDirection = currentCamera2.MoveDirection;
				v4.Velocity = slot12;
				v4.AssemblyAngularVelocity = vector3.zero;
				currentCamera2 = theCurrentCamera.CurrentCamera;
				local y, v5, v6, n, v7 = currentCamera2 and currentCamera2.CFrame.LookVector.Y or 0, slot14:IsKeyDown(Enum.KeyCode.Space), slot14:IsKeyDown(Enum.KeyCode.LeftControl), slot14:IsKeyDown(Enum.KeyCode.S), slot14:IsKeyDown(Enum.KeyCode.W);
				currentCamera2 = nil;
				if v5 then
					currentCamera2 = 1;
				else
					if v6 then
						currentCamera2 = -1;
					else
						local n2 = n and -y or v7 and y or 0;
						currentCamera2 = n2 * math.clamp(moveDirection.Magnitude, 0, 1);
					end;
				end;
				n = theFlySpeed.FlySpeed.Value or 1500;
				n = if slot14:IsKeyDown(Enum.KeyCode.LeftShift) then n * 3 else n;
				n = if slot14:IsKeyDown(Enum.KeyCode.LeftAlt) then n * 0.25 else n;
				if v4.AssemblyLinearVelocity.Magnitude > n * 1.5 then
					v4.AssemblyLinearVelocity = slot12;
				end;
				v4.CFrame = v4.CFrame + vector3.new(moveDirection.X, currentCamera2, moveDirection.Z) * arg * n;
			end);
		end;
	end

	local function getAttributeHelicopter(arg)
		return function(arg2)
			return arg2:GetAttribute("Helicopter") == true;
		end;
	end

	local function options(arg, arg2)
		return function(arg3)
			if type(arg3) ~= "table" then
				return {};
			end;
			if type(arg3.Values) == "table" then
				return arg3.Values;
			end;
			if type(arg3.Options) == "table" then
				return arg3.Options;
			end;
			return {};
		end;
	end

	local function jump(arg, env, arg2, arg3)
		local callback = env[1];
		local task = env[2];
		return function()
			local v, v2, v3 = callback();
			if v3 then
				if v3.SeatPart then
					v3.Sit = false;
					v3.Jump = true;
					task.wait(0.6);
				end;
			end;
		end;
	end

	local function resource(env, arg)
		local convert = env[1];
		local callback = env[2];
		local convert2 = env[3];
		return function(arg2, arg3, arg4)
			local v = convert(arg2);
			if arg4 then
				local tbl = {};
				for k, v2 in callback(v) do
					if v2.name == arg4 then
						tbl[1] = v2;
					end;
				end;
				if#tbl == 0 then
					return nil, "does not own a " .. arg4;
				end;
				v = tbl;
			else
			end;
			if#v == 0 then
				return nil, "owns no " .. arg2;
			end;
			arg4 = nil;
			for k, v2 in callback(v) do
				if v2.cost <= 0 then
					k = if arg4 then if arg3 then v2 else arg4 else v2;
					if not(arg3) then
						arg4 = k;
						break;
					end;
					arg4 = k;
				else
					if convert2(v2.resource) >= v2.cost then
						local v3 = if arg4 then if arg3 then v2 else arg4 else v2;
						if not(arg3) then
							arg4 = v3;
							break;
						end;
						arg4 = v3;
					else
					end;
				end;
			end;
			if not arg4 then
				return nil, "not enough Parts for a " .. arg2;
			end;
			return arg4;
		end;
	end

	local function runningThreads(arg, env, arg2, arg3)
		local theThreads = env[1];
		local task = env[2];
		return function(arg4)
			theThreads.threads[coroutine.running()] = true;
			local wait = task.wait;
			return wait(arg4);
		end;
	end

	local function rockets(arg, arg2, env)
		local instance = env[1];
		return function()
			local rocketSystem = instance:FindFirstChild("RocketSystem");
			return rocketSystem and (rocketSystem:FindFirstChild("Rockets"));
		end;
	end

	local function fn112(env, arg, arg2)
		local callback = env[1];
		return function(arg3)
			callback(arg3, true);
		end;
	end

	local function captureController(arg, arg2, arg3, arg4, arg5, arg6, arg7)
		return function()
			pcall(function()
				arg4[1]:CaptureController();
				arg4[1]:ClickButton2(arg4[2].new());
			end);
		end;
	end

	local function repaint(arg, arg2, env, arg3, arg4)
		local getSetting = env[1];
		local textLabel = env[2];
		return function(ctx)
			if not(ctx.alive) then
				return;
			end;
			local v, SK_Enable = ctx:applyAll(), getSetting("SK_Enable");
			if SK_Enable then
				ctx:repaint();
			elseif ctx.wasEnabled then
				ctx:repaint();
			end;
			ctx.wasEnabled = SK_Enable;
			textLabel:SetText(ctx:describe(v));
		end;
	end

	local function getServerTimeNow(arg, env, arg2, arg3, arg4)
		local callback = env[1];
		local callback2 = env[2];
		local convert = env[4];
		local slot5 = env[5];
		local convert2 = env[6];
		local httpService = env[3];
		return function()
			local v = callback();
			if v then
				if not(callback2()) then
					return nil;
				end;
			else
				return nil;
			end;
			local str = "nobulem/duo" .. "/" .. v .. ".json";
			local ok, result = pcall(function()
				local data2 = isfile(str) and httpService:JSONDecode(readfile(str)) or nil;
				return data2;
			end);
			if ok then
				if not(convert(result)) then
					return nil;
				end;
			else
				return nil;
			end;
			if slot5:GetServerTimeNow() - (convert2(result.time) or 0) > 8 then
				return nil;
			end;
			return result;
		end;
	end

	local function healthText(env, arg)
		local callback = env[1];
		local theEnabled = env[2];
		local callback2 = env[3];
		local v = env[4];
		local callback3 = env[5];
		local thePlayers = env[6];
		local convert = env[7];
		local convert2 = env[8];
		local table = env[9];
		local math = env[10];
		local slot11 = env[11];
		local slot12 = env[12];
		local vector3 = env[13];
		local convert3 = env[14];
		local theFromMatrix = env[15];
		local vector32 = env[16];
		local vector33 = env[17];
		local convert4 = env[18];
		local string = env[19];
		return function(arg2, corners, arg3)
			local model2 = arg2.model;
			if not model2 or not model2.Parent then
				callback(model2);
				return;
			end;
			if theEnabled.enabled then
				if not(theEnabled.typeEnabled[arg2.typeKey]) then
					arg2:hideAll();
					return;
				end;
			else
				arg2:hideAll();
				return;
			end;
			if callback2(model2, arg2.typeKey) then
				callback(model2);
				return;
			end;
			if arg2.typeKey == "Collectibles Workspace" then
				local promptPart2 = model2:FindFirstChild("PromptPart", true);
				local proximityPrompt2 = promptPart2 and (promptPart2:FindFirstChildWhichIsA("ProximityPrompt", true));
				if model2:GetAttribute("Claimed") or model2:GetAttribute("Disabled") then
					arg2:hideAll();
					return;
				elseif proximityPrompt2 then
					if not(proximityPrompt2.Enabled) then
						arg2:hideAll();
						return;
					end;
				end;
			end;
			local attribute = arg2.typeKey == "Crate Workspace" and (model2:GetAttribute("Claimed") or model2:GetAttribute("Disabled"));
			if attribute then
				local v2, nextCarryCheck = v.clock(), arg2.nextCarryCheck;
				if if nextCarryCheck then v2 >= arg2.nextCarryCheck else not nextCarryCheck then
					arg2.nextCarryCheck = v2 + 0.2;
					arg2.carried = false;
					for k, player in callback3(thePlayers.players) do
						k = player.Character;
						player = k and (k:FindFirstChild("CrateWeld"));
						if player then
							if player:IsA("JointInstance") then
								if player.Part1 and player.Part1:IsDescendantOf(model2) then
									arg2.carried = true;
									break;
								elseif player.Part0 then
									if player.Part0:IsDescendantOf(model2) then
										arg2.carried = true;
										break;
									end;
								end;
							end;
						end;
					end;
				end;
				if not(arg2.carried) then
					arg2:hideAll();
					return;
				end;
			end;
			attribute = arg2.typeKey ~= "Crate Workspace" and arg2.typeKey ~= "Collectibles Workspace";
			if attribute then
				if theEnabled.skipOwn then
					if convert(model2) then
						arg2:hideAll();
						return;
					end;
				end;
			end;
			if attribute then
				if theEnabled.skipTeam then
					if convert2(model2) then
						arg2:hideAll();
						return;
					end;
				end;
			end;
			if not(arg2.cachedBB) then
				local ok, result, result2 = pcall(function()
					return model2:GetBoundingBox();
				end);
				if ok then
					if result then
						if result2 then
							if result2.Magnitude >= 0.1 then
								attribute = model2.PrimaryPart or model2:FindFirstChildWhichIsA("BasePart", true);
								if attribute then
									arg2.cachedBB = {basePart = attribute, offset = attribute.CFrame:ToObjectSpace(result), size = result2};
								end;
							end;
						end;
					end;
				end;
			end;
			local n, size2;
			if arg2.cachedBB and arg2.cachedBB.basePart and arg2.cachedBB.basePart.Parent then
				n, size2 = arg2.cachedBB.basePart.CFrame * arg2.cachedBB.offset, arg2.cachedBB.size;
			else
				local ok, result, result2 = pcall(function()
					return model2:GetBoundingBox();
				end);
				if (if ok then not result else not ok) or not result2 then
					arg2:hideAll();
					return;
				elseif result2.Magnitude < 0.1 then
					arg2:hideAll();
					return;
				end;
				n, size2 = result, result2;
			end;
			attribute = n.Position;
			local magnitude2 = (corners - attribute).Magnitude;
			if magnitude2 > theEnabled.maxDistance then
				arg2:hideAll();
				return;
			end;
			corners = arg2.corners;
			if corners then
			else
				corners = table.create(8);
				arg2.corners = corners;
			end;
			local huge2, huge3, n2, flag2, n3 = math.huge, math.huge, -math.huge;
			flag2, n3 = false, -math.huge;
			for i = 1, 8, 1 do
				local position2 = (n + size2 * 0.5 * slot11[i]).Position;
				local v2, v3 = slot12[5][slot12[4]]:WorldToViewportPoint(position2);
				if v2.Z > 0 then
					flag2 = if v3 then true else flag2;
					local x, y = v2.X, v2.Y;
					huge2, huge3, n2, n3 = if x < huge2 then x else huge2, if y < huge3 then y else huge3, if x > n2 then x else n2, if y > n3 then y else n3;
				else
				end;
				corners[i] = vector3.new(v2.X, v2.Y);
			end;
			local box3dLines, cFrame2 = slot12[5][slot12[4]]:WorldToViewportPoint(attribute);
			local flag3, drawings2 = cFrame2 and box3dLines.Z > 0 or flag2, arg2.drawings;
			if theEnabled.chams then
				arg2.highlight.Enabled = true;
				arg2.highlight.Adornee = model2;
				arg2.highlight.FillColor = theEnabled.chamsFillColor[1];
				arg2.highlight.FillTransparency = theEnabled.chamsFillColor[2];
				arg2.highlight.OutlineColor = theEnabled.chamsOutlineColor[1];
				arg2.highlight.OutlineTransparency = theEnabled.chamsOutlineColor[2];
				arg2.highlight.DepthMode = theEnabled.chamsVisibleOnly and Enum.HighlightDepthMode.Occluded or Enum.HighlightDepthMode.AlwaysOnTop;
			else
				arg2.highlight.Enabled = false;
			end;
			if not(flag3) then
				for k, v2 in convert3(drawings2) do
					if k ~= "arrow" then
						if k ~= "arrowOutline" then
							v2.Visible = false;
						end;
					end;
				end;
				box3dLines = arg2.box3dLines;
				for k, box3dLine in callback3(box3dLines) do
					for k2, v2 in callback3(box3dLine) do
						v2.Visible = false;
					end;
				end;
				if theEnabled.offArrow then
					cFrame2 = slot12[5][slot12[4]].CFrame;
					local n4 = theFromMatrix.fromMatrix(cFrame2.Position, cFrame2.RightVector, vector32.yAxis):PointToObjectSpace(attribute);
					local v2 = vector3.new(n4.X, n4.Z);
					v2 = if v2.Magnitude > 0 then v2.Unit else vector3.new(1, 0);
					n4 = arg3 * 0.5;
					local v3 = (n4 + v2 * theEnabled.offArrowRadius):Max(vector3.one * 25):Min(arg3 - vector3.one * 25);
					local function fn113(arg4, arg5)
						local v4, v5, new2 = math.cos(arg5), math.sin(arg5), vector3.new;
						return new2(arg4.X * v4 - arg4.Y * v5, arg4.X * v5 + arg4.Y * v4);
					end;
					n4 = theEnabled.offArrowSize;
					drawings2.arrow.PointA = v3;
					drawings2.arrow.PointB = v3 - fn113(v2, 0.45) * n4;
					drawings2.arrow.PointC = v3 - fn113(v2, -0.45) * n4;
					drawings2.arrow.Color = theEnabled.offArrowColor[1];
					drawings2.arrow.Transparency = theEnabled.offArrowColor[2];
					drawings2.arrow.Visible = true;
					if theEnabled.boxOutline then
						drawings2.arrowOutline.PointA = drawings2.arrow.PointA;
						drawings2.arrowOutline.PointB = drawings2.arrow.PointB;
						drawings2.arrowOutline.PointC = drawings2.arrow.PointC;
						drawings2.arrowOutline.Color = vector33.new(0, 0, 0);
						drawings2.arrowOutline.Visible = true;
					else
						drawings2.arrowOutline.Visible = false;
					end;
				else
					drawings2.arrow.Visible = false;
					drawings2.arrowOutline.Visible = false;
				end;
				return;
			end;
			drawings2.arrow.Visible = false;
			drawings2.arrowOutline.Visible = false;
			box3dLines, flag3, attribute, cFrame2 = vector3.new(math.floor(huge2), math.floor(huge3)), vector3.new(math.floor(n2), math.floor(n3)), vector3.new(math.floor(huge2), math.floor(n3)), vector3.new(math.floor(n2), math.floor(huge3));
			local size3 = flag3 - box3dLines;
			if theEnabled.box then
				drawings2.box.Position = box3dLines;
				drawings2.box.Size = size3;
				drawings2.box.Color = theEnabled.boxColor[1];
				drawings2.box.Transparency = theEnabled.boxColor[2];
				drawings2.box.Visible = true;
				if theEnabled.boxOutline then
					drawings2.boxOutline.Position = box3dLines;
					drawings2.boxOutline.Size = size3;
					drawings2.boxOutline.Color = theEnabled.boxOutlineColor[1];
					drawings2.boxOutline.Transparency = theEnabled.boxOutlineColor[2];
					drawings2.boxOutline.Visible = true;
				else
					drawings2.boxOutline.Visible = false;
				end;
			else
				drawings2.box.Visible = false;
				drawings2.boxOutline.Visible = false;
			end;
			if theEnabled.boxFill then
				drawings2.boxFill.Position = box3dLines;
				drawings2.boxFill.Size = size3;
				drawings2.boxFill.Color = theEnabled.boxFillColor[1];
				drawings2.boxFill.Transparency = theEnabled.boxFillColor[2];
				drawings2.boxFill.Visible = true;
			else
				drawings2.boxFill.Visible = false;
			end;
			local health2, maxHealth2;
			if theEnabled.healthBar or theEnabled.healthText then
				local v2, nextHealth = v.clock(), arg2.nextHealth;
				if if nextHealth then v2 >= arg2.nextHealth else not nextHealth then
					arg2.health, arg2.maxHealth = convert4(model2);
					arg2.nextHealth = v2 + 0.2;
				end;
				health2, maxHealth2 = arg2.health, arg2.maxHealth;
			else
			end;
			size3 = health2 ~= nil and maxHealth2 and maxHealth2 > 0;
			if theEnabled.healthBar and size3 then
				local v2, n4, to = math.clamp(health2 / maxHealth2, 0, 1), box3dLines - vector3.new(5, 0), attribute - vector3.new(5, 0);
				local v3 = theEnabled.dyingColor:Lerp(theEnabled.healthyColor, v2);
				drawings2.healthBar.From = to:Lerp(n4, v2);
				drawings2.healthBar.To = to;
				drawings2.healthBar.Color = v3;
				drawings2.healthBar.Visible = true;
				if theEnabled.healthBarOutline then
					drawings2.healthBarBg.From = n4 - vector3.new(0, 1);
					drawings2.healthBarBg.To = to + vector3.new(0, 1);
					drawings2.healthBarBg.Color = vector33.new(0, 0, 0);
					drawings2.healthBarBg.Visible = true;
				else
					drawings2.healthBarBg.Visible = false;
				end;
			else
				drawings2.healthBar.Visible = false;
				drawings2.healthBarBg.Visible = false;
			end;
			if theEnabled.healthText then
				if size3 then
					drawings2.healthText.Text = string.format("%d / %d", math.floor(health2 + 0.5), math.floor(maxHealth2 + 0.5));
					drawings2.healthText.Size = theEnabled.textSize;
					drawings2.healthText.Font = theEnabled.textFont;
					drawings2.healthText.Color = theEnabled.healthTextColor[1];
					drawings2.healthText.Transparency = theEnabled.healthTextColor[2];
					local v2, n4 = math.clamp(health2 / maxHealth2, 0, 1), box3dLines - vector3.new(5, 0);
					local v3 = (attribute - vector3.new(5, 0)):Lerp(n4, v2);
					drawings2.healthText.Position = v3 - vector3.new(drawings2.healthText.TextBounds.X * 0.5 + 6, drawings2.healthText.TextBounds.Y * 0.5);
					drawings2.healthText.Visible = true;
				else
					drawings2.healthText.Visible = false;
				end;
			else
				drawings2.healthText.Visible = false;
			end;
			if theEnabled.name then
				drawings2.name.Text = model2.Name;
				drawings2.name.Size = theEnabled.textSize;
				drawings2.name.Font = theEnabled.textFont;
				drawings2.name.Color = theEnabled.nameColor[1];
				drawings2.name.Transparency = theEnabled.nameColor[2];
				drawings2.name.Position = vector3.new((box3dLines.X + cFrame2.X) * 0.5, box3dLines.Y - drawings2.name.TextBounds.Y - 2);
				drawings2.name.Visible = true;
			else
				drawings2.name.Visible = false;
			end;
			if theEnabled.distance then
				drawings2.distance.Text = string.format("[%d studs]", math.floor(magnitude2 + 0.5));
				drawings2.distance.Size = theEnabled.textSize;
				drawings2.distance.Font = theEnabled.textFont;
				drawings2.distance.Color = theEnabled.distanceColor[1];
				drawings2.distance.Transparency = theEnabled.distanceColor[2];
				drawings2.distance.Position = vector3.new((attribute.X + flag3.X) * 0.5, attribute.Y + 2);
				drawings2.distance.Visible = true;
			else
				drawings2.distance.Visible = false;
			end;
			if theEnabled.tracer then
				size3, magnitude2 = if theEnabled.tracerOrigin == "Top" then vector3.new(arg3.X * 0.5, 0) else if theEnabled.tracerOrigin == "Middle" then arg3 * 0.5 else vector3.new(arg3.X * 0.5, arg3.Y), vector3.new((attribute.X + flag3.X) * 0.5, attribute.Y);
				drawings2.tracer.From = size3;
				drawings2.tracer.To = magnitude2;
				drawings2.tracer.Color = theEnabled.tracerColor[1];
				drawings2.tracer.Transparency = theEnabled.tracerColor[2];
				drawings2.tracer.Visible = true;
				if theEnabled.tracerOutline then
					drawings2.tracerOutline.From = size3;
					drawings2.tracerOutline.To = magnitude2;
					drawings2.tracerOutline.Color = vector33.new(0, 0, 0);
					drawings2.tracerOutline.Transparency = theEnabled.tracerColor[2];
					drawings2.tracerOutline.Visible = true;
				else
					drawings2.tracerOutline.Visible = false;
				end;
			else
				drawings2.tracer.Visible = false;
				drawings2.tracerOutline.Visible = false;
			end;
			if theEnabled.box3d then
				for i = 1, 4, 1 do
					arg3, drawings2, attribute, size3 = arg2.box3dLines[i], i == 4 and 1 or i + 1, i == 4 and 5 or i + 5, i == 4 and 8 or i + 4;
					arg3[1].From = corners[i];
					arg3[1].To = corners[drawings2];
					arg3[2].From = corners[drawings2];
					arg3[2].To = corners[attribute];
					arg3[3].From = corners[attribute];
					arg3[3].To = corners[size3];
					for k, v2 in callback3(arg3) do
						v2.Color = theEnabled.box3dColor[1];
						v2.Transparency = theEnabled.box3dColor[2];
						v2.Visible = true;
					end;
				end;
			else
				flag3 = arg2.box3dLines;
				for k, v2 in callback3(flag3) do
					for k2, v3 in callback3(v2) do
						v3.Visible = false;
					end;
				end;
			end;
		end;
	end

	local function track(env, arg)
		local callback = env[1];
		local callback2 = env[2];
		local slot3 = env[3];
		return function(arg2, instance, arg3)
			local v = arg2.folders[instance];
			if v then
				for k, key in callback(v.keys) do
					if arg3[k] == nil then
						v.keys[k] = nil;
						if instance:GetAttribute(k) == key.value then
							instance:SetAttribute(k, key.original);
						end;
					end;
				end;
				if not(callback2(arg3)) then
					v.connection:Disconnect();
					arg2.folders[instance] = nil;
					return;
				end;
			end;
			if not(callback2(arg3)) then
				return;
			end;
			v = arg2:track(instance);
			for k, v2 in callback(arg3) do
				v2 = if v2 == slot3 then nil else v2;
				arg2 = v.keys[k];
				if arg2 then
				else
					arg2 = {original = instance:GetAttribute(k)};
					v.keys[k] = arg2;
				end;
				arg2.value = v2;
				if instance:GetAttribute(k) ~= v2 then
					instance:SetAttribute(k, v2);
				end;
			end;
		end;
	end

	local function fn113(arg)
		return function(...)
			if _G.SilentAimDebug then
				print(...);
			end;
		end;
	end

	local function acs(arg, env, arg2, arg3, arg4)
		local slot1 = env[1];
		local math = env[2];
		local callback = env[3];
		return function(arg5, object, setting, arg6, setup)
			local tbl = {tool = setting, model = setup, entry = arg6, acs = object:FindFirstChild("ACS_Client")};
			setup = tbl.acs and arg5:setupFor(tbl.acs, object);
			if not setup then
				tbl.failed = slot1 and "ACS client not found" or "executor lacks debug APIs";
				return tbl;
			end;
			local v, v2, v3 = arg5:layout(setup, setting, arg6.settings);
			if not(v) then
				tbl.failed = "weapon layout not recognised";
				return tbl;
			end;
			setting = arg6.config:FindFirstChild("Ammo");
			tbl.setup = setup;
			tbl.layout = v;
			tbl.stock = v2;
			tbl.ammo = v3;
			setup, object = math.max, callback(arg6.settings.Ammo) or setting and callback(setting.Value);
			tbl.mag = setup(1, object or 30);
			return tbl;
		end;
	end

	local function fn114(env, arg, arg2)
		local thePlayers = env[1];
		return function(arg3)
			if not(table.find(thePlayers.players, arg3)) then
				table.insert(thePlayers.players, arg3);
			end;
		end;
	end

	local function suppressed(arg, arg2)
		return function(arg3)
			local suppressed2 = arg3.suppressed;
			arg3.suppressed = nil;
			arg3 = suppressed2 and suppressed2.controller.activeGuns;
			if arg3 then
				if arg3[suppressed2.gun] == false then
					arg3[suppressed2.gun] = suppressed2.previous;
				end;
			end;
		end;
	end

	local function fn115(env, arg, arg2)
		local thePlayers = env[1];
		return function(arg3)
			local v = table.find(thePlayers.players, arg3);
			if v then
				table.remove(thePlayers.players, v);
			end;
		end;
	end

	local function pointToWorldSpace(arg, arg2, env, arg3)
		local slot1 = env[1];
		local slot2 = env[2];
		local callback = env[3];
		return function(arg4, part, arg5)
			if not(arg5) then
				return true, nil;
			end;
			if arg4 then
				if not(part) then
					return false, nil;
				end;
			else
				return false, nil;
			end;
			local position2, cFrame2, size2, n = slot1[5][slot1[4]].CFrame.Position, part.CFrame, part.Size, #slot2;
			for i = 1, n, 1 do
				arg5 = slot2[i] * size2 * 0.4;
				if callback(position2, cFrame2:PointToWorldSpace(arg5), arg4) then
					return true, i > 1 and arg5 or nil;
				end;
			end;
			return false, nil;
		end;
	end

	local function parentValue(env2, arg, env)
		local convert = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local callback = env[4];
		local convert2 = env[5];
		local convert3 = env[6];
		local convert4 = env[7];
		local table = env[8];
		local callback2 = env[9];
		return function()
			for k in convert(slot2) do
				if k.Parent == nil then
					slot2[k] = nil;
					slot3[k] = nil;
				end;
			end;
			local n = callback();
			local purchasedObjects2 = n and (n:FindFirstChild("PurchasedObjects"));
			if not(purchasedObjects2) then
				return nil, 0, 0;
			end;
			local tbl, v, n2, n3 = {}, convert5(purchasedObjects2:GetChildren()), 0, 0;
			for k, v2 in convert2(env2:Zm(v)) do
				k = convert3(v2);
				purchasedObjects2 = k.broken;
				if purchasedObjects2 ~= nil then
					if purchasedObjects2.Parent ~= nil then
						if purchasedObjects2.Value then
							n = n2 + 1;
							if convert4(v2.Name) then
								tbl[#tbl + 1] = k;
							end;
							n2 = n;
						else
							slot3[v2] = nil;
							local health2, maxHealth2 = k.health, k.maxHealth;
							n3 = if health2 ~= nil then if maxHealth2 ~= nil then if health2.Parent ~= nil then if maxHealth2.Parent ~= nil then if maxHealth2.Value > 0 then if health2.Value < maxHealth2.Value then n3 + 1 else n3 else n3 else n3 else n3 else n3 else n3;
						end;
					else
					end;
				else
				end;
			end;
			table.sort(tbl, function(arg2, arg3)
				local v2, v3 = callback2(arg2), callback2(arg3);
				return v2 < v3;
			end);
			return tbl, n2, n3;
		end;
	end

	local function vector(arg, env, arg2, arg3)
		local callback = env[1];
		local convert = env[2];
		return function(arg4, arg5)
			if callback(arg5) ~= "Vector3" then
				return;
			end;
			local unit2 = convert(arg5);
			if not(unit2) then
				return;
			end;
			local n = unit2 - arg5;
			if n.Magnitude < 1.0E-6 then
				return;
			end;
			unit2, arg5 = n.Unit, #arg4;
			for i = 1, arg5, 1 do
				if callback(arg4[i]) == "Vector3" then
					arg4[i] = unit2;
				end;
			end;
		end;
	end

	local function fn116(env, arg)
		local callback = env[1];
		local slot2 = env[2];
		return function(arg2)
			local v = callback();
			local v2 = v and v[arg2];
			v2 = if v2 == nil then if slot2 then slot2[arg2] else v2 else v2;
			return v2;
		end;
	end

	local function tween(env, arg)
		local theMove = env[1];
		local theUnbindFromRenderStep = env[2];
		local player = env[3];
		local vector3 = env[4];
		return function(arg2, arg3)
			local move = theMove.move;
			local flag2 = not move;
			if flag2 then
				if flag2 then
					return;
				end;
			elseif arg2 then
				if move.owner ~= arg2 then
					return;
				end;
			end;
			theMove.move = nil;
			move.cancelled = true;
			if move.tween then
				pcall(function()
					move.tween:Cancel();
				end);
				pcall(function()
					move.tween:Destroy();
				end);
				move.tween = nil;
			end;
			if move.glide then
				pcall(theUnbindFromRenderStep.UnbindFromRenderStep, theUnbindFromRenderStep, move.glide);
				move.glide = nil;
			end;
			if move.glideBeat then
				move.glideBeat:Disconnect();
				move.glideBeat = nil;
			end;
			pcall(function()
				if move.root then
					if move.root.Parent then
						if arg3 ~= false then
							if not(move.completed) then
								if player.Character == move.character then
									if move.humanoid.Health > 0 then
										if not(move.humanoid.SeatPart) then
											move.root.CFrame = move.origin;
										end;
									end;
								end;
							end;
						end;
						move.root.AssemblyLinearVelocity, move.root.AssemblyAngularVelocity = vector3.zero, vector3.zero;
					end;
				end;
			end);
			if move.support then
				pcall(function()
					move.support:Destroy();
				end);
				move.support = nil;
			end;
			if move.attachment then
				pcall(function()
					move.attachment:Destroy();
				end);
				move.attachment = nil;
			end;
		end;
	end

	local function cramAuraInfiniteDistance(env, arg)
		local theTeam = env[1];
		local slot2 = env[2];
		local getSetting = env[3];
		local math = env[4];
		local getSetting2 = env[5];
		return function(arg2, player, arg3)
			if player then
				if player == theTeam then
					return;
				elseif slot2:isPlayerLoading(player) then
					return;
				end;
			else
				return;
			end;
			if theTeam.Team then
				if player.Team == theTeam.Team then
					return;
				end;
			end;
			local character2 = player.Character;
			local humanoid2, upperTorso = character2 and (character2:FindFirstChildOfClass("Humanoid")), character2 and (character2:FindFirstChild("UpperTorso") or character2:FindFirstChild("Torso") or character2:FindFirstChild("HumanoidRootPart"));
			if humanoid2 then
				if humanoid2.Health <= 0 then
					return;
				elseif upperTorso then
					if character2:FindFirstChildOfClass("ForceField") then
						return;
					elseif character2:GetAttribute("Downed") then
						return;
					end;
				else
					return;
				end;
			else
				return;
			end;
			player = (upperTorso.Position - arg3.smoke.Position).Magnitude;
			if not(getSetting("CramAuraInfiniteDistance")) then
				if player > math.min(getSetting2("CramAuraRadius", 300, 25, 1500), arg3.settings.Distance or math.huge) then
					return;
				end;
			end;
			return upperTorso, player;
		end;
	end

	local function schedulerThread(env, arg)
		local theUnloaded = env[1];
		local theAlive = env[2];
		local v = env[3];
		local slot4 = env[4];
		local theCashValue = env[8];
		local slot11 = env[11];
		local theActiveLease = env[12];
		local callback3 = env[13];
		local task = env[14];
		local callback = env[5];
		local slot6 = env[6];
		local callback2 = env[7];
		local convert = env[9];
		local math = env[10];
		return function()
			if theUnloaded.Unloaded then
				theAlive:stop();
				return;
			end;
			if not(theAlive.alive) then
				return;
			end;
			theAlive:updateSeatGuard();
			local v2 = v.clock();
			if v2 >= slot4[5][slot4[4]] then
				slot4[5][slot4[4]] = v2 + 1;
				pcall(function()
					callback(slot6, "$" .. callback2(theCashValue.cashValue()) .. " | " .. theAlive.stats.purchases .. " purchases | $" .. callback2(theAlive.stats.spent) .. " spent | " .. convert(math.floor(v2 - theAlive.stats.started)));
					theAlive:refreshDiagnostics();
				end);
			end;
			if v2 < slot11[5][slot11[4]] then
				return;
			end;
			slot11[5][slot11[4]] = v2 + 0.2;
			theActiveLease:RecoverStale();
			theCashValue.recoverMovement();
			theAlive:recoverWorkers();
			if theAlive.manualCash then
				return;
			elseif theActiveLease.activeLease then
				return;
			elseif not(callback3()) then
				return;
			end;
			if theAlive.schedulerThread then
				if coroutine.status(theAlive.schedulerThread) ~= "dead" then
					if v2 - theAlive.schedulerStarted <= 30 then
						return;
					end;
					pcall(task.cancel, theAlive.schedulerThread);
					theAlive.selectionCache = nil;
				end;
			end;
			theAlive.schedulerStarted = v2;
			theAlive.schedulerThread = task.spawn(function()
				theAlive:dispatch();
			end);
		end;
	end

	local function watchers(arg, env)
		local convert = env[1];
		return function(arg2)
			for k, watcher in convert(arg2.watchers) do
				watcher:Disconnect();
			end;
			arg2.watchers = {};
			arg2.folder = nil;
			arg2.dirty = true;
		end;
	end

	local function ignore(arg, arg2, arg3, env, arg4)
		local slot1 = env[1];
		local convert = env[3];
		local slot2 = env[2];
		return function(arg5, instance)
			if arg5.models[instance] then
				return;
			elseif instance:IsA("Model") then
				if instance.Name:match("Ignore") then
					return;
				end;
			else
				return;
			end;
			arg5.models[instance] = slot1:connect(instance.DescendantAdded, function(object)
				if object:IsA("BasePart") then
					slot2:track(object);
				end;
			end);
			for k, descendant in convert(instance:GetDescendants()) do
				arg5:track(descendant);
			end;
		end;
	end

	local function effectsGeneration(env, arg, arg2)
		local callback = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local table = env[4];
		local slot5 = env[5];
		local task = env[6];
		return function(arg3, effectsActive2)
			if arg3.effectsActive == effectsActive2 then
				return;
			end;
			arg3.effectsActive = effectsActive2;
			arg3.effectsGeneration = arg3.effectsGeneration + 1;
			for k, effectConnection in callback(arg3.effectConnections) do
				effectConnection:Disconnect();
			end;
			arg3.effectConnections = {};
			if not(effectsActive2) then
				arg3:restore("graphics");
				arg3.errors.graphics = nil;
				return;
			end;
			local v, flag2 = arg3:write(slot2, "GlobalShadows", false, "graphics"), false;
			pcall(function()
				flag2 = arg3:write(settings().Rendering, "QualityLevel", Enum.QualityLevel.Level01, "graphics");
			end);
			arg3.errors.graphics = (if v then not v else not flag2) and "Graphics quality controls unavailable" or nil;
			local effectsGeneration2, tbl = arg3.effectsGeneration, {slot3, slot2};
			for k, v2 in callback(tbl) do
				table.insert(arg3.effectConnections, slot5:connect(v2.DescendantAdded, function(arg4)
					arg3:reduceEffect(arg4);
				end));
				task.spawn(function()
					local ok, result = pcall(v2.QueryDescendants, v2, "ParticleEmitter, Trail, Beam, Smoke, Fire, Sparkles, PostEffect");
					result = if ok then result else (v2:GetDescendants());
					for k2, v3 in callback(result) do
						if arg3.alive then
							if arg3.effectsActive then
								if arg3.effectsGeneration ~= effectsGeneration2 then
									return;
								end;
							else
								return;
							end;
						else
							return;
						end;
						arg3:reduceEffect(v3);
						if k2 % 150 == 0 then
							task.wait();
						end;
					end;
				end);
			end;
		end;
	end

	local function stages(env2, arg, arg2, arg3, env, arg4)
		local v = env[1];
		local convert = env[2];
		local convert2 = env[3];
		local slot4 = env[4];
		local callback = env[5];
		local slot6 = env[6];
		local convert3 = env[7];
		local convert4 = env[8];
		return function(arg5, arg6, arg7)
			local v2, v3 = v.clock(), convert5(convert2(arg5));
			local v4, v5;
			for k, v6 in convert(env2:Zm(v3)) do
				if slot4[callback(v6, arg5.upgrades)] then
					if arg7[v6] then
					else
						if slot6[v6] and slot6[v6] > v2 then
						else
							local ok, result = pcall(function()
								return arg5.controller:GetUpgrades(v6);
							end);
							if ok then
								if type(result) == "table" then
									local v7, v8 = v4, v5;
									for k2, v9 in convert3(result) do
										local n = 0;
										pcall(function()
											n = arg5.controller:GetStage(v6, k2);
										end);
										k = type(v9) == "table" and type(v9.Stages) == "table" and v9.Stages[n + 1];
										if type(k) == "table" then
											local flag2 = false;
											if k.GamepassId then
												local flag3 = false;
												pcall(function()
													flag3 = arg5.controller:OwnsStageGamepass(v6, k2, n + 1);
												end);
												flag2 = not flag3;
											else
											end;
											if flag2 then
											else
												local tbl = {name = v6, upgrade = k2, display = v9.DisplayName or k2, stage = n, cost = convert4(k.Cost) or 0};
												if tbl.cost <= arg6 then
													v7 = if v7 then if tbl.cost < v7.cost then tbl else v7 else tbl;
												else
													v8 = if v8 then if tbl.cost < v8.cost then tbl else v8 else tbl;
												end;
											end;
										else
										end;
									end;
									v4, v5 = v7, v8;
								else
								end;
							else
							end;
						end;
					end;
				else
				end;
			end;
			return v4, v5;
		end;
	end

	local function expiresAt(arg, arg2, arg3, env, arg4, arg5)
		local theActive = env[1];
		local v = env[2];
		local callback = env[3];
		local slot4 = env[4];
		local theSilentBulletTP = env[5];
		local theIsTargeting = env[6];
		return function()
			if theActive.Active then
				if v.clock() <= theActive.ExpiresAt then
					if callback(theActive.Target) == "Instance" then
						if theActive.Target.Parent ~= nil then
							local target2 = theActive.Target;
							if not(slot4:isLoadingTarget(target2)) then
								return theActive.Target;
							end;
						end;
					end;
				end;
			end;
			if theSilentBulletTP.SilentBulletTP then
				if theSilentBulletTP.SilentBulletTP.Value then
					if theIsTargeting.Enabled then
						if theIsTargeting.IsTargeting then
							if callback(theIsTargeting.Target) == "Instance" then
								if theIsTargeting.Target.Parent ~= nil then
									local target2 = theIsTargeting.Target;
									if not(slot4:isLoadingTarget(target2)) then
										return theIsTargeting.Target;
									end;
								end;
							end;
						end;
					end;
				end;
			end;
			return nil;
		end;
	end

	local function missingSince(env)
		local callback = env[1];
		local callback2 = env[2];
		local getSetting = env[3];
		local instance = env[4];
		local player = env[5];
		local callback3 = env[6];
		local callback4 = env[7];
		local v = env[8];
		local theLastEquip = env[9];
		return function()
			local v2, v3, v4 = callback();
			if not(v2 and v4 and v4.Health > 0) then
				callback2();
				return nil, nil, nil, "Local Dead";
			end;
			local TKAutoEquip, backpack2 = getSetting("TKAutoEquip", true), instance:FindFirstChildOfClass("Backpack");
			local missingSince2, tool2, v5, v6 = TKAutoEquip and player.ReequipAt and player.Character == v2 and player.Humanoid == v4 and player.Tool and (player.Tool.Parent == v2 or backpack2 and player.Tool.Parent == backpack2);
			if missingSince2 then
				tool2 = player.Tool;
				v5 = callback3(tool2.Name);
				v6 = tool2;
			else
				if TKAutoEquip then
					tool2, v5 = callback4();
				else
					callback2();
					tool2 = v2:FindFirstChildOfClass("Tool");
					v5 = tool2 and callback3(tool2.Name);
					if v5 then
					else
						tool2 = nil;
					end;
				end;
				v6 = tool2;
			end;
			if not v6 then
				callback2();
				return nil, nil, nil, "No Weapon";
			end;
			missingSince2, backpack2 = v.clock(), TKAutoEquip and (player.Character ~= v2 or player.Humanoid ~= v4 or player.Tool ~= v6);
			if backpack2 then
				callback2();
				player.Character = v2;
				player.Humanoid = v4;
				player.Tool = v6;
			end;
			if TKAutoEquip then
				if player.ReequipAt then
					if missingSince2 < player.ReequipAt then
						return nil, nil, nil, "Recovering Weapon";
					end;
					player.ReequipAt = nil;
					player.MissingSince = missingSince2;
					theLastEquip.LastEquip = missingSince2;
					pcall(function()
						v4:EquipTool(v6);
					end);
					return nil, nil, nil, "Equipping";
				end;
			end;
			if v6.Parent ~= v2 then
				player.MissingSince = nil;
				if TKAutoEquip then
					if missingSince2 - theLastEquip.LastEquip >= 0.35 then
						theLastEquip.LastEquip = missingSince2;
						pcall(function()
							v4:EquipTool(v6);
						end);
					end;
				end;
				return nil, nil, nil, "Equipping";
			end;
			backpack2 = v2:FindFirstChild("S" .. v6.Name);
			if backpack2 then
				player.MissingSince = nil;
				return v6, v5, backpack2;
			end;
			if not(TKAutoEquip) then
				return nil, nil, nil, "Equipping";
			end;
			player.MissingSince = player.MissingSince or missingSince2;
			if missingSince2 - player.MissingSince >= 1.5 then
				if missingSince2 >= (player.NextRecovery or 0) then
					player.NextRecovery = missingSince2 + 3;
					TKAutoEquip = pcall(function()
						v4:UnequipTools();
					end);
					if TKAutoEquip then
						player.ReequipAt = missingSince2 + 0.2;
						return nil, nil, nil, "Recovering Weapon";
					end;
				end;
			end;
			return nil, nil, nil, "Equipping";
		end;
	end

	local function warning(env, arg)
		local theWarning = env[1];
		local theNukeAlert = env[2];
		local getSetting = env[3];
		local convert = env[4];
		return function(arg2, arg3)
			local warning2 = arg2 and (arg3 or "Someone");
			theWarning.warning = warning2 or nil;
			if arg2 then
				if theNukeAlert.NukeAlert then
					if theNukeAlert.NukeAlert.Value then
						getSetting("Nuke", convert(arg3 or "Someone") .. " launched a NUKE", 6, nil, "error");
					end;
				end;
			end;
		end;
	end

	local function fn117(env)
		local vector3 = env[1];
		local convert = env[2];
		return function(arg, arg2)
			local v = vector3.new(arg);
			for k, v2 in convert(arg2) do
				pcall(function()
					v[k] = v2;
				end);
			end;
			return v;
		end;
	end

	local function configurations(env, arg, arg2)
		local instance = env[1];
		local convert = env[2];
		return function(arg3)
			local configurations2 = instance:FindFirstChild("Configurations");
			local children = configurations2 and configurations2:GetChildren() or {};
			for k, child in convert(children) do
				if child:FindFirstChild(arg3) then
					return child.Name;
				end;
			end;
		end;
	end

	local function animBase(env)
		local slot1 = env[1];
		local theCurrentCamera = env[2];
		local slot3 = env[3];
		return function(object)
			if object.Name == "HumanoidRootPart" then
				return nil;
			elseif object.Name == "AnimBase" then
				return nil;
			end;
			if slot1[object.Name] then
				return "Arms";
			end;
			local parent2 = object.Parent;
			while true do
				local flag2 = parent2 and (parent2:IsA("Model")) and parent2.Parent ~= theCurrentCamera.CurrentCamera;
				if not flag2 then
					break;
				end;
				if slot1[parent2.Name] then
					return "Arms";
				end;
				parent2 = parent2.Parent;
			end;
			if slot3[object.Name] then
				return nil;
			elseif object.Name:find("Lens", 1, true) then
				return nil;
			end;
			return "Gun";
		end;
	end

	local function replacement(arg)
		return function(arg2)
			if arg2.committed then
				return;
			end;
			pcall(function()
				if arg2.original.Parent == nil then
					arg2.original.Parent = arg2.acs;
				end;
				if arg2.swapped then
					arg2.replacement.Parent = nil;
				end;
				if arg2.disabled then
					arg2.acs.Enabled = true;
				end;
				arg2.replacement:Destroy();
			end);
		end;
	end

	local function dome(env2, env, arg, arg2, arg3)
		local convert = env[1];
		local callback = env[2];
		local math = env[3];
		local vector3 = env[4];
		return function(arg4)
			if not(arg4) then
				return false;
			end;
			local v = convert2(callback());
			for k, v2 in convert(env2:Zm(v)) do
				if v2.Parent then
					k = v2.Size;
					local n, n2 = math.max(k.X, k.Z) * 0.5, arg4 - v2.Position;
					local magnitude2, y = vector3.new(n2.X, 0, n2.Z).Magnitude, v2.Name == "Dome" and k.Y or math.max(k.Y * 0.5, n);
					if magnitude2 <= n then
						if math.abs(n2.Y) <= y then
							return v2;
						end;
					end;
				end;
			end;
			return false;
		end;
	end

	local function body()
		return function(object)
			local body2, functionality, seats = object:FindFirstChild("Body"), object:FindFirstChild("Functionality"), object:FindFirstChild("Seats");
			return body2 and body2:FindFirstChild("TargetPart") or functionality and (functionality:FindFirstChild("TargetPart") or functionality:FindFirstChild("Engine")) or seats and (seats:FindFirstChild("DriversSeat")) or object:FindFirstChild("MainPart") or object:FindFirstChild("TargetPart") or object:FindFirstChild("BoatPivot");
		end;
	end

	local function healthMax(arg, env, arg2, arg3)
		local callback = env[1];
		local callback2 = env[2];
		local math = env[3];
		local callback3 = env[4];
		return function(arg4, arg5, arg6, arg7, humanoid, arg8)
			local health2 = callback(arg4, arg5);
			local n = callback2(health2, arg7);
			if n <= 0 then
				return false, 0;
			end;
			health2 = humanoid and humanoid.Health or 100;
			local v = math.max(1, math.ceil(health2 / n));
			v = math.min(v, math.max(1, arg8 or 4));
			arg8, n = false, 0;
			for i = 1, v, 1 do
				if humanoid then
					if humanoid.Health <= 0 then
						break;
					end;
				end;
				if arg7 then
					if not(arg7.Parent) then
						break;
					end;
				else
					break;
				end;
				i, health2 = callback3(arg4, arg5, arg6, arg7);
				arg8, n = if i then true else arg8, n + (health2 or 0);
			end;
			return arg8, n;
		end;
	end

	local function exchangeRewardCache(arg, arg2, arg3, env, arg4)
		local instance = env[1];
		local convert2 = env[3];
		local math = env[4];
		local callback = env[5];
		local convert3 = env[6];
		local slot7 = env[7];
		local convert = env[2];
		return function(arg5)
			if arg5.exchangeRewardCache then
				return arg5.exchangeRewardCache;
			end;
			local shared = instance:FindFirstChild("Shared");
			local data2 = shared and (shared:FindFirstChild("Data"));
			local warehouseConfig = data2 and (data2:FindFirstChild("WarehouseConfig"));
			data2, shared = pcall(function()
				local v = warehouseConfig and (convert(warehouseConfig));
				return v;
			end);
			if data2 and type(shared) == "table" and type(shared.UnlockRewardValues) == "table" then
				local exchangeRewardCache2, unlockRewardValues = {}, shared.UnlockRewardValues;
				for k, unlockRewardValue in convert2(unlockRewardValues) do
					if type(k) == "string" then
						if type(unlockRewardValue) == "table" then
							local v = math.max(callback(unlockRewardValue.OilExchangeWorth) or 0, callback(unlockRewardValue.PartExchangeWorth) or 0);
							if v > 0 then
								if v < math.huge then
									exchangeRewardCache2[k] = v;
								end;
							end;
						end;
					end;
				end;
				if convert3(exchangeRewardCache2) then
					arg5.exchangeRewardCache = exchangeRewardCache2;
					return exchangeRewardCache2;
				end;
			end;
			return slot7;
		end;
	end

	local function fn118(arg)
		return function(arg2, visible2)
			arg2.Visible = visible2;
		end;
	end

	local function ghostsDestroy(env)
		local table = env[1];
		local theGhosts = env[2];
		return function(arg)
			local v = table.find(theGhosts.ghosts, arg);
			if v then
				table.remove(theGhosts.ghosts, v);
			end;
			arg:Destroy();
		end;
	end

	local function inventory(env, arg, arg2, arg3)
		local theInventory = env[1];
		local convert = env[2];
		return function(arg4, arg5)
			local v = theInventory.inventory(arg4);
			if type(v) ~= "table" then
				return false;
			end;
			for k, v2 in convert(v) do
				if type(v2) == "table" then
					if v2.Instance == arg5 then
						return true;
					end;
				end;
			end;
			return false;
		end;
	end

	local function cooling(arg, arg2, env, arg3, arg4)
		local theGuns = env[1];
		local convert = env[2];
		return function(instance)
			local v = theGuns.guns[instance];
			if v then
				if not(v.owned) then
					return;
				end;
			else
				return;
			end;
			v.owned = false;
			if convert(instance) == "Instance" then
				if instance.Parent then
					pcall(function()
						if instance:GetAttribute("Cooling") == true then
							instance:SetAttribute("Cooling", false);
						end;
						local attribute = instance:GetAttribute("BulletCount");
						if attribute then
							if attribute > 0 then
								instance:SetAttribute("BulletCount", 0);
							end;
						end;
					end);
				end;
			end;
		end;
	end

	local function getAttributeHealth(env, arg, arg2)
		local callback = env[1];
		return function()
			local v, v2, v3 = callback();
			if v then
				if v2 then
					if v3 then
						if v3.Health <= 0 then
							return nil;
						elseif v:GetAttribute("Downed") then
							return nil;
						end;
					else
						return nil;
					end;
				else
					return nil;
				end;
			else
				return nil;
			end;
			return v, v2, v3;
		end;
	end

	local function visualRockets(arg, arg2, env)
		local slot1 = env[1];
		local slot2 = env[2];
		local slot3 = env[3];
		local convert = env[4];
		return function()
			local v = slot1[5][slot1[4]];
			if v then
				if v.Parent then
					return v;
				end;
			end;
			slot1[5][slot1[4]] = nil;
			v = slot2 or slot3;
			if not v then
				return nil;
			end;
			local ok, result = pcall(v.FindFirstChild, v, "VisualRockets");
			if ok then
				if convert(result) ~= "Instance" then
					return nil;
				end;
			else
				return nil;
			end;
			slot1[5][slot1[4]] = result;
			return result;
		end;
	end

	local function padAffordable(env, arg)
		local player = env[1];
		local v = env[2];
		local getSetting = env[3];
		local thePriorityJob = env[4];
		local slot5 = env[5];
		local task = env[6];
		local math = env[7];
		local theHeartbeat = env[8];
		return function(ctx, arg2)
			local v2 = ctx.jobs[arg2];
			ctx.readySince[arg2] = nil;
			if arg2 ~= "tycoon" then
				return v2.step();
			end;
			ctx.sweepPending = false;
			local character2, generation2, n, tycoonTurnBought, n2 = player.Character, ctx.generation, v.clock() + getSetting("TycoonTurnLimit", 120, 10, 600), 0, 0;
			while true do
				if not(ctx:valid(arg2, character2, generation2)) then
					break;
				end;
				local v3 = thePriorityJob.priorityJob();
				if v3 then
					if v3 ~= arg2 then
						break;
					end;
				end;
				v3 = v2.step();
				if v.clock() >= n then
					break;
				elseif v2.nextRun > v.clock() then
					break;
				end;
				slot5:Touch(arg2);
				if v3 then
					tycoonTurnBought, n2 = tycoonTurnBought + 1, 0;
				else
					n2 = n2 + 1;
				end;
				if n2 >= 3 then
					break;
				elseif not(ctx.padAffordable) then
					break;
				end;
				if pcall(ctx.tycoonStep, ctx, true) then
					if not(ctx.padAffordable) then
						break;
					end;
				else
					break;
				end;
				v3 = getSetting(v2.delayId, v2.delay, 0, 30);
				if v3 > 0 then
					task.wait(math.min(v3, math.max(0, n - v.clock())));
				else
					theHeartbeat.Heartbeat:Wait();
				end;
				v3 = v.clock();
				if v3 >= n then
					break;
				end;
			end;
			ctx.tycoonLastTurn = v.clock();
			ctx.tycoonTurnBought = tycoonTurnBought;
		end;
	end

	local function rocket(arg, env, arg2)
		local convert = env[1];
		return function(instance)
			for k, descendant in convert(instance:GetDescendants()) do
				if descendant:IsA("BasePart") then
					if descendant.Name:sub(1, 6) == "Rocket" then
						if descendant.Transparency < 1 then
							return descendant.Position;
						end;
					end;
				end;
			end;
			local basePart2 = instance:FindFirstChildWhichIsA("BasePart", true);
			return basePart2 and basePart2.Position;
		end;
	end

	local function cameraYaw(env, arg)
		local theCameraBound = env[1];
		local slot2 = env[2];
		local callback = env[3];
		local theCameraMode = env[4];
		local theMouseBehavior = env[5];
		local callback2 = env[6];
		local math = env[7];
		local getSetting = env[8];
		local slot9 = env[9];
		local slot13 = env[13];
		local slot14 = env[14];
		local slot16 = env[16];
		local slot17 = env[17];
		local slot10 = env[10];
		local slot11 = env[11];
		local slot12 = env[12];
		local convert = env[15];
		local task = env[18];
		local callback3 = env[19];
		local getSetting2 = env[20];
		local vector3 = env[21];
		local vector32 = env[22];
		local callback4 = env[23];
		local slot24 = env[24];
		return function()
			if theCameraBound.CameraBound then
				return;
			elseif not slot2[5][slot2[4]] then
				return;
			end;
			local v = callback();
			if not(v) then
				return;
			end;
			theCameraBound.CameraState = {Mode = theCameraMode.CameraMode, MinZoom = theCameraMode.CameraMinZoomDistance, MaxZoom = theCameraMode.CameraMaxZoomDistance, MouseBehavior = theMouseBehavior.MouseBehavior, FOV = callback2().NobulemGetBaseFOV and callback2().NobulemGetBaseFOV() or slot2[5][slot2[4]].FieldOfView};
			local lookVector2 = v.CFrame.LookVector;
			theCameraBound.CameraYaw = math.atan2(-lookVector2.X, -lookVector2.Z);
			theCameraBound.CameraPitch = -0.22;
			theCameraBound.CameraDist = getSetting("TKSpectateDistance", 22);
			theCameraBound.CameraTargetYaw = nil;
			theCameraBound.CameraYawRoot = nil;
			theCameraBound.CameraInit = false;
			theCameraBound.CameraGen = theCameraBound.CameraGen + 1;
			local cameraGen2 = theCameraBound.CameraGen;
			theCameraBound.CameraBound = true;
			slot13[5][slot13[4]] = slot9:connect(theMouseBehavior.InputBegan, function(part, arg2)
				if cameraGen2 ~= theCameraBound.CameraGen then
					return;
				elseif not(theCameraBound.CameraBound) then
					return;
				end;
				if arg2 then
					return;
				elseif theMouseBehavior:GetFocusedTextBox() then
					return;
				end;
				if part.UserInputType == Enum.UserInputType.MouseButton2 then
					slot10[5][slot10[4]] = true;
					theMouseBehavior.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition;
				elseif part.UserInputType == Enum.UserInputType.Touch then
					slot11[5][slot11[4]][part] = part.Position;
					slot12[5][slot12[4]] = nil;
				end;
			end);
			slot14[5][slot14[4]] = slot9:connect(theMouseBehavior.InputEnded, function(arg2)
				if cameraGen2 ~= theCameraBound.CameraGen then
					return;
				elseif not(theCameraBound.CameraBound) then
					return;
				end;
				if arg2.UserInputType == Enum.UserInputType.MouseButton2 then
					slot10[5][slot10[4]] = false;
					theMouseBehavior.MouseBehavior = Enum.MouseBehavior.Default;
				elseif arg2.UserInputType == Enum.UserInputType.Touch then
					slot11[5][slot11[4]][arg2] = nil;
					slot12[5][slot12[4]] = nil;
				end;
			end);
			slot16[5][slot16[4]] = slot9:connect(theMouseBehavior.InputChanged, function(part2, arg2)
				if cameraGen2 ~= theCameraBound.CameraGen then
					return;
				elseif not(theCameraBound.CameraBound) then
					return;
				end;
				if part2.UserInputType == Enum.UserInputType.MouseMovement then
					if not slot10[5][slot10[4]] then
						return;
					end;
					theCameraBound.CameraYaw = theCameraBound.CameraYaw - part2.Delta.X * 0.004;
					theCameraBound.CameraPitch = math.clamp(theCameraBound.CameraPitch - part2.Delta.Y * 0.004, -1.15, 1.05);
				elseif part2.UserInputType == Enum.UserInputType.MouseWheel then
					if arg2 then
						return;
					elseif theMouseBehavior:GetFocusedTextBox() then
						return;
					end;
					theCameraBound.CameraDist = math.clamp(theCameraBound.CameraDist - part2.Position.Z * 3, 4, 250);
				elseif part2.UserInputType == Enum.UserInputType.Touch then
					local v2 = slot11[5][slot11[4]][part2];
					if not(v2) then
						return;
					end;
					slot11[5][slot11[4]][part2] = part2.Position;
					local tbl, magnitude2 = {}, slot11[5][slot11[4]];
					for k, v3 in convert(magnitude2) do
						if k.UserInputState ~= Enum.UserInputState.End then
							tbl[#tbl + 1] = v3;
						end;
					end;
					if#tbl >= 2 then
						magnitude2 = (tbl[1] - tbl[2]).Magnitude;
						if slot12[5][slot12[4]] then
							theCameraBound.CameraDist = math.clamp(theCameraBound.CameraDist - (magnitude2 - slot12[5][slot12[4]]) * 0.055, 4, 250);
						end;
						slot12[5][slot12[4]] = magnitude2;
					elseif v2 then
						local n = part2.Position - v2;
						theCameraBound.CameraYaw = theCameraBound.CameraYaw - n.X * 0.006;
						theCameraBound.CameraPitch = math.clamp(theCameraBound.CameraPitch - n.Y * 0.006, -1.15, 1.05);
						slot12[5][slot12[4]] = nil;
					end;
				end;
			end);
			slot17[5][slot17[4]] = slot9:connect(theMouseBehavior.WindowFocusReleased, function()
				if cameraGen2 ~= theCameraBound.CameraGen then
					return;
				elseif not(theCameraBound.CameraBound) then
					return;
				end;
				slot10[5][slot10[4]] = false;
				slot11[5][slot11[4]] = {};
				slot12[5][slot12[4]] = nil;
				theMouseBehavior.MouseBehavior = Enum.MouseBehavior.Default;
			end);
			slot9:bindRenderStep("NobulemTargetSpectate", 9999, function()
				if cameraGen2 ~= theCameraBound.CameraGen then
					return;
				elseif theCameraBound.CameraBound then
					if not slot2[5][slot2[4]] then
						return;
					end;
				else
					return;
				end;
				local cameraYawRoot, v2, v3 = callback();
				if not(cameraYawRoot and v2 and v2.Health > 0) then
					task.defer(function()
						if cameraGen2 == theCameraBound.CameraGen then
							callback3();
						end;
					end);
					return;
				end;
				theCameraMode.CameraMode = Enum.CameraMode.Classic;
				theCameraMode.CameraMinZoomDistance = 0.5;
				theCameraMode.CameraMaxZoomDistance = 128;
				theMouseBehavior.MouseBehavior = slot10[5][slot10[4]] and Enum.MouseBehavior.LockCurrentPosition or Enum.MouseBehavior.Default;
				local lookVector3 = cameraYawRoot.CFrame.LookVector;
				local cameraParams = math.atan2(lookVector3.X, lookVector3.Z);
				if getSetting2("TKSpectateFollow", true) then
					if theCameraBound.CameraTargetYaw then
						if theCameraBound.CameraYawRoot == cameraYawRoot then
							lookVector3 = (cameraParams - theCameraBound.CameraTargetYaw + math.pi) % (2 * math.pi) - math.pi;
							theCameraBound.CameraYaw = theCameraBound.CameraYaw + lookVector3;
						end;
					end;
				end;
				theCameraBound.CameraTargetYaw = cameraParams;
				theCameraBound.CameraYawRoot = cameraYawRoot;
				lookVector3 = cameraYawRoot.Position + vector3.new(0, 2.4, 0);
				cameraYawRoot = lookVector3 - vector32.fromOrientation(theCameraBound.CameraPitch, theCameraBound.CameraYaw, 0).LookVector * theCameraBound.CameraDist;
				if getSetting2("TKSpectateCollide", false) then
					cameraParams = theCameraBound.CameraParams;
					if cameraParams then
					else
						cameraParams = RaycastParams.new();
						cameraParams.FilterType = Enum.RaycastFilterType.Exclude;
						cameraParams.IgnoreWater = true;
						theCameraBound.CameraParams = cameraParams;
					end;
					local hit = callback4();
					if theCameraBound.CameraFilterTarget ~= v3 or theCameraBound.CameraFilterLocal ~= hit then
						theCameraBound.CameraFilterTarget = v3;
						theCameraBound.CameraFilterLocal = hit;
						cameraParams.FilterDescendantsInstances = hit and {v3, hit} or {v3};
					end;
					hit = slot24:Raycast(lookVector3, cameraYawRoot - lookVector3, cameraParams);
					cameraYawRoot = if hit then hit.Position + hit.Normal * 0.75 else cameraYawRoot;
				else
				end;
				cameraParams = vector32.lookAt(cameraYawRoot, lookVector3);
				slot2[5][slot2[4]].CameraType = Enum.CameraType.Scriptable;
				slot2[5][slot2[4]].CameraSubject = v2;
				if theCameraBound.CameraInit then
					slot2[5][slot2[4]].CFrame = slot2[5][slot2[4]].CFrame:Lerp(cameraParams, math.clamp(getSetting("TKSpectateSmooth", 42) / 100, 0.05, 1));
				else
					slot2[5][slot2[4]].CFrame = cameraParams;
					theCameraBound.CameraInit = true;
				end;
				slot2[5][slot2[4]].Focus = vector32.new(lookVector3);
			end);
		end;
	end

	local function cache(env)
		local theCache = env[1];
		local instance = env[2];
		local slot3 = env[3];
		return function(object)
			if object then
				if not(object:IsA("Tool")) then
					return nil;
				end;
			else
				return nil;
			end;
			local configurations2 = theCache.cache[object.Name];
			if configurations2 ~= nil then
				return configurations2 or nil;
			end;
			configurations2 = instance:FindFirstChild("Configurations");
			local acsGuns = configurations2 and (configurations2:FindFirstChild("ACS_Guns"));
			configurations2 = acsGuns and acsGuns:FindFirstChild(object.Name);
			acsGuns = configurations2 and (configurations2:FindFirstChild("Settings"));
			if acsGuns then
				if acsGuns:IsA("ModuleScript") then
					local ok, result = pcall(slot3, acsGuns);
					if ok then
						if type(result) == "table" then
							theCache.cache[object.Name] = result;
							return result;
						end;
					end;
				end;
			end;
			theCache.cache[object.Name] = false;
			return nil;
		end;
	end
end
