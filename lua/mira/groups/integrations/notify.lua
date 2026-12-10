local M = {}

M.url = "https://github.com/rcarriga/nvim-notify"

function M.get()
	return {
		NotifyBackground = { bg = (C.transparent and vim.o.winblend == 0) and "#000000" or P.mantle },

		NotifyERRORBorder = { fg = P.red },
		NotifyERRORIcon = { fg = P.red },
		NotifyERRORTitle = { fg = P.red, style = { "italic" } },
		NotifyWARNBorder = { fg = P.yellow },
		NotifyWARNIcon = { fg = P.yellow },
		NotifyWARNTitle = { fg = P.yellow, style = { "italic" } },
		NotifyINFOBorder = { fg = P.blue },
		NotifyINFOIcon = { fg = P.blue },
		NotifyINFOTitle = { fg = P.blue, style = { "italic" } },
		NotifyDEBUGBorder = { fg = P.peach },
		NotifyDEBUGIcon = { fg = P.peach },
		NotifyDEBUGTitle = { fg = P.peach, style = { "italic" } },
		NotifyTRACEBorder = { fg = P.rosewater },
		NotifyTRACEIcon = { fg = P.rosewater },
		NotifyTRACETitle = { fg = P.rosewater, style = { "italic" } },
	}
end

return M
