local M = {}

M.url = "https://github.com/OXY2DEV/markview.nvim"

-- markview.nvim highlight groups:
-- https://github.com/OXY2DEV/markview.nvim#-highlight-groups

function M.get()
	local darkening_percentage = OPTS.transparent and UTIL.vary_color({ light = 0.15 }, 0.28) or 0.095

	local blockquote_bg = not OPTS.transparent and CLRS.mantle or nil

	local groups = {
		MarkviewBlockQuoteDefault = { fg = CLRS.overlay2, bg = CLRS.mantle },
		MarkviewBlockQuoteError = { fg = CLRS.red, bg = UTIL.darken(CLRS.red, darkening_percentage, blockquote_bg) },
		MarkviewBlockQuoteNote = { fg = CLRS.blue, bg = UTIL.darken(CLRS.blue, darkening_percentage, blockquote_bg) },
		MarkviewBlockQuoteOk = { fg = CLRS.green, bg = UTIL.darken(CLRS.green, darkening_percentage, blockquote_bg) },
		MarkviewBlockQuoteSpecial = { fg = CLRS.mauve, bg = UTIL.darken(CLRS.pink, darkening_percentage, blockquote_bg) },
		MarkviewBlockQuoteWarn = { fg = CLRS.yellow, bg = UTIL.darken(CLRS.yellow, darkening_percentage, blockquote_bg) },

		MarkviewHyperlink = { link = "@markup.link.url" },

		MarkviewCode = { bg = CLRS.mantle },
		MarkviewCodeFg = { fg = CLRS.mantle },
		MarkviewCodeInfo = { fg = CLRS.overlay2, bg = CLRS.mantle },
		MarkviewInlineCode = { bg = CLRS.surface0 },

		MarkviewTableHeader = { fg = CLRS.blue },
	}

	local rainbow = {
		[0] = CLRS.overlay2,
		[7] = CLRS.mauve,
	}

	local syntax = require("nordic_night.groups.syntax").get()

	for i = 0, 7 do
		local color = rainbow[i] or syntax["rainbow" .. i].fg
		local bg = UTIL.darken(color, darkening_percentage, CLRS.base)
		groups["MarkviewPalette" .. i] = { fg = color, bg = bg }
		groups["MarkviewPalette" .. i .. "Fg"] = { fg = color }
		groups["MarkviewPalette" .. i .. "Bg"] = { bg = bg }
		groups["MarkviewIcon" .. i] = { fg = color, bg = CLRS.mantle }
	end

	return groups
end

return M
