M = {}

--- @param O Config
--- @param P Palette
M.setup = function(O, P)
	return {
		Comment = { fg = P.overlay2, style = O.styles.comments }, -- just comments
		SpecialComment = { link = "Special" }, -- special things inside a comment
		Constant = { fg = P.peach }, -- (preferred) any constant
		String = { fg = P.green, style = O.styles.strings or {} }, -- a string constant: "this is a string"
		Character = { fg = P.teal }, --  a character constant: 'c', '\n'
		Number = { fg = P.peach, style = O.styles.numbers or {} }, --   a number constant: 234, 0xff
		Float = { link = "Number" }, --    a floating point constant: 2.3e10
		Boolean = { fg = P.peach, style = O.styles.booleans or {} }, --  a boolean constant: TRUE, false
		Identifier = { fg = P.flamingo, style = O.styles.variables or {} }, -- (preferred) any variable name
		Function = { fg = P.blue, style = O.styles.functions or {} }, -- function name (also: methods for classes)
		Statement = { fg = P.mauve }, -- (preferred) any statement
		Conditional = { fg = P.mauve, style = O.styles.conditionals or {} }, --  if, then, else, endif, switch, etc.
		Repeat = { fg = P.mauve, style = O.styles.loops or {} }, --   for, do, while, etc.
		Label = { fg = P.sapphire }, --    case, default, etc.
		Operator = { fg = P.sky, style = O.styles.operators or {} }, -- "sizeof", "+", "*", etc.
		Keyword = { fg = P.mauve, style = O.styles.keywords or {} }, --  any other keyword
		Exception = { fg = P.mauve, style = O.styles.keywords or {} }, --  try, catch, throw

		PreProc = { fg = P.pink }, -- (preferred) generic Preprocessor
		Include = { fg = P.mauve, style = O.styles.keywords or {} }, --  preprocessor #include
		Define = { link = "PreProc" }, -- preprocessor #define
		Macro = { fg = P.mauve }, -- same as Define
		PreCondit = { link = "PreProc" }, -- preprocessor #if, #else, #endif, etc.

		StorageClass = { fg = P.yellow }, -- static, register, volatile, etc.
		Structure = { fg = P.yellow }, --  struct, union, enum, etc.
		Special = { fg = P.pink }, -- (preferred) any special symbol
		Type = { fg = P.yellow, style = O.styles.types or {} }, -- (preferred) int, long, char, etc.
		Typedef = { link = "Type" }, --  A typedef
		SpecialChar = { link = "Special" }, -- special character in a constant
		Tag = { fg = P.lavender, style = { "bold" } }, -- you can use CTRL-] on this
		Delimiter = { fg = P.overlay2 }, -- character that needs attention
		Debug = { link = "Special" }, -- debugging statements

		Underlined = { style = { "underline" } }, -- (preferred) text that stands out, HTML links
		Bold = { style = { "bold" } },
		Italic = { style = { "italic" } },
		-- ("Ignore", below, may be invisible...)
		-- Ignore = { }, -- (preferred) left blank, hidden  |hl-Ignore|

		Error = { fg = P.red }, -- (preferred) any erroneous construct
		Todo = { bg = P.flamingo, fg = P.base, style = { "bold" } }, -- (preferred) anything that needs extra attention; mostly the keywords TODO FIXME and XXX
		qfLineNr = { fg = P.yellow },
		qfFileName = { fg = P.blue },
		htmlH1 = { fg = P.pink, style = { "bold" } },
		htmlH2 = { fg = P.blue, style = { "bold" } },
		-- mkdHeading = { fg = C.peach, style = { "bold" } },
		-- mkdCode = { bg = C.terminal_black, fg = C.text },
		mkdCodeDelimiter = { bg = P.base, fg = P.text },
		mkdCodeStart = { fg = P.flamingo, style = { "bold" } },
		mkdCodeEnd = { fg = P.flamingo, style = { "bold" } },
		-- mkdLink = { fg = C.blue, style = { "underline" } },

		-- debugging
		debugPC = { bg = O.transparent and P.none or P.crust }, -- used for highlighting the current line in terminal-debug
		debugBreakpoint = { bg = P.base, fg = P.overlay0 }, -- used for breakpoint colors in terminal-debug
		-- illuminate
		illuminatedWord = { bg = P.surface1 },
		illuminatedCurWord = { bg = P.surface1 },
		-- diff
		Added = { fg = P.green },
		Changed = { fg = P.blue },
		diffAdded = { fg = P.green },
		diffRemoved = { fg = P.red },
		diffChanged = { fg = P.blue },
		diffOldFile = { fg = P.yellow },
		diffNewFile = { fg = P.peach },
		diffFile = { fg = P.blue },
		diffLine = { fg = P.overlay0 },
		diffIndexLine = { fg = P.teal },
		DiffAdd = { bg = U.blend(P.green, P.base, 0.18) }, -- diff mode: Added line |diff.txt|
		DiffChange = { bg = U.blend(P.blue, P.base, 0.07) }, -- diff mode: Changed line |diff.txt|
		DiffDelete = { bg = U.blend(P.red, P.base, 0.18) }, -- diff mode: Deleted line |diff.txt|
		DiffText = { bg = U.blend(P.blue, P.base, 0.30) }, -- diff mode: Changed text within a changed line |diff.txt|
		-- NeoVim
		healthError = { fg = P.red },
		healthSuccess = { fg = P.teal },
		healthWarning = { fg = P.yellow },
		-- misc

		-- glyphs
		GlyphPalette1 = { fg = P.red },
		GlyphPalette2 = { fg = P.teal },
		GlyphPalette3 = { fg = P.yellow },
		GlyphPalette4 = { fg = P.blue },
		GlyphPalette6 = { fg = P.teal },
		GlyphPalette7 = { fg = P.text },
		GlyphPalette9 = { fg = P.red },

		-- rainbow
		rainbow1 = { fg = P.red },
		rainbow2 = { fg = P.peach },
		rainbow3 = { fg = P.yellow },
		rainbow4 = { fg = P.green },
		rainbow5 = { fg = P.sapphire },
		rainbow6 = { fg = P.lavender },

		-- csv
		csvCol0 = { fg = P.red },
		csvCol1 = { fg = P.peach },
		csvCol2 = { fg = P.yellow },
		csvCol3 = { fg = P.green },
		csvCol4 = { fg = P.sky },
		csvCol5 = { fg = P.blue },
		csvCol6 = { fg = P.lavender },
		csvCol7 = { fg = P.mauve },
		csvCol8 = { fg = P.pink },
		escCsvCol0 = { link = "csvCol0" },

		-- markdown
		markdownHeadingDelimiter = { fg = P.peach, style = { "bold" } },
		markdownCode = { fg = P.flamingo },
		markdownCodeBlock = { fg = P.flamingo },
		markdownLinkText = { fg = P.blue, style = { "underline" } },
		markdownH1 = { link = "rainbow1" },
		markdownH2 = { link = "rainbow2" },
		markdownH3 = { link = "rainbow3" },
		markdownH4 = { link = "rainbow4" },
		markdownH5 = { link = "rainbow5" },
		markdownH6 = { link = "rainbow6" },
	}
end

return M
