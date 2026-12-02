M = {}

--- @param O Config
--- @param P Palette
M.setup = function(O, P)
	return {
		ColorColumn = { bg = P.surface0 }, -- used for the columns set with 'colorcolumn'
		Conceal = { fg = P.overlay1 }, -- placeholder characters substituted for concealed text (see 'conceallevel')
		Cursor = { fg = P.base, bg = P.rosewater }, -- character under the cursor
		lCursor = { fg = P.base, bg = P.rosewater }, -- the character under the cursor when |language-mapping| is used (see 'guicursor')
		CursorIM = { fg = P.base, bg = P.rosewater }, -- like Cursor, but used when in IME mode |CursorIM|
		CursorColumn = { bg = P.mantle }, -- Screen-column at the cursor, when 'cursorcolumn' is set.
		CursorLine = { bg = U.blend(P.surface0, P.base, 0.7) }, -- Screen-line at the cursor, when 'cursorline' is set.
		Dimmed = { fg = P.overlay1 },
		Directory = { fg = P.blue }, -- directory names (and other special names in listings)
		EndOfBuffer = { fg = P.surface1 }, -- filler lines (~) after the end of the buffer. By default, this is highlighted like |hl-NonText|.
		ErrorMsg = { fg = P.red, style = { "bold", "italic" } }, -- error messages on the command line
		VertSplit = { fg = O.transparent and P.surface1 or P.crust }, -- the column separating vertically split windows
		Folded = { fg = P.blue, bg = O.transparent and P.none or P.surface1 }, -- line used for closed folds
		FoldColumn = { fg = P.overlay0 }, -- 'foldcolumn'
		SignColumn = { fg = P.surface1 }, -- column where |signs| are displayed
		SignColumnSB = { bg = P.crust, fg = P.surface1 }, -- column where |signs| are displayed
		Substitute = { bg = P.surface1, fg = P.red }, -- |:substitute| replacement text highlighting
		LineNr = { fg = P.surface1 }, -- Line number for ":number" and ":#" commands, and when 'number' or 'relativenumber' option is set.
		CursorLineNr = { fg = P.lavender }, -- Like LineNr when 'cursorline' or 'relativenumber' is set for the cursor line. highlights the number in numberline.
		MatchParen = { fg = P.peach, bg = U.blend(P.surface1, P.base, 0.7), style = { "bold" } }, -- The character under the cursor or just before it, if it is a paired bracket, and its match. |pi_paren.txt|
		ModeMsg = { fg = P.text, style = { "bold" } }, -- 'showmode' message (e.g., "-- INSERT -- ")
		-- MsgArea = { fg = C.text }, -- Area for messages and cmdline, don't set this highlight because of https://github.com/neovim/neovim/issues/17832
		MsgSeparator = { link = "WinSeparator" }, -- Separator for scrolled messages, `msgsep` flag of 'display'
		MoreMsg = { fg = P.blue }, -- |more-prompt|
		NonText = { fg = P.overlay0 }, -- '@' at the end of the window, characters from 'showbreak' and other characters that do not really exist in the text (e.g., ">" displayed when a double-wide character doesn't fit at the end of the line). See also |hl-EndOfBuffer|.
		Normal = { fg = P.text, bg = O.transparent and P.none or P.base }, -- normal text
		NormalNC = {
			fg = P.text,
			bg = (O.transparent and O.dim_inactive and P.dim) or (O.dim_inactive and P.dim) or (O.transparent and P.none) or P.base,
		}, -- normal text in non-current windows
		NormalSB = { fg = P.text, bg = P.crust }, -- normal text in non-current windows
		NormalFloat = { fg = P.text, bg = (O.transparent and vim.o.winblend == 0) and P.none or P.mantle }, -- Normal text in floating windows.
		FloatBorder = { fg = P.blue, bg = (O.transparent and vim.o.winblend == 0) and P.none or P.mantle },
		FloatTitle = { fg = P.subtext0, bg = (O.transparent and vim.o.winblend == 0) and P.none or P.mantle }, -- Title of floating windows
		FloatShadow = { bg = (O.transparent and vim.o.winblend == 0) and P.none or P.overlay0, blend = 80 },
		FloatShadowThrough = { bg = (O.transparent and vim.o.winblend == 0) and P.none or P.overlay0, blend = 100 },
		OkMsg = { fg = P.green }, -- success messages on the command line
		Pmenu = { bg = (O.transparent and vim.o.pumblend == 0) and P.none or P.mantle, fg = P.overlay2 }, -- Popup menu: normal item.
		PmenuBorder = { bg = (O.transparent and vim.o.pumblend == 0) and P.none or P.mantle, fg = P.blue },
		PmenuSel = { bg = P.surface0, style = { "bold" } }, -- Popup menu: selected item.
		PmenuMatch = { fg = P.text, style = { "bold" } }, -- Popup menu: matching text.
		PmenuMatchSel = { style = { "bold" } }, -- Popup menu: matching text in selected item; is combined with |hl-PmenuMatch| and |hl-PmenuSel|.
		PmenuSbar = { bg = P.surface0 }, -- Popup menu: scrollbar.
		PmenuThumb = { bg = P.overlay0 }, -- Popup menu: Thumb of the scrollbar.
		PmenuKind = { bg = (O.transparent and vim.o.pumblend == 0) and P.none or P.mantle, fg = P.blue }, -- Popup menu: item kind. Background and style must match `Pmenu`.
		PmenuKindSel = { bg = P.surface0, fg = P.blue, style = { "bold" } }, -- Popup menu: selected item kind. Background and style must match `PmenuSel`.
		PmenuExtra = { fg = P.overlay0 }, -- Popup menu: normal item extra text.
		PmenuExtraSel = { bg = P.surface0, fg = P.overlay0, style = { "bold" } }, -- Popup menu: selected item extra text.
		ComplMatchIns = { link = "PreInsert" }, -- Matched text of the currently inserted completion.
		PreInsert = { fg = P.overlay2 }, -- Text inserted when "preinsert" is in 'completeopt'.
		ComplHint = { fg = P.subtext0 }, -- Virtual text of the currently selected completion.
		ComplHintMore = { link = "Question" }, -- The additional information of the virtual text.
		Question = { fg = P.blue }, -- |hit-enter| prompt and yes/no questions
		QuickFixLine = { bg = U.blend(P.surface1, P.base, 0.7), style = { "bold" } }, -- Current |quickfix| item in the quickfix window. Combined with |hl-CursorLine| when the cursor is there.
		Search = { bg = U.blend(P.sky, P.base, 0.3), fg = P.text }, -- Last search pattern highlighting (see 'hlsearch').  Also used for similar items that need to stand out.
		IncSearch = { bg = U.blend(P.sky, P.base, 0.9), fg = P.mantle }, -- 'incsearch' highlighting; also used for the text replaced with ":s///c"
		CurSearch = { bg = P.red, fg = P.mantle }, -- 'cursearch' highlighting: highlights the current search you're on differently
		SpecialKey = { link = "NonText" }, -- Unprintable characters: text displayed differently from what it really is.  But not 'listchars' textspace. |hl-Whitespace|
		SpellBad = { sp = P.red, style = { "undercurl" } }, -- Word that is not recognized by the spellchecker. |spell| Combined with the highlighting used otherwise.
		SpellCap = { sp = P.yellow, style = { "undercurl" } }, -- Word that should start with a capital. |spell| Combined with the highlighting used otherwise.
		SpellLocal = { sp = P.blue, style = { "undercurl" } }, -- Word that is recognized by the spellchecker as one that is used in another region. |spell| Combined with the highlighting used otherwise.
		SpellRare = { sp = P.green, style = { "undercurl" } }, -- Word that is recognized by the spellchecker as one that is hardly ever used.  |spell| Combined with the highlighting used otherwise.
		StatusLine = { fg = P.text, bg = O.transparent and P.none or P.mantle }, -- status line of current window
		StatusLineNC = { fg = P.surface1, bg = O.transparent and P.none or P.mantle }, -- status lines of not-current windows Note: if this is equal to "StatusLine" Vim will use "^^^" in the status line of the current window.
		TabLine = { bg = P.crust, fg = P.overlay0 }, -- tab pages line, not active tab page label
		TabLineFill = { bg = O.transparent and P.none or P.mantle }, -- tab pages line, where there are no labels
		TabLineSel = { link = "Normal" }, -- tab pages line, active tab page label
		TermCursor = { fg = P.base, bg = P.rosewater }, -- cursor in a focused terminal
		TermCursorNC = { fg = P.base, bg = P.overlay2 }, -- cursor in unfocused terminals
		Title = { fg = P.blue, style = { "bold" } }, -- titles for output from ":set all", ":autocmd" etc.
		Visual = { bg = P.surface1, style = { "bold" } }, -- Visual mode selection
		VisualNOS = { bg = P.surface1, style = { "bold" } }, -- Visual mode selection when vim is "Not Owning the Selection".
		WarningMsg = { fg = P.yellow }, -- warning messages
		Whitespace = { fg = P.surface1 }, -- "nbsp", "space", "tab" and "trail" in 'listchars'
		WildMenu = { bg = P.overlay0 }, -- current match in 'wildmenu' completion
		WinBar = { fg = P.rosewater },
		WinBarNC = { link = "WinBar" },
		WinSeparator = { fg = O.transparent and P.surface1 or P.crust },
	}
end

return M
