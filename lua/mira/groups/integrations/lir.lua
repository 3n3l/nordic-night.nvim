local M = {}

M.url = "https://github.com/tamago324/lir.nvim"

function M.get()
	return {
		LirFloatNormal = { fg = P.text, bg = C.transparent and P.none or P.mantle },
		LirFloatBorder = {
			fg = C.transparent and P.surface1 or P.base,
			bg = C.transparent and P.none or P.base,
		},
		LirFloatCursorLine = { link = "CursorLine" },
		LirDir = { fg = P.blue },
		LirSymLink = { fg = P.pink },
		LirEmptyDirText = { fg = P.blue },
		LirFloatCurdirWindowNormal = { fg = P.text },
		LirFloatCurdirWindowDirName = { fg = P.lavender, style = { "bold" } },
		LirGitStatusBracket = { fg = P.overlay0 },
		LirGitStatusIndex = { fg = P.blue },
		LirGitStatusWorktree = { fg = P.yellow },
		LirGitStatusUnmerged = { fg = P.red },
		LirGitStatusUntracked = { fg = P.subtext0 },
		LirGitStatusIgnored = { fg = P.subtext0 },
	}
end

return M
