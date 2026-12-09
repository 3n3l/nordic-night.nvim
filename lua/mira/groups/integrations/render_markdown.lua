local M = {}

M.url = "https://github.com/MeanderingProgrammer/render-markdown.nvim"

-- render-markdown.nvim highlight groups:
-- https://github.com/MeanderingProgrammer/render-markdown.nvim?tab=readme-ov-file#colors

---@param config Config
---@param palette Palette
function M.get(config, palette)
	local groups = {
		RenderMarkdownCode = { bg = palette.mantle },
		RenderMarkdownCodeInline = { bg = palette.surface0 },
		RenderMarkdownBullet = { fg = palette.sky },
		RenderMarkdownTableHead = { fg = palette.blue },
		RenderMarkdownTableRow = { fg = palette.lavender },
		RenderMarkdownSuccess = { fg = palette.green },
		RenderMarkdownInfo = { fg = palette.sky },
		RenderMarkdownHint = { fg = palette.teal },
		RenderMarkdownWarn = { fg = palette.yellow },
		RenderMarkdownError = { fg = palette.red },
	}

	local syntax = require("catppuccin.groups.syntax").get()
	local darkening_percentage = config.transparent and U.vary_color({ light = 0.15 }, 0.28) or 0.095

	for i = 1, 6 do
		local color = syntax["rainbow" .. i].fg
		groups["RenderMarkdownH" .. i] = { fg = color }
		groups["RenderMarkdownH" .. i .. "Bg"] = { bg = U.darken(color, darkening_percentage, palette.base) }
	end

	return groups
end

return M
