themeable = {}

function themeable.getChannel0()
	if mod.config.DefaultColors then return end
	return mod.config.main
end
function themeable.getChannel1()
	if mod.config.DefaultColors then return end
	return mod.config.outline
end
function themeable.getChannel2()
	if mod.config.DefaultColors then return end
	return mod.config.bgVar
end
function themeable.getPalette(doChannel2, channel2, channel3, channel4, channel5, channel6, channel7)
	themeable.pallete = {
		[0] = themeable.getChannel0() or { r = 255, g = 255, b = 255 },
		[1] = themeable.getChannel1() or { r =   0, g =   0, b =   0 },
		[2] = doChannel2 and themeable.getChannel2() or channel2 or not doChannel2 and { r = 255, g =   0, b =   0 } or { r = 205, g = 205, b = 205 },
		[3] = channel3 or { r =   0, g =   0, b = 255 },
		[4] = channel4 or { r =   0, g = 255, b =   0 },
		[5] = channel5 or { r = 255, g = 255, b =   0 },
		[6] = channel6 or { r = 255, g =   0, b = 255 },
		[7] = channel7 or { r =   0, g = 255, b = 255 },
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

if mod.config.mainR then
	mod.config.main    = { r = mod.config.mainR,    g = mod.config.mainG,    b = mod.config.mainB    }
	mod.config.outline = { r = mod.config.outlineR, g = mod.config.outlineG, b = mod.config.outlineB }
	mod.config.bgVar   = { r = mod.config.bgVarR,   g = mod.config.bgVarG,   b = mod.config.bgVarB   }
	mod.config.mainR,    mod.config.mainG,    mod.config.mainB = nil
	mod.config.outlineR, mod.config.outlineG, mod.config.outlineB = nil
	mod.config.bgVarR,   mod.config.bgVarG,   mod.config.bgVarB = nil
	bbp.utils.saveConfig(mod.id)
end
