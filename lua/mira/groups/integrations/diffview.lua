local M = {}

M.url = "https://github.com/sindrets/diffview.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		DiffviewDim1 = { link = "Comment" },
		DiffviewPrimary = { fg = palette.blue },
		DiffviewSecondary = { fg = palette.green },
		DiffviewNormal = { fg = palette.text, bg = config.transparent and palette.none or palette.mantle },
		DiffviewWinSeparator = {
			fg = config.transparent and palette.surface1 or palette.base,
			bg = config.transparent and palette.none or palette.base,
		},
		DiffviewFilePanelTitle = { fg = palette.blue, style = { "bold" } },
		DiffviewFilePanelCounter = { fg = palette.text },
		DiffviewFilePanelRootPath = { fg = palette.lavender, style = { "bold" } },
		DiffviewFilePanelFileName = { fg = palette.text },
		DiffviewFilePanelSelected = { fg = palette.yellow },
		DiffviewFilePanelPath = { link = "Comment" },
		DiffviewFilePanelInsertions = { fg = palette.green },
		DiffviewFilePanelDeletions = { fg = palette.red },
		DiffviewFilePanelConflicts = { fg = palette.yellow },
		DiffviewFolderName = { fg = palette.blue, style = { "bold" } },
		DiffviewFolderSign = { fg = palette.blue },
		DiffviewHash = { fg = palette.flamingo },
		DiffviewReference = { fg = palette.blue, style = { "bold" } },
		DiffviewReflogSelector = { fg = palette.pink },
		DiffviewStatusAdded = { fg = palette.green },
		DiffviewStatusUntracked = { fg = palette.green },
		DiffviewStatusModified = { fg = palette.yellow },
		DiffviewStatusRenamed = { fg = palette.yellow },
		DiffviewStatusCopied = { fg = palette.yellow },
		DiffviewStatusTypeChange = { fg = palette.yellow },
		DiffviewStatusUnmerged = { fg = palette.yellow },
		DiffviewStatusUnknown = { fg = palette.red },
		DiffviewStatusDeleted = { fg = palette.red },
		DiffviewStatusBroken = { fg = palette.red },
		DiffviewStatusIgnored = { fg = palette.overlay0 },
	}
end

return M
