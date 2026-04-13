local M = {}

M.palette = require("moonlit.palette")

local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

local function set_terminal_colors(c)
  vim.g.terminal_color_0 = c.p1
  vim.g.terminal_color_1 = c.error
  vim.g.terminal_color_2 = c.diff_add
  vim.g.terminal_color_3 = c.docs_highlight
  vim.g.terminal_color_4 = c.constant
  vim.g.terminal_color_5 = c.string
  vim.g.terminal_color_6 = c.info
  vim.g.terminal_color_7 = c.p11
  vim.g.terminal_color_8 = c.p7
  vim.g.terminal_color_9 = c.error
  vim.g.terminal_color_10 = c.diff_add
  vim.g.terminal_color_11 = c.warning
  vim.g.terminal_color_12 = c.hint
  vim.g.terminal_color_13 = c.cursor
  vim.g.terminal_color_14 = c.p11_green
  vim.g.terminal_color_15 = c.p12
end

local function apply_highlights(opts)
  local c = M.palette
  local bg = opts.transparent and "NONE" or c.bg
  local gutter_bg = opts.transparent and "NONE" or c.ui_bg_dark
  local popup_bg = opts.transparent and "NONE" or c.ui_bg_dark

  hl("Normal", { fg = c.p11, bg = bg })
  hl("NormalNC", { fg = c.p10, bg = bg })
  hl("NormalFloat", { fg = c.p12, bg = popup_bg })
  hl("FloatBorder", { fg = c.p7, bg = popup_bg })
  hl("FloatTitle", { fg = c.p12, bg = popup_bg, bold = true })
  hl("WinSeparator", { fg = c.p7 })
  hl("ColorColumn", { bg = c.p3 })
  hl("Cursor", { fg = c.p2, bg = c.p11 })
  hl("lCursor", { fg = c.p12, bg = c.cursor })
  hl("CursorIM", { fg = c.p12, bg = c.cursor })
  hl("CursorColumn", { bg = c.p3 })
  hl("CursorLine", { bg = c.p2 })
  hl("CursorLineNr", { fg = c.p12, bg = gutter_bg })
  hl("LineNr", { fg = c.p8, bg = gutter_bg })
  hl("SignColumn", { fg = c.p8, bg = gutter_bg })
  hl("FoldColumn", { fg = c.p8, bg = gutter_bg })
  hl("Folded", { fg = c.p10, bg = c.ui_bg_dark })
  hl("EndOfBuffer", { fg = bg, bg = bg })
  hl("NonText", { fg = c.p4 })
  hl("Whitespace", { fg = c.p4 })
  hl("SpecialKey", { fg = c.p6 })
  hl("Visual", { bg = c.p3_blue })
  hl("VisualNOS", { bg = c.p6_purple })
  hl("Search", { fg = c.p12, bg = c.ui_bg_selected })
  hl("IncSearch", { fg = c.p2, bg = c.cursor })
  hl("CurSearch", { fg = c.p2, bg = c.cursor, bold = true })
  hl("MatchParen", { fg = c.cursor, bold = true })

  hl("Pmenu", { fg = c.p11, bg = popup_bg })
  hl("PmenuSel", { fg = c.p12, bg = c.ui_bg_selected })
  hl("PmenuSbar", { bg = c.ui_bg })
  hl("PmenuThumb", { bg = c.p8 })
  hl("WildMenu", { fg = c.p12, bg = c.ui_bg_selected })
  hl("Question", { fg = c.hint })
  hl("MoreMsg", { fg = c.diff_add })
  hl("ModeMsg", { fg = c.p12 })
  hl("MsgArea", { fg = c.p11, bg = bg })
  hl("MsgSeparator", { fg = c.p7 })

  hl("StatusLine", { fg = c.p11, bg = c.ui_bg })
  hl("StatusLineNC", { fg = c.p11, bg = c.ui_bg_dark })
  hl("TabLine", { fg = c.p10, bg = c.ui_bg })
  hl("TabLineFill", { fg = c.p10, bg = c.ui_bg })
  hl("TabLineSel", { fg = c.p12, bg = c.ui_bg_selected })
  hl("VertSplit", { fg = c.p7 })

  hl("DiffAdd", { fg = c.diff_add })
  hl("DiffChange", { fg = c.warning })
  hl("DiffDelete", { fg = c.error })
  hl("DiffText", { fg = c.warning, bold = true })
  hl("Added", { fg = c.diff_add })
  hl("Changed", { fg = c.warning })
  hl("Removed", { fg = c.error })

  hl("DiagnosticError", { fg = c.error })
  hl("DiagnosticWarn", { fg = c.warning })
  hl("DiagnosticInfo", { fg = c.docs_highlight })
  hl("DiagnosticHint", { fg = c.hint })
  hl("DiagnosticUnderlineError", { sp = c.error, undercurl = true })
  hl("DiagnosticUnderlineWarn", { sp = c.warning, undercurl = true })
  hl("DiagnosticUnderlineInfo", { sp = c.docs_highlight, undercurl = true })
  hl("DiagnosticUnderlineHint", { sp = c.hint, undercurl = true })
  hl("DiagnosticDeprecated", { strikethrough = true })
  hl("DiagnosticUnnecessary", { fg = c.p8 })

  hl("Comment", { fg = c.info })
  hl("Constant", { fg = c.constant })
  hl("String", { fg = c.string })
  hl("Character", { fg = c.string })
  hl("Number", { fg = c.constant })
  hl("Boolean", { fg = c.constant })
  hl("Float", { fg = c.constant })
  hl("Identifier", { fg = c.p10_orange })
  hl("Function", { fg = c.p11_blue })
  hl("Statement", { fg = c.keyword })
  hl("Conditional", { fg = c.keyword })
  hl("Repeat", { fg = c.keyword })
  hl("Label", { fg = c.p12 })
  hl("Operator", { fg = c.keyword })
  hl("Keyword", { fg = c.keyword })
  hl("Exception", { fg = c.keyword })
  hl("PreProc", { fg = c.p10 })
  hl("Include", { fg = c.keyword })
  hl("Define", { fg = c.keyword })
  hl("Macro", { fg = c.p11_blue })
  hl("PreCondit", { fg = c.keyword })
  hl("Type", { fg = c.p12_orange })
  hl("StorageClass", { fg = c.keyword })
  hl("Structure", { fg = c.p12_orange })
  hl("Typedef", { fg = c.p12_orange })
  hl("Special", { fg = c.p11_blue })
  hl("SpecialChar", { fg = c.constant })
  hl("Tag", { fg = c.keyword })
  hl("Delimiter", { fg = c.p8 })
  hl("Debug", { fg = c.error })
  hl("Underlined", { underline = true })
  hl("Ignore", { fg = c.p8 })
  hl("Error", { fg = c.error })
  hl("Todo", { fg = c.warning, bold = true })

  hl("@comment", { link = "Comment" })
  hl("@comment.documentation", { fg = c.docs })
  hl("@keyword", { link = "Keyword" })
  hl("@keyword.modifier", { fg = c.keyword })
  hl("@keyword.storage", { fg = c.keyword })
  hl("@keyword.operator", { fg = c.keyword })
  hl("@keyword.repeat", { link = "Repeat" })
  hl("@keyword.return", { link = "Keyword" })
  hl("@operator", { link = "Operator" })
  hl("@string", { link = "String" })
  hl("@string.special.symbol", { fg = c.constant })
  hl("@constant", { link = "Constant" })
  hl("@constant.builtin", { link = "Constant" })
  hl("@variable", { fg = c.p10_orange })
  hl("@variable.builtin", { fg = c.p12_orange })
  hl("@module", { fg = c.p8 })
  hl("@namespace", { fg = c.p8 })
  hl("@punctuation.bracket", { fg = c.p9 })
  hl("@punctuation.delimiter", { fg = c.p8 })
  hl("@function", { link = "Function" })
  hl("@function.builtin", { link = "Function" })
  hl("@function.macro", { link = "Macro" })
  hl("@attribute", { fg = c.p10 })
  hl("@tag", { link = "Tag" })
  hl("@tag.attribute", { fg = c.p10 })
  hl("@tag.delimiter", { fg = c.p8 })
  hl("@label", { link = "Label" })
  hl("@constructor", { fg = c.p12_orange })
  hl("@type", { link = "Type" })
  hl("@type.builtin", { link = "Type" })

  hl("@markup", { fg = c.docs_highlight })
  hl("@markup.strong", { fg = c.docs_highlight, bold = true })
  hl("@markup.italic", { fg = c.docs_highlight, italic = true })
  hl("@markup.strikethrough", { strikethrough = true })
  hl("@markup.heading", { fg = c.info, bold = true })
  hl("@markup.heading.2", { fg = c.string, bold = true })
  hl("@markup.heading.3", { fg = c.constant, bold = true })
  hl("@markup.heading.4", { fg = c.warning, bold = true })
  hl("@markup.heading.marker", { fg = c.p8 })
  hl("@markup.list", { fg = c.string })
  hl("@markup.link.url", { underline = true })
  hl("@markup.link.label", { sp = c.docs_highlight, undercurl = true })
  hl("@markup.raw", { fg = c.string })

  hl("LspInlayHint", { fg = c.p7, italic = true })
  hl("LspReferenceText", { bg = c.select })
  hl("LspReferenceRead", { bg = c.select })
  hl("LspReferenceWrite", { bg = c.select })
  hl("@lsp.mod.deprecated", { strikethrough = true })
  hl("@lsp.mod.mutable", { fg = c.error })
  hl("@lsp.type.namespace", { link = "@module" })
  hl("@lsp.type.function", { link = "@function" })
  hl("@lsp.type.method", { link = "@function" })
  hl("@lsp.type.type", { link = "@type" })
  hl("@lsp.type.variable", { link = "@variable" })
  hl("@lsp.type.parameter", { link = "@variable" })

  hl("GitSignsAdd", { fg = c.diff_add, bg = gutter_bg })
  hl("GitSignsChange", { fg = c.warning, bg = gutter_bg })
  hl("GitSignsDelete", { fg = c.error, bg = gutter_bg })

  hl("NvimTreeNormal", { fg = c.p11, bg = bg })
  hl("NvimTreeFolderName", { fg = c.p11_blue })
  hl("NvimTreeOpenedFolderName", { fg = c.p12_orange })
  hl("NvimTreeGitDirty", { fg = c.warning })
  hl("NvimTreeGitNew", { fg = c.diff_add })
  hl("NvimTreeGitDeleted", { fg = c.error })

  hl("TelescopeNormal", { fg = c.p11, bg = popup_bg })
  hl("TelescopeBorder", { fg = c.p7, bg = popup_bg })
  hl("TelescopeSelection", { fg = c.p12, bg = c.ui_bg_selected })
  hl("TelescopeMatching", { fg = c.cursor, bold = true })

  hl("WhichKey", { fg = c.keyword })
  hl("WhichKeyDesc", { fg = c.p11_blue })
  hl("WhichKeyGroup", { fg = c.p12_orange })
  hl("WhichKeySeparator", { fg = c.p8 })
end

function M.setup(opts)
  opts = opts or {}

  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.g.colors_name = "moonlit"
  vim.o.background = "dark"

  apply_highlights(opts)

  if opts.terminal_colors ~= false then
    set_terminal_colors(M.palette)
  end
end

return M
