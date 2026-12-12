local M = {}

M.url = "https://github.com/folke/snacks.nvim"

function M.get()
	local hlgroups = {
		SnacksNormal = { link = "Normal" },
		SnacksWinBar = { link = "Title" },
		SnacksBackdrop = { link = "FloatShadow" },
		SnacksNormalNC = { link = "NormalFloat" },
		SnacksWinBarNC = { link = "SnacksWinBar" },

		SnacksNotifierInfo = { fg = CLRS.blue },
		SnacksNotifierIconInfo = { fg = CLRS.blue },
		SnacksNotifierTitleInfo = { fg = CLRS.blue, style = { "italic" } },
		SnacksNotifierFooterInfo = { link = "DiagnosticInfo" },
		SnacksNotifierBorderInfo = { fg = CLRS.blue },
		SnacksNotifierWarn = { fg = CLRS.yellow },
		SnacksNotifierIconWarn = { fg = CLRS.yellow },
		SnacksNotifierTitleWarn = { fg = CLRS.yellow, style = { "italic" } },
		SnacksNotifierBorderWarn = { fg = CLRS.yellow },
		SnacksNotifierFooterWarn = { link = "DiagnosticWarn" },
		SnacksNotifierDebug = { fg = CLRS.peach },
		SnacksNotifierIconDebug = { fg = CLRS.peach },
		SnacksNotifierTitleDebug = { fg = CLRS.peach, style = { "italic" } },
		SnacksNotifierBorderDebug = { fg = CLRS.peach },
		SnacksNotifierFooterDebug = { link = "DiagnosticHint" },
		SnacksNotifierError = { fg = CLRS.red },
		SnacksNotifierIconError = { fg = CLRS.red },
		SnacksNotifierTitleError = { fg = CLRS.red, style = { "italic" } },
		SnacksNotifierBorderError = { fg = CLRS.red },
		SnacksNotifierFooterError = { link = "DiagnosticError" },
		SnacksNotifierTrace = { fg = CLRS.rosewater },
		SnacksNotifierIconTrace = { fg = CLRS.rosewater },
		SnacksNotifierTitleTrace = { fg = CLRS.rosewater, style = { "italic" } },
		SnacksNotifierBorderTrace = { fg = CLRS.rosewater },
		SnacksNotifierFooterTrace = { link = "DiagnosticHint" },

		SnacksDashboardNormal = { link = "Normal" },
		SnacksDashboardDesc = { fg = CLRS.blue },
		SnacksDashboardFile = { fg = CLRS.lavender },
		SnacksDashboardDir = { link = "NonText" },
		SnacksDashboardFooter = { fg = CLRS.yellow, style = { "italic" } },
		SnacksDashboardHeader = { fg = CLRS.blue },
		SnacksDashboardIcon = { fg = CLRS.pink, bold = true },
		SnacksDashboardKey = { fg = CLRS.peach },
		SnacksDashboardTerminal = { link = "SnacksDashboardNormal" },
		SnacksDashboardSpecial = { link = "Special" },
		SnacksDashboardTitle = { link = "Title" },

		SnacksIndent = { fg = CLRS.surface0 },
		SnacksIndentScope = { fg = CLRS.overlay2 },

		SnacksPickerSelected = {
			fg = OPTS.transparent and CLRS.flamingo or CLRS.text,
			bg = OPTS.transparent and CLRS.none or CLRS.surface0,
			style = { "bold" },
		},
		SnacksPickerMatch = { fg = CLRS.blue },

		SnacksPicker = { link = "NormalFloat" },
		SnacksPickerBorder = { link = "FloatBorder" },
		SnacksPickerInputBorder = { link = "SnacksPickerBorder" },
		SnacksPickerInput = { link = "NormalFloat" },
		SnacksPickerPrompt = { fg = CLRS.flamingo },
	}

	-- -- TODO: replace this with a hardcoded style later on
	-- if C.float.solid then
	-- 	hlgroups["SnacksPickerTitle"] = {
	-- 		fg = P.crust,
	-- 		bg = P.mauve,
	-- 	}
	-- 	hlgroups["SnacksPickerPreviewTitle"] = {
	-- 		fg = P.crust,
	-- 		bg = P.green,
	-- 	}
	-- 	hlgroups["SnacksPickerInputTitle"] = {
	-- 		fg = P.crust,
	-- 		bg = P.red,
	-- 	}
	-- 	hlgroups["SnacksPickerListTitle"] = {
	-- 		fg = P.crust,
	-- 		bg = P.lavender,
	-- 	}
	-- end

	return hlgroups
end

return M
