local M = {}

M.url = "https://github.com/nvim-neo-tree/neo-tree.nvim"

function M.get()
	local active_bg = C.transparent and P.none or P.mantle
	local inactive_bg = C.transparent and P.none or P.base
	return {
		NeoTreeDirectoryName = { fg = P.blue },
		NeoTreeDirectoryIcon = { fg = P.blue },
		NeoTreeNormal = { fg = P.text, bg = active_bg },
		NeoTreeNormalNC = { fg = P.text, bg = active_bg },
		NeoTreeExpander = { fg = P.overlay0 },
		NeoTreeIndentMarker = { fg = P.overlay0 },
		NeoTreeRootName = { fg = P.blue, style = { "bold" } },
		NeoTreeSymbolicLinkTarget = { fg = P.pink },
		NeoTreeModified = { fg = P.peach },

		NeoTreeGitAdded = { fg = P.green },
		NeoTreeGitConflict = { fg = P.red },
		NeoTreeGitDeleted = { fg = P.red },
		NeoTreeGitIgnored = { fg = P.overlay0 },
		NeoTreeGitModified = { fg = P.yellow },
		NeoTreeGitUnstaged = { fg = P.red },
		NeoTreeGitUntracked = { fg = P.mauve },
		NeoTreeGitStaged = { fg = P.green },

		NeoTreeFloatBorder = { link = "FloatBorder" },
		NeoTreeFloatTitle = { link = "FloatTitle" },
		NeoTreeTitleBar = { fg = P.mantle, bg = P.blue },

		NeoTreeFileNameOpened = { fg = P.pink },
		NeoTreeDimText = { fg = P.overlay1 },
		NeoTreeFilterTerm = { fg = P.green, style = { "bold" } },
		NeoTreeTabActive = { bg = active_bg, fg = P.lavender, style = { "bold" } },
		NeoTreeTabInactive = { bg = inactive_bg, fg = P.overlay0 },
		NeoTreeTabSeparatorActive = { fg = active_bg, bg = active_bg },
		NeoTreeTabSeparatorInactive = { fg = inactive_bg, bg = inactive_bg },
		NeoTreeVertSplit = { fg = P.base, bg = inactive_bg },
		NeoTreeWinSeparator = {
			fg = C.transparent and P.surface1 or P.base,
			bg = C.transparent and P.none or P.base,
		},
		NeoTreeStatusLineNC = { fg = P.mantle, bg = P.mantle },
	}
end

return M
