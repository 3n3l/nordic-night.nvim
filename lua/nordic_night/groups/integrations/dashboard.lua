local M = {}

M.url = "https://github.com/nvimdev/dashboard-nvim"

function M.get()
	return {
		DashboardShortCut = { fg = CLRS.pink },
		DashboardHeader = { fg = CLRS.blue },
		DashboardCenter = { fg = CLRS.green },
		DashboardFooter = { fg = CLRS.yellow, style = { "italic" } },
		DashboardMruTitle = { fg = CLRS.sky },
		DashboardProjectTitle = { fg = CLRS.sky },
		DashboardFiles = { fg = CLRS.lavender },
		DashboardKey = { fg = CLRS.peach },
		DashboardDesc = { fg = CLRS.blue },
		DashboardIcon = { fg = CLRS.pink, bold = true },
	}
end

return M
