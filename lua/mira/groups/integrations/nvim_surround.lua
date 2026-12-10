local M = {}

M.url = "https://github.com/kylechui/nvim-surround"

function M.get()
	return {
		NvimSurroundHighlight = { sp = P.peach, style = { "underline" } },
	}
end

return M
