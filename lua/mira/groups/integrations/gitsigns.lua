local M = {}

M.url = "https://github.com/lewis6991/gitsigns.nvim"

---@param config Config
---@param palette Palette
function M.get(config, palette)
	local transparent = config.integrations.gitsigns.transparent or config.transparent
	vim.print("transparent = ", transparent)

	if transparent then
		return {
			GitSignsAdd = { fg = palette.green }, -- diff mode: Added line |diff.txt|
			GitSignsChange = { fg = palette.yellow }, -- diff mode: Changed line |diff.txt|
			GitSignsDelete = { fg = palette.red }, -- diff mode: Deleted line |diff.txt|

			GitSignsCurrentLineBlame = { fg = palette.surface1 },

			GitSignsAddPreview = { fg = palette.green, bg = palette.none },
			GitSignsDeletePreview = { fg = palette.red, bg = palette.none },

			-- for word diff in previews
			GitSignsAddInline = { fg = palette.base, bg = palette.green, style = { "bold" } },
			GitSignsDeleteInline = { fg = palette.base, bg = palette.red, style = { "bold" } },
			GitSignsChangeInline = { fg = palette.base, bg = palette.blue, style = { "bold" } },

			GitSignsDeleteVirtLn = { bg = palette.none, fg = palette.red },
		}
	else
		return {
			GitSignsAdd = { fg = palette.green }, -- diff mode: Added line |diff.txt|
			GitSignsChange = { fg = palette.yellow }, -- diff mode: Changed line |diff.txt|
			GitSignsDelete = { fg = palette.red }, -- diff mode: Deleted line |diff.txt|

			GitSignsCurrentLineBlame = { fg = palette.surface1 },

			GitSignsAddPreview = { link = "DiffAdd" },
			GitSignsDeletePreview = { link = "DiffDelete" },

			GitSignsAddInline = { bg = U.darken(palette.green, 0.36, palette.base) },
			GitSignsChangeInline = { bg = U.darken(palette.blue, 0.14, palette.base) },
			GitSignsDeleteInline = { bg = U.darken(palette.red, 0.36, palette.base) },
		}
	end
end

return M
