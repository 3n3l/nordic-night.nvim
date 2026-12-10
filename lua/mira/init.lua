local M = {}

---@param opts Config
function M.setup(opts)
	require("mira.config").setup(opts)
end

---@param style? "mira_light"|"mira_dark"|"mira_placeholder"
function M.load(style)
	-- Global values used by all following operations
	OPTS = require("mira.config").get(style)
	CLRS = require("mira.colors").get()
	UTIL = require("mira.utils.colors")

	-- Reset highlight groups, set the name of the colorscheme
	if vim.g.colors_name then vim.cmd("hi clear") end
	vim.o.termguicolors = true
	vim.g.colors_name = OPTS.style

	-- Load all highlight groups
	local groups = require("mira.groups").setup()
	for name, group in pairs(groups) do
		if group.style then
			for _, style in ipairs(group.style) do
				group[style] = true
			end
		end
		group.style = nil
		vim.api.nvim_set_hl(0, name, group)
	end
end

return M
