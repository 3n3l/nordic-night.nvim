<img width="1545" height="295" alt="nordic_night_logo" src="https://github.com/user-attachments/assets/f7495fde-4ac3-4438-861d-e37e7cfa036a" />


# Nordic Night Themes
Darker, higher-contrast themes using the lovely [Nord color palette](https://nordtheme.com), Neovim port of the [Nordic Night Themes](https://codeberg.org/ashton314/nordic_night) for GNU Emacs.

## Installation
Install with your favorite package manager, e.g. [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{	
	"3n3l/nordic_night.nvim",
	dependencies = { "3n3l/coherent_colors.nvim" },  -- no hard requirement, but recommended
	priority = 1000
}
```

## Customization
```lua
require("nordic_night").setup({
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
})
```
## Extras
### [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)
```Lua
require("lualine").setup({
	-- ...
	opts = {
		-- ...
		theme = "nordic_night",
		-- ...
	},
	--- ...
})
```

## Thanks
- [modus-themes.nvim](https://github.com/miikanissi/modus-themes.nvim/tree/master) and [tokyonight.nvim](https://github.com/folke/tokyonight.nvim) for the initial project structure
- [catppuccin/nvim](https://github.com/catppuccin/nvim) for the customization and highlight groups
