local M = {}

M.get = function()
	return {
		ColorColumn = { bg = CLRS.surface0 }, -- used for the columns set with 'colorcolumn'
		Conceal = { fg = CLRS.overlay1 }, -- placeholder characters substituted for concealed text (see 'conceallevel')
		Cursor = { fg = CLRS.base, bg = CLRS.rosewater }, -- character under the cursor
		lCursor = { fg = CLRS.base, bg = CLRS.rosewater }, -- the character under the cursor when |language-mapping| is used (see 'guicursor')
		CursorIM = { fg = CLRS.base, bg = CLRS.rosewater }, -- like Cursor, but used when in IME mode |CursorIM|
		CursorColumn = { bg = CLRS.mantle }, -- Screen-column at the cursor, when 'cursorcolumn' is set.
		CursorLine = { bg = UTIL.blend(CLRS.surface0, CLRS.base, 0.7) }, -- Screen-line at the cursor, when 'cursorline' is set.
		Dimmed = { fg = CLRS.overlay1 },
		Directory = { fg = CLRS.blue }, -- directory names (and other special names in listings)
		EndOfBuffer = { fg = CLRS.surface1 }, -- filler lines (~) after the end of the buffer. By default, this is highlighted like |hl-NonText|.
		ErrorMsg = { fg = CLRS.red, style = { "bold", "italic" } }, -- error messages on the command line
		VertSplit = { fg = OPTS.transparent and CLRS.surface1 or CLRS.crust }, -- the column separating vertically split windows
		Folded = { fg = CLRS.blue, bg = OPTS.transparent and CLRS.none or CLRS.surface1 }, -- line used for closed folds
		FoldColumn = { fg = CLRS.overlay0 }, -- 'foldcolumn'
		SignColumn = { fg = CLRS.surface1 }, -- column where |signs| are displayed
		SignColumnSB = { bg = CLRS.crust, fg = CLRS.surface1 }, -- column where |signs| are displayed
		Substitute = { bg = CLRS.surface1, fg = CLRS.red }, -- |:substitute| replacement text highlighting
		LineNr = { fg = CLRS.surface1 }, -- Line number for ":number" and ":#" commands, and when 'number' or 'relativenumber' option is set.
		CursorLineNr = { fg = CLRS.lavender }, -- Like LineNr when 'cursorline' or 'relativenumber' is set for the cursor line. highlights the number in numberline.
		MatchParen = { fg = CLRS.peach, bg = UTIL.blend(CLRS.surface1, CLRS.base, 0.7), style = { "bold" } }, -- The character under the cursor or just before it, if it is a paired bracket, and its match. |pi_paren.txt|
		ModeMsg = { fg = CLRS.text, style = { "bold" } }, -- 'showmode' message (e.g., "-- INSERT -- ")
		-- MsgArea = { fg = P.text }, -- Area for messages and cmdline, don't set this highlight because of https://github.com/neovim/neovim/issues/17832
		MsgSeparator = { link = "WinSeparator" }, -- Separator for scrolled messages, `msgsep` flag of 'display'
		MoreMsg = { fg = CLRS.blue }, -- |more-prompt|
		NonText = { fg = CLRS.overlay0 }, -- '@' at the end of the window, characters from 'showbreak' and other characters that do not really exist in the text (e.g., ">" displayed when a double-wide character doesn't fit at the end of the line). See also |hl-EndOfBuffer|.
		Normal = { fg = CLRS.text, bg = OPTS.transparent and CLRS.none or CLRS.base }, -- normal text
		NormalNC = {
			fg = CLRS.text,
			bg = (OPTS.transparent and OPTS.dim_inactive and CLRS.dim)
				or (OPTS.dim_inactive and CLRS.dim)
				or (OPTS.transparent and CLRS.none)
				or CLRS.base,
		}, -- normal text in non-current windows
		NormalSB = { fg = CLRS.text, bg = CLRS.crust }, -- normal text in non-current windows
		NormalFloat = { fg = CLRS.text, bg = (OPTS.transparent and vim.o.winblend == 0) and CLRS.none or CLRS.mantle }, -- Normal text in floating windows.
		FloatBorder = { fg = CLRS.blue, bg = (OPTS.transparent and vim.o.winblend == 0) and CLRS.none or CLRS.mantle },
		FloatTitle = { fg = CLRS.subtext0, bg = (OPTS.transparent and vim.o.winblend == 0) and CLRS.none or CLRS.mantle }, -- Title of floating windows
		FloatShadow = { bg = (OPTS.transparent and vim.o.winblend == 0) and CLRS.none or CLRS.overlay0, blend = 80 },
		FloatShadowThrough = { bg = (OPTS.transparent and vim.o.winblend == 0) and CLRS.none or CLRS.overlay0, blend = 100 },
		OkMsg = { fg = CLRS.green }, -- success messages on the command line
		Pmenu = { bg = (OPTS.transparent and vim.o.pumblend == 0) and CLRS.none or CLRS.mantle, fg = CLRS.overlay2 }, -- Popup menu: normal item.
		PmenuBorder = { bg = (OPTS.transparent and vim.o.pumblend == 0) and CLRS.none or CLRS.mantle, fg = CLRS.blue },
		PmenuSel = { bg = CLRS.surface0, style = { "bold" } }, -- Popup menu: selected item.
		PmenuMatch = { fg = CLRS.text, style = { "bold" } }, -- Popup menu: matching text.
		PmenuMatchSel = { style = { "bold" } }, -- Popup menu: matching text in selected item; is combined with |hl-PmenuMatch| and |hl-PmenuSel|.
		PmenuSbar = { bg = CLRS.surface0 }, -- Popup menu: scrollbar.
		PmenuThumb = { bg = CLRS.overlay0 }, -- Popup menu: Thumb of the scrollbar.
		PmenuKind = { bg = (OPTS.transparent and vim.o.pumblend == 0) and CLRS.none or CLRS.mantle, fg = CLRS.blue }, -- Popup menu: item kind. Background and style must match `Pmenu`.
		PmenuKindSel = { bg = CLRS.surface0, fg = CLRS.blue, style = { "bold" } }, -- Popup menu: selected item kind. Background and style must match `PmenuSel`.
		PmenuExtra = { fg = CLRS.overlay0 }, -- Popup menu: normal item extra text.
		PmenuExtraSel = { bg = CLRS.surface0, fg = CLRS.overlay0, style = { "bold" } }, -- Popup menu: selected item extra text.
		ComplMatchIns = { link = "PreInsert" }, -- Matched text of the currently inserted completion.
		PreInsert = { fg = CLRS.overlay2 }, -- Text inserted when "preinsert" is in 'completeopt'.
		ComplHint = { fg = CLRS.subtext0 }, -- Virtual text of the currently selected completion.
		ComplHintMore = { link = "Question" }, -- The additional information of the virtual text.
		Question = { fg = CLRS.blue }, -- |hit-enter| prompt and yes/no questions
		QuickFixLine = { bg = UTIL.blend(CLRS.surface1, CLRS.base, 0.7), style = { "bold" } }, -- Current |quickfix| item in the quickfix window. Combined with |hl-CursorLine| when the cursor is there.
		Search = { bg = UTIL.blend(CLRS.sky, CLRS.base, 0.3), fg = CLRS.text }, -- Last search pattern highlighting (see 'hlsearch').  Also used for similar items that need to stand out.
		IncSearch = { bg = UTIL.blend(CLRS.sky, CLRS.base, 0.9), fg = CLRS.mantle }, -- 'incsearch' highlighting; also used for the text replaced with ":s///c"
		CurSearch = { bg = CLRS.red, fg = CLRS.mantle }, -- 'cursearch' highlighting: highlights the current search you're on differently
		SpecialKey = { link = "NonText" }, -- Unprintable characters: text displayed differently from what it really is.  But not 'listchars' textspace. |hl-Whitespace|
		SpellBad = { sp = CLRS.red, style = { "undercurl" } }, -- Word that is not recognized by the spellchecker. |spell| Combined with the highlighting used otherwise.
		SpellCap = { sp = CLRS.yellow, style = { "undercurl" } }, -- Word that should start with a capital. |spell| Combined with the highlighting used otherwise.
		SpellLocal = { sp = CLRS.blue, style = { "undercurl" } }, -- Word that is recognized by the spellchecker as one that is used in another region. |spell| Combined with the highlighting used otherwise.
		SpellRare = { sp = CLRS.green, style = { "undercurl" } }, -- Word that is recognized by the spellchecker as one that is hardly ever used.  |spell| Combined with the highlighting used otherwise.
		StatusLine = { fg = CLRS.text, bg = OPTS.transparent and CLRS.none or CLRS.mantle }, -- status line of current window
		StatusLineNC = { fg = CLRS.surface1, bg = OPTS.transparent and CLRS.none or CLRS.mantle }, -- status lines of not-current windows Note: if this is equal to "StatusLine" Vim will use "^^^" in the status line of the current window.
		TabLine = { bg = CLRS.crust, fg = CLRS.overlay0 }, -- tab pages line, not active tab page label
		TabLineFill = { bg = OPTS.transparent and CLRS.none or CLRS.mantle }, -- tab pages line, where there are no labels
		TabLineSel = { link = "Normal" }, -- tab pages line, active tab page label
		TermCursor = { fg = CLRS.base, bg = CLRS.rosewater }, -- cursor in a focused terminal
		TermCursorNC = { fg = CLRS.base, bg = CLRS.overlay2 }, -- cursor in unfocused terminals
		Title = { fg = CLRS.blue, style = { "bold" } }, -- titles for output from ":set all", ":autocmd" etc.
		Visual = { bg = CLRS.surface1, style = { "bold" } }, -- Visual mode selection
		VisualNOS = { bg = CLRS.surface1, style = { "bold" } }, -- Visual mode selection when vim is "Not Owning the Selection".
		WarningMsg = { fg = CLRS.yellow }, -- warning messages
		Whitespace = { fg = CLRS.surface1 }, -- "nbsp", "space", "tab" and "trail" in 'listchars'
		WildMenu = { bg = CLRS.overlay0 }, -- current match in 'wildmenu' completion
		WinBar = { fg = CLRS.rosewater },
		WinBarNC = { link = "WinBar" },
		WinSeparator = { fg = OPTS.transparent and CLRS.surface1 or CLRS.crust },
	}
end

return M
