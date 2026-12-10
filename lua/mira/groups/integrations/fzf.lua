local M = {}

M.url = "https://github.com/ibhagwan/fzf-lua"

function M.get()
	return {
		FzfLuaNormal = { link = "NormalFloat" },
		FzfLuaBorder = { link = "FloatBorder" },
		FzfLuaTitle = { link = "FloatTitle" },
		FzfLuaHeaderBind = { fg = CLRS.yellow },
		FzfLuaHeaderText = { fg = CLRS.peach },
		FzfLuaDirPart = { link = "NonText" },
		FzfLuaFzfMatch = { fg = CLRS.blue },
		FzfLuaFzfPrompt = { fg = CLRS.blue },
		FzfLuaPathColNr = { fg = CLRS.blue },
		FzfLuaPathLineNr = { fg = CLRS.green },
		FzfLuaBufName = { fg = CLRS.mauve },
		FzfLuaBufNr = { fg = CLRS.yellow },
		FzfLuaBufFlagCur = { fg = CLRS.peach },
		FzfLuaBufFlagAlt = { fg = CLRS.blue },
		FzfLuaTabTitle = { fg = CLRS.sky },
		FzfLuaTabMarker = { fg = CLRS.yellow },
		FzfLuaLiveSym = { fg = CLRS.peach },
	}
end

return M
