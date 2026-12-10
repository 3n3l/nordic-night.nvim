local M = {}

M.url = "https://github.com/nvim-tree/nvim-tree.lua"

function M.get()
	return {
		NvimTreeFolderName = { fg = P.blue },
		NvimTreeFolderIcon = { fg = P.blue },
		NvimTreeNormal = { fg = P.text, bg = C.transparent and P.none or P.mantle },
		NvimTreeOpenedFolderName = { fg = P.blue },
		NvimTreeEmptyFolderName = { fg = P.blue },
		NvimTreeIndentMarker = { fg = P.overlay0 },
		NvimTreeWinSeparator = {
			fg = C.transparent and P.surface1 or P.base,
			bg = C.transparent and P.none or P.base,
		},
		NvimTreeRootFolder = { fg = P.lavender, style = { "bold" } },
		NvimTreeSymlink = { fg = P.pink },
		NvimTreeStatuslineNc = { fg = P.mantle, bg = P.mantle },
		NvimTreeGitDirty = { fg = P.yellow },
		NvimTreeGitNew = { fg = P.blue },
		NvimTreeGitDeleted = { fg = P.red },
		NvimTreeSpecialFile = { fg = P.flamingo },
		NvimTreeImageFile = { fg = P.text },
		NvimTreeOpenedFile = { fg = P.pink },
	}
end

return M
