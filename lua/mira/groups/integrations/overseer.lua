local M = {}

M.url = "https://github.com/stevearc/overseer.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	return {
		OverseerPENDING = { fg = palette.grey },
		OverseerRUNNING = { fg = palette.yellow },
		OverseerSUCCESS = { fg = palette.green },
		OverseerCANCELED = { fg = palette.overlay2 },
		OverseerFAILURE = { fg = palette.red },
		OverseerTask = { fg = palette.blue },
		OverseerTaskBorder = { fg = palette.sky },
		OverseerOutput = { fg = palette.text },
		OverseerComponent = { fg = palette.yellow },
		OverseerField = { fg = palette.green },
	}
end

return M
