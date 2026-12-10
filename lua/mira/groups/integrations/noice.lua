local M = {}

M.url = "https://github.com/folke/noice.nvim"

local virtual_text = OPTS.lsp_styles.virtual_text

function M.get()
	return { -- Personally the default integration is already pretty good
		NoiceCmdline = { fg = CLRS.text },
		NoiceCmdlineIcon = { fg = CLRS.sky, style = virtual_text.information },
		NoiceCmdlineIconSearch = { fg = CLRS.yellow },
		NoiceCmdlinePopupBorder = { fg = CLRS.lavender },
		NoiceCmdlinePopupBorderSearch = { fg = CLRS.yellow },
		NoiceConfirmBorder = { fg = CLRS.blue },
		NoiceMini = { fg = CLRS.subtext0, blend = 0 },
		NoiceFormatProgressDone = {
			bg = OPTS.transparent and CLRS.none or UTIL.darken(CLRS.sky, 0.30, CLRS.base),
			fg = CLRS.subtext0,
		},
		NoiceFormatProgressTodo = {
			bg = OPTS.transparent and CLRS.none
				or UTIL.vary_color({ light = UTIL.lighten(CLRS.mantle, 0.70, CLRS.base) }, UTIL.darken(CLRS.surface0, 0.64, CLRS.base)),
			fg = CLRS.subtext0,
		},
	}
end

return M
