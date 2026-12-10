local M = {}

M.url = "https://github.com/ibhagwan/fzf-lua"

function M.get()
	return {
		FzfLuaNormal = { link = "NormalFloat" },
		FzfLuaBorder = { link = "FloatBorder" },
		FzfLuaTitle = { link = "FloatTitle" },
		FzfLuaHeaderBind = { fg = P.yellow },
		FzfLuaHeaderText = { fg = P.peach },
		FzfLuaDirPart = { link = "NonText" },
		FzfLuaFzfMatch = { fg = P.blue },
		FzfLuaFzfPrompt = { fg = P.blue },
		FzfLuaPathColNr = { fg = P.blue },
		FzfLuaPathLineNr = { fg = P.green },
		FzfLuaBufName = { fg = P.mauve },
		FzfLuaBufNr = { fg = P.yellow },
		FzfLuaBufFlagCur = { fg = P.peach },
		FzfLuaBufFlagAlt = { fg = P.blue },
		FzfLuaTabTitle = { fg = P.sky },
		FzfLuaTabMarker = { fg = P.yellow },
		FzfLuaLiveSym = { fg = P.peach },
	}
end

return M
