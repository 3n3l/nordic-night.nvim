local M = {}

M.url = "https://github.com/RRethy/vim-illuminate"

function M.get()
	return {
		IlluminatedWordText = { bg = UTIL.darken(CLRS.surface1, 0.7, CLRS.base) },
		IlluminatedWordRead = { bg = UTIL.darken(CLRS.surface1, 0.7, CLRS.base) },
		IlluminatedWordWrite = { bg = UTIL.darken(CLRS.surface1, 0.7, CLRS.base) },
	}
end

return M
