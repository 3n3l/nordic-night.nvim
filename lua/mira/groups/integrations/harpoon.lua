local M = {}

M.url = "https://github.com/ThePrimeagen/harpoon"

function M.get()
	return {
		HarpoonWindow = { fg = P.text, bg = C.transparent and P.none or P.base },
		HarpoonBorder = { fg = P.blue },
	}
end

return M
