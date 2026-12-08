local M = {}

---@class Config
---@field style? string
local defaults = {
	-- This theme comes in two styles `mira_dark` and `mira_light`, the style
	-- will be set automatically with `set background = light|dark`.
	background = {
		light = "mira_light",
		dark = "mira_dark"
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

	-- If lazy.nvim is used a the plugin manager we will use all installed plugins automatically.
	-- Otherwise, all plugin integrations will be installed.
	integrations = {},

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
local user_options = {}

---@param options Config|nil
function M.setup(options)
	user_options = options or {}
	M.options = vim.tbl_deep_extend("force", {}, defaults, user_options)
end

---@param opts? Config
function M.extend(opts)
	return opts and vim.tbl_deep_extend("force", {}, M.options, opts) or M.options
end

M.setup()

return M
