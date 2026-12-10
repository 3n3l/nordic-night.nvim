local M = {}

---@class Config
---@field style? string
local defaults = {
	-- This theme comes in two styles `mira_dark` and `mira_light`, the style
	-- will be set automatically with `set background = light|dark`.
	background = {
		light = "mira_light",
		dark = "mira_dark",
	},

	transparent = false, -- Transparent background (as supported by the terminal)
	dim_inactive = false, -- "non-current" windows are dimmed
	hide_inactive_statusline = false, -- Hide statuslines on inactive windows. Works with the standard **StatusLine**, **LuaLine** and **mini.statusline**

	styles = {
		-- Style to be applied to different syntax groups
		-- Value is any valid attr-list value for `:help nvim_set_hl`
		comments = { "italic" },
		conditionals = { "italic" },
		loops = {},
		functions = {},
		keywords = {},
		strings = {},
		variables = {},
		numbers = {},
		booleans = {},
		properties = {},
		types = {},
		operators = {},
		-- miscs = {}, -- Uncomment to turn off hard-coded styles
	},

	lsp_styles = {
		virtual_text = {
			errors = { "italic" },
			hints = { "italic" },
			warnings = { "italic" },
			information = { "italic" },
			ok = { "italic" },
		},
		underlines = {
			errors = { "undercurl" },
			hints = { "undercurl" },
			warnings = { "undercurl" },
			information = { "undercurl" },
			ok = { "undercurl" },
		},
		inlay_hints = {
			background = true,
		},
	},

	--- You can override specific color groups to use other groups or a hex color
	--- Function will be called with a Colorscheme table
	--- Refer to `lua/mira_light.lua` or `lua/mira_dark.lua` for the Palette table
	---@param palette Palette
	on_colors = function(palette) end,

	--- You can override specific highlights to use other groups or a hex color
	--- Function will be called with a Highlights and Colorscheme table
	--- Refer to `lua/mira_light.lua` or `lua/mira_dark.lua` for the Highlights and ColorScheme table
	---@param highlights Highlights
	---@param palette Palette
	on_highlights = function(highlights, palette) end,
}

---@type Config
M.options = {}

function M.setup(options)
	local user_options = options or {}
	M.options = vim.tbl_deep_extend("force", {}, defaults, user_options)
	M.options.style = vim.o.background == "light" and M.options.background.light or M.options.background.dark
end

---@param style? "mira_light"|"mira_dark"|"mira_placeholder"
function M.load(style)
	M.options.style = style or M.options.style

	-- Letting the color scheme change with `set background=light|dark` requires
	-- us to set and store the current color scheme and background options
	local curr_bg = vim.o.background
	local next_bg = M.options.style == "mira_light" and "light" or "dark"
	if curr_bg ~= next_bg then
		if vim.g.colors_name == M.options.style then
			-- Background has changed, set the style accordingly
			M.options.style = curr_bg == "light" and M.options.background.light or M.options.background.dark
		else
			-- Color scheme has changed, set the background accordingly
			vim.o.background = next_bg
		end
	end

	-- Store the current style so that style will be applied when changing the background
	M.options.background[vim.o.background] = M.options.style

	-- Global values used by all following operations
	OPTS = M.options
	CLRS = require("mira.colors").get()
	UTIL = require("mira.utils.colors")

	-- Reset highlight groups, set the name of the colorscheme
	if vim.g.colors_name
		then vim.cmd("hi clear")
	end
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
