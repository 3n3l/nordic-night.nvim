local M = {}

M.url = "https://github.com/SmiteshP/nvim-navic"

function M.get()
	return {
		NavicIconsFile = { fg = P.blue, bg = P.none },
		NavicIconsModule = { fg = P.blue, bg = P.none },
		NavicIconsNamespace = { fg = P.blue, bg = P.none },
		NavicIconsPackage = { fg = P.blue, bg = P.none },
		NavicIconsClass = { fg = P.yellow, bg = P.none },
		NavicIconsMethod = { fg = P.blue, bg = P.none },
		NavicIconsProperty = { fg = P.green, bg = P.none },
		NavicIconsField = { fg = P.green, bg = P.none },
		NavicIconsConstructor = { fg = P.blue, bg = P.none },
		NavicIconsEnum = { fg = P.green, bg = P.none },
		NavicIconsInterface = { fg = P.yellow, bg = P.none },
		NavicIconsFunction = { fg = P.blue, bg = P.none },
		NavicIconsVariable = { fg = P.flamingo, bg = P.none },
		NavicIconsConstant = { fg = P.peach, bg = P.none },
		NavicIconsString = { fg = P.green, style = C.styles.strings, bg = P.none },
		NavicIconsNumber = { fg = P.peach, bg = P.none },
		NavicIconsBoolean = { fg = P.peach, bg = P.none },
		NavicIconsArray = { fg = P.peach, bg = P.none },
		NavicIconsObject = { fg = P.peach, bg = P.none },
		NavicIconsKey = { fg = P.pink, style = C.styles.keywords, bg = P.none },
		NavicIconsNull = { fg = P.peach, bg = P.none },
		NavicIconsEnumMember = { fg = P.red, bg = P.none },
		NavicIconsStruct = { fg = P.blue, bg = P.none },
		NavicIconsEvent = { fg = P.blue, bg = P.none },
		NavicIconsOperator = { fg = P.sky, bg = P.none },
		NavicIconsTypeParameter = { fg = P.blue, bg = P.none },
		NavicText = { fg = P.sapphire, bg = P.none },
		NavicSeparator = { fg = P.text, bg = P.none },
	}
end

return M
