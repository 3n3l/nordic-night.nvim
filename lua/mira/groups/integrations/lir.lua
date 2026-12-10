local M = {}

M.url = "https://github.com/tamago324/lir.nvim"

function M.get()
	return {
		LirFloatNormal = { fg = CLRS.text, bg = OPTS.transparent and CLRS.none or CLRS.mantle },
		LirFloatBorder = {
			fg = OPTS.transparent and CLRS.surface1 or CLRS.base,
			bg = OPTS.transparent and CLRS.none or CLRS.base,
		},
		LirFloatCursorLine = { link = "CursorLine" },
		LirDir = { fg = CLRS.blue },
		LirSymLink = { fg = CLRS.pink },
		LirEmptyDirText = { fg = CLRS.blue },
		LirFloatCurdirWindowNormal = { fg = CLRS.text },
		LirFloatCurdirWindowDirName = { fg = CLRS.lavender, style = { "bold" } },
		LirGitStatusBracket = { fg = CLRS.overlay0 },
		LirGitStatusIndex = { fg = CLRS.blue },
		LirGitStatusWorktree = { fg = CLRS.yellow },
		LirGitStatusUnmerged = { fg = CLRS.red },
		LirGitStatusUntracked = { fg = CLRS.subtext0 },
		LirGitStatusIgnored = { fg = CLRS.subtext0 },
	}
end

return M
