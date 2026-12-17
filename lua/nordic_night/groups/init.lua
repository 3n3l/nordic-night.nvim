local M = {}

M.plugins = {
	["aerial.nvim"] = "aerial",
	["alpha-nvim"] = "alpha",
	["artio.nvim"] = "artio",
	["avante.nvim"] = "avante",
	["barbar.nvim"] = "barbar",
	["beacon.nvim"] = "beacon",
	["blink.cmp"] = "blink_cmp",
	["blink.indent"] = "blink_indent",
	["blink.pairs"] = "blink_pairs",
	["buffon.nvim"] = "buffon",
	["coc.nvim"] = "coc_nvim",
	["coherent_colors.nvim"] = "coherent_colors",
	["colorful-winsep.nvim"] = "colorful_winsep",
	["copilot.vim"] = "copilot_vim",
	["dashboard-nvim"] = "dashboard",
	["diffview.nvim"] = "diffview",
	["dropbar.nvim"] = "dropbar",
	["fidget.nvim"] = "fidget",
	["flash.nvim"] = "flash",
	["fzf-lua"] = "fzf",
	["gitgraph.nvim"] = "gitgraph",
	["gitsigns.nvim"] = "gitsigns",
	["grug-far.nvim"] = "grug_far",
	["harpoon"] = "harpoon",
	["headlines.nvim"] = "headlines",
	["hop.nvim"] = "hop",
	["indent-blankline.nvim"] = "indent_blankline",
	["leap.nvim"] = "leap",
	["lightspeed.nvim"] = "lightspeed",
	["lir.nvim"] = "lir",
	["lspsaga.nvim"] = "lsp_saga",
	["markview.nvim"] = "markview",
	["mason.nvim"] = "mason",
	["mini.nvim"] = "mini",
	["neo-tree.nvim"] = "neotree",
	["neogit"] = "neogit",
	["neotest"] = "neotest",
	["notifier.nvim"] = "notifier",
	["nvim-cmp"] = "cmp",
	["nvim-dap"] = "dap",
	["nvim-dap-ui"] = "dap_ui",
	["nvim-navic"] = "navic",
	["nvim-notify"] = "notify",
	["nvim-surround"] = "nvim_surround",
	["nvim-tree.lua"] = "nvimtree",
	["nvim-treesitter-context"] = "treesitter_context",
	["nvim-ts-rainbow"] = "ts_rainbow",
	["nvim-ts-rainbow2"] = "ts_rainbow2",
	["nvim-ufo"] = "ufo",
	["nvim-window-picker"] = "window_picker",
	["octo.nvim"] = "octo",
	["overseer.nvim"] = "overseer",
	["pounce.nvim"] = "pounce",
	["rainbow-delimiters.nvim"] = "rainbow_delimiters",
	["render-markdown.nvim"] = "render_markdown",
	["snacks.nvim"] = "snacks",
	["symbols-outline.nvim"] = "symbols_outline",
	["telekasten.nvim"] = "telekasten",
	["telescope.nvim"] = "telescope",
	["trouble.nvim"] = "lsp_trouble",
	["vim-dadbod-ui"] = "dadbod_ui",
	["vim-fern"] = "fern",
	["vim-gitgutter"] = "gitgutter",
	["vim-illuminate"] = "illuminate",
	["vim-sandwich"] = "sandwich",
	["vim-signify"] = "signify",
	["vim-sneak"] = "vim_sneak",
	["vimwiki"] = "vimwiki",
	["which-key.nvim"] = "which_key",
}

---@class Highlight
---@field fg string|nil
---@field bg string|nil
---@field sp string|nil
---@field style table|nil
---@field link string|nil

---@alias Highlights table<string,Highlight>

---@return Highlights
function M.setup()
	local hls = {}

	---@param path string
	---@return Highlights
	local load_highlights = function(path)
		local ok, result = pcall(function() return require(path).get(OPTS, CLRS) end)
		return ok and result or {}
	end

	-- non-optional groups
	hls = vim.tbl_deep_extend(
		"force",
		hls,
		load_highlights("nordic_night.groups.editor"),
		load_highlights("nordic_night.groups.lsp"),
		load_highlights("nordic_night.groups.treesitter"),
		load_highlights("nordic_night.groups.syntax"),
		load_highlights("nordic_night.groups.semantic_tokens")
	)

	-- optional groups
	local path = "nordic_night.groups.integrations."
	if package.loaded.lazy then
		-- we can use lazy.nvim to automatically load installed plugins
		local plugins = require("lazy.core.config").plugins
		for plugin, group in pairs(M.plugins) do
			if plugins[plugin] then
				hls = vim.tbl_deep_extend("force", hls, load_highlights(path .. group))
			end
		end
	else
		-- without lazy.nvim we just load all of the plugins
		for _, group in pairs(M.plugins) do
			hls = vim.tbl_deep_extend("force", hls, load_highlights(path .. group))
		end
	end

	-- the user might have defined own highlights, overwrite with them:
	hls = vim.tbl_deep_extend("keep", OPTS.custom_highlights.all or {}, OPTS.custom_highlights[OPTS.style] or {}, hls or {})

	-- special case: set terminal colors from provided highlights:
	for k, v in pairs(require("nordic_night.groups.terminal").get()) do
		vim.cmd(string.format('let g:%s = "%s"', k, v))
	end

	return hls
end

return M
