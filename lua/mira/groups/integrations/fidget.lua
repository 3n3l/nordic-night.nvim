local M = {}

M.url = "https://github.com/j-hui/fidget.nvim"

function M.get()
	return {
		FidgetTask = {
			bg = C.transparent and P.none or P.mantle,
			fg = P.text,
		},
		FidgetTitle = { fg = P.blue },
	}
end

return M
