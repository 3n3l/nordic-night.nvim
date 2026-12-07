local M = {}

M.url = "https://github.com/rcarriga/nvim-notify"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		NotifyBackground = { bg = (config.transparent and vim.o.winblend == 0) and "#000000" or palette.mantle },

		NotifyERRORBorder = { fg = palette.red },
		NotifyERRORIcon = { fg = palette.red },
		NotifyERRORTitle = { fg = palette.red, style = { "italic" } },
		NotifyWARNBorder = { fg = palette.yellow },
		NotifyWARNIcon = { fg = palette.yellow },
		NotifyWARNTitle = { fg = palette.yellow, style = { "italic" } },
		NotifyINFOBorder = { fg = palette.blue },
		NotifyINFOIcon = { fg = palette.blue },
		NotifyINFOTitle = { fg = palette.blue, style = { "italic" } },
		NotifyDEBUGBorder = { fg = palette.peach },
		NotifyDEBUGIcon = { fg = palette.peach },
		NotifyDEBUGTitle = { fg = palette.peach, style = { "italic" } },
		NotifyTRACEBorder = { fg = palette.rosewater },
		NotifyTRACEIcon = { fg = palette.rosewater },
		NotifyTRACETitle = { fg = palette.rosewater, style = { "italic" } },
	}
end

return M
