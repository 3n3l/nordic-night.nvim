local M = {}

M.url = "https://github.com/vimwiki/vimwiki"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		VimwikiLink = { fg = palette.sky, bg = palette.none },
		VimwikiHeaderChar = { fg = palette.grey, bg = palette.none },
		VimwikiHR = { fg = palette.yellow, bg = palette.none },
		VimwikiList = { fg = palette.peach, bg = palette.none },
		VimwikiTag = { fg = palette.peach, bg = palette.none },
		VimwikiMarkers = { fg = palette.subtext0, bg = palette.none },
		VimwikiHeader1 = { fg = palette.peach, bg = palette.none, style = { "bold" } },
		VimwikiHeader2 = { fg = palette.green, bg = palette.none, style = { "bold" } },
		VimwikiHeader3 = { fg = palette.blue, bg = palette.none, style = { "bold" } },
		VimwikiHeader4 = { fg = palette.sky, bg = palette.none, style = { "bold" } },
		VimwikiHeader5 = { fg = palette.yellow, bg = palette.none, style = { "bold" } },
		VimwikiHeader6 = { fg = palette.mauve, bg = palette.none, style = { "bold" } },
	}
end

return M
