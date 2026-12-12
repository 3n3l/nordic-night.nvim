local M = {}

M.url = "https://github.com/echasnovski/mini.nvim"

function M.get()
	local bg_highlight = OPTS.transparent and "NONE" or CLRS.base
	local inactive_bg = OPTS.transparent and "NONE" or CLRS.mantle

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
		MiniDepsTitleError = { bg = CLRS.red, fg = CLRS.base },
		MiniDepsTitleSame = { link = "DiffText" },
		MiniDepsTitleUpdate = { bg = CLRS.green, fg = CLRS.base },

		MiniDiffSignAdd = { fg = CLRS.green },
		MiniDiffSignChange = { fg = CLRS.yellow },
		MiniDiffSignDelete = { fg = CLRS.red },
		MiniDiffOverAdd = { link = "DiffAdd" },
		MiniDiffOverChange = { link = "DiffText" },
		MiniDiffOverContext = { link = "DiffChange" },
		MiniDiffOverDelete = { link = "DiffDelete" },

		MiniFilesBorder = { link = "FloatBorder" },
		MiniFilesBorderModified = { link = "DiagnosticFloatingWarn" },
		MiniFilesCursorLine = { link = "CursorLine" },
		MiniFilesDirectory = { link = "Directory" },
		MiniFilesFile = { fg = CLRS.text },
		MiniFilesNormal = { link = "NormalFloat" },
		MiniFilesTitle = { link = "FloatTitle" },
		MiniFilesTitleFocused = {
			fg = CLRS.subtext0,
			bg = (OPTS.transparent and vim.o.winblend == 0) and CLRS.none or CLRS.mantle,
			style = { "bold" },
		},

		MiniHipatternsFixme = { fg = CLRS.base, bg = CLRS.red, style = { "bold" } },
		MiniHipatternsHack = { fg = CLRS.base, bg = CLRS.yellow, style = { "bold" } },
		MiniHipatternsNote = { fg = CLRS.base, bg = CLRS.sky, style = { "bold" } },
		MiniHipatternsTodo = { fg = CLRS.base, bg = CLRS.teal, style = { "bold" } },

		MiniIconsAzure = { fg = CLRS.sapphire },
		MiniIconsBlue = { fg = CLRS.blue },
		MiniIconsCyan = { fg = CLRS.teal },
		MiniIconsGreen = { fg = CLRS.green },
		MiniIconsGrey = { fg = CLRS.text },
		MiniIconsOrange = { fg = CLRS.peach },
		MiniIconsPurple = { fg = CLRS.mauve },
		MiniIconsRed = { fg = CLRS.red },
		MiniIconsYellow = { fg = CLRS.yellow },

		MiniIndentscopeSymbol = { fg = CLRS.overlay2 },

		MiniJump = { fg = CLRS.overlay2, bg = CLRS.pink },

		MiniJump2dDim = { fg = CLRS.overlay0 },
		MiniJump2dSpot = { bg = CLRS.base, fg = CLRS.peach, style = { "bold", "underline" } },
		MiniJump2dSpotAhead = { bg = CLRS.dim, fg = CLRS.teal },
		MiniJump2dSpotUnique = { bg = CLRS.base, fg = CLRS.sky, style = { "bold" } },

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
		MiniPickBorderText = { fg = CLRS.mauve, bg = (OPTS.transparent and vim.o.winblend == 0) and CLRS.none or CLRS.mantle },
		MiniPickIconDirectory = { link = "Directory" },
		MiniPickIconFile = { link = "MiniPickNormal" },
		MiniPickHeader = { link = "DiagnosticFloatingHint" },
		MiniPickMatchCurrent = {
			fg = CLRS.flamingo,
			bg = CLRS.surface0,
			style = { "bold" },
		},
		MiniPickMatchMarked = { link = "Visual" },
		MiniPickMatchRanges = { link = "DiagnosticFloatingHint" },
		MiniPickNormal = { link = "NormalFloat" },
		MiniPickPreviewLine = { link = "CursorLine" },
		MiniPickPreviewRegion = { link = "IncSearch" },
		MiniPickPrompt = { fg = CLRS.text, bg = OPTS.transparent and CLRS.none or CLRS.mantle },
		MiniPickPromptCaret = {
			fg = CLRS.flamingo,
			bg = OPTS.transparent and CLRS.none or CLRS.mantle,
		},
		MiniPickPromptPrefix = {
			fg = CLRS.flamingo,
			bg = OPTS.transparent and CLRS.none or CLRS.mantle,
		},

		MiniStarterCurrent = {},
		MiniStarterFooter = { fg = CLRS.yellow, style = { "italic" } },
		MiniStarterHeader = { fg = CLRS.blue },
		MiniStarterInactive = { fg = CLRS.surface2, style = OPTS.styles.comments },
		MiniStarterItem = { fg = CLRS.text },
		MiniStarterItemBullet = { fg = CLRS.blue },
		MiniStarterItemPrefix = { fg = CLRS.pink },
		MiniStarterSection = { fg = CLRS.flamingo },
		MiniStarterQuery = { fg = CLRS.green },

		MiniStatuslineDevinfo = { fg = CLRS.subtext1, bg = CLRS.surface1 },
		MiniStatuslineFileinfo = { fg = CLRS.subtext1, bg = CLRS.surface1 },
		MiniStatuslineFilename = { fg = CLRS.text, bg = CLRS.mantle },
		MiniStatuslineInactive = { fg = CLRS.blue, bg = CLRS.mantle },
		MiniStatuslineModeCommand = { fg = CLRS.base, bg = CLRS.peach, style = { "bold" } },
		MiniStatuslineModeInsert = { fg = CLRS.base, bg = CLRS.green, style = { "bold" } },
		MiniStatuslineModeNormal = { fg = CLRS.mantle, bg = CLRS.blue, style = { "bold" } },
		MiniStatuslineModeOther = { fg = CLRS.base, bg = CLRS.teal, style = { "bold" } },
		MiniStatuslineModeReplace = { fg = CLRS.base, bg = CLRS.red, style = { "bold" } },
		MiniStatuslineModeVisual = { fg = CLRS.base, bg = CLRS.mauve, style = { "bold" } },

		MiniSurround = { bg = CLRS.pink, fg = CLRS.surface1 },

		MiniTablineCurrent = { fg = CLRS.text, bg = CLRS.base, sp = CLRS.red, style = { "bold", "italic", "underline" } },
		MiniTablineFill = { bg = bg_highlight },
		MiniTablineHidden = { fg = CLRS.text, bg = inactive_bg },
		MiniTablineModifiedCurrent = { fg = CLRS.red, bg = CLRS.none, style = { "bold", "italic" } },
		MiniTablineModifiedHidden = { fg = CLRS.red, bg = CLRS.none },
		MiniTablineModifiedVisible = { fg = CLRS.red, bg = CLRS.none },
		MiniTablineTabpagesection = { fg = CLRS.surface1, bg = CLRS.base },
		MiniTablineVisible = { bg = CLRS.none },

		MiniTestEmphasis = { style = { "bold" } },
		MiniTestFail = { fg = CLRS.red, style = { "bold" } },
		MiniTestPass = { fg = CLRS.green, style = { "bold" } },

		MiniTrailspace = { bg = CLRS.red },
	}
end

return M
