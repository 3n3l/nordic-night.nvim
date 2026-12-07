local M = {}

M.url = "https://github.com/github/copilot.vim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		CopilotSuggestion = { fg = palette.overlay0 },
		CopilotAnnotation = { fg = palette.blue },
	}
end

return M
