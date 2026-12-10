local M = {}

M.url = "https://github.com/stevearc/overseer.nvim"

function M.get()
	return {
		OverseerPENDING = { fg = P.grey },
		OverseerRUNNING = { fg = P.yellow },
		OverseerSUCCESS = { fg = P.green },
		OverseerCANCELED = { fg = P.overlay2 },
		OverseerFAILURE = { fg = P.red },
		OverseerTask = { fg = P.blue },
		OverseerTaskBorder = { fg = P.sky },
		OverseerOutput = { fg = P.text },
		OverseerComponent = { fg = P.yellow },
		OverseerField = { fg = P.green },
	}
end

return M
