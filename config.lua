-- code copied from Utilitools by Pentatrate, but i (Penta) made that code so its fine
local imguiHelpers = {}

imguiHelpers.tooltip = function(tooltip)
	if imgui.IsItemHovered() and tooltip ~= nil and (type(tooltip) ~= "string" or imguiHelpers.stringLength(tooltip) > 0) then
		local x, y, offset
		if mods["imgui-scale-fix"] and mods["imgui-scale-fix"].enabled then
			x = imgui.GetIO().MousePos.x
			y = imgui.GetIO().MousePos.y
		else
			x = mouse.rx * imgui.canvasScale
			y = mouse.ry * imgui.canvasScale
		end

		offset = 0
		if mouse.rx > 400 then
			offset = 1
		end
		imgui.SetNextWindowPos(imgui.ImVec2_Float(x, y), imgui.ImGuiCond_Appearing, imgui.ImVec2_Float(offset, 0.5))

		imgui.BeginTooltip()

		imgui.PushTextWrapPos(imgui.GetFontSize() * 7 / 13 * 65)
		imgui.TextUnformatted(tostring(tooltip))
		imgui.PopTextWrapPos()

		imgui.EndTooltip()
	end
end
imguiHelpers.stringLength = function(label)
	local length = 0
	for s in label:gmatch("[^\n]+") do
		length = math.max(length, #s)
	end
	return length
end
imguiHelpers.inputBool = function(label, current, default, tooltip)
	if current == nil then current = default end
	local v = ffi.new("bool[1]", { current })
	imgui.Checkbox(label, v)
	imguiHelpers.tooltip(tooltip)
	return v[0]
end
imguiHelpers.inputColor = function(label, current, default, tooltip, flags)
	if current == nil then current = default end
	local v = ffi.new("float[" .. (current.a and 4 or 3) .. "]",
		current.a and {
			current.r, current.g, current.b, current.a,
		} or {
			current.r, current.g, current.b,
		})
	imgui["ColorEdit" .. (current.a and 4 or 3)](label, v, flags or (2 ^ 5))
	imguiHelpers.tooltip(tooltip)
	return { r = v[0], g = v[1], b = v[2], a = current.a and v[3] or nil }
end

mod.config.DefaultColors = imguiHelpers.inputBool("Disable Themeable", mod.config.DefaultColors, false)
mod.config.invertAtomMap = imguiHelpers.inputBool("Invert Atom Map", mod.config.invertAtomMap, false)
mod.config.main    = imguiHelpers.inputColor("White Color", mod.config.main,    { r = 255, g = 255, b = 255 })
mod.config.outline = imguiHelpers.inputColor("Black Color", mod.config.outline, { r =   0, g =   0, b =   0 })
mod.config.bgVar   = imguiHelpers.inputColor("Grey Color",  mod.config.bgVar,   { r = 205, g = 205, b = 205 })
