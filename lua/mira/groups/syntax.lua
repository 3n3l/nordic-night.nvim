local utils = require("mira.utils")

M = {}

--- @param config Config
--- @param palette Palette
M.setup = function(config, palette)
	return {
		Comment = { fg = palette.overlay2, style = config.styles.comments }, -- just comments
		SpecialComment = { link = "Special" }, -- special things inside a comment
		Constant = { fg = palette.peach }, -- (preferred) any constant
		String = { fg = palette.green, style = config.styles.strings or {} }, -- a string constant: "this is a string"
		Character = { fg = palette.teal }, --  a character constant: 'c', '\n'
		Number = { fg = palette.peach, style = config.styles.numbers or {} }, --   a number constant: 234, 0xff
		Float = { link = "Number" }, --    a floating point constant: 2.3e10
		Boolean = { fg = palette.peach, style = config.styles.booleans or {} }, --  a boolean constant: TRUE, false
		Identifier = { fg = palette.flamingo, style = config.styles.variables or {} }, -- (preferred) any variable name
		Function = { fg = palette.blue, style = config.styles.functions or {} }, -- function name (also: methods for classes)
		Statement = { fg = palette.mauve }, -- (preferred) any statement
		Conditional = { fg = palette.mauve, style = config.styles.conditionals or {} }, --  if, then, else, endif, switch, etc.
		Repeat = { fg = palette.mauve, style = config.styles.loops or {} }, --   for, do, while, etc.
		Label = { fg = palette.sapphire }, --    case, default, etc.
		Operator = { fg = palette.sky, style = config.styles.operators or {} }, -- "sizeof", "+", "*", etc.
		Keyword = { fg = palette.mauve, style = config.styles.keywords or {} }, --  any other keyword
		Exception = { fg = palette.mauve, style = config.styles.keywords or {} }, --  try, catch, throw

		PreProc = { fg = palette.pink }, -- (preferred) generic Preprocessor
		Include = { fg = palette.mauve, style = config.styles.keywords or {} }, --  preprocessor #include
		Define = { link = "PreProc" }, -- preprocessor #define
		Macro = { fg = palette.mauve }, -- same as Define
		PreCondit = { link = "PreProc" }, -- preprocessor #if, #else, #endif, etc.

		StorageClass = { fg = palette.yellow }, -- static, register, volatile, etc.
		Structure = { fg = palette.yellow }, --  struct, union, enum, etc.
		Special = { fg = palette.pink }, -- (preferred) any special symbol
		Type = { fg = palette.yellow, style = config.styles.types or {} }, -- (preferred) int, long, char, etc.
		Typedef = { link = "Type" }, --  A typedef
		SpecialChar = { link = "Special" }, -- special character in a constant
		Tag = { fg = palette.lavender, style = { "bold" } }, -- you can use CTRL-] on this
		Delimiter = { fg = palette.overlay2 }, -- character that needs attention
		Debug = { link = "Special" }, -- debugging statements

		Underlined = { style = { "underline" } }, -- (preferred) text that stands out, HTML links
		Bold = { style = { "bold" } },
		Italic = { style = { "italic" } },
		-- ("Ignore", below, may be invisible...)
		-- Ignore = { }, -- (preferred) left blank, hidden  |hl-Ignore|

		Error = { fg = palette.red }, -- (preferred) any erroneous construct
		Todo = { bg = palette.flamingo, fg = palette.base, style = { "bold" } }, -- (preferred) anything that needs extra attention; mostly the keywords TODO FIXME and XXX
		qfLineNr = { fg = palette.yellow },
		qfFileName = { fg = palette.blue },
		htmlH1 = { fg = palette.pink, style = { "bold" } },
		htmlH2 = { fg = palette.blue, style = { "bold" } },
		-- mkdHeading = { fg = palette.peach, style = { "bold" } },
		-- mkdCode = { bg = palette.terminal_black, fg = palette.text },
		mkdCodeDelimiter = { bg = palette.base, fg = palette.text },
		mkdCodeStart = { fg = palette.flamingo, style = { "bold" } },
		mkdCodeEnd = { fg = palette.flamingo, style = { "bold" } },
		-- mkdLink = { fg = palette.blue, style = { "underline" } },

		-- debugging
		debugPC = { bg = config.transparent and palette.none or palette.crust }, -- used for highlighting the current line in terminal-debug
		debugBreakpoint = { bg = palette.base, fg = palette.overlay0 }, -- used for breakpoint colors in terminal-debug
		-- illuminate
		illuminatedWord = { bg = palette.surface1 },
		illuminatedCurWord = { bg = palette.surface1 },
		-- diff
		Added = { fg = palette.green },
		Changed = { fg = palette.blue },
		diffAdded = { fg = palette.green },
		diffRemoved = { fg = palette.red },
		diffChanged = { fg = palette.blue },
		diffOldFile = { fg = palette.yellow },
		diffNewFile = { fg = palette.peach },
		diffFile = { fg = palette.blue },
		diffLine = { fg = palette.overlay0 },
		diffIndexLine = { fg = palette.teal },
		DiffAdd = { bg = utils.blend(palette.green, palette.base, 0.18) }, -- diff mode: Added line |diff.txt|
		DiffChange = { bg = utils.blend(palette.blue, palette.base, 0.07) }, -- diff mode: Changed line |diff.txt|
		DiffDelete = { bg = utils.blend(palette.red, palette.base, 0.18) }, -- diff mode: Deleted line |diff.txt|
		DiffText = { bg = utils.blend(palette.blue, palette.base, 0.30) }, -- diff mode: Changed text within a changed line |diff.txt|
		-- NeoVim
		healthError = { fg = palette.red },
		healthSuccess = { fg = palette.teal },
		healthWarning = { fg = palette.yellow },
		-- misc

		-- glyphs
		GlyphPalette1 = { fg = palette.red },
		GlyphPalette2 = { fg = palette.teal },
		GlyphPalette3 = { fg = palette.yellow },
		GlyphPalette4 = { fg = palette.blue },
		GlyphPalette6 = { fg = palette.teal },
		GlyphPalette7 = { fg = palette.text },
		GlyphPalette9 = { fg = palette.red },

		-- rainbow
		rainbow1 = { fg = palette.red },
		rainbow2 = { fg = palette.peach },
		rainbow3 = { fg = palette.yellow },
		rainbow4 = { fg = palette.green },
		rainbow5 = { fg = palette.sapphire },
		rainbow6 = { fg = palette.lavender },

		-- csv
		csvCol0 = { fg = palette.red },
		csvCol1 = { fg = palette.peach },
		csvCol2 = { fg = palette.yellow },
		csvCol3 = { fg = palette.green },
		csvCol4 = { fg = palette.sky },
		csvCol5 = { fg = palette.blue },
		csvCol6 = { fg = palette.lavender },
		csvCol7 = { fg = palette.mauve },
		csvCol8 = { fg = palette.pink },
		escCsvCol0 = { link = "csvCol0" },

		-- markdown
		markdownHeadingDelimiter = { fg = palette.peach, style = { "bold" } },
		markdownCode = { fg = palette.flamingo },
		markdownCodeBlock = { fg = palette.flamingo },
		markdownLinkText = { fg = palette.blue, style = { "underline" } },
		markdownH1 = { link = "rainbow1" },
		markdownH2 = { link = "rainbow2" },
		markdownH3 = { link = "rainbow3" },
		markdownH4 = { link = "rainbow4" },
		markdownH5 = { link = "rainbow5" },
		markdownH6 = { link = "rainbow6" },
	}
end

return M
