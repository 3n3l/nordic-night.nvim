local M = {}

M.url = "https://github.com/lukas-reineke/indent-blankline.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	local scope_color = U.select_color(config.integrations.indent_blankline.scope_color, "overlay2")

	local hi = {
		IblIndent = { fg = palette.surface0 },
		IblScope = { fg = scope_color },
	}

	if config.integrations.indent_blankline.colored_indent_levels then
		hi["RainbowRed"] = { blend = 0, fg = palette.red }
		hi["RainbowYellow"] = { blend = 0, fg = palette.yellow }
		hi["RainbowBlue"] = { blend = 0, fg = palette.blue }
		hi["RainbowOrange"] = { blend = 0, fg = palette.peach }
		hi["RainbowGreen"] = { blend = 0, fg = palette.green }
		hi["RainbowViolet"] = { blend = 0, fg = palette.mauve }
		hi["RainbowCyan"] = { blend = 0, fg = palette.teal }
	end

	return hi
end

return M
