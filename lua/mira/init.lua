local M = {}

---@type {light?: string, dark?: string}
M.background = {}

---@param opts Config
function M.load(opts)
	-- _C, _P, _U = C, P, U
	C = require("mira.config").extend(opts)

	-- Letting the color scheme change with `set background=light|dark` requires
	-- us to set and store the current color scheme and background options
	-- local style = opts.style or ""
	local curr_bg = vim.o.background
	local next_bg = C.style == "mira_light" and "light" or "dark"
	if curr_bg ~= next_bg then
		if vim.g.colors_name == C.style then
			-- Background has changed, set the style accordingly
			C.style = curr_bg == "light" and (M.background.light or C.background.light) or (M.background.dark or C.background.dark)
		else
			-- Color scheme has changed, set the background accordingly
			vim.o.background = next_bg
		end
	end

	P = require("mira.colors").setup()
	U = require("mira.utils.colors")

	M.background[vim.o.background] = C.style

	require("mira.theme").setup()

	-- C, P, U = _C, _P, _U
end

function M.setup(opts)
	require("mira.config").setup(opts)
end

return M
