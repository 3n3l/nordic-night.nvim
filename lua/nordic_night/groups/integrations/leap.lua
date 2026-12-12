local M = {}

M.url = "https://github.com/ggandor/leap.nvim"

function M.get()
	return {
		LeapMatch = {
			fg = OPTS.transparent and CLRS.pink or UTIL.vary_color({ light = "#222222" }, UTIL.brighten(CLRS.green, 0.3)),
			style = { "underline", "nocombine", OPTS.transparent and "bold" or nil },
		},
		LeapLabel = {
			fg = OPTS.transparent and CLRS.green or UTIL.vary_color({ light = "#222222" }, CLRS.base),
			bg = OPTS.transparent and CLRS.none or UTIL.vary_color({ light = UTIL.brighten(CLRS.red, 0.4) }, UTIL.brighten(CLRS.green, 0.3)),
			style = { "nocombine", OPTS.transparent and "bold" or nil },
		},
		LeapBackdrop = { fg = OPTS.transparent and CLRS.overlay0 or CLRS.none },
	}
end

return M
