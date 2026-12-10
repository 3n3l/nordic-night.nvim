local M = {}

M.url = "https://github.com/comfysage/artio.nvim"

function M.get()
	local transparent = C.transparent

	return {
		ArtioNormal = {
			fg = P.text,
			bg = transparent and "NONE" or P.mantle,
		},
		ArtioSel = {
			fg = P.flamingo,
			bg = P.surface0,
			style = { "bold" },
		},
		ArtioMatch = { fg = P.blue },
		ArtioPointer = { fg = P.flamingo },
		ArtioPrompt = { fg = P.blue },
		ArtioMark = { fg = P.yellow },
		ArtioMarkLine = { link = "Visual" },
	}
end

return M
