local M = {}

M.url = "https://github.com/nvim-telescope/telescope.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	local hlgroups = {
		TelescopeBorder = { link = "FloatBorder" },
		TelescopeNormal = { link = "NormalFloat" },
		TelescopePreviewNormal = { link = "TelescopeNormal" },
		TelescopePromptNormal = { link = "TelescopeNormal" },
		TelescopeResultsNormal = { link = "TelescopeNormal" },
		TelescopeTitle = { link = "FloatTitle" },
		TelescopeSelectionCaret = { fg = palette.flamingo, bg = palette.surface0 },
		TelescopeSelection = {
			fg = palette.flamingo,
			bg = palette.surface0,
			style = { "bold" },
		},
		TelescopeMatching = { fg = palette.blue },
		TelescopePromptPrefix = { fg = palette.flamingo },
	}

	-- -- TODO: replace this with a hardcoded style later on
	-- if config.float.solid then
	-- 	hlgroups["TelescopePreviewTitle"] = {
	-- 		fg = palette.crust,
	-- 		bg = palette.green,
	-- 	}
	-- 	hlgroups["TelescopePromptTitle"] = {
	-- 		fg = palette.crust,
	-- 		bg = palette.red,
	-- 	}
	-- 	hlgroups["TelescopeResultsTitle"] = {
	-- 		fg = palette.crust,
	-- 		bg = palette.lavender,
	-- 	}
	-- end

	return hlgroups
end

return M
