local M = {}

M.url = "https://github.com/folke/snacks.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	local indent_scope_color = U.select_color(config.integrations.snacks.indent_scope_color, "overlay2")

	local hlgroups = {
		SnacksNormal = { link = "Normal" },
		SnacksWinBar = { link = "Title" },
		SnacksBackdrop = { link = "FloatShadow" },
		SnacksNormalNC = { link = "NormalFloat" },
		SnacksWinBarNC = { link = "SnacksWinBar" },

		SnacksNotifierInfo = { fg = palette.blue },
		SnacksNotifierIconInfo = { fg = palette.blue },
		SnacksNotifierTitleInfo = { fg = palette.blue, style = { "italic" } },
		SnacksNotifierFooterInfo = { link = "DiagnosticInfo" },
		SnacksNotifierBorderInfo = { fg = palette.blue },
		SnacksNotifierWarn = { fg = palette.yellow },
		SnacksNotifierIconWarn = { fg = palette.yellow },
		SnacksNotifierTitleWarn = { fg = palette.yellow, style = { "italic" } },
		SnacksNotifierBorderWarn = { fg = palette.yellow },
		SnacksNotifierFooterWarn = { link = "DiagnosticWarn" },
		SnacksNotifierDebug = { fg = palette.peach },
		SnacksNotifierIconDebug = { fg = palette.peach },
		SnacksNotifierTitleDebug = { fg = palette.peach, style = { "italic" } },
		SnacksNotifierBorderDebug = { fg = palette.peach },
		SnacksNotifierFooterDebug = { link = "DiagnosticHint" },
		SnacksNotifierError = { fg = palette.red },
		SnacksNotifierIconError = { fg = palette.red },
		SnacksNotifierTitleError = { fg = palette.red, style = { "italic" } },
		SnacksNotifierBorderError = { fg = palette.red },
		SnacksNotifierFooterError = { link = "DiagnosticError" },
		SnacksNotifierTrace = { fg = palette.rosewater },
		SnacksNotifierIconTrace = { fg = palette.rosewater },
		SnacksNotifierTitleTrace = { fg = palette.rosewater, style = { "italic" } },
		SnacksNotifierBorderTrace = { fg = palette.rosewater },
		SnacksNotifierFooterTrace = { link = "DiagnosticHint" },

		SnacksDashboardNormal = { link = "Normal" },
		SnacksDashboardDesc = { fg = palette.blue },
		SnacksDashboardFile = { fg = palette.lavender },
		SnacksDashboardDir = { link = "NonText" },
		SnacksDashboardFooter = { fg = palette.yellow, style = { "italic" } },
		SnacksDashboardHeader = { fg = palette.blue },
		SnacksDashboardIcon = { fg = palette.pink, bold = true },
		SnacksDashboardKey = { fg = palette.peach },
		SnacksDashboardTerminal = { link = "SnacksDashboardNormal" },
		SnacksDashboardSpecial = { link = "Special" },
		SnacksDashboardTitle = { link = "Title" },

		SnacksIndent = { fg = palette.surface0 },
		SnacksIndentScope = { fg = indent_scope_color },

		SnacksPickerSelected = {
			fg = config.transparent and palette.flamingo or palette.text,
			bg = config.transparent and palette.none or palette.surface0,
			style = { "bold" },
		},
		SnacksPickerMatch = { fg = palette.blue },

		SnacksPicker = { link = "NormalFloat" },
		SnacksPickerBorder = { link = "FloatBorder" },
		SnacksPickerInputBorder = { link = "SnacksPickerBorder" },
		SnacksPickerInput = { link = "NormalFloat" },
		SnacksPickerPrompt = { fg = palette.flamingo },
	}

	-- -- TODO: replace this with a hardcoded style later on
	-- if config.float.solid then
	-- 	hlgroups["SnacksPickerTitle"] = {
	-- 		fg = palette.crust,
	-- 		bg = palette.mauve,
	-- 	}
	-- 	hlgroups["SnacksPickerPreviewTitle"] = {
	-- 		fg = palette.crust,
	-- 		bg = palette.green,
	-- 	}
	-- 	hlgroups["SnacksPickerInputTitle"] = {
	-- 		fg = palette.crust,
	-- 		bg = palette.red,
	-- 	}
	-- 	hlgroups["SnacksPickerListTitle"] = {
	-- 		fg = palette.crust,
	-- 		bg = palette.lavender,
	-- 	}
	-- end

	return hlgroups
end

return M
