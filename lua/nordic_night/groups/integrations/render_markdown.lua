local M = {}

M.url = "https://github.com/MeanderingProgrammer/render-markdown.nvim"

-- render-markdown.nvim highlight groups:
-- https://github.com/MeanderingProgrammer/render-markdown.nvim?tab=readme-ov-file#colors

function M.get()
	local groups = {
		RenderMarkdownCode = { bg = CLRS.mantle },
		RenderMarkdownCodeInline = { bg = CLRS.surface0 },
		RenderMarkdownBullet = { fg = CLRS.sky },
		RenderMarkdownTableHead = { fg = CLRS.blue },
		RenderMarkdownTableRow = { fg = CLRS.lavender },
		RenderMarkdownSuccess = { fg = CLRS.green },
		RenderMarkdownInfo = { fg = CLRS.sky },
		RenderMarkdownHint = { fg = CLRS.teal },
		RenderMarkdownWarn = { fg = CLRS.yellow },
		RenderMarkdownError = { fg = CLRS.red },
	}

	local syntax = require("nordic_night.groups.syntax").get()
	local darkening_percentage = OPTS.transparent and UTIL.vary_color({ light = 0.15 }, 0.28) or 0.095

	for i = 1, 6 do
		local color = syntax["rainbow" .. i].fg
		groups["RenderMarkdownH" .. i] = { fg = color }
		groups["RenderMarkdownH" .. i .. "Bg"] = { bg = UTIL.darken(color, darkening_percentage, CLRS.base) }
	end

	return groups
end

return M
