local M = {}

local c = {
  -- paper = "#FFFCF0",
  paper = "#F6F2EE",
  base50 = "#F2F0E5",
  base100 = "#E6E4D9",
  base150 = "#DAD8CE",
  base200 = "#CECDC3",
  base300 = "#B7B5AC",
  base400 = "#9F9D96",
  base500 = "#878580",
  base600 = "#6F6E69",
  base700 = "#575653",
  base800 = "#403E3C",
  base900 = "#282726",
  black = "#100F0F",

  red50 = "#FFE1D5",
  red400 = "#D14D41",
  red600 = "#AF3029",
  red800 = "#6C201C",

  orange50 = "#FFE7CE",
  orange400 = "#DA702C",
  orange600 = "#BC5215",

  yellow50 = "#FAEEC6",
  yellow100 = "#F6E2A0",
  yellow300 = "#DFB431",
  yellow400 = "#D0A215",
  yellow600 = "#AD8301",
  yellow900 = "#3A2D04",

  green50 = "#EDEECF",
  green400 = "#879A39",
  green600 = "#66800B",
  green800 = "#3D4C07",

  cyan50 = "#DDF1E4",
  cyan400 = "#3AA99F",
  cyan600 = "#24837B",

  blue50 = "#E1ECEB",
  blue100 = "#C6DDE8",
  blue400 = "#4385BE",
  blue600 = "#205EA6",
  blue800 = "#163B66",

  magenta400 = "#CE5D97",
  magenta600 = "#A02F6F",
}

M.palette = c

local function hi(group, spec)
  vim.api.nvim_set_hl(0, group, spec)
end

local function link(group, target)
  hi(group, { link = target })
end

local function syntax_links(groups, target)
  for _, group in ipairs(groups) do
    link(group, target)
  end
end

local function apply_terminal_colors()
  vim.g.terminal_color_0 = c.black
  vim.g.terminal_color_1 = c.red600
  vim.g.terminal_color_2 = c.green600
  vim.g.terminal_color_3 = c.yellow600
  vim.g.terminal_color_4 = c.blue600
  vim.g.terminal_color_5 = c.magenta600
  vim.g.terminal_color_6 = c.cyan600
  vim.g.terminal_color_7 = c.base600
  vim.g.terminal_color_8 = c.base300
  vim.g.terminal_color_9 = c.red400
  vim.g.terminal_color_10 = c.green400
  vim.g.terminal_color_11 = c.yellow400
  vim.g.terminal_color_12 = c.blue400
  vim.g.terminal_color_13 = c.magenta400
  vim.g.terminal_color_14 = c.cyan400
  vim.g.terminal_color_15 = c.base200
end

function M.apply()
  vim.o.background = "light"
  vim.o.termguicolors = true

  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end
  vim.g.colors_name = "flexobaster"

  hi("FlexobasterText", { fg = c.black })
  hi("FlexobasterMuted", { fg = c.base600 })
  hi("FlexobasterFaint", { fg = c.base300 })
  hi("FlexobasterPunctuation", { fg = c.base500 })
  hi("FlexobasterLiteral", { fg = c.green600 })
  hi("FlexobasterDefinition", { fg = c.blue600 })
  hi("FlexobasterComment", { fg = c.magenta600 })

  hi("Normal", { fg = c.black, bg = c.paper })
  hi("NormalNC", { fg = c.black, bg = c.paper })
  hi("NormalFloat", { fg = c.black, bg = c.base50 })
  hi("FloatBorder", { fg = c.base300, bg = c.base50 })
  hi("FloatTitle", { fg = c.blue600, bg = c.base50 })
  hi("ColorColumn", { bg = c.base50 })
  hi("Conceal", { fg = c.base500 })
  hi("Cursor", { fg = c.paper, bg = c.blue600 })
  hi("lCursor", { fg = c.paper, bg = c.blue600 })
  hi("CursorIM", { fg = c.paper, bg = c.blue600 })
  hi("CursorLine", { bg = c.base50 })
  hi("CursorColumn", { bg = c.base50 })
  hi("CursorLineNr", { fg = c.black, bg = c.base50 })
  hi("LineNr", { fg = c.base300 })
  hi("SignColumn", { fg = c.base500, bg = c.paper })
  hi("FoldColumn", { fg = c.base400, bg = c.paper })
  hi("Folded", { fg = c.base600, bg = c.base100 })
  hi("NonText", { fg = c.base300 })
  hi("EndOfBuffer", { fg = c.base200 })
  hi("Whitespace", { fg = c.base200 })
  hi("SpecialKey", { fg = c.base300 })
  hi("Visual", { bg = c.blue100 })
  hi("VisualNOS", { bg = c.blue100 })
  hi("MatchParen", { fg = c.blue600, bg = c.base150 })
  hi("Search", { fg = c.black, bg = c.yellow100 })
  hi("IncSearch", { fg = c.black, bg = c.yellow300 })
  hi("CurSearch", { fg = c.black, bg = c.yellow300 })
  hi("Substitute", { fg = c.black, bg = c.green50 })
  hi("QuickFixLine", { bg = c.base100 })
  hi("Directory", { fg = c.blue600 })
  hi("Title", { fg = c.blue600 })
  hi("Question", { fg = c.blue600 })
  hi("MoreMsg", { fg = c.green600 })
  hi("ModeMsg", { fg = c.base600 })
  hi("ErrorMsg", { fg = c.red600, bg = c.red50 })
  hi("WarningMsg", { fg = c.orange600, bg = c.orange50 })

  hi("StatusLine", { fg = c.black, bg = c.base150 })
  hi("StatusLineNC", { fg = c.base600, bg = c.base100 })
  hi("WinSeparator", { fg = c.base200, bg = c.paper })
  hi("VertSplit", { fg = c.base200, bg = c.paper })
  hi("WinBar", { fg = c.black, bg = c.paper })
  hi("WinBarNC", { fg = c.base600, bg = c.paper })
  hi("TabLine", { fg = c.base600, bg = c.base100 })
  hi("TabLineSel", { fg = c.black, bg = c.paper })
  hi("TabLineFill", { bg = c.base100 })

  hi("Pmenu", { fg = c.black, bg = c.base50 })
  hi("PmenuSel", { fg = c.black, bg = c.base150 })
  hi("PmenuKind", { fg = c.base600, bg = c.base50 })
  hi("PmenuKindSel", { fg = c.black, bg = c.base150 })
  hi("PmenuExtra", { fg = c.base600, bg = c.base50 })
  hi("PmenuExtraSel", { fg = c.black, bg = c.base150 })
  hi("PmenuSbar", { bg = c.base100 })
  hi("PmenuThumb", { bg = c.base300 })
  hi("WildMenu", { fg = c.black, bg = c.base150 })

  hi("DiffAdd", { fg = c.green800, bg = c.green50 })
  hi("DiffChange", { fg = c.blue800, bg = c.blue50 })
  hi("DiffDelete", { fg = c.red800, bg = c.red50 })
  hi("DiffText", { fg = c.blue800, bg = c.blue100 })
  hi("Added", { fg = c.green600 })
  hi("Changed", { fg = c.orange600 })
  hi("Removed", { fg = c.red600 })

  hi("DiagnosticError", { fg = c.red600 })
  hi("DiagnosticWarn", { fg = c.orange600 })
  hi("DiagnosticInfo", { fg = c.cyan600 })
  hi("DiagnosticHint", { fg = c.blue600 })
  hi("DiagnosticOk", { fg = c.green600 })
  hi("DiagnosticVirtualTextError", { fg = c.red600, bg = c.red50 })
  hi("DiagnosticVirtualTextWarn", { fg = c.orange600, bg = c.orange50 })
  hi("DiagnosticVirtualTextInfo", { fg = c.cyan600, bg = c.cyan50 })
  hi("DiagnosticVirtualTextHint", { fg = c.blue600, bg = c.blue50 })
  hi("DiagnosticUnderlineError", { sp = c.red600, undercurl = true })
  hi("DiagnosticUnderlineWarn", { sp = c.orange600, undercurl = true })
  hi("DiagnosticUnderlineInfo", { sp = c.cyan600, undercurl = true })
  hi("DiagnosticUnderlineHint", { sp = c.blue600, undercurl = true })
  hi("DiagnosticFloatingError", { fg = c.red600, bg = c.base50 })
  hi("DiagnosticFloatingWarn", { fg = c.orange600, bg = c.base50 })
  hi("DiagnosticFloatingInfo", { fg = c.cyan600, bg = c.base50 })
  hi("DiagnosticFloatingHint", { fg = c.blue600, bg = c.base50 })
  hi("LspReferenceText", { bg = c.base100 })
  hi("LspReferenceRead", { bg = c.base100 })
  hi("LspReferenceWrite", { bg = c.base100 })
  hi("LspSignatureActiveParameter", { bg = c.yellow50 })

  hi("SpellBad", { sp = c.red600, undercurl = true })
  hi("SpellCap", { sp = c.orange600, undercurl = true })
  hi("SpellLocal", { sp = c.cyan600, undercurl = true })
  hi("SpellRare", { sp = c.blue600, undercurl = true })

  syntax_links({
    "Comment",
    "SpecialComment",
  }, "FlexobasterComment")

  syntax_links({
    "String",
    "Character",
    "Number",
    "Boolean",
    "Float",
    "Constant",
  }, "FlexobasterLiteral")

  syntax_links({
    "Delimiter",
    "Operator",
  }, "FlexobasterPunctuation")

  syntax_links({
    "Identifier",
    "Function",
    "Statement",
    "Conditional",
    "Repeat",
    "Label",
    "Exception",
    "Keyword",
    "PreProc",
    "Include",
    "Define",
    "Macro",
    "PreCondit",
    "Type",
    "StorageClass",
    "Structure",
    "Typedef",
    "Special",
    "Tag",
    "Debug",
  }, "FlexobasterText")

  link("SpecialChar", "FlexobasterPunctuation")
  hi("Error", { fg = c.red600, bg = c.red50 })
  hi("Todo", { fg = c.yellow900, bg = c.yellow50 })
  hi("Underlined", { underline = true })
  hi("Ignore", { fg = c.base300 })

  syntax_links({
    "@comment",
    "@comment.documentation",
    "@comment.error",
    "@comment.warning",
    "@comment.todo",
    "@comment.note",
    "@punctuation.special.comment",
  }, "FlexobasterComment")

  syntax_links({
    "@string",
    "@string.documentation",
    "@string.regexp",
    "@string.special.path",
    "@string.special.symbol",
    "@character",
    "@number",
    "@number.float",
    "@boolean",
    "@constant",
    "@constant.builtin",
    "@constant.macro",
    "@attribute.builtin",
  }, "FlexobasterLiteral")

  syntax_links({
    "@function",
    "@function.method",
    "@method",
    "@type.definition",
    "@definition",
    "@definition.function",
    "@definition.method",
    "@definition.type",
  }, "FlexobasterDefinition")

  syntax_links({
    "@punctuation.delimiter",
    "@punctuation.bracket",
    "@punctuation.special",
    "@string.escape",
    "@string.special.escape",
    "@operator",
  }, "FlexobasterPunctuation")

  syntax_links({
    "@variable",
    "@variable.builtin",
    "@variable.parameter",
    "@variable.member",
    "@parameter",
    "@field",
    "@property",
    "@module",
    "@namespace",
    "@symbol",
    "@function.call",
    "@function.method.call",
    "@method.call",
    "@function.builtin",
    "@function.macro",
    "@constructor",
    "@type",
    "@type.builtin",
    "@keyword",
    "@keyword.conditional",
    "@keyword.coroutine",
    "@keyword.debug",
    "@keyword.directive",
    "@keyword.directive.define",
    "@keyword.exception",
    "@keyword.function",
    "@keyword.import",
    "@keyword.operator",
    "@keyword.repeat",
    "@keyword.return",
    "@keyword.storage",
    "@conditional",
    "@repeat",
    "@exception",
    "@include",
    "@label",
    "@attribute",
    "@tag",
    "@tag.attribute",
  }, "FlexobasterText")

  syntax_links({
    "@tag.delimiter",
    "@markup.list",
  }, "FlexobasterPunctuation")

  syntax_links({
    "@markup.raw",
    "@markup.raw.block",
    "@markup.link.url",
    "@markup.link.label",
  }, "FlexobasterLiteral")

  syntax_links({
    "@markup.heading",
    "@markup.heading.1",
    "@markup.heading.2",
    "@markup.heading.3",
    "@markup.heading.4",
    "@markup.heading.5",
    "@markup.heading.6",
  }, "FlexobasterDefinition")

  syntax_links({
    "@markup",
    "@markup.strong",
    "@markup.italic",
    "@markup.strikethrough",
    "@markup.underline",
    "@markup.link",
    "@markup.link.label.symbol",
    "@markup.quote",
  }, "FlexobasterText")

  hi("@diff.plus", { fg = c.green600 })
  hi("@diff.minus", { fg = c.red600 })
  hi("@diff.delta", { fg = c.orange600 })

  syntax_links({
    "@lsp.type.comment",
  }, "FlexobasterComment")

  syntax_links({
    "@lsp.type.string",
    "@lsp.type.number",
    "@lsp.type.boolean",
    "@lsp.type.enumMember",
    "@lsp.type.macro",
  }, "FlexobasterLiteral")

  syntax_links({
    "@lsp.mod.declaration",
    "@lsp.mod.definition",
    "@lsp.typemod.function.declaration",
    "@lsp.typemod.function.definition",
    "@lsp.typemod.method.declaration",
    "@lsp.typemod.method.definition",
    "@lsp.typemod.variable.declaration",
    "@lsp.typemod.variable.definition",
    "@lsp.typemod.class.declaration",
    "@lsp.typemod.class.definition",
    "@lsp.typemod.struct.declaration",
    "@lsp.typemod.struct.definition",
    "@lsp.typemod.interface.declaration",
    "@lsp.typemod.interface.definition",
    "@lsp.typemod.enum.declaration",
    "@lsp.typemod.enum.definition",
    "@lsp.typemod.type.declaration",
    "@lsp.typemod.type.definition",
  }, "FlexobasterDefinition")

  syntax_links({
    "@lsp.type.namespace",
    "@lsp.type.type",
    "@lsp.type.class",
    "@lsp.type.enum",
    "@lsp.type.interface",
    "@lsp.type.struct",
    "@lsp.type.typeParameter",
    "@lsp.type.parameter",
    "@lsp.type.variable",
    "@lsp.type.property",
    "@lsp.type.function",
    "@lsp.type.method",
    "@lsp.type.keyword",
    "@lsp.type.operator",
    "@lsp.type.decorator",
  }, "FlexobasterText")

  hi("GitSignsAdd", { fg = c.green600 })
  hi("GitSignsChange", { fg = c.orange600 })
  hi("GitSignsDelete", { fg = c.red600 })
  hi("GitSignsAddNr", { fg = c.green600 })
  hi("GitSignsChangeNr", { fg = c.orange600 })
  hi("GitSignsDeleteNr", { fg = c.red600 })

  hi("TelescopeNormal", { fg = c.black, bg = c.base50 })
  hi("TelescopeBorder", { fg = c.base300, bg = c.base50 })
  hi("TelescopeSelection", { fg = c.black, bg = c.base150 })
  hi("TelescopeMatching", { fg = c.blue600 })
  hi("TelescopePromptPrefix", { fg = c.blue600 })

  hi("CmpItemAbbrMatch", { fg = c.blue600 })
  hi("CmpItemAbbrMatchFuzzy", { fg = c.blue600 })
  hi("CmpItemKind", { fg = c.base600 })

  apply_terminal_colors()
end

M.setup = M.apply

return M
