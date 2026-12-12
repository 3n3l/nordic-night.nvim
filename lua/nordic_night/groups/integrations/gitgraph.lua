local M = {}

M.url = "https://github.com/isakbm/gitgraph.nvim"

function M.get()
	return {
		GitGraphHash = { fg = CLRS.mauve },
		GitGraphTimestamp = { fg = CLRS.lavender },
		GitGraphAuthor = { fg = CLRS.flamingo },
		GitGraphBranchName = { fg = CLRS.teal },
		GitGraphBranchTag = { fg = CLRS.pink },
		GitGraphBranchMsg = { fg = CLRS.overlay2 },
		GitGraphBranch1 = { fg = CLRS.yellow },
		GitGraphBranch2 = { fg = CLRS.pink },
		GitGraphBranch3 = { fg = CLRS.sky },
		GitGraphBranch4 = { fg = CLRS.green },
		GitGraphBranch5 = { fg = CLRS.red },
	}
end

return M
