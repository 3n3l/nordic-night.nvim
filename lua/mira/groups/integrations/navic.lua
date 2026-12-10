local M = {}

M.url = "https://github.com/SmiteshP/nvim-navic"

function M.get()
	return {
		NavicIconsFile = { fg = CLRS.blue, bg = CLRS.none },
		NavicIconsModule = { fg = CLRS.blue, bg = CLRS.none },
		NavicIconsNamespace = { fg = CLRS.blue, bg = CLRS.none },
		NavicIconsPackage = { fg = CLRS.blue, bg = CLRS.none },
		NavicIconsClass = { fg = CLRS.yellow, bg = CLRS.none },
		NavicIconsMethod = { fg = CLRS.blue, bg = CLRS.none },
		NavicIconsProperty = { fg = CLRS.green, bg = CLRS.none },
		NavicIconsField = { fg = CLRS.green, bg = CLRS.none },
		NavicIconsConstructor = { fg = CLRS.blue, bg = CLRS.none },
		NavicIconsEnum = { fg = CLRS.green, bg = CLRS.none },
		NavicIconsInterface = { fg = CLRS.yellow, bg = CLRS.none },
		NavicIconsFunction = { fg = CLRS.blue, bg = CLRS.none },
		NavicIconsVariable = { fg = CLRS.flamingo, bg = CLRS.none },
		NavicIconsConstant = { fg = CLRS.peach, bg = CLRS.none },
		NavicIconsString = { fg = CLRS.green, style = OPTS.styles.strings, bg = CLRS.none },
		NavicIconsNumber = { fg = CLRS.peach, bg = CLRS.none },
		NavicIconsBoolean = { fg = CLRS.peach, bg = CLRS.none },
		NavicIconsArray = { fg = CLRS.peach, bg = CLRS.none },
		NavicIconsObject = { fg = CLRS.peach, bg = CLRS.none },
		NavicIconsKey = { fg = CLRS.pink, style = OPTS.styles.keywords, bg = CLRS.none },
		NavicIconsNull = { fg = CLRS.peach, bg = CLRS.none },
		NavicIconsEnumMember = { fg = CLRS.red, bg = CLRS.none },
		NavicIconsStruct = { fg = CLRS.blue, bg = CLRS.none },
		NavicIconsEvent = { fg = CLRS.blue, bg = CLRS.none },
		NavicIconsOperator = { fg = CLRS.sky, bg = CLRS.none },
		NavicIconsTypeParameter = { fg = CLRS.blue, bg = CLRS.none },
		NavicText = { fg = CLRS.sapphire, bg = CLRS.none },
		NavicSeparator = { fg = CLRS.text, bg = CLRS.none },
	}
end

return M
