local M = {}

M.url = "https://github.com/github/copilot.vim"

function M.get()
	return {
		CopilotSuggestion = { fg = P.overlay0 },
		CopilotAnnotation = { fg = P.blue },
	}
end

return M
