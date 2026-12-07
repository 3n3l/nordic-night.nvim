local M = {}

M.url = "https://github.com/SmiteshP/nvim-navic"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	local background = config.integrations.navic.custom_bg or palette.none
	if config.integrations.navic.custom_bg == "lualine" then
		background = palette.mantle
	end
	if background ~= palette.none and string.sub(background, 0, 1) ~= "#" then
		background = U.select_color(background, "none")
	end

	return {
		NavicIconsFile = { fg = palette.blue, bg = background },
		NavicIconsModule = { fg = palette.blue, bg = background },
		NavicIconsNamespace = { fg = palette.blue, bg = background },
		NavicIconsPackage = { fg = palette.blue, bg = background },
		NavicIconsClass = { fg = palette.yellow, bg = background },
		NavicIconsMethod = { fg = palette.blue, bg = background },
		NavicIconsProperty = { fg = palette.green, bg = background },
		NavicIconsField = { fg = palette.green, bg = background },
		NavicIconsConstructor = { fg = palette.blue, bg = background },
		NavicIconsEnum = { fg = palette.green, bg = background },
		NavicIconsInterface = { fg = palette.yellow, bg = background },
		NavicIconsFunction = { fg = palette.blue, bg = background },
		NavicIconsVariable = { fg = palette.flamingo, bg = background },
		NavicIconsConstant = { fg = palette.peach, bg = background },
		NavicIconsString = { fg = palette.green, style = config.styles.strings, bg = background },
		NavicIconsNumber = { fg = palette.peach, bg = background },
		NavicIconsBoolean = { fg = palette.peach, bg = background },
		NavicIconsArray = { fg = palette.peach, bg = background },
		NavicIconsObject = { fg = palette.peach, bg = background },
		NavicIconsKey = { fg = palette.pink, style = config.styles.keywords, bg = background },
		NavicIconsNull = { fg = palette.peach, bg = background },
		NavicIconsEnumMember = { fg = palette.red, bg = background },
		NavicIconsStruct = { fg = palette.blue, bg = background },
		NavicIconsEvent = { fg = palette.blue, bg = background },
		NavicIconsOperator = { fg = palette.sky, bg = background },
		NavicIconsTypeParameter = { fg = palette.blue, bg = background },
		NavicText = { fg = palette.sapphire, bg = background },
		NavicSeparator = { fg = palette.text, bg = background },
	}
end

return M
