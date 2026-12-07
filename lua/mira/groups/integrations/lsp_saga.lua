local M = {}

M.url = "https://github.com/nvimdev/lspsaga.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		SagaTitle = { fg = palette.teal, style = { "bold" } },
		SagaBorder = { fg = palette.blue, bg = palette.none },
		SagaNormal = { bg = config.transparent and palette.none or palette.base },
		SagaToggle = { fg = palette.green },
		SagaCount = { fg = palette.overlay1 },
		SagaBeacon = { bg = U.darken(palette.surface0, 0.8, palette.crust) },
		SagaVirtLine = { fg = palette.surface2 },
		SagaSpinner = { fg = palette.mauve, style = { "bold" } },
		SagaSpinnerTitle = { fg = palette.mauve, style = { "bold" } },
		SagaText = { fg = palette.text },
		SagaSelect = { fg = palette.blue, style = { "bold" } },
		SagaSearch = { link = "Search" },
		SagaFinderFname = { fg = palette.subtext0, style = { "bold" } },
		ActionFix = { fg = palette.pink },
		ActionPreviewTitle = { fg = palette.mauve, bg = config.transparent and palette.none or palette.base },
		CodeActionText = { fg = palette.green },
		CodeActionNumber = { fg = palette.pink },
		SagaImpIcon = { fg = palette.pink },
		SagaLightBulb = { link = "DiagnosticSignHint" },
		RenameNormal = { fg = palette.text },
		RenameMatch = { link = "Search" },
		DiagnosticText = { fg = palette.text },
		SagaWinbarSep = { fg = palette.flamingo },
		SagaDetail = { link = "Comment" },
		SagaFileName = { fg = palette.overlay2, style = { "bold" } },
		SagaFolderName = { fg = palette.overlay2, style = { "bold" } },
		SagaInCurrent = { fg = palette.peach },

		-- Lspkind icons support
		LspKindClass = { fg = palette.yellow },
		LspKindConstant = { fg = palette.peach },
		LspKindConstructor = { fg = palette.sapphire },
		LspKindEnum = { fg = palette.yellow },
		LspKindEnumMember = { fg = palette.teal },
		LspKindEvent = { fg = palette.yellow },
		LspKindField = { fg = palette.teal },
		LspKindFile = { fg = palette.rosewater },
		LspKindFunction = { fg = palette.blue },
		LspKindInterface = { fg = palette.yellow },
		LspKindKey = { fg = palette.red },
		LspKindMethod = { fg = palette.blue },
		LspKindModule = { fg = palette.blue },
		LspKindNamespace = { fg = palette.blue },
		LspKindNumber = { fg = palette.peach },
		LspKindOperator = { fg = palette.sky },
		LspKindPackage = { fg = palette.blue },
		LspKindProperty = { fg = palette.teal },
		LspKindStruct = { fg = palette.yellow },
		LspKindTypeParameter = { fg = palette.blue },
		LspKindVariable = { fg = palette.peach },
		LspKindArray = { fg = palette.peach },
		LspKindBoolean = { fg = palette.peach },
		LspKindNull = { fg = palette.yellow },
		LspKindObject = { fg = palette.yellow },
		LspKindString = { fg = palette.green },
		-- ccls-specific icons.
		LspKindTypeAlias = { fg = palette.green },
		LspKindParameter = { fg = palette.blue },
		LspKindStaticMethod = { fg = palette.peach },
		-- Microsoft-specific icons.
		LspKindText = { fg = palette.green },
		LspKindSnippet = { fg = palette.mauve },
		LspKindFolder = { fg = palette.blue },
		LspKindUnit = { fg = palette.green },
		LspKindValue = { fg = palette.peach },
	}
end

function M.custom_kind()
	return {
		File = { "󰈙 ", "LspKindFile" },
		Module = { " ", "LspKindModule" },
		Namespace = { "󰌗 ", "LspKindNamespace" },
		Package = { "󰏖 ", "LspKindPackage" },
		Class = { "󰌗 ", "LspKindClass" },
		Method = { " ", "LspKindMethod" },
		Property = { "󰆧 ", "LspKindProperty" },
		Field = { " ", "LspKindField" },
		Constructor = { " ", "LspKindConstructor" },
		Enum = { "󰒻", "LspKindEnum" },
		Interface = { " ", "LspKindInterface" },
		Function = { "󰊕 ", "LspKindFunction" },
		Variable = { " ", "LspKindVariable" },
		Constant = { " ", "LspKindConstant" },
		String = { "󰀬 ", "LspKindString" },
		Number = { "󰎠 ", "LspKindNumber" },
		Boolean = { " ", "LspKindBoolean" },
		Array = { "󰅪 ", "LspKindArray" },
		Object = { "󰅩 ", "LspKindObject" },
		Key = { "󰌋 ", "LspKindKey" },
		Null = { " ", "LspKindNull" },
		EnumMember = { " ", "LspKindEnumMember" },
		Struct = { "󰌗 ", "LspKindStruct" },
		Event = { " ", "LspKindEvent" },
		Operator = { "󰆕 ", "LspKindOperator" },
		TypeParameter = { "󰊄 ", "LspKindTypeParameter" },
		TypeAlias = { " ", "LspKindTypeAlias" },
		Parameter = { " ", "LspKindParameter" },
		StaticMethod = { "󰠄 ", "LspKindStaticMethod" },
		Macro = { " ", "LspKindMacro" },
		Text = { "󰉿 ", "LspKindText" },
		Snippet = { " ", "LspKindSnippet" },
		Folder = { " ", "LspKindFolder" },
		Unit = { "󰉻 ", "LspKindUnit" },
		Value = { " ", "LspKindValue" },
	}
end

-- Backwards compatibility
function M.custom_colors()
	local C = require("catppuccin.palettes").get_palette()
	return {
		normal_bg = palette.base,
		title_bg = palette.green,
		red = palette.red,
		magenta = palette.maroon,
		orange = palette.peach,
		yellow = palette.yellow,
		green = palette.green,
		cyan = palette.sky,
		blue = palette.blue,
		purple = palette.mauve,
		white = palette.text,
		black = palette.crust,
	}
end

return M
