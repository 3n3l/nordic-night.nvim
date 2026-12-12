return function()
	local transparent_bg = OPTS.transparent and "NONE" or CLRS.mantle

	return {
		normal = {
			a = { bg = CLRS.blue, fg = CLRS.mantle, gui = "bold" },
			b = { bg = CLRS.surface0, fg = CLRS.blue },
			c = { bg = transparent_bg, fg = CLRS.text },
		},

		insert = {
			a = { bg = CLRS.green, fg = CLRS.base, gui = "bold" },
			b = { bg = CLRS.surface0, fg = CLRS.green },
		},

		terminal = {
			a = { bg = CLRS.green, fg = CLRS.base, gui = "bold" },
			b = { bg = CLRS.surface0, fg = CLRS.green },
		},

		command = {
			a = { bg = CLRS.peach, fg = CLRS.base, gui = "bold" },
			b = { bg = CLRS.surface0, fg = CLRS.peach },
		},
		visual = {
			a = { bg = CLRS.mauve, fg = CLRS.base, gui = "bold" },
			b = { bg = CLRS.surface0, fg = CLRS.mauve },
		},
		replace = {
			a = { bg = CLRS.red, fg = CLRS.base, gui = "bold" },
			b = { bg = CLRS.surface0, fg = CLRS.red },
		},
		inactive = {
			a = { bg = transparent_bg, fg = CLRS.blue },
			b = { bg = transparent_bg, fg = CLRS.surface1, gui = "bold" },
			c = { bg = transparent_bg, fg = CLRS.overlay0 },
		},
	}
end
