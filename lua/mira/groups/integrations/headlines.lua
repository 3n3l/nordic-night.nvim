local M = {}

M.url = "https://github.com/lukas-reineke/headlines.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		Dash = { fg = palette.overlay2, style = { "bold" } },
		Quote = { link = "@markup.strong" },
		CodeBlock = { bg = palette.mantle },
		Headline = { link = "Headline1" },
		Headline1 = { bg = palette.surface0, fg = palette.red },
		Headline2 = { bg = palette.surface0, fg = palette.peach },
		Headline3 = { bg = palette.surface0, fg = palette.yellow },
		Headline4 = { bg = palette.surface0, fg = palette.green },
		Headline5 = { bg = palette.surface0, fg = palette.sapphire },
		Headline6 = { bg = palette.surface0, fg = palette.lavender },
	}
end

return M
