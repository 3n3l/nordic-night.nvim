local M = {}

M.get = function()
	local colors = {
		["@variable"] = { link = "Variable" }, -- Any variable name that does not have another highlight.
		["@variable.builtin"] = { fg = CLRS.mauve, style = OPTS.styles.properties or {} }, -- Variable names that are defined by the languages, like this or self.
		["@variable.parameter"] = { fg = CLRS.text, style = OPTS.styles.variables or {} }, -- For parameters of a function.
		["@variable.member"] = { link = "Variable" }, -- For fields.
		["@variable.definition"] = { fg = CLRS.sky }, -- NOTE: custom highlights defined in .scm
		["@variable.member.definition"] = { fg = CLRS.sky }, -- NOTE: custom highlights defined in .scm

		["@constant"] = { link = "Constant" }, -- For constants
		["@constant.builtin"] = { fg = CLRS.sapphire, style = OPTS.styles.keywords or {} }, -- For constant that are built in the language: nil in Lua.
		["@constant.macro"] = { link = "Macro" }, -- For constants that are defined by macros: NULL in P.

		["@module"] = { fg = CLRS.text, style = OPTS.styles.miscs or { "italic" } }, -- For identifiers referring to modules and namespaces.
		["@label"] = { link = "Label" }, -- For labels: label: in C and :label: in Lua.

		-- Literals
		["@string"] = { link = "String" }, -- For strings.
		["@string.documentation"] = { fg = CLRS.teal, style = OPTS.styles.strings or {} }, -- For strings documenting code (e.g. Python docstrings).
		["@string.regexp"] = { fg = CLRS.pink, style = OPTS.styles.strings or {} }, -- For regexes.
		["@string.escape"] = { fg = CLRS.pink, style = OPTS.styles.strings or {} }, -- For escape characters within a string.
		["@string.special"] = { link = "Special" }, -- other special strings (e.g. dates)
		["@string.special.path"] = { link = "Special" }, -- filenames
		["@string.special.symbol"] = { fg = CLRS.flamingo }, -- symbols or atoms
		["@string.special.url"] = { fg = CLRS.blue, style = { "italic", "underline" } }, -- urls, links and emails
		["@punctuation.delimiter.regex"] = { link = "@string.regexp" },

		["@character"] = { link = "Character" }, -- character literals
		["@character.special"] = { link = "SpecialChar" }, -- special characters (e.g. wildcards)

		["@boolean"] = { link = "Boolean" }, -- For booleans.
		["@number"] = { link = "Number" }, -- For all numbers
		["@number.float"] = { link = "Float" }, -- For floats.

		-- Types
		["@type"] = { link = "Variable" }, -- For types.
		["@type.builtin"] = { fg = CLRS.sapphire, style = OPTS.styles.types or {} }, -- For builtin types.
		["@type.definition"] = {fg = CLRS.green }, -- type definitions (e.g. `typedef` in C)

		["@attribute"] = { link = "Type" }, -- attribute annotations (e.g. Python decorators)
		["@property"] = { fg = CLRS.sky, style = OPTS.styles.properties or {} }, -- For fields, like accessing `bar` property on `foo.bar`. Overriden later for data languages and CSS.

		-- Functions
		["@function"] = { link = "Function" }, -- For function (calls and definitions).
		["@function.builtin"] = { fg = CLRS.sapphire, style = OPTS.styles.functions.definition or {} }, -- For builtin functions: table.insert in Lua.
		["@function.call"] = { fg = CLRS.text, style = OPTS.styles.functions.call or {} }, -- function calls
		["@function.macro"] = { fg = CLRS.sapphire, style = OPTS.styles.functions.definition or {} }, -- For macro defined functions (calls and definitions): each macro_rules in Rust.

		["@function.method"] = { link = "Function" }, -- For method definitions.
		["@function.method.call"] = { fg = CLRS.text, style = OPTS.styles.misc or {} }, -- For method calls.

		["@constructor"] = { fg = CLRS.text, style = OPTS.styles.functions.definition or {} }, -- For constructor calls and definitions: = { } in Lua, and Java constructors.
		["@operator"] = { link = "Operator" }, -- For any operator: +, but also -> and * in P.

		-- Keywords
		["@keyword"] = { link = "Keyword" }, -- For keywords that don't fall in previous categories.
		["@keyword.modifier"] = { link = "Keyword" }, -- For keywords modifying other constructs (e.g. `const`, `static`, `public`)
		["@keyword.type"] = { link = "Keyword" }, -- For keywords describing composite types (e.g. `struct`, `enum`)
		["@keyword.coroutine"] = { link = "Keyword" }, -- For keywords related to coroutines (e.g. `go` in Go, `async/await` in Python)
		["@keyword.function"] = { fg = CLRS.mauve, style = OPTS.styles.keywords or {} }, -- For keywords used to define a function.
		["@keyword.operator"] = { fg = CLRS.mauve, style = OPTS.styles.keywords or {} }, -- For new keyword operator
		["@keyword.import"] = { link = "Include" }, -- For includes: #include in C, use or extern crate in Rust, or require in Lua.
		["@keyword.repeat"] = { link = "Repeat" }, -- For keywords related to loops.
		["@keyword.return"] = { fg = CLRS.mauve, style = OPTS.styles.keywords or {} },
		["@keyword.debug"] = { link = "Exception" }, -- For keywords related to debugging
		["@keyword.exception"] = { link = "Exception" }, -- For exception related keywords.

		["@keyword.conditional"] = { link = "Conditional" }, -- For keywords related to conditionnals.
		["@keyword.conditional.ternary"] = { link = "Operator" }, -- For ternary operators (e.g. `?` / `:`)

		["@keyword.directive"] = { link = "PreProc" }, -- various preprocessor directives & shebangs
		["@keyword.directive.define"] = { link = "Define" }, -- preprocessor definition directives
		-- JS & derivative
		["@keyword.export"] = { fg = CLRS.mauve, style = OPTS.styles.keywords },

		-- Punctuation
		["@punctuation.delimiter"] = { link = "Delimiter" }, -- For delimiters (e.g. `;` / `.` / `,`).
		["@punctuation.bracket"] = { fg = CLRS.overlay2 }, -- For brackets and parenthesis.
		["@punctuation.special"] = { link = "Special" }, -- For special punctuation that does not fall in the categories before (e.g. `{}` in string interpolation).

		-- Comment
		["@comment"] = { link = "Comment" },
		["@comment.documentation"] = { link = "Comment" }, -- For comments documenting code

		["@comment.error"] = { fg = CLRS.base, bg = CLRS.red },
		["@comment.warning"] = { fg = CLRS.base, bg = CLRS.yellow },
		["@comment.hint"] = { fg = CLRS.base, bg = CLRS.blue },
		["@comment.todo"] = { fg = CLRS.base, bg = CLRS.flamingo },
		["@comment.note"] = { fg = CLRS.base, bg = CLRS.rosewater },

		-- Markup
		["@markup"] = { fg = CLRS.text }, -- For strings considerated text in a markup language.
		["@markup.strong"] = { fg = CLRS.red, style = { "bold" } }, -- bold
		["@markup.italic"] = { fg = CLRS.red, style = { "italic" } }, -- italic
		["@markup.strikethrough"] = { fg = CLRS.text, style = { "strikethrough" } }, -- strikethrough text
		["@markup.underline"] = { link = "Underlined" }, -- underlined text

		["@markup.heading"] = { fg = CLRS.blue }, -- titles like: # Example
		["@markup.heading.markdown"] = { style = { "bold" } }, -- bold headings in markdown, but not in HTML or other markup

		["@markup.math"] = { fg = CLRS.blue }, -- math environments (e.g. `$ ... $` in LaTeX)
		["@markup.quote"] = { fg = CLRS.pink }, -- block quotes
		["@markup.environment"] = { fg = CLRS.pink }, -- text environments of markup languages
		["@markup.environment.name"] = { fg = CLRS.blue }, -- text indicating the type of an environment

		["@markup.link"] = { fg = CLRS.lavender }, -- text references, footnotes, citations, etc.
		["@markup.link.label"] = { fg = CLRS.lavender }, -- link, reference descriptions
		["@markup.link.url"] = { fg = CLRS.blue, style = { "italic", "underline" } }, -- urls, links and emails

		["@markup.raw"] = { fg = CLRS.green }, -- used for inline code in markdown and for doc in python (""")

		["@markup.list"] = { fg = CLRS.teal },
		["@markup.list.checked"] = { fg = CLRS.green }, -- todo notes
		["@markup.list.unchecked"] = { fg = CLRS.overlay1 }, -- todo notes

		-- Diff
		["@diff.plus"] = { link = "diffAdded" }, -- added text (for diff files)
		["@diff.minus"] = { link = "diffRemoved" }, -- deleted text (for diff files)
		["@diff.delta"] = { link = "diffChanged" }, -- deleted text (for diff files)

		-- Tags
		["@tag"] = { fg = CLRS.blue }, -- Tags like HTML tag names.
		["@tag.builtin"] = { fg = CLRS.blue }, -- JSX tag names.
		["@tag.attribute"] = { fg = CLRS.yellow, style = OPTS.styles.miscs or { "italic" } }, -- XML/HTML attributes (foo in foo="bar").
		["@tag.delimiter"] = { fg = CLRS.teal }, -- Tag delimiter like < > /

		-- Misc
		["@error"] = { link = "Error" },

		-- Language specific:

		-- Bash
		["@function.builtin.bash"] = { fg = CLRS.red, style = OPTS.styles.miscs or { "italic" } },
		["@variable.parameter.bash"] = { fg = CLRS.green },

		-- markdown
		["@markup.heading.1.markdown"] = { link = "rainbow1" },
		["@markup.heading.2.markdown"] = { link = "rainbow2" },
		["@markup.heading.3.markdown"] = { link = "rainbow3" },
		["@markup.heading.4.markdown"] = { link = "rainbow4" },
		["@markup.heading.5.markdown"] = { link = "rainbow5" },
		["@markup.heading.6.markdown"] = { link = "rainbow6" },

		-- html
		["@markup.heading.html"] = { link = "@markup" },
		["@markup.heading.1.html"] = { link = "@markup" },
		["@markup.heading.2.html"] = { link = "@markup" },
		["@markup.heading.3.html"] = { link = "@markup" },
		["@markup.heading.4.html"] = { link = "@markup" },
		["@markup.heading.5.html"] = { link = "@markup" },
		["@markup.heading.6.html"] = { link = "@markup" },

		-- Java
		["@constant.java"] = { fg = CLRS.teal },

		-- CSS
		["@property.css"] = { fg = CLRS.blue },
		["@property.scss"] = { fg = CLRS.blue },
		["@property.id.css"] = { fg = CLRS.yellow },
		["@property.class.css"] = { fg = CLRS.yellow },
		["@type.css"] = { fg = CLRS.lavender },
		["@type.tag.css"] = { fg = CLRS.blue },
		["@string.plain.css"] = { fg = CLRS.text },
		["@number.css"] = { fg = CLRS.peach },
		["@keyword.directive.css"] = { link = "Keyword" }, -- CSS at-rules: https://developer.mozilla.org/en-US/docs/Web/CSS/At-rule.

		-- HTML
		["@string.special.url.html"] = { fg = CLRS.green }, -- Links in href, src attributes.
		["@markup.link.label.html"] = { fg = CLRS.text }, -- Text between <a></a> tags.
		["@character.special.html"] = { fg = CLRS.red }, -- Symbols such as &nbsp;.

		-- Lua
		["@constructor.lua"] = { link = "@punctuation.bracket" }, -- For constructor calls and definitions: = { } in Lua.

		-- Python
		["@constructor.python"] = { link = "@constructor" }, -- __init__(), __new__().

		-- YAML
		["@label.yaml"] = { fg = CLRS.yellow }, -- Anchor and alias names.

		-- Ruby
		["@string.special.symbol.ruby"] = { fg = CLRS.flamingo },

		-- PHP
		["@function.method.php"] = { link = "Function" },
		["@function.method.call.php"] = { link = "Function" },

		-- C/CPP
		["@keyword.import.c"] = { fg = CLRS.yellow },
		["@keyword.import.cpp"] = { fg = CLRS.yellow },

		-- C#
		["@attribute.c_sharp"] = { fg = CLRS.yellow },

		-- gitcommit
		["@comment.warning.gitcommit"] = { fg = CLRS.yellow },

		-- gitignore
		["@string.special.path.gitignore"] = { fg = CLRS.text },

		-- Misc
		gitcommitSummary = { fg = CLRS.rosewater, style = OPTS.styles.miscs or { "italic" } },
		zshKSHFunction = { link = "Function" },
	}

	-- -- Legacy highlights
	-- colors["@parameter"] = colors["@variable.parameter"]
	-- colors["@field"] = colors["@variable.member"]
	-- colors["@namespace"] = colors["@module"]
	-- colors["@float"] = colors["@number.float"]
	-- colors["@symbol"] = colors["@string.special.symbol"]
	-- colors["@string.regex"] = colors["@string.regexp"]
	--
	-- colors["@text"] = colors["@markup"]
	-- colors["@text.strong"] = colors["@markup.strong"]
	-- colors["@text.emphasis"] = colors["@markup.italic"]
	-- colors["@text.underline"] = colors["@markup.underline"]
	-- colors["@text.strike"] = colors["@markup.strikethrough"]
	-- colors["@text.uri"] = colors["@markup.link.url"]
	-- colors["@text.math"] = colors["@markup.math"]
	-- colors["@text.environment"] = colors["@markup.environment"]
	-- colors["@text.environment.name"] = colors["@markup.environment.name"]
	--
	-- colors["@text.title"] = colors["@markup.heading"]
	-- colors["@text.literal"] = colors["@markup.raw"]
	-- colors["@text.reference"] = colors["@markup.link"]
	--
	-- colors["@text.todo.checked"] = colors["@markup.list.checked"]
	-- colors["@text.todo.unchecked"] = colors["@markup.list.unchecked"]
	--
	-- colors["@comment.note"] = colors["@comment.hint"]
	--
	-- -- @text.todo is now for todo comments, not todo notes like in markdown
	-- colors["@text.todo"] = colors["@comment.todo"]
	-- colors["@text.warning"] = colors["@comment.warning"]
	-- colors["@text.note"] = colors["@comment.note"]
	-- colors["@text.danger"] = colors["@comment.error"]
	--
	-- -- @text.uri is now
	-- -- > @markup.link.url in markup links
	-- -- > @string.special.url outside of markup
	-- colors["@text.uri"] = colors["@markup.link.uri"]
	--
	-- colors["@method"] = colors["@function.method"]
	-- colors["@method.call"] = colors["@function.method.call"]
	--
	-- colors["@text.diff.add"] = colors["@diff.plus"]
	-- colors["@text.diff.delete"] = colors["@diff.minus"]
	--
	-- colors["@type.qualifier"] = colors["@keyword.modifier"]
	-- colors["@keyword.storage"] = colors["@keyword.modifier"]
	-- colors["@define"] = colors["@keyword.directive.define"]
	-- colors["@preproc"] = colors["@keyword.directive"]
	-- colors["@storageclass"] = colors["@keyword.storage"]
	-- colors["@conditional"] = colors["@keyword.conditional"]
	-- colors["@exception"] = colors["@keyword.exception"]
	-- colors["@include"] = colors["@keyword.import"]
	-- colors["@repeat"] = colors["@keyword.repeat"]
	--
	-- colors["@symbol.ruby"] = colors["@string.special.symbol.ruby"]
	--
	-- colors["@variable.member.yaml"] = colors["@field.yaml"]
	--
	-- colors["@text.title.1.markdown"] = colors["@markup.heading.1.markdown"]
	-- colors["@text.title.2.markdown"] = colors["@markup.heading.2.markdown"]
	-- colors["@text.title.3.markdown"] = colors["@markup.heading.3.markdown"]
	-- colors["@text.title.4.markdown"] = colors["@markup.heading.4.markdown"]
	-- colors["@text.title.5.markdown"] = colors["@markup.heading.5.markdown"]
	-- colors["@text.title.6.markdown"] = colors["@markup.heading.6.markdown"]
	--
	-- colors["@method.php"] = colors["@function.method.php"]
	-- colors["@method.call.php"] = colors["@function.method.call.php"]

	return colors
end

return M
