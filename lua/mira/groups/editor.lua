local utils = require("mira.utils")

M = {}

--- @param config Config
--- @param palette Palette
M.setup = function(config, palette)
	return {
		ColorColumn = { bg = palette.surface0 }, -- used for the columns set with 'colorcolumn'
		Conceal = { fg = palette.overlay1 }, -- placeholder characters substituted for concealed text (see 'conceallevel')
		Cursor = { fg = palette.base, bg = palette.rosewater }, -- character under the cursor
		lCursor = { fg = palette.base, bg = palette.rosewater }, -- the character under the cursor when |language-mapping| is used (see 'guicursor')
		CursorIM = { fg = palette.base, bg = palette.rosewater }, -- like Cursor, but used when in IME mode |CursorIM|
		CursorColumn = { bg = palette.mantle }, -- Screen-column at the cursor, when 'cursorcolumn' is set.
		CursorLine = { bg = utils.blend(palette.surface0, palette.base, 0.7) }, -- Screen-line at the cursor, when 'cursorline' is set.
		Dimmed = { fg = palette.overlay1 },
		Directory = { fg = palette.blue }, -- directory names (and other special names in listings)
		EndOfBuffer = { fg = palette.surface1 }, -- filler lines (~) after the end of the buffer. By default, this is highlighted like |hl-NonText|.
		ErrorMsg = { fg = palette.red, style = { "bold", "italic" } }, -- error messages on the command line
		VertSplit = { fg = config.transparent and palette.surface1 or palette.crust }, -- the column separating vertically split windows
		Folded = { fg = palette.blue, bg = config.transparent and palette.none or palette.surface1 }, -- line used for closed folds
		FoldColumn = { fg = palette.overlay0 }, -- 'foldcolumn'
		SignColumn = { fg = palette.surface1 }, -- column where |signs| are displayed
		SignColumnSB = { bg = palette.crust, fg = palette.surface1 }, -- column where |signs| are displayed
		Substitute = { bg = palette.surface1, fg = palette.red }, -- |:substitute| replacement text highlighting
		LineNr = { fg = palette.surface1 }, -- Line number for ":number" and ":#" commands, and when 'number' or 'relativenumber' option is set.
		CursorLineNr = { fg = palette.lavender }, -- Like LineNr when 'cursorline' or 'relativenumber' is set for the cursor line. highlights the number in numberline.
		MatchParen = { fg = palette.peach, bg = utils.blend(palette.surface1, palette.base, 0.7), style = { "bold" } }, -- The character under the cursor or just before it, if it is a paired bracket, and its match. |pi_paren.txt|
		ModeMsg = { fg = palette.text, style = { "bold" } }, -- 'showmode' message (e.g., "-- INSERT -- ")
		-- MsgArea = { fg = palette.text }, -- Area for messages and cmdline, don't set this highlight because of https://github.com/neovim/neovim/issues/17832
		MsgSeparator = { link = "WinSeparator" }, -- Separator for scrolled messages, `msgsep` flag of 'display'
		MoreMsg = { fg = palette.blue }, -- |more-prompt|
		NonText = { fg = palette.overlay0 }, -- '@' at the end of the window, characters from 'showbreak' and other characters that do not really exist in the text (e.g., ">" displayed when a double-wide character doesn't fit at the end of the line). See also |hl-EndOfBuffer|.
		Normal = { fg = palette.text, bg = config.transparent and palette.none or palette.base }, -- normal text
		NormalNC = {
			fg = palette.text,
			bg = (config.transparent and config.dim_inactive and palette.dim)
				or (config.dim_inactive and palette.dim)
				or (config.transparent and palette.none)
				or palette.base,
		}, -- normal text in non-current windows
		NormalSB = { fg = palette.text, bg = palette.crust }, -- normal text in non-current windows
		NormalFloat = { fg = palette.text, bg = (config.transparent and vim.o.winblend == 0) and palette.none or palette.mantle }, -- Normal text in floating windows.
		FloatBorder = { fg = palette.blue, bg = (config.transparent and vim.o.winblend == 0) and palette.none or palette.mantle },
		FloatTitle = { fg = palette.subtext0, bg = (config.transparent and vim.o.winblend == 0) and palette.none or palette.mantle }, -- Title of floating windows
		FloatShadow = { bg = (config.transparent and vim.o.winblend == 0) and palette.none or palette.overlay0, blend = 80 },
		FloatShadowThrough = { bg = (config.transparent and vim.o.winblend == 0) and palette.none or palette.overlay0, blend = 100 },
		OkMsg = { fg = palette.green }, -- success messages on the command line
		Pmenu = { bg = (config.transparent and vim.o.pumblend == 0) and palette.none or palette.mantle, fg = palette.overlay2 }, -- Popup menu: normal item.
		PmenuBorder = { bg = (config.transparent and vim.o.pumblend == 0) and palette.none or palette.mantle, fg = palette.blue },
		PmenuSel = { bg = palette.surface0, style = { "bold" } }, -- Popup menu: selected item.
		PmenuMatch = { fg = palette.text, style = { "bold" } }, -- Popup menu: matching text.
		PmenuMatchSel = { style = { "bold" } }, -- Popup menu: matching text in selected item; is combined with |hl-PmenuMatch| and |hl-PmenuSel|.
		PmenuSbar = { bg = palette.surface0 }, -- Popup menu: scrollbar.
		PmenuThumb = { bg = palette.overlay0 }, -- Popup menu: Thumb of the scrollbar.
		PmenuKind = { bg = (config.transparent and vim.o.pumblend == 0) and palette.none or palette.mantle, fg = palette.blue }, -- Popup menu: item kind. Background and style must match `Pmenu`.
		PmenuKindSel = { bg = palette.surface0, fg = palette.blue, style = { "bold" } }, -- Popup menu: selected item kind. Background and style must match `PmenuSel`.
		PmenuExtra = { fg = palette.overlay0 }, -- Popup menu: normal item extra text.
		PmenuExtraSel = { bg = palette.surface0, fg = palette.overlay0, style = { "bold" } }, -- Popup menu: selected item extra text.
		ComplMatchIns = { link = "PreInsert" }, -- Matched text of the currently inserted completion.
		PreInsert = { fg = palette.overlay2 }, -- Text inserted when "preinsert" is in 'completeopt'.
		ComplHint = { fg = palette.subtext0 }, -- Virtual text of the currently selected completion.
		ComplHintMore = { link = "Question" }, -- The additional information of the virtual text.
		Question = { fg = palette.blue }, -- |hit-enter| prompt and yes/no questions
		QuickFixLine = { bg = utils.blend(palette.surface1, palette.base, 0.7), style = { "bold" } }, -- Current |quickfix| item in the quickfix window. Combined with |hl-CursorLine| when the cursor is there.
		Search = { bg = utils.blend(palette.sky, palette.base, 0.3), fg = palette.text }, -- Last search pattern highlighting (see 'hlsearch').  Also used for similar items that need to stand out.
		IncSearch = { bg = utils.blend(palette.sky, palette.base, 0.9), fg = palette.mantle }, -- 'incsearch' highlighting; also used for the text replaced with ":s///c"
		CurSearch = { bg = palette.red, fg = palette.mantle }, -- 'cursearch' highlighting: highlights the current search you're on differently
		SpecialKey = { link = "NonText" }, -- Unprintable characters: text displayed differently from what it really is.  But not 'listchars' textspace. |hl-Whitespace|
		SpellBad = { sp = palette.red, style = { "undercurl" } }, -- Word that is not recognized by the spellchecker. |spell| Combined with the highlighting used otherwise.
		SpellCap = { sp = palette.yellow, style = { "undercurl" } }, -- Word that should start with a capital. |spell| Combined with the highlighting used otherwise.
		SpellLocal = { sp = palette.blue, style = { "undercurl" } }, -- Word that is recognized by the spellchecker as one that is used in another region. |spell| Combined with the highlighting used otherwise.
		SpellRare = { sp = palette.green, style = { "undercurl" } }, -- Word that is recognized by the spellchecker as one that is hardly ever used.  |spell| Combined with the highlighting used otherwise.
		StatusLine = { fg = palette.text, bg = config.transparent and palette.none or palette.mantle }, -- status line of current window
		StatusLineNC = { fg = palette.surface1, bg = config.transparent and palette.none or palette.mantle }, -- status lines of not-current windows Note: if this is equal to "StatusLine" Vim will use "^^^" in the status line of the current window.
		TabLine = { bg = palette.crust, fg = palette.overlay0 }, -- tab pages line, not active tab page label
		TabLineFill = { bg = config.transparent and palette.none or palette.mantle }, -- tab pages line, where there are no labels
		TabLineSel = { link = "Normal" }, -- tab pages line, active tab page label
		TermCursor = { fg = palette.base, bg = palette.rosewater }, -- cursor in a focused terminal
		TermCursorNC = { fg = palette.base, bg = palette.overlay2 }, -- cursor in unfocused terminals
		Title = { fg = palette.blue, style = { "bold" } }, -- titles for output from ":set all", ":autocmd" etc.
		Visual = { bg = palette.surface1, style = { "bold" } }, -- Visual mode selection
		VisualNOS = { bg = palette.surface1, style = { "bold" } }, -- Visual mode selection when vim is "Not Owning the Selection".
		WarningMsg = { fg = palette.yellow }, -- warning messages
		Whitespace = { fg = palette.surface1 }, -- "nbsp", "space", "tab" and "trail" in 'listchars'
		WildMenu = { bg = palette.overlay0 }, -- current match in 'wildmenu' completion
		WinBar = { fg = palette.rosewater },
		WinBarNC = { link = "WinBar" },
		WinSeparator = { fg = config.transparent and palette.surface1 or palette.crust },
	}
end

return M
