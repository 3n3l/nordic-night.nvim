local M = {}

M.url = "https://github.com/echasnovski/mini.nvim"

function M.get()
	local bg_highlight = C.transparent and "NONE" or P.base
	local inactive_bg = C.transparent and "NONE" or P.mantle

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
		MiniDepsTitleError = { bg = P.red, fg = P.base },
		MiniDepsTitleSame = { link = "DiffText" },
		MiniDepsTitleUpdate = { bg = P.green, fg = P.base },

		MiniDiffSignAdd = { fg = P.green },
		MiniDiffSignChange = { fg = P.yellow },
		MiniDiffSignDelete = { fg = P.red },
		MiniDiffOverAdd = { link = "DiffAdd" },
		MiniDiffOverChange = { link = "DiffText" },
		MiniDiffOverContext = { link = "DiffChange" },
		MiniDiffOverDelete = { link = "DiffDelete" },

		MiniFilesBorder = { link = "FloatBorder" },
		MiniFilesBorderModified = { link = "DiagnosticFloatingWarn" },
		MiniFilesCursorLine = { link = "CursorLine" },
		MiniFilesDirectory = { link = "Directory" },
		MiniFilesFile = { fg = P.text },
		MiniFilesNormal = { link = "NormalFloat" },
		MiniFilesTitle = { link = "FloatTitle" },
		MiniFilesTitleFocused = {
			fg = P.subtext0,
			bg = (C.transparent and vim.o.winblend == 0) and P.none or P.mantle,
			style = { "bold" },
		},

		MiniHipatternsFixme = { fg = P.base, bg = P.red, style = { "bold" } },
		MiniHipatternsHack = { fg = P.base, bg = P.yellow, style = { "bold" } },
		MiniHipatternsNote = { fg = P.base, bg = P.sky, style = { "bold" } },
		MiniHipatternsTodo = { fg = P.base, bg = P.teal, style = { "bold" } },

		MiniIconsAzure = { fg = P.sapphire },
		MiniIconsBlue = { fg = P.blue },
		MiniIconsCyan = { fg = P.teal },
		MiniIconsGreen = { fg = P.green },
		MiniIconsGrey = { fg = P.text },
		MiniIconsOrange = { fg = P.peach },
		MiniIconsPurple = { fg = P.mauve },
		MiniIconsRed = { fg = P.red },
		MiniIconsYellow = { fg = P.yellow },

		MiniIndentscopeSymbol = { fg = P.overlay2 },

		MiniJump = { fg = P.overlay2, bg = P.pink },

		MiniJump2dDim = { fg = P.overlay0 },
		MiniJump2dSpot = { bg = P.base, fg = P.peach, style = { "bold", "underline" } },
		MiniJump2dSpotAhead = { bg = P.dim, fg = P.teal },
		MiniJump2dSpotUnique = { bg = P.base, fg = P.sky, style = { "bold" } },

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
		MiniPickBorderText = { fg = P.mauve, bg = (C.transparent and vim.o.winblend == 0) and P.none or P.mantle },
		MiniPickIconDirectory = { link = "Directory" },
		MiniPickIconFile = { link = "MiniPickNormal" },
		MiniPickHeader = { link = "DiagnosticFloatingHint" },
		MiniPickMatchCurrent = {
			fg = P.flamingo,
			bg = P.surface0,
			style = { "bold" },
		},
		MiniPickMatchMarked = { link = "Visual" },
		MiniPickMatchRanges = { link = "DiagnosticFloatingHint" },
		MiniPickNormal = { link = "NormalFloat" },
		MiniPickPreviewLine = { link = "CursorLine" },
		MiniPickPreviewRegion = { link = "IncSearch" },
		MiniPickPrompt = { fg = P.text, bg = C.transparent and P.none or P.mantle },
		MiniPickPromptCaret = {
			fg = P.flamingo,
			bg = C.transparent and P.none or P.mantle,
		},
		MiniPickPromptPrefix = {
			fg = P.flamingo,
			bg = C.transparent and P.none or P.mantle,
		},

		MiniStarterCurrent = {},
		MiniStarterFooter = { fg = P.yellow, style = { "italic" } },
		MiniStarterHeader = { fg = P.blue },
		MiniStarterInactive = { fg = P.surface2, style = C.styles.comments },
		MiniStarterItem = { fg = P.text },
		MiniStarterItemBullet = { fg = P.blue },
		MiniStarterItemPrefix = { fg = P.pink },
		MiniStarterSection = { fg = P.flamingo },
		MiniStarterQuery = { fg = P.green },

		MiniStatuslineDevinfo = { fg = P.subtext1, bg = P.surface1 },
		MiniStatuslineFileinfo = { fg = P.subtext1, bg = P.surface1 },
		MiniStatuslineFilename = { fg = P.text, bg = P.mantle },
		MiniStatuslineInactive = { fg = P.blue, bg = P.mantle },
		MiniStatuslineModeCommand = { fg = P.base, bg = P.peach, style = { "bold" } },
		MiniStatuslineModeInsert = { fg = P.base, bg = P.green, style = { "bold" } },
		MiniStatuslineModeNormal = { fg = P.mantle, bg = P.blue, style = { "bold" } },
		MiniStatuslineModeOther = { fg = P.base, bg = P.teal, style = { "bold" } },
		MiniStatuslineModeReplace = { fg = P.base, bg = P.red, style = { "bold" } },
		MiniStatuslineModeVisual = { fg = P.base, bg = P.mauve, style = { "bold" } },

		MiniSurround = { bg = P.pink, fg = P.surface1 },

		MiniTablineCurrent = { fg = P.text, bg = P.base, sp = P.red, style = { "bold", "italic", "underline" } },
		MiniTablineFill = { bg = bg_highlight },
		MiniTablineHidden = { fg = P.text, bg = inactive_bg },
		MiniTablineModifiedCurrent = { fg = P.red, bg = P.none, style = { "bold", "italic" } },
		MiniTablineModifiedHidden = { fg = P.red, bg = P.none },
		MiniTablineModifiedVisible = { fg = P.red, bg = P.none },
		MiniTablineTabpagesection = { fg = P.surface1, bg = P.base },
		MiniTablineVisible = { bg = P.none },

		MiniTestEmphasis = { style = { "bold" } },
		MiniTestFail = { fg = P.red, style = { "bold" } },
		MiniTestPass = { fg = P.green, style = { "bold" } },

		MiniTrailspace = { bg = P.red },
	}
end

return M
