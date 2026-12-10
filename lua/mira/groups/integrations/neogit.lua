local M = {}

M.url = "https://github.com/NeogitOrg/neogit"

function M.get()
	return {
		NeogitBranch = {
			fg = CLRS.peach,
			style = { "bold" },
		},
		NeogitRemote = {
			fg = CLRS.green,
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
			bg = UTIL.darken(CLRS.blue, 0.095, CLRS.base),
			fg = UTIL.darken(CLRS.blue, 0.5, CLRS.base),
		},
		NeogitHunkHeaderHighlight = {
			bg = UTIL.darken(CLRS.blue, 0.215, CLRS.base),
			fg = CLRS.blue,
		},
		NeogitDiffContextHighlight = {
			bg = CLRS.surface0,
		},
		NeogitDiffDeleteHighlight = {
			bg = UTIL.darken(CLRS.red, 0.345, CLRS.base),
			fg = UTIL.lighten(CLRS.red, 0.850, CLRS.text),
		},
		NeogitDiffAddHighlight = {
			bg = UTIL.darken(CLRS.green, 0.345, CLRS.base),
			fg = UTIL.lighten(CLRS.green, 0.850, CLRS.text),
		},
		NeogitDiffDelete = {
			bg = UTIL.darken(CLRS.red, 0.095, CLRS.base),
			fg = UTIL.darken(CLRS.red, 0.800, CLRS.base),
		},
		NeogitDiffDeleteInline = {
			bg = UTIL.darken(CLRS.red, 0.500, CLRS.base),
			style = { "bold" },
		},
		NeogitDiffAdd = {
			bg = UTIL.darken(CLRS.green, 0.095, CLRS.base),
			fg = UTIL.darken(CLRS.green, 0.800, CLRS.base),
		},
		NeogitDiffAddInline = {
			bg = UTIL.darken(CLRS.green, 0.500, CLRS.base),
			style = { "bold" },
		},
		NeogitCommitViewHeader = {
			bg = UTIL.darken(CLRS.blue, 0.300, CLRS.base),
			fg = UTIL.lighten(CLRS.blue, 0.800, CLRS.text),
		},
		NeogitChangeModified = {
			fg = CLRS.blue,
			style = { "bold" },
		},
		NeogitChangeDeleted = {
			fg = CLRS.red,
			style = { "bold" },
		},
		NeogitChangeAdded = {
			fg = CLRS.green,
			style = { "bold" },
		},
		NeogitChangeRenamed = {
			fg = CLRS.mauve,
			style = { "bold" },
		},
		NeogitChangeUpdated = {
			fg = CLRS.peach,
			style = { "bold" },
		},
		NeogitChangeCopied = {
			fg = CLRS.pink,
			style = { "bold" },
		},
		NeogitChangeBothModified = {
			fg = CLRS.yellow,
			style = { "bold" },
		},
		NeogitChangeNewFile = {
			fg = CLRS.green,
			style = { "bold" },
		},
		NeogitUntrackedfiles = {
			fg = CLRS.mauve,
			style = { "bold" },
		},
		NeogitUnstagedchanges = {
			fg = CLRS.mauve,
			style = { "bold" },
		},
		NeogitUnmergedchanges = {
			fg = CLRS.mauve,
			style = { "bold" },
		},
		NeogitUnpulledchanges = {
			fg = CLRS.mauve,
			style = { "bold" },
		},
		NeogitRecentcommits = {
			fg = CLRS.mauve,
			style = { "bold" },
		},
		NeogitStagedchanges = {
			fg = CLRS.mauve,
			style = { "bold" },
		},
		NeogitStashes = {
			fg = CLRS.mauve,
			style = { "bold" },
		},
		NeogitRebasing = {
			fg = CLRS.mauve,
			style = { "bold" },
		},
		NeogitNotificationInfo = {
			fg = CLRS.blue,
		},
		NeogitNotificationWarning = {
			fg = CLRS.yellow,
		},
		NeogitNotificationError = {
			fg = CLRS.red,
		},
		NeogitGraphRed = {
			fg = CLRS.red,
		},
		NeogitGraphWhite = {
			fg = CLRS.base,
		},
		NeogitGraphYellow = {
			fg = CLRS.yellow,
		},
		NeogitGraphGreen = {
			fg = CLRS.green,
		},
		NeogitGraphCyan = {
			fg = CLRS.blue,
		},
		NeogitGraphBlue = {
			fg = CLRS.blue,
		},
		NeogitGraphPurple = {
			fg = CLRS.lavender,
		},
		NeogitGraphGray = {
			fg = CLRS.subtext1,
		},
		NeogitGraphOrange = {
			fg = CLRS.peach,
		},
		NeogitGraphBoldRed = {
			fg = CLRS.red,
			style = { "bold" },
		},
		NeogitGraphBoldWhite = {
			fg = CLRS.white,
			style = { "bold" },
		},
		NeogitGraphBoldYellow = {
			fg = CLRS.yellow,
			style = { "bold" },
		},
		NeogitGraphBoldGreen = {
			fg = CLRS.green,
			style = { "bold" },
		},
		NeogitGraphBoldCyan = {
			fg = CLRS.blue,
			style = { "bold" },
		},
		NeogitGraphBoldBlue = {
			fg = CLRS.blue,
			style = { "bold" },
		},
		NeogitGraphBoldPurple = {
			fg = CLRS.lavender,
			style = { "bold" },
		},
		NeogitGraphBoldGray = {
			fg = CLRS.subtext1,
			style = { "bold" },
		},
		NeogitDiffContext = {
			bg = CLRS.base,
		},
		NeogitPopupBold = {
			style = { "bold" },
		},
		NeogitPopupSwitchKey = {
			fg = CLRS.lavender,
		},
		NeogitPopupOptionKey = {
			fg = CLRS.lavender,
		},
		NeogitPopupConfigKey = {
			fg = CLRS.lavender,
		},
		NeogitPopupActionKey = {
			fg = CLRS.lavender,
		},
		NeogitFilePath = {
			fg = CLRS.blue,
			style = { "italic" },
		},
		NeogitDiffHeader = {
			bg = CLRS.base,
			fg = CLRS.blue,
			style = { "bold" },
		},
		NeogitDiffHeaderHighlight = {
			bg = CLRS.base,
			fg = CLRS.peach,
			style = { "bold" },
		},
		NeogitUnpushedTo = {
			fg = CLRS.lavender,
			style = { "bold" },
		},
		NeogitFold = {
			fg = CLRS.none,
			bg = CLRS.none,
		},
		NeogitSectionHeader = {
			fg = CLRS.mauve,
			style = { "bold" },
		},
		NeogitTagName = {
			fg = CLRS.yellow,
		},
		NeogitTagDistance = {
			fg = CLRS.blue,
		},
		NeogitWinSeparator = {
			link = "WinSeparator",
		},
	}
end

return M
