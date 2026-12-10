local M = {}

M.url = "https://github.com/folke/snacks.nvim"

function M.get()
	local hlgroups = {
		SnacksNormal = { link = "Normal" },
		SnacksWinBar = { link = "Title" },
		SnacksBackdrop = { link = "FloatShadow" },
		SnacksNormalNC = { link = "NormalFloat" },
		SnacksWinBarNC = { link = "SnacksWinBar" },

		SnacksNotifierInfo = { fg = P.blue },
		SnacksNotifierIconInfo = { fg = P.blue },
		SnacksNotifierTitleInfo = { fg = P.blue, style = { "italic" } },
		SnacksNotifierFooterInfo = { link = "DiagnosticInfo" },
		SnacksNotifierBorderInfo = { fg = P.blue },
		SnacksNotifierWarn = { fg = P.yellow },
		SnacksNotifierIconWarn = { fg = P.yellow },
		SnacksNotifierTitleWarn = { fg = P.yellow, style = { "italic" } },
		SnacksNotifierBorderWarn = { fg = P.yellow },
		SnacksNotifierFooterWarn = { link = "DiagnosticWarn" },
		SnacksNotifierDebug = { fg = P.peach },
		SnacksNotifierIconDebug = { fg = P.peach },
		SnacksNotifierTitleDebug = { fg = P.peach, style = { "italic" } },
		SnacksNotifierBorderDebug = { fg = P.peach },
		SnacksNotifierFooterDebug = { link = "DiagnosticHint" },
		SnacksNotifierError = { fg = P.red },
		SnacksNotifierIconError = { fg = P.red },
		SnacksNotifierTitleError = { fg = P.red, style = { "italic" } },
		SnacksNotifierBorderError = { fg = P.red },
		SnacksNotifierFooterError = { link = "DiagnosticError" },
		SnacksNotifierTrace = { fg = P.rosewater },
		SnacksNotifierIconTrace = { fg = P.rosewater },
		SnacksNotifierTitleTrace = { fg = P.rosewater, style = { "italic" } },
		SnacksNotifierBorderTrace = { fg = P.rosewater },
		SnacksNotifierFooterTrace = { link = "DiagnosticHint" },

		SnacksDashboardNormal = { link = "Normal" },
		SnacksDashboardDesc = { fg = P.blue },
		SnacksDashboardFile = { fg = P.lavender },
		SnacksDashboardDir = { link = "NonText" },
		SnacksDashboardFooter = { fg = P.yellow, style = { "italic" } },
		SnacksDashboardHeader = { fg = P.blue },
		SnacksDashboardIcon = { fg = P.pink, bold = true },
		SnacksDashboardKey = { fg = P.peach },
		SnacksDashboardTerminal = { link = "SnacksDashboardNormal" },
		SnacksDashboardSpecial = { link = "Special" },
		SnacksDashboardTitle = { link = "Title" },

		SnacksIndent = { fg = P.surface0 },
		SnacksIndentScope = { fg = P.overlay2 },

		SnacksPickerSelected = {
			fg = C.transparent and P.flamingo or P.text,
			bg = C.transparent and P.none or P.surface0,
			style = { "bold" },
		},
		SnacksPickerMatch = { fg = P.blue },

		SnacksPicker = { link = "NormalFloat" },
		SnacksPickerBorder = { link = "FloatBorder" },
		SnacksPickerInputBorder = { link = "SnacksPickerBorder" },
		SnacksPickerInput = { link = "NormalFloat" },
		SnacksPickerPrompt = { fg = P.flamingo },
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
