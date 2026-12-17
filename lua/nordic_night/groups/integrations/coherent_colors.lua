local M = {}

M.url = "https://github.com/3n3l/coherent_colors.nvim"

function M.get()
	return {
		["@cc_variable.definition"] = { fg = CLRS.sky },
		["@cc_variable.member.definition"] = { fg = CLRS.sky },
		["@cc_class.definition"] = { fg = CLRS.green },
		["@cc_decorator"] = { fg = CLRS.green },
	}
end

return M
