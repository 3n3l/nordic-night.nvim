local M = {}

M.url = "https://github.com/isakbm/gitgraph.nvim"

function M.get()
	return {
		GitGraphHash = { fg = P.mauve },
		GitGraphTimestamp = { fg = P.lavender },
		GitGraphAuthor = { fg = P.flamingo },
		GitGraphBranchName = { fg = P.teal },
		GitGraphBranchTag = { fg = P.pink },
		GitGraphBranchMsg = { fg = P.overlay2 },
		GitGraphBranch1 = { fg = P.yellow },
		GitGraphBranch2 = { fg = P.pink },
		GitGraphBranch3 = { fg = P.sky },
		GitGraphBranch4 = { fg = P.green },
		GitGraphBranch5 = { fg = P.red },
	}
end

return M
