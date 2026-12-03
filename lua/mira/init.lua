local config = require("mira.config")
local theme = require("mira.theme")

-- TODO: this does not need to be global, just require these in the corresponding files/functions in groups/colors or wherever
U = require("mira.utils")

local M = {}

---@param style? "auto"|"mira_dark"|"mira_light"
function M.load(style)
	local resolved = style or config.options.style
	theme.setup(resolved, config.options)
end

function M.setup(opts)
	config.setup(opts)
end

return M
