local M = {}

M.url = "https://github.com/nvim-tree/nvim-tree.lua"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		NvimTreeFolderName = { fg = palette.blue },
		NvimTreeFolderIcon = { fg = palette.blue },
		NvimTreeNormal = { fg = palette.text, bg = config.transparent and palette.none or palette.mantle },
		NvimTreeOpenedFolderName = { fg = palette.blue },
		NvimTreeEmptyFolderName = { fg = palette.blue },
		NvimTreeIndentMarker = { fg = palette.overlay0 },
		NvimTreeWinSeparator = {
			fg = config.transparent and palette.surface1 or palette.base,
			bg = config.transparent and palette.none or palette.base,
		},
		NvimTreeRootFolder = { fg = palette.lavender, style = { "bold" } },
		NvimTreeSymlink = { fg = palette.pink },
		NvimTreeStatuslineNc = { fg = palette.mantle, bg = palette.mantle },
		NvimTreeGitDirty = { fg = palette.yellow },
		NvimTreeGitNew = { fg = palette.blue },
		NvimTreeGitDeleted = { fg = palette.red },
		NvimTreeSpecialFile = { fg = palette.flamingo },
		NvimTreeImageFile = { fg = palette.text },
		NvimTreeOpenedFile = { fg = palette.pink },
	}
end

return M
