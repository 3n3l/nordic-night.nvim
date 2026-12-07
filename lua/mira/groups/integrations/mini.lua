local M = {}

M.url = "https://github.com/echasnovski/mini.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	local transparent = config.transparent
	local bg_highlight = transparent and "NONE" or palette.base

	local inactive_bg = transparent and "NONE" or palette.mantle

	local indentscope_color = U.select_color(config.integrations.mini.indentscope_color, "overlay2")
	return {
		MiniAnimateCursor = { style = { "reverse", "nocombine" } },
		MiniAnimateNormalFloat = { link = "NormalFloat" },

		MiniClueBorder = { link = "FloatBorder" },
		MiniClueDescGroup = { link = "DiagnosticFloatingWarn" },
		MiniClueDescSingle = { link = "NormalFloat" },
		MiniClueNextKey = { link = "DiagnosticFloatingHint" },
		MiniClueNextKeyWithPostkeys = { link = "DiagnosticFloatingError" },
		MiniClueSeparator = { link = "DiagnosticFloatingInfo" },
		MiniClueTitle = { link = "FloatTitle" },

		MiniCompletionActiveParameter = { style = { "underline" } },

		MiniCursorword = { style = { "underline" } },
		MiniCursorwordCurrent = { style = { "underline" } },

		MiniDepsChangeAdded = { link = "diffAdded" },
		MiniDepsChangeRemoved = { link = "diffRemoved" },
		MiniDepsHint = { link = "DiagnosticHint" },
		MiniDepsInfo = { link = "DiagnosticInfo" },
		MiniDepsMsgBreaking = { link = "DiagnosticWarn" },
		MiniDepsPlaceholder = { link = "Comment" },
		MiniDepsTitle = { link = "Title" },
		MiniDepsTitleError = { bg = palette.red, fg = palette.base },
		MiniDepsTitleSame = { link = "DiffText" },
		MiniDepsTitleUpdate = { bg = palette.green, fg = palette.base },

		MiniDiffSignAdd = { fg = palette.green },
		MiniDiffSignChange = { fg = palette.yellow },
		MiniDiffSignDelete = { fg = palette.red },
		MiniDiffOverAdd = { link = "DiffAdd" },
		MiniDiffOverChange = { link = "DiffText" },
		MiniDiffOverContext = { link = "DiffChange" },
		MiniDiffOverDelete = { link = "DiffDelete" },

		MiniFilesBorder = { link = "FloatBorder" },
		MiniFilesBorderModified = { link = "DiagnosticFloatingWarn" },
		MiniFilesCursorLine = { link = "CursorLine" },
		MiniFilesDirectory = { link = "Directory" },
		MiniFilesFile = { fg = palette.text },
		MiniFilesNormal = { link = "NormalFloat" },
		MiniFilesTitle = { link = "FloatTitle" },
		MiniFilesTitleFocused = config.float.solid and {
			fg = palette.crust,
			bg = palette.mauve,
		} or {
			fg = palette.subtext0,
			bg = (config.float.transparent and vim.o.winblend == 0) and palette.none or palette.mantle,
			style = { "bold" },
		},

		MiniHipatternsFixme = { fg = palette.base, bg = palette.red, style = { "bold" } },
		MiniHipatternsHack = { fg = palette.base, bg = palette.yellow, style = { "bold" } },
		MiniHipatternsNote = { fg = palette.base, bg = palette.sky, style = { "bold" } },
		MiniHipatternsTodo = { fg = palette.base, bg = palette.teal, style = { "bold" } },

		MiniIconsAzure = { fg = palette.sapphire },
		MiniIconsBlue = { fg = palette.blue },
		MiniIconsCyan = { fg = palette.teal },
		MiniIconsGreen = { fg = palette.green },
		MiniIconsGrey = { fg = palette.text },
		MiniIconsOrange = { fg = palette.peach },
		MiniIconsPurple = { fg = palette.mauve },
		MiniIconsRed = { fg = palette.red },
		MiniIconsYellow = { fg = palette.yellow },

		MiniIndentscopeSymbol = { fg = indentscope_color },

		MiniJump = { fg = palette.overlay2, bg = palette.pink },

		MiniJump2dDim = { fg = palette.overlay0 },
		MiniJump2dSpot = { bg = palette.base, fg = palette.peach, style = { "bold", "underline" } },
		MiniJump2dSpotAhead = { bg = palette.dim, fg = palette.teal },
		MiniJump2dSpotUnique = { bg = palette.base, fg = palette.sky, style = { "bold" } },

		MiniMapNormal = { link = "NormalFloat" },
		MiniMapSymbolCount = { link = "Special" },
		MiniMapSymbolLine = { link = "Title" },
		MiniMapSymbolView = { link = "Delimiter" },

		MiniNotifyBorder = { link = "FloatBorder" },
		MiniNotifyNormal = { link = "NormalFloat" },
		MiniNotifyTitle = { link = "FloatTitle" },

		MiniOperatorsExchangeFrom = { link = "IncSearch" },

		MiniPickBorder = { link = "FloatBorder" },
		MiniPickBorderBusy = { link = "DiagnosticFloatingWarn" },
		MiniPickBorderText = config.float.solid and {
			fg = palette.crust,
			bg = palette.mauve,
		} or { fg = palette.mauve, bg = (config.float.transparent and vim.o.winblend == 0) and palette.none or palette.mantle },
		MiniPickIconDirectory = { link = "Directory" },
		MiniPickIconFile = { link = "MiniPickNormal" },
		MiniPickHeader = { link = "DiagnosticFloatingHint" },
		MiniPickMatchCurrent = {
			fg = palette.flamingo,
			bg = palette.surface0,
			style = { "bold" },
		},
		MiniPickMatchMarked = { link = "Visual" },
		MiniPickMatchRanges = { link = "DiagnosticFloatingHint" },
		MiniPickNormal = { link = "NormalFloat" },
		MiniPickPreviewLine = { link = "CursorLine" },
		MiniPickPreviewRegion = { link = "IncSearch" },
		MiniPickPrompt = { fg = palette.text, bg = config.float.transparent and palette.none or palette.mantle },
		MiniPickPromptCaret = {
			fg = palette.flamingo,
			bg = config.float.transparent and palette.none or palette.mantle,
		},
		MiniPickPromptPrefix = {
			fg = palette.flamingo,
			bg = config.float.transparent and palette.none or palette.mantle,
		},

		MiniStarterCurrent = {},
		MiniStarterFooter = { fg = palette.yellow, style = { "italic" } },
		MiniStarterHeader = { fg = palette.blue },
		MiniStarterInactive = { fg = palette.surface2, style = config.styles.comments },
		MiniStarterItem = { fg = palette.text },
		MiniStarterItemBullet = { fg = palette.blue },
		MiniStarterItemPrefix = { fg = palette.pink },
		MiniStarterSection = { fg = palette.flamingo },
		MiniStarterQuery = { fg = palette.green },

		MiniStatuslineDevinfo = { fg = palette.subtext1, bg = palette.surface1 },
		MiniStatuslineFileinfo = { fg = palette.subtext1, bg = palette.surface1 },
		MiniStatuslineFilename = { fg = palette.text, bg = palette.mantle },
		MiniStatuslineInactive = { fg = palette.blue, bg = palette.mantle },
		MiniStatuslineModeCommand = { fg = palette.base, bg = palette.peach, style = { "bold" } },
		MiniStatuslineModeInsert = { fg = palette.base, bg = palette.green, style = { "bold" } },
		MiniStatuslineModeNormal = { fg = palette.mantle, bg = palette.blue, style = { "bold" } },
		MiniStatuslineModeOther = { fg = palette.base, bg = palette.teal, style = { "bold" } },
		MiniStatuslineModeReplace = { fg = palette.base, bg = palette.red, style = { "bold" } },
		MiniStatuslineModeVisual = { fg = palette.base, bg = palette.mauve, style = { "bold" } },

		MiniSurround = { bg = palette.pink, fg = palette.surface1 },

		MiniTablineCurrent = { fg = palette.text, bg = palette.base, sp = palette.red, style = { "bold", "italic", "underline" } },
		MiniTablineFill = { bg = bg_highlight },
		MiniTablineHidden = { fg = palette.text, bg = inactive_bg },
		MiniTablineModifiedCurrent = { fg = palette.red, bg = palette.none, style = { "bold", "italic" } },
		MiniTablineModifiedHidden = { fg = palette.red, bg = palette.none },
		MiniTablineModifiedVisible = { fg = palette.red, bg = palette.none },
		MiniTablineTabpagesection = { fg = palette.surface1, bg = palette.base },
		MiniTablineVisible = { bg = palette.none },

		MiniTestEmphasis = { style = { "bold" } },
		MiniTestFail = { fg = palette.red, style = { "bold" } },
		MiniTestPass = { fg = palette.green, style = { "bold" } },

		MiniTrailspace = { bg = palette.red },
	}
end

return M
