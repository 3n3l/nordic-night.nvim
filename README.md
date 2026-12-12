# Mira Themes
TODO: add images here

## Installation

[lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{ "3n3l/mira.nvim", priority = 1000 }
```

[packer.nvim](https://github.com/wbthomason/packer.nvim)

```lua
use({ "3n3l/mira.nvim" })
```

## Customization
```lua
require("mira").setup({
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

	--- You can override specific color groups to use other groups or a hex color.
	--- Refer to `lua/colors/...` for examples.
	custom_colors = {
		all = {},
		mira_light = {},
		mira_dark = {},
	},

	--- You can override specific highlights to use other groups or a hex color.
	--- Refer to `lua/groups/...` for examples.
	custom_highlights = {
		all = {},
		mira_light = {},
		mira_dark = {},
	},
})
```
## Extras
### [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)
```Lua
require("lualine").setup({
	-- ...
	opts = {
		-- ...
		theme = "mira",
		-- ...
	},
	--- ...
})
```

## Thanks
- [modus-themes.nvim](https://github.com/miikanissi/modus-themes.nvim/tree/master) and [tokyonight.nvim](https://github.com/folke/tokyonight.nvim) for the initial project structure
- [catppuccin/nvim](https://github.com/catppuccin/nvim) for the customization and highlight groups
