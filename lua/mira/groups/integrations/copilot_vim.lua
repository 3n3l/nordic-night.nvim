local M = {}

M.url = "https://github.com/github/copilot.vim"

function M.get()
	return {
		CopilotSuggestion = { fg = CLRS.overlay0 },
		CopilotAnnotation = { fg = CLRS.blue },
	}
end

return M
