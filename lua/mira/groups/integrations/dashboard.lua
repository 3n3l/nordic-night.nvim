local M = {}

M.url = "https://github.com/nvimdev/dashboard-nvim"

function M.get()
	return {
		DashboardShortCut = { fg = P.pink },
		DashboardHeader = { fg = P.blue },
		DashboardCenter = { fg = P.green },
		DashboardFooter = { fg = P.yellow, style = { "italic" } },
		DashboardMruTitle = { fg = P.sky },
		DashboardProjectTitle = { fg = P.sky },
		DashboardFiles = { fg = P.lavender },
		DashboardKey = { fg = P.peach },
		DashboardDesc = { fg = P.blue },
		DashboardIcon = { fg = P.pink, bold = true },
	}
end

return M
