local M = {}

M.url = "https://github.com/nvim-tree/nvim-tree.lua"

function M.get()
	return {
		NvimTreeFolderName = { fg = CLRS.blue },
		NvimTreeFolderIcon = { fg = CLRS.blue },
		NvimTreeNormal = { fg = CLRS.text, bg = OPTS.transparent and CLRS.none or CLRS.mantle },
		NvimTreeOpenedFolderName = { fg = CLRS.blue },
		NvimTreeEmptyFolderName = { fg = CLRS.blue },
		NvimTreeIndentMarker = { fg = CLRS.overlay0 },
		NvimTreeWinSeparator = {
			fg = OPTS.transparent and CLRS.surface1 or CLRS.base,
			bg = OPTS.transparent and CLRS.none or CLRS.base,
		},
		NvimTreeRootFolder = { fg = CLRS.lavender, style = { "bold" } },
		NvimTreeSymlink = { fg = CLRS.pink },
		NvimTreeStatuslineNc = { fg = CLRS.mantle, bg = CLRS.mantle },
		NvimTreeGitDirty = { fg = CLRS.yellow },
		NvimTreeGitNew = { fg = CLRS.blue },
		NvimTreeGitDeleted = { fg = CLRS.red },
		NvimTreeSpecialFile = { fg = CLRS.flamingo },
		NvimTreeImageFile = { fg = CLRS.text },
		NvimTreeOpenedFile = { fg = CLRS.pink },
	}
end

return M
