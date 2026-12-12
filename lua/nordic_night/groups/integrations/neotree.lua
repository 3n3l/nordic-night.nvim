local M = {}

M.url = "https://github.com/nvim-neo-tree/neo-tree.nvim"

function M.get()
	local active_bg = OPTS.transparent and CLRS.none or CLRS.mantle
	local inactive_bg = OPTS.transparent and CLRS.none or CLRS.base
	return {
		NeoTreeDirectoryName = { fg = CLRS.blue },
		NeoTreeDirectoryIcon = { fg = CLRS.blue },
		NeoTreeNormal = { fg = CLRS.text, bg = active_bg },
		NeoTreeNormalNC = { fg = CLRS.text, bg = active_bg },
		NeoTreeExpander = { fg = CLRS.overlay0 },
		NeoTreeIndentMarker = { fg = CLRS.overlay0 },
		NeoTreeRootName = { fg = CLRS.blue, style = { "bold" } },
		NeoTreeSymbolicLinkTarget = { fg = CLRS.pink },
		NeoTreeModified = { fg = CLRS.peach },

		NeoTreeGitAdded = { fg = CLRS.green },
		NeoTreeGitConflict = { fg = CLRS.red },
		NeoTreeGitDeleted = { fg = CLRS.red },
		NeoTreeGitIgnored = { fg = CLRS.overlay0 },
		NeoTreeGitModified = { fg = CLRS.yellow },
		NeoTreeGitUnstaged = { fg = CLRS.red },
		NeoTreeGitUntracked = { fg = CLRS.mauve },
		NeoTreeGitStaged = { fg = CLRS.green },

		NeoTreeFloatBorder = { link = "FloatBorder" },
		NeoTreeFloatTitle = { link = "FloatTitle" },
		NeoTreeTitleBar = { fg = CLRS.mantle, bg = CLRS.blue },

		NeoTreeFileNameOpened = { fg = CLRS.pink },
		NeoTreeDimText = { fg = CLRS.overlay1 },
		NeoTreeFilterTerm = { fg = CLRS.green, style = { "bold" } },
		NeoTreeTabActive = { bg = active_bg, fg = CLRS.lavender, style = { "bold" } },
		NeoTreeTabInactive = { bg = inactive_bg, fg = CLRS.overlay0 },
		NeoTreeTabSeparatorActive = { fg = active_bg, bg = active_bg },
		NeoTreeTabSeparatorInactive = { fg = inactive_bg, bg = inactive_bg },
		NeoTreeVertSplit = { fg = CLRS.base, bg = inactive_bg },
		NeoTreeWinSeparator = {
			fg = OPTS.transparent and CLRS.surface1 or CLRS.base,
			bg = OPTS.transparent and CLRS.none or CLRS.base,
		},
		NeoTreeStatusLineNC = { fg = CLRS.mantle, bg = CLRS.mantle },
	}
end

return M
