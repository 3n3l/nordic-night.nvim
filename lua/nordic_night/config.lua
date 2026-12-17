local M = {}

---@class Config
---@field style? string
local defaults = {
	-- This theme comes in two styles `nordic_night_dark` and `nordic_night_light`, the style
	-- will be set automatically with `set background = light|dark`.
	background = {
		light = "nordic_night_light",
		dark = "nordic_night_dark",
	},

	transparent = false, -- Transparent background (as supported by the terminal)
	dim_inactive = false, -- "non-current" windows are dimmed

	styles = {
		-- Style to be applied to different syntax groups
		-- Value is any valid attr-list value for `:help nvim_set_hl`
		comments = {},
		conditionals = {},
		loops = {},
		functions = {
			definition = {},
			call = {},
		},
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

	--- You can override specific color groups to use other groups or a hex color.
	--- Refer to `lua/colors/...` for examples.
	custom_colors = {
		all = {},
		nordic_night_light = {},
		nordic_night_dark = {},
	},

	--- You can override specific highlights to use other groups or a hex color.
	--- Refer to `lua/groups/...` for examples.
	custom_highlights = {
		all = {},
		nordic_night_light = {},
		nordic_night_dark = {},
	},
}

---@type Config
M.options = {}

function M.setup(options)
	local user_options = options or {}
	M.options = vim.tbl_deep_extend("force", {}, defaults, user_options)
	M.options.style = vim.o.background == "light" and M.options.background.light or M.options.background.dark
end

function M.get(style)
	M.options.style = style or M.options.style

	-- Letting the color scheme change with `set background=light|dark` requires
	-- us to set and store the current color scheme and background options
	local curr_bg = vim.o.background
	local next_bg = M.options.style == "nordic_night_light" and "light" or "dark"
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

	return M.options
end

return M
