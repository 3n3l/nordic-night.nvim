local M = {}

function M.set_color_scheme()
	if vim.g.colors_name then
		vim.cmd("hi clear")
	end

	vim.o.termguicolors = true
	vim.g.colors_name = C.style
end

function M.set_highlight_groups()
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

function M.setup()
	M.set_color_scheme()
	M.set_highlight_groups()
end

return M
