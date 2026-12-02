local loader = require("mira.loader")
local config = require("mira.config")

U = require("mira.utils")

local M = {}

---@param style? "mira_dark"|"mira_light"
function M.load(style)
	loader.apply(style)
end

function M.setup(opts)
	config.setup(opts)
end

return M
