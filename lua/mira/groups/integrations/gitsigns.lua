local M = {}

M.url = "https://github.com/lewis6991/gitsigns.nvim"

function M.get()
	if OPTS.transparent then
		return {
			GitSignsAdd = { fg = CLRS.green }, -- diff mode: Added line |diff.txt|
			GitSignsChange = { fg = CLRS.yellow }, -- diff mode: Changed line |diff.txt|
			GitSignsDelete = { fg = CLRS.red }, -- diff mode: Deleted line |diff.txt|

			GitSignsCurrentLineBlame = { fg = CLRS.surface1 },

			GitSignsAddPreview = { fg = CLRS.green, bg = CLRS.none },
			GitSignsDeletePreview = { fg = CLRS.red, bg = CLRS.none },

			-- for word diff in previews
			GitSignsAddInline = { fg = CLRS.base, bg = CLRS.green, style = { "bold" } },
			GitSignsDeleteInline = { fg = CLRS.base, bg = CLRS.red, style = { "bold" } },
			GitSignsChangeInline = { fg = CLRS.base, bg = CLRS.blue, style = { "bold" } },

			GitSignsDeleteVirtLn = { bg = CLRS.none, fg = CLRS.red },
		}
	else
		return {
			GitSignsAdd = { fg = CLRS.green }, -- diff mode: Added line |diff.txt|
			GitSignsChange = { fg = CLRS.yellow }, -- diff mode: Changed line |diff.txt|
			GitSignsDelete = { fg = CLRS.red }, -- diff mode: Deleted line |diff.txt|

			GitSignsCurrentLineBlame = { fg = CLRS.surface1 },

			GitSignsAddPreview = { link = "DiffAdd" },
			GitSignsDeletePreview = { link = "DiffDelete" },

			GitSignsAddInline = { bg = UTIL.darken(CLRS.green, 0.36, CLRS.base) },
			GitSignsChangeInline = { bg = UTIL.darken(CLRS.blue, 0.14, CLRS.base) },
			GitSignsDeleteInline = { bg = UTIL.darken(CLRS.red, 0.36, CLRS.base) },
		}
	end
end

return M
