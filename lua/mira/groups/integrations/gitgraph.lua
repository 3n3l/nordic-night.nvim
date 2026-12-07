local M = {}

M.url = "https://github.com/isakbm/gitgraph.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		GitGraphHash = { fg = palette.mauve },
		GitGraphTimestamp = { fg = palette.lavender },
		GitGraphAuthor = { fg = palette.flamingo },
		GitGraphBranchName = { fg = palette.teal },
		GitGraphBranchTag = { fg = palette.pink },
		GitGraphBranchMsg = { fg = palette.overlay2 },
		GitGraphBranch1 = { fg = palette.yellow },
		GitGraphBranch2 = { fg = palette.pink },
		GitGraphBranch3 = { fg = palette.sky },
		GitGraphBranch4 = { fg = palette.green },
		GitGraphBranch5 = { fg = palette.red },
	}
end

return M
