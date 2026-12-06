-- site-dar.lua  --  Neovim colorscheme matching the site-dar VS Code token colors
vim.o.background = "dark"
vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
vim.g.colors_name = "site-dar"

local c = {
  -- ── Editor base ────────────────────────────────────────────────────────
  bg0      = "#000000",
  bg1      = "#0d0d0d",
  bg2      = "#141414",
  bg3      = "#1c1c1c",
  fg0      = "#fffcfe",
  fg1      = "#e2e8ff",   -- punctuation
  ln_off   = "#3a3a3a",
  ln_on    = "#8a8a8a",
  border   = "#2a2a2a",
  comment  = "#8a8a8a",

  -- ── Functions ─────────────────────────────────────────────────────────
  func_def  = "#96cf70",
  func_call = "#a8da80",

  -- ── Types / classes / namespaces ──────────────────────────────────────
  type_name = "#e4d386",
  namespace = "#d4c068",
  type_sup  = "#c8d870",

  -- ── Decorators / macros / escapes ─────────────────────────────────────
  decorator = "#e89840",
  escape    = "#f0c848",
  regexp    = "#e8a840",
  preproc   = "#f09848",

  -- ── Keywords / storage ────────────────────────────────────────────────
  kw_ctrl   = "#56B6C2",
  kw_import = "#6ac8d8",
  keyword   = "#62bec8",
  storage   = "#7ad4e0",
  modifier  = "#4ee0b0",

  -- ── Operators ─────────────────────────────────────────────────────────
  operator  = "#e9626d",

  -- ── Strings ───────────────────────────────────────────────────────────
  string    = "#E5C07B",
  template  = "#e88028",

  -- ── Constants ─────────────────────────────────────────────────────────
  number    = "#c07ee0",
  bool_null = "#d66af7",
  const_oth = "#b870d8",
  const_sup = "#c880f0",

  -- ── Variables ─────────────────────────────────────────────────────────
  param     = "#c8d8ff",
  var_lang  = "#a0b8f8",

  -- ── Properties / tags / attributes ────────────────────────────────────
  property  = "#6186ec",
  prop_name = "#7898f0",
  attr_name = "#88a8f8",
  tag       = "#5070e0",

  -- ── Selection ─────────────────────────────────────────────────────────
  sel_bg    = "#32537b",

  -- ── Markdown heading colors (site CSS dark theme --hN-color) ──────────
  h1 = "#6f9fd6",
  h2 = "#78c988",
  h3 = "#a497f0",
  h4 = "#c285b9",
  h5 = "#e07a6e",
  h6 = "#d9c47a",

  -- ── UI accent reuse ────────────────────────────────────────────────────
  cyan   = "#72c6ea",
  teal   = "#4ab8c8",
  gold   = "#d9c47a",
  red    = "#e07a6e",
  green  = "#78c988",
}

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- ── Helper: bulk-apply one opts table to many groups ─────────────────────────
local function hi_many(groups, opts)
  for _, g in ipairs(groups) do hi(g, opts) end
end

-- ── Editor UI ─────────────────────────────────────────────────────────────────
hi("Normal",        { fg = c.fg0,    bg = c.bg0 })
hi("NormalFloat",   { fg = c.fg0,    bg = c.bg1 })
hi("NormalNC",      { fg = c.fg0,    bg = c.bg0 })
hi("FloatBorder",   { fg = c.border, bg = c.bg1 })
hi("Cursor",        { fg = c.bg0,    bg = c.cyan })
hi("CursorLine",    { bg = c.bg2 })
hi("CursorLineNr",  { fg = c.ln_on,  bold = true })
hi("LineNr",        { fg = c.ln_off })
hi("SignColumn",    { bg = c.bg0 })
hi("ColorColumn",   { bg = c.bg1 })
hi("VertSplit",     { fg = c.border, bg = c.bg0 })
hi("WinSeparator",  { fg = c.border, bg = c.bg0 })
hi("StatusLine",    { fg = c.fg0,    bg = c.bg1 })
hi("StatusLineNC",  { fg = c.ln_on,  bg = c.bg1 })
hi("WinBar",        { fg = c.fg0,    bg = c.bg1 })
hi("WinBarNC",      { fg = c.ln_on,  bg = c.bg0 })
hi("Visual",        { bg = c.sel_bg })
hi("VisualNOS",     { bg = c.sel_bg })
hi("Search",        { fg = c.bg0,    bg = c.gold })
hi("IncSearch",     { fg = c.bg0,    bg = c.cyan })
hi("CurSearch",     { fg = c.bg0,    bg = c.cyan })
hi("MatchParen",    { fg = c.operator, bold = true, underline = true })
hi("Pmenu",         { fg = c.fg0,    bg = c.bg1 })
hi("PmenuSel",      { fg = c.bg0,    bg = c.kw_ctrl })
hi("PmenuSbar",     { bg = c.bg2 })
hi("PmenuThumb",    { bg = c.ln_on })
hi("TabLine",       { fg = c.ln_on,  bg = c.bg1 })
hi("TabLineSel",    { fg = c.fg0,    bg = c.bg0, bold = true })
hi("TabLineFill",   { bg = c.bg1 })
hi("WildMenu",      { fg = c.bg0,    bg = c.kw_ctrl })
hi("Directory",     { fg = c.func_def })
hi("Title",         { fg = c.h1,     bold = true })
hi("NonText",       { fg = c.bg3 })
hi("Whitespace",    { fg = c.bg3 })
hi("SpecialKey",    { fg = c.ln_on })
hi("Conceal",       { fg = c.ln_on })
hi("Folded",        { fg = c.comment, bg = c.bg1 })
hi("FoldColumn",    { fg = c.comment, bg = c.bg0 })
hi("EndOfBuffer",   { fg = c.bg1 })
hi("MoreMsg",       { fg = c.func_def })
hi("ModeMsg",       { fg = c.fg0 })
hi("Question",      { fg = c.func_def })
hi("WarningMsg",    { fg = c.gold })
hi("ErrorMsg",      { fg = c.red })
hi("Underlined",    { underline = true })
hi("Error",         { fg = c.red })
hi("Todo",          { fg = c.bg0, bg = c.gold, bold = true })
hi("Ignore",        { fg = c.ln_off })

-- ── Diffs ─────────────────────────────────────────────────────────────────────
hi("DiffAdd",    { fg = c.func_def, bg = "#091408" })
hi("DiffChange", { fg = c.kw_ctrl,  bg = "#091418" })
hi("DiffDelete", { fg = c.red,      bg = "#1a0505" })
hi("DiffText",   { fg = c.fg0,      bg = "#0d2035" })
hi("Added",      { fg = c.func_def })
hi("Changed",    { fg = c.kw_ctrl })
hi("Removed",    { fg = c.red })

-- ── Classic syntax groups ──────────────────────────────────────────────────────
hi("Comment",      { fg = c.comment, italic = true })
hi("Constant",     { fg = c.const_oth })
hi("String",       { fg = c.string })
hi("Character",    { fg = c.string })
hi("Number",       { fg = c.number })
hi("Boolean",      { fg = c.bool_null })
hi("Float",        { fg = c.number })
hi("Identifier",   { fg = c.fg0 })
hi("Function",     { fg = c.func_def })
hi("Statement",    { fg = c.kw_ctrl })
hi("Conditional",  { fg = c.kw_ctrl })
hi("Repeat",       { fg = c.kw_ctrl })
hi("Label",        { fg = c.kw_import })
hi("Operator",     { fg = c.operator })
hi("Keyword",      { fg = c.keyword })
hi("Exception",    { fg = c.red })
hi("PreProc",      { fg = c.preproc })
hi("Include",      { fg = c.kw_import })
hi("Define",       { fg = c.preproc })
hi("Macro",        { fg = c.preproc })
hi("PreCondit",    { fg = c.preproc })
hi("Type",         { fg = c.type_name })
hi("StorageClass", { fg = c.storage })
hi("Structure",    { fg = c.type_name })
hi("Typedef",      { fg = c.type_name })
hi("Special",      { fg = c.escape })
hi("SpecialChar",  { fg = c.escape })
hi("Tag",          { fg = c.tag })
hi("Delimiter",    { fg = c.fg1 })
hi("Debug",        { fg = c.red })

-- ── Generic treesitter groups (fallback for languages not listed below) ────────
hi("@variable",              { fg = c.fg0 })
hi("@variable.builtin",      { fg = c.var_lang })
hi("@variable.parameter",    { fg = c.param })
hi("@variable.member",       { fg = c.property })
hi("@constant",              { fg = c.const_oth })
hi("@constant.builtin",      { fg = c.bool_null })
hi("@constant.macro",        { fg = c.preproc })
hi("@module",                { fg = c.namespace })
hi("@module.builtin",        { fg = c.var_lang })
hi("@label",                 { fg = c.kw_import })
hi("@string",                { fg = c.string })
hi("@string.documentation",  { fg = c.comment, italic = true })
hi("@string.regexp",         { fg = c.regexp })
hi("@string.escape",         { fg = c.escape })
hi("@string.special",        { fg = c.template })
hi("@string.special.symbol", { fg = c.const_oth })
hi("@string.special.url",    { fg = c.prop_name, underline = true })
hi("@character",             { fg = c.string })
hi("@character.special",     { fg = c.escape })
hi("@number",                { fg = c.number })
hi("@number.float",          { fg = c.number })
hi("@boolean",               { fg = c.bool_null })
hi("@function",              { fg = c.func_def })
hi("@function.builtin",      { fg = c.func_call })
hi("@function.call",         { fg = c.func_call })
hi("@function.macro",        { fg = c.preproc })
hi("@function.method",       { fg = c.func_def })
hi("@function.method.call",  { fg = c.func_call })
hi("@constructor",           { fg = c.type_name })
hi("@operator",              { fg = c.operator })
hi("@keyword",               { fg = c.keyword })
hi("@keyword.coroutine",     { fg = c.modifier })
hi("@keyword.function",      { fg = c.storage })
hi("@keyword.operator",      { fg = c.operator })
hi("@keyword.import",        { fg = c.kw_import })
hi("@keyword.type",          { fg = c.storage })
hi("@keyword.modifier",      { fg = c.modifier })
hi("@keyword.repeat",        { fg = c.kw_ctrl })
hi("@keyword.return",        { fg = c.kw_ctrl })
hi("@keyword.debug",         { fg = c.red })
hi("@keyword.exception",     { fg = c.red })
hi("@keyword.conditional",   { fg = c.kw_ctrl })
hi("@keyword.conditional.ternary", { fg = c.operator })
hi("@keyword.directive",     { fg = c.preproc })
hi("@keyword.directive.define", { fg = c.preproc })
hi("@punctuation.delimiter", { fg = c.fg1 })
hi("@punctuation.bracket",   { fg = c.fg1 })
hi("@punctuation.special",   { fg = c.operator })
hi("@comment",               { fg = c.comment, italic = true })
hi("@comment.documentation", { fg = c.comment, italic = true })
hi("@comment.error",         { fg = c.red })
hi("@comment.warning",       { fg = c.gold })
hi("@comment.note",          { fg = c.kw_ctrl })
hi("@comment.todo",          { fg = c.bg0, bg = c.gold, bold = true })
hi("@type",                  { fg = c.type_name })
hi("@type.builtin",          { fg = c.type_name })
hi("@type.definition",       { fg = c.type_name })
hi("@type.qualifier",        { fg = c.modifier })
hi("@attribute",             { fg = c.decorator })
hi("@attribute.builtin",     { fg = c.decorator })
hi("@property",              { fg = c.property })
hi("@tag",                   { fg = c.tag })
hi("@tag.builtin",           { fg = c.tag })
hi("@tag.attribute",         { fg = c.attr_name })
hi("@tag.delimiter",         { fg = c.fg1 })

-- ── Language-specific groups (Neovim 0.12+ looks up @capture.lang first) ─────
--
-- Neovim's treesitter highlighter calls nvim_get_hl_id_by_name('@keyword.typescript')
-- NOT '@keyword', so we must define every language we care about explicitly.

local syntax = {
  -- groups that should look like keywords
  kw = { fg = c.keyword },
  kw_ctrl = { fg = c.kw_ctrl },
  kw_import = { fg = c.kw_import },
  kw_fn = { fg = c.storage },
  kw_mod = { fg = c.modifier },
  kw_type = { fg = c.storage },
  kw_exc = { fg = c.red },
  kw_ret = { fg = c.kw_ctrl },
  -- operators / punctuation
  op = { fg = c.operator },
  delim = { fg = c.fg1 },
  -- variables / functions / types
  var = { fg = c.fg0 },
  var_b = { fg = c.var_lang },
  var_p = { fg = c.param },
  var_m = { fg = c.property },
  func = { fg = c.func_def },
  func_c = { fg = c.func_call },
  func_m = { fg = c.preproc },
  ctor = { fg = c.type_name },
  type_ = { fg = c.type_name },
  type_b = { fg = c.type_name },
  type_q = { fg = c.modifier },
  mod_ = { fg = c.namespace },
  prop = { fg = c.property },
  attr = { fg = c.decorator },
  attr_ = { fg = c.attr_name },
  -- strings / numbers / constants
  str = { fg = c.string },
  str_doc = { fg = c.comment, italic = true },
  str_re = { fg = c.regexp },
  str_esc = { fg = c.escape },
  str_tpl = { fg = c.template },
  num = { fg = c.number },
  bool_ = { fg = c.bool_null },
  const = { fg = c.const_oth },
  const_b = { fg = c.bool_null },
  -- tags
  tag_ = { fg = c.tag },
  tag_a = { fg = c.attr_name },
  tag_d = { fg = c.fg1 },
  -- comments
  cmt = { fg = c.comment, italic = true },
}

-- languages that inherit these semantics
local langs = {
  "typescript", "tsx", "javascript", "ecma",
  "css", "html", "json", "lua", "python",
  "c", "cpp", "rust", "go", "java", "ruby", "php",
  "bash", "yaml", "toml", "vim",
}

for _, lang in ipairs(langs) do
  local function lhi(capture, opts)
    hi("@" .. capture .. "." .. lang, opts)
  end
  lhi("keyword",                        syntax.kw)
  lhi("keyword.conditional",            syntax.kw_ctrl)
  lhi("keyword.conditional.ternary",    syntax.op)
  lhi("keyword.repeat",                 syntax.kw_ctrl)
  lhi("keyword.return",                 syntax.kw_ret)
  lhi("keyword.function",               syntax.kw_fn)
  lhi("keyword.import",                 syntax.kw_import)
  lhi("keyword.type",                   syntax.kw_type)
  lhi("keyword.modifier",               syntax.kw_mod)
  lhi("keyword.coroutine",              syntax.kw_mod)
  lhi("keyword.exception",              syntax.kw_exc)
  lhi("keyword.debug",                  syntax.kw_exc)
  lhi("keyword.operator",               syntax.op)
  lhi("keyword.directive",              syntax.func_m)
  lhi("keyword.directive.define",       syntax.func_m)
  lhi("operator",                       syntax.op)
  lhi("punctuation.delimiter",          syntax.delim)
  lhi("punctuation.bracket",            syntax.delim)
  lhi("punctuation.special",            syntax.op)
  lhi("variable",                       syntax.var)
  lhi("variable.builtin",               syntax.var_b)
  lhi("variable.parameter",             syntax.var_p)
  lhi("variable.member",                syntax.var_m)
  lhi("constant",                       syntax.const)
  lhi("constant.builtin",               syntax.const_b)
  lhi("constant.macro",                 syntax.func_m)
  lhi("module",                         syntax.mod_)
  lhi("module.builtin",                 syntax.var_b)
  lhi("function",                       syntax.func)
  lhi("function.builtin",               syntax.func_c)
  lhi("function.call",                  syntax.func_c)
  lhi("function.macro",                 syntax.func_m)
  lhi("function.method",                syntax.func)
  lhi("function.method.call",           syntax.func_c)
  lhi("constructor",                    syntax.ctor)
  lhi("type",                           syntax.type_)
  lhi("type.builtin",                   syntax.type_b)
  lhi("type.definition",                syntax.type_)
  lhi("type.qualifier",                 syntax.type_q)
  lhi("attribute",                      syntax.attr)
  lhi("attribute.builtin",              syntax.attr)
  lhi("property",                       syntax.prop)
  lhi("tag",                            syntax.tag_)
  lhi("tag.builtin",                    syntax.tag_)
  lhi("tag.attribute",                  syntax.tag_a)
  lhi("tag.delimiter",                  syntax.tag_d)
  lhi("string",                         syntax.str)
  lhi("string.documentation",           syntax.str_doc)
  lhi("string.regexp",                  syntax.str_re)
  lhi("string.escape",                  syntax.str_esc)
  lhi("string.special",                 syntax.str_tpl)
  lhi("string.special.url",             { fg = c.prop_name, underline = true })
  lhi("character",                      syntax.str)
  lhi("character.special",              syntax.str_esc)
  lhi("number",                         syntax.num)
  lhi("number.float",                   syntax.num)
  lhi("boolean",                        syntax.bool_)
  lhi("comment",                        syntax.cmt)
  lhi("comment.documentation",          syntax.cmt)
  lhi("label",                          { fg = c.kw_import })
end

-- ── Markup / Markdown / MDX (language-specific heading colors) ────────────────
--
-- The heading colors exactly match the site's rendered --hN-color CSS variables
-- so headings in the editor look the same as on the published page.

local markup_langs = { "markdown", "mdx" }

for _, lang in ipairs(markup_langs) do
  local function mhi(capture, opts)
    hi("@" .. capture .. "." .. lang, opts)
  end
  -- Headings
  mhi("markup.heading",          { fg = c.h1,  bold = true })  -- generic fallback
  mhi("markup.heading.1",        { fg = c.h1,  bold = true })
  mhi("markup.heading.2",        { fg = c.h2,  bold = true })
  mhi("markup.heading.3",        { fg = c.h3,  bold = true })
  mhi("markup.heading.4",        { fg = c.h4,  bold = true })
  mhi("markup.heading.5",        { fg = c.h5,  bold = true })
  mhi("markup.heading.6",        { fg = c.h6,  bold = true })
  -- Heading markers (the # characters)
  mhi("markup.heading.1.marker", { fg = c.h1 })
  mhi("markup.heading.2.marker", { fg = c.h2 })
  mhi("markup.heading.3.marker", { fg = c.h3 })
  mhi("markup.heading.4.marker", { fg = c.h4 })
  mhi("markup.heading.5.marker", { fg = c.h5 })
  mhi("markup.heading.6.marker", { fg = c.h6 })
  -- Inline formatting
  mhi("markup.strong",           { fg = "#dad79b", bold = true })
  mhi("markup.italic",           { fg = "#86b7f0", italic = true })
  mhi("markup.strikethrough",    { fg = c.comment, strikethrough = true })
  mhi("markup.underline",        { underline = true })
  mhi("markup.quote",            { fg = c.fg0, italic = true })
  mhi("markup.math",             { fg = c.gold })
  mhi("markup.link",             { fg = "#bfacf1", underline = true })
  mhi("markup.link.label",       { fg = c.prop_name })
  mhi("markup.link.url",         { fg = "#bfacf1", underline = true })
  mhi("markup.raw",              { fg = c.fg0, bg = c.bg1 })
  mhi("markup.raw.block",        { fg = c.fg0, bg = c.bg1 })
  mhi("markup.list",             { fg = c.h1 })
  mhi("markup.list.checked",     { fg = c.func_def })
  mhi("markup.list.unchecked",   { fg = c.comment })
  -- Generic markup groups (no heading level)
  mhi("markup",                  { fg = c.fg0 })
  -- String/code inside markdown
  mhi("string",                  { fg = c.string })
  mhi("keyword",                 { fg = c.keyword })
  mhi("operator",                { fg = c.operator })
  mhi("comment",                 { fg = c.comment, italic = true })
  mhi("punctuation.delimiter",   { fg = c.fg1 })
  mhi("punctuation.bracket",     { fg = c.fg1 })
  mhi("tag",                     { fg = c.tag })
  mhi("tag.attribute",           { fg = c.attr_name })
  mhi("tag.delimiter",           { fg = c.fg1 })
end

-- ── Generic @markup.* groups (no-lang fallback) ───────────────────────────────
hi("@markup.heading",          { fg = c.h1,  bold = true })
hi("@markup.heading.1",        { fg = c.h1,  bold = true })
hi("@markup.heading.2",        { fg = c.h2,  bold = true })
hi("@markup.heading.3",        { fg = c.h3,  bold = true })
hi("@markup.heading.4",        { fg = c.h4,  bold = true })
hi("@markup.heading.5",        { fg = c.h5,  bold = true })
hi("@markup.heading.6",        { fg = c.h6,  bold = true })
hi("@markup.heading.1.marker", { fg = c.h1 })
hi("@markup.heading.2.marker", { fg = c.h2 })
hi("@markup.heading.3.marker", { fg = c.h3 })
hi("@markup.heading.4.marker", { fg = c.h4 })
hi("@markup.heading.5.marker", { fg = c.h5 })
hi("@markup.heading.6.marker", { fg = c.h6 })
hi("@markup.strong",           { fg = "#dad79b", bold = true })
hi("@markup.italic",           { fg = "#86b7f0", italic = true })
hi("@markup.strikethrough",    { fg = c.comment, strikethrough = true })
hi("@markup.quote",            { fg = c.fg0, italic = true })
hi("@markup.link",             { fg = "#bfacf1", underline = true })
hi("@markup.link.label",       { fg = c.prop_name })
hi("@markup.link.url",         { fg = "#bfacf1", underline = true })
hi("@markup.raw",              { fg = c.fg0, bg = c.bg1 })
hi("@markup.raw.block",        { fg = c.fg0, bg = c.bg1 })
hi("@markup.list",             { fg = c.h1 })
hi("@markup.list.checked",     { fg = c.func_def })
hi("@markup.list.unchecked",   { fg = c.comment })

-- ── LSP semantic token groups ─────────────────────────────────────────────────
-- LSP semantic tokens have highest highlight priority; link them back to our
-- established syntax colors so they stay consistent.
hi("@lsp.type.function",    { fg = c.func_def })
hi("@lsp.type.method",      { fg = c.func_def })
hi("@lsp.type.macro",       { fg = c.preproc })
hi("@lsp.type.class",       { fg = c.type_name })
hi("@lsp.type.struct",      { fg = c.type_name })
hi("@lsp.type.interface",   { fg = c.type_sup })
hi("@lsp.type.type",        { fg = c.type_name })
hi("@lsp.type.typeParameter", { fg = c.type_name })
hi("@lsp.type.namespace",   { fg = c.namespace })
hi("@lsp.type.variable",    { fg = c.fg0 })
hi("@lsp.type.parameter",   { fg = c.param })
hi("@lsp.type.property",    { fg = c.property })
hi("@lsp.type.keyword",     { fg = c.keyword })
hi("@lsp.type.operator",    { fg = c.operator })
hi("@lsp.type.number",      { fg = c.number })
hi("@lsp.type.string",      { fg = c.string })
hi("@lsp.type.regexp",      { fg = c.regexp })
hi("@lsp.type.comment",     { fg = c.comment, italic = true })
hi("@lsp.type.enum",        { fg = c.type_name })
hi("@lsp.type.enumMember",  { fg = c.const_oth })
hi("@lsp.type.decorator",   { fg = c.decorator })
hi("@lsp.type.event",       { fg = c.red })
hi("@lsp.typemod.function.defaultLibrary",  { fg = c.func_call })
hi("@lsp.typemod.variable.defaultLibrary",  { fg = c.var_lang })
hi("@lsp.typemod.variable.readonly",        { fg = c.const_oth })
hi("@lsp.typemod.property.readonly",        { fg = c.prop_name })
hi("@lsp.typemod.keyword.declaration",      { fg = c.storage })

-- ── Diagnostics ───────────────────────────────────────────────────────────────
hi("DiagnosticError",            { fg = c.red })
hi("DiagnosticWarn",             { fg = c.gold })
hi("DiagnosticInfo",             { fg = c.kw_ctrl })
hi("DiagnosticHint",             { fg = c.teal })
hi("DiagnosticVirtualTextError", { fg = c.red,     bg = "#1a0505" })
hi("DiagnosticVirtualTextWarn",  { fg = c.gold,    bg = "#151005" })
hi("DiagnosticVirtualTextInfo",  { fg = c.kw_ctrl, bg = "#051518" })
hi("DiagnosticVirtualTextHint",  { fg = c.teal,    bg = "#051518" })
hi("DiagnosticUnderlineError",   { sp = c.red,     undercurl = true })
hi("DiagnosticUnderlineWarn",    { sp = c.gold,    undercurl = true })
hi("DiagnosticUnderlineInfo",    { sp = c.kw_ctrl, undercurl = true })
hi("DiagnosticUnderlineHint",    { sp = c.teal,    undercurl = true })

-- ── Gitsigns ──────────────────────────────────────────────────────────────────
hi("GitSignsAdd",    { fg = c.func_def })
hi("GitSignsChange", { fg = c.kw_ctrl })
hi("GitSignsDelete", { fg = c.red })

-- ── nvim-tree ─────────────────────────────────────────────────────────────────
hi("NvimTreeNormal",           { fg = c.fg0,       bg = c.bg1 })
hi("NvimTreeWinSeparator",     { fg = c.border })
hi("NvimTreeFolderName",       { fg = c.kw_ctrl })
hi("NvimTreeOpenedFolderName", { fg = c.cyan })
hi("NvimTreeEmptyFolderName",  { fg = c.comment })
hi("NvimTreeFolderIcon",       { fg = c.kw_ctrl })
hi("NvimTreeFileIcon",         { fg = c.fg0 })
hi("NvimTreeGitDirty",         { fg = c.gold })
hi("NvimTreeGitNew",           { fg = c.func_def })
hi("NvimTreeGitDeleted",       { fg = c.red })
hi("NvimTreeIndentMarker",     { fg = c.border })
hi("NvimTreeRootFolder",       { fg = c.type_name, bold = true })
hi("NvimTreeSpecialFile",      { fg = c.decorator })
hi("NvimTreeSymlink",          { fg = c.prop_name })
hi("NvimTreeExecFile",         { fg = c.func_def })

-- ── Telescope ─────────────────────────────────────────────────────────────────
hi("TelescopeNormal",          { fg = c.fg0,     bg = c.bg0 })
hi("TelescopeBorder",          { fg = c.border,  bg = c.bg0 })
hi("TelescopePromptBorder",    { fg = c.kw_ctrl, bg = c.bg0 })
hi("TelescopeResultsBorder",   { fg = c.border,  bg = c.bg0 })
hi("TelescopePreviewBorder",   { fg = c.border,  bg = c.bg0 })
hi("TelescopeSelectionCaret",  { fg = c.kw_ctrl })
hi("TelescopeSelection",       { fg = c.fg0,     bg = c.bg1 })
hi("TelescopeMatching",        { fg = c.cyan,    bold = true })
hi("TelescopePromptPrefix",    { fg = c.kw_ctrl })
hi("TelescopeTitle",           { fg = c.type_name, bold = true })

-- ── nvim-cmp ──────────────────────────────────────────────────────────────────
hi("CmpItemAbbr",            { fg = c.fg0 })
hi("CmpItemAbbrDeprecated",  { fg = c.comment, strikethrough = true })
hi("CmpItemAbbrMatch",       { fg = c.cyan,    bold = true })
hi("CmpItemAbbrMatchFuzzy",  { fg = c.cyan })
hi("CmpItemKindFunction",    { fg = c.func_def })
hi("CmpItemKindMethod",      { fg = c.func_def })
hi("CmpItemKindConstructor", { fg = c.type_name })
hi("CmpItemKindClass",       { fg = c.type_name })
hi("CmpItemKindStruct",      { fg = c.type_name })
hi("CmpItemKindInterface",   { fg = c.type_sup })
hi("CmpItemKindModule",      { fg = c.namespace })
hi("CmpItemKindField",       { fg = c.property })
hi("CmpItemKindProperty",    { fg = c.property })
hi("CmpItemKindVariable",    { fg = c.fg0 })
hi("CmpItemKindConstant",    { fg = c.const_oth })
hi("CmpItemKindKeyword",     { fg = c.keyword })
hi("CmpItemKindOperator",    { fg = c.operator })
hi("CmpItemKindType",        { fg = c.type_name })
hi("CmpItemKindText",        { fg = c.fg0 })
hi("CmpItemKindSnippet",     { fg = c.gold })
hi("CmpItemKindColor",       { fg = c.decorator })
hi("CmpItemKindFile",        { fg = c.fg0 })
hi("CmpItemKindFolder",      { fg = c.kw_ctrl })
hi("CmpItemKindEvent",       { fg = c.red })
hi("CmpItemKindEnum",        { fg = c.type_name })
hi("CmpItemKindEnumMember",  { fg = c.const_oth })
hi("CmpItemKindReference",   { fg = c.fg0 })
hi("CmpItemKindValue",       { fg = c.number })
hi("CmpItemMenu",            { fg = c.comment })
