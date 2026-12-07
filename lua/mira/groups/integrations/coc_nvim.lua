local M = {}

M.url = "https://github.com/neoclide/coc.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		-- These groups are for the coc.nvim, see ":h coc-highlights"
		-- Custom popup menu since coc v0.0.82
		CocMenuSel = { link = "PmenuSel" },
		CocPumSearch = { fg = palette.sky, style = { "bold" } },

		-- Inlay hints
		CocInlayHint = {
			-- fg of `Comment`
			fg = palette.overlay0,
			style = { "italic" },
		},
	}
end

return M
