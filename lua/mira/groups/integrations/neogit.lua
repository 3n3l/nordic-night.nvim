local M = {}

M.url = "https://github.com/NeogitOrg/neogit"

function M.get()
	return {
		NeogitBranch = {
			fg = P.peach,
			style = { "bold" },
		},
		NeogitRemote = {
			fg = P.green,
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
			bg = U.darken(P.blue, 0.095, P.base),
			fg = U.darken(P.blue, 0.5, P.base),
		},
		NeogitHunkHeaderHighlight = {
			bg = U.darken(P.blue, 0.215, P.base),
			fg = P.blue,
		},
		NeogitDiffContextHighlight = {
			bg = P.surface0,
		},
		NeogitDiffDeleteHighlight = {
			bg = U.darken(P.red, 0.345, P.base),
			fg = U.lighten(P.red, 0.850, P.text),
		},
		NeogitDiffAddHighlight = {
			bg = U.darken(P.green, 0.345, P.base),
			fg = U.lighten(P.green, 0.850, P.text),
		},
		NeogitDiffDelete = {
			bg = U.darken(P.red, 0.095, P.base),
			fg = U.darken(P.red, 0.800, P.base),
		},
		NeogitDiffDeleteInline = {
			bg = U.darken(P.red, 0.500, P.base),
			style = { "bold" },
		},
		NeogitDiffAdd = {
			bg = U.darken(P.green, 0.095, P.base),
			fg = U.darken(P.green, 0.800, P.base),
		},
		NeogitDiffAddInline = {
			bg = U.darken(P.green, 0.500, P.base),
			style = { "bold" },
		},
		NeogitCommitViewHeader = {
			bg = U.darken(P.blue, 0.300, P.base),
			fg = U.lighten(P.blue, 0.800, P.text),
		},
		NeogitChangeModified = {
			fg = P.blue,
			style = { "bold" },
		},
		NeogitChangeDeleted = {
			fg = P.red,
			style = { "bold" },
		},
		NeogitChangeAdded = {
			fg = P.green,
			style = { "bold" },
		},
		NeogitChangeRenamed = {
			fg = P.mauve,
			style = { "bold" },
		},
		NeogitChangeUpdated = {
			fg = P.peach,
			style = { "bold" },
		},
		NeogitChangeCopied = {
			fg = P.pink,
			style = { "bold" },
		},
		NeogitChangeBothModified = {
			fg = P.yellow,
			style = { "bold" },
		},
		NeogitChangeNewFile = {
			fg = P.green,
			style = { "bold" },
		},
		NeogitUntrackedfiles = {
			fg = P.mauve,
			style = { "bold" },
		},
		NeogitUnstagedchanges = {
			fg = P.mauve,
			style = { "bold" },
		},
		NeogitUnmergedchanges = {
			fg = P.mauve,
			style = { "bold" },
		},
		NeogitUnpulledchanges = {
			fg = P.mauve,
			style = { "bold" },
		},
		NeogitRecentcommits = {
			fg = P.mauve,
			style = { "bold" },
		},
		NeogitStagedchanges = {
			fg = P.mauve,
			style = { "bold" },
		},
		NeogitStashes = {
			fg = P.mauve,
			style = { "bold" },
		},
		NeogitRebasing = {
			fg = P.mauve,
			style = { "bold" },
		},
		NeogitNotificationInfo = {
			fg = P.blue,
		},
		NeogitNotificationWarning = {
			fg = P.yellow,
		},
		NeogitNotificationError = {
			fg = P.red,
		},
		NeogitGraphRed = {
			fg = P.red,
		},
		NeogitGraphWhite = {
			fg = P.base,
		},
		NeogitGraphYellow = {
			fg = P.yellow,
		},
		NeogitGraphGreen = {
			fg = P.green,
		},
		NeogitGraphCyan = {
			fg = P.blue,
		},
		NeogitGraphBlue = {
			fg = P.blue,
		},
		NeogitGraphPurple = {
			fg = P.lavender,
		},
		NeogitGraphGray = {
			fg = P.subtext1,
		},
		NeogitGraphOrange = {
			fg = P.peach,
		},
		NeogitGraphBoldRed = {
			fg = P.red,
			style = { "bold" },
		},
		NeogitGraphBoldWhite = {
			fg = P.white,
			style = { "bold" },
		},
		NeogitGraphBoldYellow = {
			fg = P.yellow,
			style = { "bold" },
		},
		NeogitGraphBoldGreen = {
			fg = P.green,
			style = { "bold" },
		},
		NeogitGraphBoldCyan = {
			fg = P.blue,
			style = { "bold" },
		},
		NeogitGraphBoldBlue = {
			fg = P.blue,
			style = { "bold" },
		},
		NeogitGraphBoldPurple = {
			fg = P.lavender,
			style = { "bold" },
		},
		NeogitGraphBoldGray = {
			fg = P.subtext1,
			style = { "bold" },
		},
		NeogitDiffContext = {
			bg = P.base,
		},
		NeogitPopupBold = {
			style = { "bold" },
		},
		NeogitPopupSwitchKey = {
			fg = P.lavender,
		},
		NeogitPopupOptionKey = {
			fg = P.lavender,
		},
		NeogitPopupConfigKey = {
			fg = P.lavender,
		},
		NeogitPopupActionKey = {
			fg = P.lavender,
		},
		NeogitFilePath = {
			fg = P.blue,
			style = { "italic" },
		},
		NeogitDiffHeader = {
			bg = P.base,
			fg = P.blue,
			style = { "bold" },
		},
		NeogitDiffHeaderHighlight = {
			bg = P.base,
			fg = P.peach,
			style = { "bold" },
		},
		NeogitUnpushedTo = {
			fg = P.lavender,
			style = { "bold" },
		},
		NeogitFold = {
			fg = P.none,
			bg = P.none,
		},
		NeogitSectionHeader = {
			fg = P.mauve,
			style = { "bold" },
		},
		NeogitTagName = {
			fg = P.yellow,
		},
		NeogitTagDistance = {
			fg = P.blue,
		},
		NeogitWinSeparator = {
			link = "WinSeparator",
		},
	}
end

return M
