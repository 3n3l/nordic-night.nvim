local M = {}

M.url = "https://github.com/folke/noice.nvim"

local virtual_text = C.lsp_styles.virtual_text

function M.get()
	return { -- Personally the default integration is already pretty good
		NoiceCmdline = { fg = P.text },
		NoiceCmdlineIcon = { fg = P.sky, style = virtual_text.information },
		NoiceCmdlineIconSearch = { fg = P.yellow },
		NoiceCmdlinePopupBorder = { fg = P.lavender },
		NoiceCmdlinePopupBorderSearch = { fg = P.yellow },
		NoiceConfirmBorder = { fg = P.blue },
		NoiceMini = { fg = P.subtext0, blend = 0 },
		NoiceFormatProgressDone = {
			bg = C.transparent and P.none or U.darken(P.sky, 0.30, P.base),
			fg = P.subtext0,
		},
		NoiceFormatProgressTodo = {
			bg = C.transparent and P.none or U.vary_color({ light = U.lighten(P.mantle, 0.70, P.base) }, U.darken(P.surface0, 0.64, P.base)),
			fg = P.subtext0,
		},
	}
end

return M
