local M = {}

M.url = "https://github.com/folke/noice.nvim"

local virtual_text = config.lsp_styles.virtual_text

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return { -- Personally the default integration is already pretty good
		NoiceCmdline = { fg = palette.text },
		NoiceCmdlineIcon = { fg = palette.sky, style = virtual_text.information },
		NoiceCmdlineIconSearch = { fg = palette.yellow },
		NoiceCmdlinePopupBorder = { fg = palette.lavender },
		NoiceCmdlinePopupBorderSearch = { fg = palette.yellow },
		NoiceConfirmBorder = { fg = palette.blue },
		NoiceMini = { fg = palette.subtext0, blend = 0 },
		NoiceFormatProgressDone = {
			bg = config.transparent and palette.none or U.darken(palette.sky, 0.30, palette.base),
			fg = palette.subtext0,
		},
		NoiceFormatProgressTodo = {
			bg = config.transparent and palette.none
				or U.vary_color({ latte = U.lighten(palette.mantle, 0.70, palette.base) }, U.darken(palette.surface0, 0.64, palette.base)),
			fg = palette.subtext0,
		},
	}
end

return M
