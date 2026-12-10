local M = {}

M.url = "https://github.com/ThePrimeagen/harpoon"

function M.get()
	return {
		HarpoonWindow = { fg = CLRS.text, bg = OPTS.transparent and CLRS.none or CLRS.base },
		HarpoonBorder = { fg = CLRS.blue },
	}
end

return M
