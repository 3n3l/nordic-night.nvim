local M = {}

M.url = "https://github.com/RRethy/vim-illuminate"

function M.get()
	return {
		IlluminatedWordText = { bg = U.darken(P.surface1, 0.7, P.base) },
		IlluminatedWordRead = { bg = U.darken(P.surface1, 0.7, P.base) },
		IlluminatedWordWrite = { bg = U.darken(P.surface1, 0.7, P.base) },
	}
end

return M
