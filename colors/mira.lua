local config = require("mira.config").options

require("mira").load({ style = vim.o.background == "light" and config.background.light or config.background.dark })
