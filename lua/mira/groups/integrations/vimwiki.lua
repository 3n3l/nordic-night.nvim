local M = {}

M.url = "https://github.com/vimwiki/vimwiki"

function M.get()
	return {
		VimwikiLink = { fg = P.sky, bg = P.none },
		VimwikiHeaderChar = { fg = P.grey, bg = P.none },
		VimwikiHR = { fg = P.yellow, bg = P.none },
		VimwikiList = { fg = P.peach, bg = P.none },
		VimwikiTag = { fg = P.peach, bg = P.none },
		VimwikiMarkers = { fg = P.subtext0, bg = P.none },
		VimwikiHeader1 = { fg = P.peach, bg = P.none, style = { "bold" } },
		VimwikiHeader2 = { fg = P.green, bg = P.none, style = { "bold" } },
		VimwikiHeader3 = { fg = P.blue, bg = P.none, style = { "bold" } },
		VimwikiHeader4 = { fg = P.sky, bg = P.none, style = { "bold" } },
		VimwikiHeader5 = { fg = P.yellow, bg = P.none, style = { "bold" } },
		VimwikiHeader6 = { fg = P.mauve, bg = P.none, style = { "bold" } },
	}
end

return M
