local M = {}

M.url = "https://github.com/lewis6991/gitsigns.nvim"

function M.get()
	if C.transparent then
		return {
			GitSignsAdd = { fg = P.green }, -- diff mode: Added line |diff.txt|
			GitSignsChange = { fg = P.yellow }, -- diff mode: Changed line |diff.txt|
			GitSignsDelete = { fg = P.red }, -- diff mode: Deleted line |diff.txt|

			GitSignsCurrentLineBlame = { fg = P.surface1 },

			GitSignsAddPreview = { fg = P.green, bg = P.none },
			GitSignsDeletePreview = { fg = P.red, bg = P.none },

			-- for word diff in previews
			GitSignsAddInline = { fg = P.base, bg = P.green, style = { "bold" } },
			GitSignsDeleteInline = { fg = P.base, bg = P.red, style = { "bold" } },
			GitSignsChangeInline = { fg = P.base, bg = P.blue, style = { "bold" } },

			GitSignsDeleteVirtLn = { bg = P.none, fg = P.red },
		}
	else
		return {
			GitSignsAdd = { fg = P.green }, -- diff mode: Added line |diff.txt|
			GitSignsChange = { fg = P.yellow }, -- diff mode: Changed line |diff.txt|
			GitSignsDelete = { fg = P.red }, -- diff mode: Deleted line |diff.txt|

			GitSignsCurrentLineBlame = { fg = P.surface1 },

			GitSignsAddPreview = { link = "DiffAdd" },
			GitSignsDeletePreview = { link = "DiffDelete" },

			GitSignsAddInline = { bg = U.darken(P.green, 0.36, P.base) },
			GitSignsChangeInline = { bg = U.darken(P.blue, 0.14, P.base) },
			GitSignsDeleteInline = { bg = U.darken(P.red, 0.36, P.base) },
		}
	end
end

return M
