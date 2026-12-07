local M = {}

M.url = "https://github.com/nvim-neo-tree/neo-tree.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	local active_bg = config.transparent and palette.none or palette.mantle
	local inactive_bg = config.transparent and palette.none or palette.base
	return {
		NeoTreeDirectoryName = { fg = palette.blue },
		NeoTreeDirectoryIcon = { fg = palette.blue },
		NeoTreeNormal = { fg = palette.text, bg = active_bg },
		NeoTreeNormalNC = { fg = palette.text, bg = active_bg },
		NeoTreeExpander = { fg = palette.overlay0 },
		NeoTreeIndentMarker = { fg = palette.overlay0 },
		NeoTreeRootName = { fg = palette.blue, style = { "bold" } },
		NeoTreeSymbolicLinkTarget = { fg = palette.pink },
		NeoTreeModified = { fg = palette.peach },

		NeoTreeGitAdded = { fg = palette.green },
		NeoTreeGitConflict = { fg = palette.red },
		NeoTreeGitDeleted = { fg = palette.red },
		NeoTreeGitIgnored = { fg = palette.overlay0 },
		NeoTreeGitModified = { fg = palette.yellow },
		NeoTreeGitUnstaged = { fg = palette.red },
		NeoTreeGitUntracked = { fg = palette.mauve },
		NeoTreeGitStaged = { fg = palette.green },

		NeoTreeFloatBorder = { link = "FloatBorder" },
		NeoTreeFloatTitle = { link = "FloatTitle" },
		NeoTreeTitleBar = { fg = palette.mantle, bg = palette.blue },

		NeoTreeFileNameOpened = { fg = palette.pink },
		NeoTreeDimText = { fg = palette.overlay1 },
		NeoTreeFilterTerm = { fg = palette.green, style = { "bold" } },
		NeoTreeTabActive = { bg = active_bg, fg = palette.lavender, style = { "bold" } },
		NeoTreeTabInactive = { bg = inactive_bg, fg = palette.overlay0 },
		NeoTreeTabSeparatorActive = { fg = active_bg, bg = active_bg },
		NeoTreeTabSeparatorInactive = { fg = inactive_bg, bg = inactive_bg },
		NeoTreeVertSplit = { fg = palette.base, bg = inactive_bg },
		NeoTreeWinSeparator = {
			fg = config.transparent and palette.surface1 or palette.base,
			bg = config.transparent and palette.none or palette.base,
		},
		NeoTreeStatusLineNC = { fg = palette.mantle, bg = palette.mantle },
	}
end

return M
