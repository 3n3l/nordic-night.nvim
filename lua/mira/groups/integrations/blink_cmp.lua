local M = {}

M.url = "https://github.com/saghen/blink.cmp"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	local style = config.integrations.blink_cmp.style

	local highlights = {
		BlinkCmpLabel = { fg = palette.overlay2 },
		BlinkCmpLabelDeprecated = { fg = palette.overlay0, style = { "strikethrough" } },
		BlinkCmpKind = { fg = palette.blue },
		BlinkCmpMenu = { link = "Pmenu" },
		BlinkCmpDoc = { link = "NormalFloat" },
		BlinkCmpLabelMatch = { link = "PmenuMatch" },
		BlinkCmpMenuSelection = { bg = palette.surface1, style = { "bold" } },
		BlinkCmpScrollBarGutter = { bg = palette.surface1 },
		BlinkCmpScrollBarThumb = { bg = palette.overlay0 },
		BlinkCmpLabelDescription = { link = "PmenuExtra" },
		BlinkCmpLabelDetail = { link = "PmenuExtra" },
		BlinkCmpSignatureHelpBorder = { link = "FloatBorder" },

		BlinkCmpKindText = { fg = palette.green },
		BlinkCmpKindMethod = { fg = palette.blue },
		BlinkCmpKindFunction = { fg = palette.blue },
		BlinkCmpKindConstructor = { fg = palette.blue },
		BlinkCmpKindField = { fg = palette.green },
		BlinkCmpKindVariable = { fg = palette.flamingo },
		BlinkCmpKindClass = { fg = palette.yellow },
		BlinkCmpKindInterface = { fg = palette.yellow },
		BlinkCmpKindModule = { fg = palette.blue },
		BlinkCmpKindProperty = { fg = palette.blue },
		BlinkCmpKindUnit = { fg = palette.green },
		BlinkCmpKindValue = { fg = palette.peach },
		BlinkCmpKindEnum = { fg = palette.yellow },
		BlinkCmpKindKeyword = { fg = palette.mauve },
		BlinkCmpKindSnippet = { fg = palette.flamingo },
		BlinkCmpKindColor = { fg = palette.red },
		BlinkCmpKindFile = { fg = palette.blue },
		BlinkCmpKindReference = { fg = palette.red },
		BlinkCmpKindFolder = { fg = palette.blue },
		BlinkCmpKindEnumMember = { fg = palette.teal },
		BlinkCmpKindConstant = { fg = palette.peach },
		BlinkCmpKindStruct = { fg = palette.blue },
		BlinkCmpKindEvent = { fg = palette.blue },
		BlinkCmpKindOperator = { fg = palette.sky },
		BlinkCmpKindTypeParameter = { fg = palette.maroon },
		BlinkCmpKindCopilot = { fg = palette.teal },
	}

	if style == "bordered" then
		-- uses FloatBorder.fg and Pmenu.bg
		highlights["BlinkCmpMenuBorder"] = {
			fg = palette.blue,
			bg = (config.transparent and vim.o.pumblend == 0) and palette.none or palette.mantle,
		}
		highlights["BlinkCmpDocBorder"] = { link = "FloatBorder" }
	end

	return highlights
end

return M
