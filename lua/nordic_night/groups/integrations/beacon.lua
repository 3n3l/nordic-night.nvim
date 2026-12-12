local M = {}

M.url = "https://github.com/DanilaMihailov/beacon.nvim"

function M.get()
	return {
		Beacon = { bg = CLRS.blue },
	}
end

return M
