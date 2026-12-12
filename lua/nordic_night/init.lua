local M = {}

---@param opts Config
function M.setup(opts)
	require("nordic_night.config").setup(opts)
end

---@param style? "nordic_night_light"|"nordic_night_lighter"|"nordic_night_dark"|"nordic_night_darker"
function M.load(style)
	-- Global values used by all following operations
	OPTS = require("nordic_night.config").get(style)
	CLRS = require("nordic_night.colors").get()
	UTIL = require("nordic_night.utils.colors")

	-- Reset highlight groups, set the name of the colorscheme
	if vim.g.colors_name then vim.cmd("hi clear") end
	vim.o.termguicolors = true
	vim.g.colors_name = OPTS.style

	-- Load all highlight groups
	local groups = require("nordic_night.groups").setup()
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
