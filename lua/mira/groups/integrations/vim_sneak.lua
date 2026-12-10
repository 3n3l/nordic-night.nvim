local M = {}

M.url = "https://github.com/justinmk/vim-sneak"

function M.get()
	return {
		Sneak = { fg = P.overlay2, bg = P.pink },
		SneakScope = { bg = P.text },
	}
end

return M
