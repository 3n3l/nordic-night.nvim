local M = {}

M.url = "https://github.com/comfysage/artio.nvim"

function M.get()
	local transparent = OPTS.transparent

	return {
		ArtioNormal = {
			fg = CLRS.text,
			bg = transparent and "NONE" or CLRS.mantle,
		},
		ArtioSel = {
			fg = CLRS.flamingo,
			bg = CLRS.surface0,
			style = { "bold" },
		},
		ArtioMatch = { fg = CLRS.blue },
		ArtioPointer = { fg = CLRS.flamingo },
		ArtioPrompt = { fg = CLRS.blue },
		ArtioMark = { fg = CLRS.yellow },
		ArtioMarkLine = { link = "Visual" },
	}
end

return M
