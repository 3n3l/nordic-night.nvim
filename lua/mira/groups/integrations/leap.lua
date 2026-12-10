local M = {}

M.url = "https://github.com/ggandor/leap.nvim"

function M.get()
	return {
		LeapMatch = {
			fg = C.transparent and P.pink or U.vary_color({ light = "#222222" }, U.brighten(P.green, 0.3)),
			style = { "underline", "nocombine", C.transparent and "bold" or nil },
		},
		LeapLabel = {
			fg = C.transparent and P.green or U.vary_color({ light = "#222222" }, P.base),
			bg = C.transparent and P.none or U.vary_color({ light = U.brighten(P.red, 0.4) }, U.brighten(P.green, 0.3)),
			style = { "nocombine", C.transparent and "bold" or nil },
		},
		LeapBackdrop = { fg = C.transparent and P.overlay0 or P.none },
	}
end

return M
