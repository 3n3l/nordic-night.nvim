local M = {}

M.url = "https://github.com/lukas-reineke/headlines.nvim"

function M.get()
	return {
		Dash = { fg = P.overlay2, style = { "bold" } },
		Quote = { link = "@markup.strong" },
		CodeBlock = { bg = P.mantle },
		Headline = { link = "Headline1" },
		Headline1 = { bg = P.surface0, fg = P.red },
		Headline2 = { bg = P.surface0, fg = P.peach },
		Headline3 = { bg = P.surface0, fg = P.yellow },
		Headline4 = { bg = P.surface0, fg = P.green },
		Headline5 = { bg = P.surface0, fg = P.sapphire },
		Headline6 = { bg = P.surface0, fg = P.lavender },
	}
end

return M
