local M = {}

M.url = "https://github.com/NeogitOrg/neogit"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		NeogitBranch = {
			fg = palette.peach,
			style = { "bold" },
		},
		NeogitRemote = {
			fg = palette.green,
			style = { "bold" },
		},
		NeogitUnmergedInto = {
			link = "Function",
		},
		NeogitUnpulledFrom = {
			link = "Function",
		},
		NeogitObjectId = {
			link = "Comment",
		},
		NeogitStash = {
			link = "Comment",
		},
		NeogitRebaseDone = {
			link = "Comment",
		},
		NeogitHunkHeader = {
			bg = U.darken(palette.blue, 0.095, palette.base),
			fg = U.darken(palette.blue, 0.5, palette.base),
		},
		NeogitHunkHeaderHighlight = {
			bg = U.darken(palette.blue, 0.215, palette.base),
			fg = palette.blue,
		},
		NeogitDiffContextHighlight = {
			bg = palette.surface0,
		},
		NeogitDiffDeleteHighlight = {
			bg = U.darken(palette.red, 0.345, palette.base),
			fg = U.lighten(palette.red, 0.850, palette.text),
		},
		NeogitDiffAddHighlight = {
			bg = U.darken(palette.green, 0.345, palette.base),
			fg = U.lighten(palette.green, 0.850, palette.text),
		},
		NeogitDiffDelete = {
			bg = U.darken(palette.red, 0.095, palette.base),
			fg = U.darken(palette.red, 0.800, palette.base),
		},
		NeogitDiffDeleteInline = {
			bg = U.darken(palette.red, 0.500, palette.base),
			style = { "bold" },
		},
		NeogitDiffAdd = {
			bg = U.darken(palette.green, 0.095, palette.base),
			fg = U.darken(palette.green, 0.800, palette.base),
		},
		NeogitDiffAddInline = {
			bg = U.darken(palette.green, 0.500, palette.base),
			style = { "bold" },
		},
		NeogitCommitViewHeader = {
			bg = U.darken(palette.blue, 0.300, palette.base),
			fg = U.lighten(palette.blue, 0.800, palette.text),
		},
		NeogitChangeModified = {
			fg = palette.blue,
			style = { "bold" },
		},
		NeogitChangeDeleted = {
			fg = palette.red,
			style = { "bold" },
		},
		NeogitChangeAdded = {
			fg = palette.green,
			style = { "bold" },
		},
		NeogitChangeRenamed = {
			fg = palette.mauve,
			style = { "bold" },
		},
		NeogitChangeUpdated = {
			fg = palette.peach,
			style = { "bold" },
		},
		NeogitChangeCopied = {
			fg = palette.pink,
			style = { "bold" },
		},
		NeogitChangeBothModified = {
			fg = palette.yellow,
			style = { "bold" },
		},
		NeogitChangeNewFile = {
			fg = palette.green,
			style = { "bold" },
		},
		NeogitUntrackedfiles = {
			fg = palette.mauve,
			style = { "bold" },
		},
		NeogitUnstagedchanges = {
			fg = palette.mauve,
			style = { "bold" },
		},
		NeogitUnmergedchanges = {
			fg = palette.mauve,
			style = { "bold" },
		},
		NeogitUnpulledchanges = {
			fg = palette.mauve,
			style = { "bold" },
		},
		NeogitRecentcommits = {
			fg = palette.mauve,
			style = { "bold" },
		},
		NeogitStagedchanges = {
			fg = palette.mauve,
			style = { "bold" },
		},
		NeogitStashes = {
			fg = palette.mauve,
			style = { "bold" },
		},
		NeogitRebasing = {
			fg = palette.mauve,
			style = { "bold" },
		},
		NeogitNotificationInfo = {
			fg = palette.blue,
		},
		NeogitNotificationWarning = {
			fg = palette.yellow,
		},
		NeogitNotificationError = {
			fg = palette.red,
		},
		NeogitGraphRed = {
			fg = palette.red,
		},
		NeogitGraphWhite = {
			fg = palette.base,
		},
		NeogitGraphYellow = {
			fg = palette.yellow,
		},
		NeogitGraphGreen = {
			fg = palette.green,
		},
		NeogitGraphCyan = {
			fg = palette.blue,
		},
		NeogitGraphBlue = {
			fg = palette.blue,
		},
		NeogitGraphPurple = {
			fg = palette.lavender,
		},
		NeogitGraphGray = {
			fg = palette.subtext1,
		},
		NeogitGraphOrange = {
			fg = palette.peach,
		},
		NeogitGraphBoldRed = {
			fg = palette.red,
			style = { "bold" },
		},
		NeogitGraphBoldWhite = {
			fg = palette.white,
			style = { "bold" },
		},
		NeogitGraphBoldYellow = {
			fg = palette.yellow,
			style = { "bold" },
		},
		NeogitGraphBoldGreen = {
			fg = palette.green,
			style = { "bold" },
		},
		NeogitGraphBoldCyan = {
			fg = palette.blue,
			style = { "bold" },
		},
		NeogitGraphBoldBlue = {
			fg = palette.blue,
			style = { "bold" },
		},
		NeogitGraphBoldPurple = {
			fg = palette.lavender,
			style = { "bold" },
		},
		NeogitGraphBoldGray = {
			fg = palette.subtext1,
			style = { "bold" },
		},
		NeogitDiffContext = {
			bg = palette.base,
		},
		NeogitPopupBold = {
			style = { "bold" },
		},
		NeogitPopupSwitchKey = {
			fg = palette.lavender,
		},
		NeogitPopupOptionKey = {
			fg = palette.lavender,
		},
		NeogitPopupConfigKey = {
			fg = palette.lavender,
		},
		NeogitPopupActionKey = {
			fg = palette.lavender,
		},
		NeogitFilePath = {
			fg = palette.blue,
			style = { "italic" },
		},
		NeogitDiffHeader = {
			bg = palette.base,
			fg = palette.blue,
			style = { "bold" },
		},
		NeogitDiffHeaderHighlight = {
			bg = palette.base,
			fg = palette.peach,
			style = { "bold" },
		},
		NeogitUnpushedTo = {
			fg = palette.lavender,
			style = { "bold" },
		},
		NeogitFold = {
			fg = palette.none,
			bg = palette.none,
		},
		NeogitSectionHeader = {
			fg = palette.mauve,
			style = { "bold" },
		},
		NeogitTagName = {
			fg = palette.yellow,
		},
		NeogitTagDistance = {
			fg = palette.blue,
		},
		NeogitWinSeparator = {
			link = "WinSeparator",
		},
	}
end

return M
