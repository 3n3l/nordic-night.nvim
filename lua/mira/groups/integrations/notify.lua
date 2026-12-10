local M = {}

M.url = "https://github.com/rcarriga/nvim-notify"

function M.get()
	return {
		NotifyBackground = { bg = (OPTS.transparent and vim.o.winblend == 0) and "#000000" or CLRS.mantle },

		NotifyERRORBorder = { fg = CLRS.red },
		NotifyERRORIcon = { fg = CLRS.red },
		NotifyERRORTitle = { fg = CLRS.red, style = { "italic" } },
		NotifyWARNBorder = { fg = CLRS.yellow },
		NotifyWARNIcon = { fg = CLRS.yellow },
		NotifyWARNTitle = { fg = CLRS.yellow, style = { "italic" } },
		NotifyINFOBorder = { fg = CLRS.blue },
		NotifyINFOIcon = { fg = CLRS.blue },
		NotifyINFOTitle = { fg = CLRS.blue, style = { "italic" } },
		NotifyDEBUGBorder = { fg = CLRS.peach },
		NotifyDEBUGIcon = { fg = CLRS.peach },
		NotifyDEBUGTitle = { fg = CLRS.peach, style = { "italic" } },
		NotifyTRACEBorder = { fg = CLRS.rosewater },
		NotifyTRACEIcon = { fg = CLRS.rosewater },
		NotifyTRACETitle = { fg = CLRS.rosewater, style = { "italic" } },
	}
end

return M
