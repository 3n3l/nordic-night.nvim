local M = {}

M.url = "https://github.com/OXY2DEV/markview.nvim"

-- markview.nvim highlight groups:
-- https://github.com/OXY2DEV/markview.nvim#-highlight-groups

function M.get()
	local darkening_percentage = C.transparent and U.vary_color({ light = 0.15 }, 0.28) or 0.095

	local blockquote_bg = not C.transparent and P.mantle or nil

	local groups = {
		MarkviewBlockQuoteDefault = { fg = P.overlay2, bg = P.mantle },
		MarkviewBlockQuoteError = { fg = P.red, bg = U.darken(P.red, darkening_percentage, blockquote_bg) },
		MarkviewBlockQuoteNote = { fg = P.blue, bg = U.darken(P.blue, darkening_percentage, blockquote_bg) },
		MarkviewBlockQuoteOk = { fg = P.green, bg = U.darken(P.green, darkening_percentage, blockquote_bg) },
		MarkviewBlockQuoteSpecial = { fg = P.mauve, bg = U.darken(P.pink, darkening_percentage, blockquote_bg) },
		MarkviewBlockQuoteWarn = { fg = P.yellow, bg = U.darken(P.yellow, darkening_percentage, blockquote_bg) },

		MarkviewHyperlink = { link = "@markup.link.url" },

		MarkviewCode = { bg = P.mantle },
		MarkviewCodeFg = { fg = P.mantle },
		MarkviewCodeInfo = { fg = P.overlay2, bg = P.mantle },
		MarkviewInlineCode = { bg = P.surface0 },

		MarkviewTableHeader = { fg = P.blue },
	}

	local rainbow = {
		[0] = P.overlay2,
		[7] = P.mauve,
	}

	local syntax = require("mira.groups.syntax").get()

	for i = 0, 7 do
		local color = rainbow[i] or syntax["rainbow" .. i].fg
		local bg = U.darken(color, darkening_percentage, P.base)
		groups["MarkviewPalette" .. i] = { fg = color, bg = bg }
		groups["MarkviewPalette" .. i .. "Fg"] = { fg = color }
		groups["MarkviewPalette" .. i .. "Bg"] = { bg = bg }
		groups["MarkviewIcon" .. i] = { fg = color, bg = P.mantle }
	end

	return groups
end

return M
