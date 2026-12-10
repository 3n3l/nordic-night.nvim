local M = {}

M.url = "https://github.com/stevearc/overseer.nvim"

function M.get()
	return {
		OverseerPENDING = { fg = CLRS.grey },
		OverseerRUNNING = { fg = CLRS.yellow },
		OverseerSUCCESS = { fg = CLRS.green },
		OverseerCANCELED = { fg = CLRS.overlay2 },
		OverseerFAILURE = { fg = CLRS.red },
		OverseerTask = { fg = CLRS.blue },
		OverseerTaskBorder = { fg = CLRS.sky },
		OverseerOutput = { fg = CLRS.text },
		OverseerComponent = { fg = CLRS.yellow },
		OverseerField = { fg = CLRS.green },
	}
end

return M
