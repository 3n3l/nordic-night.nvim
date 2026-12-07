local M = {}

M.url = "https://github.com/nvimdev/dashboard-nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		DashboardShortCut = { fg = palette.pink },
		DashboardHeader = { fg = palette.blue },
		DashboardCenter = { fg = palette.green },
		DashboardFooter = { fg = palette.yellow, style = { "italic" } },
		DashboardMruTitle = { fg = palette.sky },
		DashboardProjectTitle = { fg = palette.sky },
		DashboardFiles = { fg = palette.lavender },
		DashboardKey = { fg = palette.peach },
		DashboardDesc = { fg = palette.blue },
		DashboardIcon = { fg = palette.pink, bold = true },
	}
end

return M
