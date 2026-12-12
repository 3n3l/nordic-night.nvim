local M = {}

M.url = "https://github.com/lukas-reineke/headlines.nvim"

function M.get()
	return {
		Dash = { fg = CLRS.overlay2, style = { "bold" } },
		Quote = { link = "@markup.strong" },
		CodeBlock = { bg = CLRS.mantle },
		Headline = { link = "Headline1" },
		Headline1 = { bg = CLRS.surface0, fg = CLRS.red },
		Headline2 = { bg = CLRS.surface0, fg = CLRS.peach },
		Headline3 = { bg = CLRS.surface0, fg = CLRS.yellow },
		Headline4 = { bg = CLRS.surface0, fg = CLRS.green },
		Headline5 = { bg = CLRS.surface0, fg = CLRS.sapphire },
		Headline6 = { bg = CLRS.surface0, fg = CLRS.lavender },
	}
end

return M
