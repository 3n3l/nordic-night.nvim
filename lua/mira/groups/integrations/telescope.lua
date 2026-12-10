local M = {}

M.url = "https://github.com/nvim-telescope/telescope.nvim"

function M.get()
	local hlgroups = {
		TelescopeBorder = { link = "FloatBorder" },
		TelescopeNormal = { link = "NormalFloat" },
		TelescopePreviewNormal = { link = "TelescopeNormal" },
		TelescopePromptNormal = { link = "TelescopeNormal" },
		TelescopeResultsNormal = { link = "TelescopeNormal" },
		TelescopeTitle = { link = "FloatTitle" },
		TelescopeSelectionCaret = { fg = CLRS.flamingo, bg = CLRS.surface0 },
		TelescopeSelection = {
			fg = CLRS.flamingo,
			bg = CLRS.surface0,
			style = { "bold" },
		},
		TelescopeMatching = { fg = CLRS.blue },
		TelescopePromptPrefix = { fg = CLRS.flamingo },
	}

	-- -- TODO: replace this with a hardcoded style later on
	-- if C.float.solid then
	-- 	hlgroups["TelescopePreviewTitle"] = {
	-- 		fg = P.crust,
	-- 		bg = P.green,
	-- 	}
	-- 	hlgroups["TelescopePromptTitle"] = {
	-- 		fg = P.crust,
	-- 		bg = P.red,
	-- 	}
	-- 	hlgroups["TelescopeResultsTitle"] = {
	-- 		fg = P.crust,
	-- 		bg = P.lavender,
	-- 	}
	-- end

	return hlgroups
end

return M
