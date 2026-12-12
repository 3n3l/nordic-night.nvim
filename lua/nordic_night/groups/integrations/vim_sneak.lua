local M = {}

M.url = "https://github.com/justinmk/vim-sneak"

function M.get()
	return {
		Sneak = { fg = CLRS.overlay2, bg = CLRS.pink },
		SneakScope = { bg = CLRS.text },
	}
end

return M
