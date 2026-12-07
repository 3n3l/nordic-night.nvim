local M = {}

M.url = "https://github.com/tamago324/lir.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return vim.tbl_deep_extend("force", {}, {
		LirFloatNormal = { fg = palette.text, bg = config.transparent and palette.none or palette.mantle },
		LirFloatBorder = {
			fg = config.transparent and palette.surface1 or palette.base,
			bg = config.transparent and palette.none or palette.base,
		},
		LirFloatCursorLine = { link = "CursorLine" },
		LirDir = { fg = palette.blue },
		LirSymLink = { fg = palette.pink },
		LirEmptyDirText = { fg = palette.blue },
		LirFloatCurdirWindowNormal = { fg = palette.text },
		LirFloatCurdirWindowDirName = { fg = palette.lavender, style = { "bold" } },
	}, ((config.integrations.lir and config.integrations.lir.git_status) and {
		LirGitStatusBracket = { fg = palette.overlay0 },
		LirGitStatusIndex = { fg = palette.blue },
		LirGitStatusWorktree = { fg = palette.yellow },
		LirGitStatusUnmerged = { fg = palette.red },
		LirGitStatusUntracked = { fg = palette.subtext0 },
		LirGitStatusIgnored = { fg = palette.subtext0 },
	}) or {})
end

return M
