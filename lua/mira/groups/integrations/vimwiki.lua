local M = {}

M.url = "https://github.com/vimwiki/vimwiki"

function M.get()
	return {
		VimwikiLink = { fg = CLRS.sky, bg = CLRS.none },
		VimwikiHeaderChar = { fg = CLRS.grey, bg = CLRS.none },
		VimwikiHR = { fg = CLRS.yellow, bg = CLRS.none },
		VimwikiList = { fg = CLRS.peach, bg = CLRS.none },
		VimwikiTag = { fg = CLRS.peach, bg = CLRS.none },
		VimwikiMarkers = { fg = CLRS.subtext0, bg = CLRS.none },
		VimwikiHeader1 = { fg = CLRS.peach, bg = CLRS.none, style = { "bold" } },
		VimwikiHeader2 = { fg = CLRS.green, bg = CLRS.none, style = { "bold" } },
		VimwikiHeader3 = { fg = CLRS.blue, bg = CLRS.none, style = { "bold" } },
		VimwikiHeader4 = { fg = CLRS.sky, bg = CLRS.none, style = { "bold" } },
		VimwikiHeader5 = { fg = CLRS.yellow, bg = CLRS.none, style = { "bold" } },
		VimwikiHeader6 = { fg = CLRS.mauve, bg = CLRS.none, style = { "bold" } },
	}
end

return M
