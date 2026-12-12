themeable = {}

function themeable.getChannel0()
	if mods.themeable.config.DefaultColors then return end
	return { r = mods.themeable.config.mainR,    g = mods.themeable.config.mainG,    b = mods.themeable.config.mainB    }
end
function themeable.getChannel1()
	if mods.themeable.config.DefaultColors then return end
	return { r = mods.themeable.config.outlineR, g = mods.themeable.config.outlineG, b = mods.themeable.config.outlineB }
end
function themeable.getChannel2()
	if mods.themeable.config.DefaultColors then return end
	return { r = mods.themeable.config.bgVarR,   g = mods.themeable.config.bgVarG,   b = mods.themeable.config.bgVarB   }
end
function themeable.getPalette(doChannel2, channel2, channel3, channel4, channel5, channel6, channel7)
	themeable.pallete = {
		[0] = themeable.getChannel0() or { r = 255, g = 255, b = 255 },
		[1] = themeable.getChannel1() or { r =   0, g =   0, b =   0 },
		[2] = doChannel2 and themeable.getChannel2() or channel2 or { r = 205, g = 205, b = 205 },
		[3] = channel3 or { r = 255, g = 255, b = 255},
		[4] = channel4 or { r = 255, g = 255, b = 255},
		[5] = channel5 or { r = 255, g = 255, b = 255},
		[6] = channel6 or { r = 255, g = 255, b = 255},
		[7] = channel7 or { r = 255, g = 255, b = 255},
	}
	return themeable.pallete
end
function themeable.draw(func, showBadColors, shaderSupport, ...)
	local badColors = shuv.showBadColors
	if showBadColors ~= nil and badColors ~= showBadColors then
		shuv.showBadColors = showBadColors
		shuv.updatepal()
	end
	shuv.drawWithPalette(func, themeable.getPalette(...), shaderSupport)
	if badColors ~= shuv.showBadColors then
		shuv.showBadColors = badColors
		shuv.updatepal()
	end
end

themeable.getPalette()
