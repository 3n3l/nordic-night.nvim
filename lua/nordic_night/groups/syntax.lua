local M = {}

M.get = function()
	return {
		Comment = { fg = CLRS.overlay1, style = OPTS.styles.comments }, -- just comments
		SpecialComment = { link = "Special" }, -- special things inside a comment
		Constant = { fg = CLRS.text }, -- (preferred) any constant
		String = { fg = CLRS.green, style = OPTS.styles.strings or {} }, -- a string constant: "this is a string"
		Character = { fg = CLRS.teal }, --  a character constant: 'c', '\n'
		Number = { fg = CLRS.text, style = OPTS.styles.numbers or {} }, --   a number constant: 234, 0xff
		Float = { link = "Number" }, --    a floating point constant: 2.3e10
		Boolean = { fg = CLRS.peach, style = OPTS.styles.booleans or {} }, --  a boolean constant: TRUE, false
		Identifier = { fg = CLRS.flamingo, style = OPTS.styles.variables or {} }, -- (preferred) any variable name
		Function = { fg = CLRS.sky, style = OPTS.styles.functions.definition or {} }, -- function name (also: methods for classes)
		Statement = { fg = CLRS.mauve }, -- (preferred) any statement
		Conditional = { fg = CLRS.mauve, style = OPTS.styles.conditionals or {} }, --  if, then, else, endif, switch, etc.
		Repeat = { fg = CLRS.mauve, style = OPTS.styles.loops or {} }, --   for, do, while, etc.
		Label = { fg = CLRS.sapphire }, --    case, default, etc.
		Operator = { fg = CLRS.text, style = OPTS.styles.operators or {} }, -- "sizeof", "+", "*", etc.
		Keyword = { fg = CLRS.mauve, style = OPTS.styles.keywords or {} }, --  any other keyword
		Exception = { fg = CLRS.mauve, style = OPTS.styles.keywords or {} }, --  try, catch, throw

		PreProc = { fg = CLRS.pink }, -- (preferred) generic Preprocessor
		Include = { fg = CLRS.mauve, style = OPTS.styles.keywords or {} }, --  preprocessor #include
		Define = { link = "PreProc" }, -- preprocessor #define
		Macro = { fg = CLRS.mauve }, -- same as Define
		PreCondit = { link = "PreProc" }, -- preprocessor #if, #else, #endif, etc.

		StorageClass = { fg = CLRS.yellow }, -- static, register, volatile, etc.
		Structure = { fg = CLRS.yellow }, --  struct, union, enum, etc.
		Special = { fg = CLRS.pink }, -- (preferred) any special symbol
		Variable = { fg = CLRS.text, style = OPTS.styles.variables or {} }, -- Any variable name that does not have another highlight.
		Type = { fg = CLRS.green, style = OPTS.styles.types or {} }, -- (preferred) int, long, char, etc.
		-- Type = { fg = CLRS.subtext1, style = OPTS.styles.types or {} }, -- (preferred) int, long, char, etc.
		Typedef = { link = "Type" }, --  A typedef
		SpecialChar = { link = "Special" }, -- special character in a constant
		Tag = { fg = CLRS.lavender, style = { "bold" } }, -- you can use CTRL-] on this
		Delimiter = { fg = CLRS.overlay2 }, -- character that needs attention
		-- Delimiter = { fg = CLRS.overlay2 }, -- character that needs attention
		Debug = { link = "Special" }, -- debugging statements

		Underlined = { style = { "underline" } }, -- (preferred) text that stands out, HTML links
		Bold = { style = { "bold" } },
		Italic = { style = { "italic" } },
		-- ("Ignore", below, may be invisible...)
		-- Ignore = { }, -- (preferred) left blank, hidden  |hl-Ignore|

		Error = { fg = CLRS.red }, -- (preferred) any erroneous construct
		Todo = { bg = CLRS.flamingo, fg = CLRS.base, style = { "bold" } }, -- (preferred) anything that needs extra attention; mostly the keywords TODO FIXME and XXX
		qfLineNr = { fg = CLRS.yellow },
		qfFileName = { fg = CLRS.blue },
		htmlH1 = { fg = CLRS.pink, style = { "bold" } },
		htmlH2 = { fg = CLRS.blue, style = { "bold" } },
		-- mkdHeading = { fg = P.peach, style = { "bold" } },
		-- mkdCode = { bg = P.terminal_black, fg = P.text },
		mkdCodeDelimiter = { bg = CLRS.base, fg = CLRS.text },
		mkdCodeStart = { fg = CLRS.flamingo, style = { "bold" } },
		mkdCodeEnd = { fg = CLRS.flamingo, style = { "bold" } },
		-- mkdLink = { fg = P.blue, style = { "underline" } },

		-- debugging
		debugPC = { bg = OPTS.transparent and CLRS.none or CLRS.crust }, -- used for highlighting the current line in terminal-debug
		debugBreakpoint = { bg = CLRS.base, fg = CLRS.overlay0 }, -- used for breakpoint colors in terminal-debug
		-- illuminate
		illuminatedWord = { bg = CLRS.surface1 },
		illuminatedCurWord = { bg = CLRS.surface1 },
		-- diff
		Added = { fg = CLRS.green },
		Changed = { fg = CLRS.blue },
		diffAdded = { fg = CLRS.green },
		diffRemoved = { fg = CLRS.red },
		diffChanged = { fg = CLRS.blue },
		diffOldFile = { fg = CLRS.yellow },
		diffNewFile = { fg = CLRS.peach },
		diffFile = { fg = CLRS.blue },
		diffLine = { fg = CLRS.overlay0 },
		diffIndexLine = { fg = CLRS.teal },
		DiffAdd = { bg = UTIL.blend(CLRS.green, CLRS.base, 0.18) }, -- diff mode: Added line |diff.txt|
		DiffChange = { bg = UTIL.blend(CLRS.blue, CLRS.base, 0.07) }, -- diff mode: Changed line |diff.txt|
		DiffDelete = { bg = UTIL.blend(CLRS.red, CLRS.base, 0.18) }, -- diff mode: Deleted line |diff.txt|
		DiffText = { bg = UTIL.blend(CLRS.blue, CLRS.base, 0.30) }, -- diff mode: Changed text within a changed line |diff.txt|
		-- NeoVim
		healthError = { fg = CLRS.red },
		healthSuccess = { fg = CLRS.teal },
		healthWarning = { fg = CLRS.yellow },
		-- misc

		-- glyphs
		GlyphPalette1 = { fg = CLRS.red },
		GlyphPalette2 = { fg = CLRS.teal },
		GlyphPalette3 = { fg = CLRS.yellow },
		GlyphPalette4 = { fg = CLRS.blue },
		GlyphPalette6 = { fg = CLRS.teal },
		GlyphPalette7 = { fg = CLRS.text },
		GlyphPalette9 = { fg = CLRS.red },

		-- rainbow
		rainbow1 = { fg = CLRS.red },
		rainbow2 = { fg = CLRS.peach },
		rainbow3 = { fg = CLRS.yellow },
		rainbow4 = { fg = CLRS.green },
		rainbow5 = { fg = CLRS.sapphire },
		rainbow6 = { fg = CLRS.lavender },

		-- csv
		csvCol0 = { fg = CLRS.red },
		csvCol1 = { fg = CLRS.peach },
		csvCol2 = { fg = CLRS.yellow },
		csvCol3 = { fg = CLRS.green },
		csvCol4 = { fg = CLRS.sky },
		csvCol5 = { fg = CLRS.blue },
		csvCol6 = { fg = CLRS.lavender },
		csvCol7 = { fg = CLRS.mauve },
		csvCol8 = { fg = CLRS.pink },
		escCsvCol0 = { link = "csvCol0" },

		-- markdown
		markdownHeadingDelimiter = { fg = CLRS.peach, style = { "bold" } },
		markdownCode = { fg = CLRS.flamingo },
		markdownCodeBlock = { fg = CLRS.flamingo },
		markdownLinkText = { fg = CLRS.blue, style = { "underline" } },
		markdownH1 = { link = "rainbow1" },
		markdownH2 = { link = "rainbow2" },
		markdownH3 = { link = "rainbow3" },
		markdownH4 = { link = "rainbow4" },
		markdownH5 = { link = "rainbow5" },
		markdownH6 = { link = "rainbow6" },
	}
end

return M
