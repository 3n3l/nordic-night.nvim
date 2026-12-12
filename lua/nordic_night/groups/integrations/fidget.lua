local M = {}

M.url = "https://github.com/j-hui/fidget.nvim"

function M.get()
	return {
		FidgetTask = {
			bg = OPTS.transparent and CLRS.none or CLRS.mantle,
			fg = CLRS.text,
		},
		FidgetTitle = { fg = CLRS.blue },
	}
end

return M
