local M = {}

M.url = "https://github.com/sindrets/diffview.nvim"

function M.get()
	return {
		DiffviewDim1 = { link = "Comment" },
		DiffviewPrimary = { fg = CLRS.blue },
		DiffviewSecondary = { fg = CLRS.green },
		DiffviewNormal = { fg = CLRS.text, bg = OPTS.transparent and CLRS.none or CLRS.mantle },
		DiffviewWinSeparator = {
			fg = OPTS.transparent and CLRS.surface1 or CLRS.base,
			bg = OPTS.transparent and CLRS.none or CLRS.base,
		},
		DiffviewFilePanelTitle = { fg = CLRS.blue, style = { "bold" } },
		DiffviewFilePanelCounter = { fg = CLRS.text },
		DiffviewFilePanelRootPath = { fg = CLRS.lavender, style = { "bold" } },
		DiffviewFilePanelFileName = { fg = CLRS.text },
		DiffviewFilePanelSelected = { fg = CLRS.yellow },
		DiffviewFilePanelPath = { link = "Comment" },
		DiffviewFilePanelInsertions = { fg = CLRS.green },
		DiffviewFilePanelDeletions = { fg = CLRS.red },
		DiffviewFilePanelConflicts = { fg = CLRS.yellow },
		DiffviewFolderName = { fg = CLRS.blue, style = { "bold" } },
		DiffviewFolderSign = { fg = CLRS.blue },
		DiffviewHash = { fg = CLRS.flamingo },
		DiffviewReference = { fg = CLRS.blue, style = { "bold" } },
		DiffviewReflogSelector = { fg = CLRS.pink },
		DiffviewStatusAdded = { fg = CLRS.green },
		DiffviewStatusUntracked = { fg = CLRS.green },
		DiffviewStatusModified = { fg = CLRS.yellow },
		DiffviewStatusRenamed = { fg = CLRS.yellow },
		DiffviewStatusCopied = { fg = CLRS.yellow },
		DiffviewStatusTypeChange = { fg = CLRS.yellow },
		DiffviewStatusUnmerged = { fg = CLRS.yellow },
		DiffviewStatusUnknown = { fg = CLRS.red },
		DiffviewStatusDeleted = { fg = CLRS.red },
		DiffviewStatusBroken = { fg = CLRS.red },
		DiffviewStatusIgnored = { fg = CLRS.overlay0 },
	}
end

return M
