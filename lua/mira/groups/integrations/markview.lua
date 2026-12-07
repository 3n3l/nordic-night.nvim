local M = {}

M.url = "https://github.com/OXY2DEV/markview.nvim"

-- markview.nvim highlight groups:
-- https://github.com/OXY2DEV/markview.nvim#-highlight-groups

---@param config Config
---@param palette Palette
function M.get(config, palette)
	local darkening_percentage = config.transparent and U.vary_color({ latte = 0.15 }, 0.28) or 0.095

	local blockquote_bg = not config.transparent and palette.mantle or nil

	local groups = {
		MarkviewBlockQuoteDefault = { fg = palette.overlay2, bg = palette.mantle },
		MarkviewBlockQuoteError = { fg = palette.red, bg = U.darken(palette.red, darkening_percentage, blockquote_bg) },
		MarkviewBlockQuoteNote = { fg = palette.blue, bg = U.darken(palette.blue, darkening_percentage, blockquote_bg) },
		MarkviewBlockQuoteOk = { fg = palette.green, bg = U.darken(palette.green, darkening_percentage, blockquote_bg) },
		MarkviewBlockQuoteSpecial = { fg = palette.mauve, bg = U.darken(palette.pink, darkening_percentage, blockquote_bg) },
		MarkviewBlockQuoteWarn = { fg = palette.yellow, bg = U.darken(palette.yellow, darkening_percentage, blockquote_bg) },

		MarkviewHyperlink = { link = "@markup.link.url" },

		MarkviewCode = { bg = palette.mantle },
		MarkviewCodeFg = { fg = palette.mantle },
		MarkviewCodeInfo = { fg = palette.overlay2, bg = palette.mantle },
		MarkviewInlineCode = { bg = palette.surface0 },

		MarkviewTableHeader = { fg = palette.blue },
	}

	local rainbow = {
		[0] = palette.overlay2,
		[7] = palette.mauve,
	}

	local syntax = require("catppuccin.groups.syntax").get()

	for i = 0, 7 do
		local color = rainbow[i] or syntax["rainbow" .. i].fg
		local bg = U.darken(color, darkening_percentage, palette.base)
		groups["MarkviewPalette" .. i] = { fg = color, bg = bg }
		groups["MarkviewPalette" .. i .. "Fg"] = { fg = color }
		groups["MarkviewPalette" .. i .. "Bg"] = { bg = bg }
		groups["MarkviewIcon" .. i] = { fg = color, bg = palette.mantle }
	end

	return groups
end

return M
