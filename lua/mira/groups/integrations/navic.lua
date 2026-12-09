local M = {}

M.url = "https://github.com/SmiteshP/nvim-navic"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		NavicIconsFile = { fg = palette.blue, bg = palette.none },
		NavicIconsModule = { fg = palette.blue, bg = palette.none },
		NavicIconsNamespace = { fg = palette.blue, bg = palette.none },
		NavicIconsPackage = { fg = palette.blue, bg = palette.none },
		NavicIconsClass = { fg = palette.yellow, bg = palette.none },
		NavicIconsMethod = { fg = palette.blue, bg = palette.none },
		NavicIconsProperty = { fg = palette.green, bg = palette.none },
		NavicIconsField = { fg = palette.green, bg = palette.none },
		NavicIconsConstructor = { fg = palette.blue, bg = palette.none },
		NavicIconsEnum = { fg = palette.green, bg = palette.none },
		NavicIconsInterface = { fg = palette.yellow, bg = palette.none },
		NavicIconsFunction = { fg = palette.blue, bg = palette.none },
		NavicIconsVariable = { fg = palette.flamingo, bg = palette.none },
		NavicIconsConstant = { fg = palette.peach, bg = palette.none },
		NavicIconsString = { fg = palette.green, style = config.styles.strings, bg = palette.none },
		NavicIconsNumber = { fg = palette.peach, bg = palette.none },
		NavicIconsBoolean = { fg = palette.peach, bg = palette.none },
		NavicIconsArray = { fg = palette.peach, bg = palette.none },
		NavicIconsObject = { fg = palette.peach, bg = palette.none },
		NavicIconsKey = { fg = palette.pink, style = config.styles.keywords, bg = palette.none },
		NavicIconsNull = { fg = palette.peach, bg = palette.none },
		NavicIconsEnumMember = { fg = palette.red, bg = palette.none },
		NavicIconsStruct = { fg = palette.blue, bg = palette.none },
		NavicIconsEvent = { fg = palette.blue, bg = palette.none },
		NavicIconsOperator = { fg = palette.sky, bg = palette.none },
		NavicIconsTypeParameter = { fg = palette.blue, bg = palette.none },
		NavicText = { fg = palette.sapphire, bg = palette.none },
		NavicSeparator = { fg = palette.text, bg = palette.none },
	}
end

return M
