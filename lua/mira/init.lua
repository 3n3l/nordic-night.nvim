local M = {}

---@type {light?: string, dark?: string}
M.styles = {}

---@param opts? Config
function M.load(opts)
	-- the user has set a style in his config or calls this function with a style
	-- both cases are respected by extending the config with opts
	local config = require("mira.config").extend(opts)

	-- if no style was enforced via opts we might set it depending on the background
	if config.style == "auto" then
		config.style = vim.o.background == "light" and "mira_light" or "mira_dark"
	end

	-- letting the color scheme change with `set background=light|dark` requires to
	-- set and store the current color scheme and background options
	local curr_bg = vim.o.background
	local next_bg = config.style == "mira_light" and "light" or "dark"
	if curr_bg ~= next_bg then
		if vim.g.colors_name == config.style then
			config.style = curr_bg == "light" and (M.styles.light or "mira_light") or (M.styles.dark or "mira_dark")
		else
			vim.o.background = next_bg
		end
	end

	M.styles[vim.o.background] = config.style

	return require("mira.theme").setup(config)
end

function M.setup(opts)
	require("mira.config").setup(opts)
end

return M
