-- MMCheat: Might and Magic 678 Merge and GrayFace Might and Magic 6/7/8 Cheat Suite & Helper Tool
-- CTRL + Backspace in the game to open MMCheat
-- CTRL + SHIFT + Backspace to export a read-only party snapshot silently
-- https://github.com/might-and-magic/mmcheat
-- By Tom Chen. MIT License
local main = require("MMCheat/ui/main")
local inventory_export = require("MMCheat/util/inventory_export")

local function trace(message)
	local f = io.open("Scripts/Modules/MMCheat/MMCheatExportDebug.log", "a")
	if f then
		f:write(os.date("%H:%M:%S") .. " " .. tostring(message) .. "\n")
		f:close()
	end
end

local function silent_export()
	trace("Hotkey export entered")
	trace("Calling inventory_export.export()")
	local ok, result, err = pcall(inventory_export.export)
	trace("Export function returned")
	if not ok then
		trace("Lua error: " .. tostring(result))
	elseif not result then
		trace("Export failed: " .. tostring(err))
	else
		trace("Export successful")
	end
	trace("Hotkey export finished")
end

-- Register once after the game is initialized, not once per map load.
local hotkeys_registered = false
---@diagnostic disable-next-line: duplicate-set-field
function events.AfterLoadMap()
	if hotkeys_registered then
		return
	end
	hotkeys_registered = true
	---@diagnostic disable-next-line: duplicate-set-field
	function events.KeyDown(t)
		if t.Handled then
			return
		end
		if t.Key == const.Keys.BACKSPACE and Keys.IsPressed(const.Keys.CTRL) then
			-- Ignore Windows key-repeat messages when Backspace is held.
			if t.WasPressed then
				t.Handled = true
				return
			end
			if Keys.IsPressed(const.Keys.SHIFT) then
				-- Consume the export shortcut; do not enter the IUP event loop.
				t.Handled = true
				silent_export()
			else
				-- `main()` must wait util Game initialized at earliest
				main()
			end
		end
	end
end
