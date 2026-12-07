local M = {}

M.url = "https://github.com/ibhagwan/fzf-lua"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		FzfLuaNormal = { link = "NormalFloat" },
		FzfLuaBorder = { link = "FloatBorder" },
		FzfLuaTitle = { link = "FloatTitle" },
		FzfLuaHeaderBind = { fg = palette.yellow },
		FzfLuaHeaderText = { fg = palette.peach },
		FzfLuaDirPart = { link = "NonText" },
		FzfLuaFzfMatch = { fg = palette.blue },
		FzfLuaFzfPrompt = { fg = palette.blue },
		FzfLuaPathColNr = { fg = palette.blue },
		FzfLuaPathLineNr = { fg = palette.green },
		FzfLuaBufName = { fg = palette.mauve },
		FzfLuaBufNr = { fg = palette.yellow },
		FzfLuaBufFlagCur = { fg = palette.peach },
		FzfLuaBufFlagAlt = { fg = palette.blue },
		FzfLuaTabTitle = { fg = palette.sky },
		FzfLuaTabMarker = { fg = palette.yellow },
		FzfLuaLiveSym = { fg = palette.peach },
	}
end

return M
