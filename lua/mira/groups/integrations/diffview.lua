local M = {}

M.url = "https://github.com/sindrets/diffview.nvim"

function M.get()
	return {
		DiffviewDim1 = { link = "Comment" },
		DiffviewPrimary = { fg = P.blue },
		DiffviewSecondary = { fg = P.green },
		DiffviewNormal = { fg = P.text, bg = C.transparent and P.none or P.mantle },
		DiffviewWinSeparator = {
			fg = C.transparent and P.surface1 or P.base,
			bg = C.transparent and P.none or P.base,
		},
		DiffviewFilePanelTitle = { fg = P.blue, style = { "bold" } },
		DiffviewFilePanelCounter = { fg = P.text },
		DiffviewFilePanelRootPath = { fg = P.lavender, style = { "bold" } },
		DiffviewFilePanelFileName = { fg = P.text },
		DiffviewFilePanelSelected = { fg = P.yellow },
		DiffviewFilePanelPath = { link = "Comment" },
		DiffviewFilePanelInsertions = { fg = P.green },
		DiffviewFilePanelDeletions = { fg = P.red },
		DiffviewFilePanelConflicts = { fg = P.yellow },
		DiffviewFolderName = { fg = P.blue, style = { "bold" } },
		DiffviewFolderSign = { fg = P.blue },
		DiffviewHash = { fg = P.flamingo },
		DiffviewReference = { fg = P.blue, style = { "bold" } },
		DiffviewReflogSelector = { fg = P.pink },
		DiffviewStatusAdded = { fg = P.green },
		DiffviewStatusUntracked = { fg = P.green },
		DiffviewStatusModified = { fg = P.yellow },
		DiffviewStatusRenamed = { fg = P.yellow },
		DiffviewStatusCopied = { fg = P.yellow },
		DiffviewStatusTypeChange = { fg = P.yellow },
		DiffviewStatusUnmerged = { fg = P.yellow },
		DiffviewStatusUnknown = { fg = P.red },
		DiffviewStatusDeleted = { fg = P.red },
		DiffviewStatusBroken = { fg = P.red },
		DiffviewStatusIgnored = { fg = P.overlay0 },
	}
end

return M
