local M = {}

M.url = "https://github.com/MeanderingProgrammer/render-markdown.nvim"

-- render-markdown.nvim highlight groups:
-- https://github.com/MeanderingProgrammer/render-markdown.nvim?tab=readme-ov-file#colors

function M.get()
	local groups = {
		RenderMarkdownCode = { bg = P.mantle },
		RenderMarkdownCodeInline = { bg = P.surface0 },
		RenderMarkdownBullet = { fg = P.sky },
		RenderMarkdownTableHead = { fg = P.blue },
		RenderMarkdownTableRow = { fg = P.lavender },
		RenderMarkdownSuccess = { fg = P.green },
		RenderMarkdownInfo = { fg = P.sky },
		RenderMarkdownHint = { fg = P.teal },
		RenderMarkdownWarn = { fg = P.yellow },
		RenderMarkdownError = { fg = P.red },
	}

	local syntax = require("mira.groups.syntax").get()
	local darkening_percentage = C.transparent and U.vary_color({ light = 0.15 }, 0.28) or 0.095

	for i = 1, 6 do
		local color = syntax["rainbow" .. i].fg
		groups["RenderMarkdownH" .. i] = { fg = color }
		groups["RenderMarkdownH" .. i .. "Bg"] = { bg = U.darken(color, darkening_percentage, P.base) }
	end

	return groups
end

return M
