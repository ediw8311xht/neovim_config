--- Highlighting that runs on starting vim and with CorrectColors.
HighlightMap = {}

HighlightMap[''] = { -- {{{
  CmpBorder       = { gui='NONE',        guibg='NONE',    guifg='#009999'  },
  ColorColumn     = { gui='underdotted', guibg='#222222', guifg='#999999'  },
  Comment         = { gui='italic',      guibg='NONE',    guifg='#0077ff'  },
  ExtraWhiteSpace = { gui='NONE',        guibg='#0099ff', guifg='NONE'     },
  Function        = { gui='underline',   guibg="NONE",    guifg='NONE',   guisp='#44AA44' }, -- guibg='#002244', guifg='#000000'  },
  FoldColumn      = { gui='NONE',        guibg='NONE',    guifg='#00ff00'  },
  Folded          = { gui='NONE',        guibg='#222222', guifg='#999999'  },
  IncSearch       = { gui='NONE',        guibg='#FFFF00', guifg='#000000'  },
  Keyword         = { gui='NONE', },
  LineNr          = { gui='NONE',        guibg='NONE',    guifg='#999999'  },
  LineNrAbove     = { gui='NONE',        guibg='NONE',    guifg='#990099'  },
  MatchParen      = { gui='NONE',        guibg='#aaaaaa', guifg='black'    },
  ModeMsg         = { gui='NONE',        guibg='#009900', guifg='black',  cterm = 'NONE'    },

  Search          = { gui='NONE,nocombine',   guibg='#ff94ff', guifg='#000000', guisp='#999999',  },
  SpellBad        = { gui='undercurl,italic', guibg='NONE',    guifg='NONE',    guisp='#ff4444',  },

  SignColumn      = { gui='NONE',        guibg='NONE',    guifg='NONE'     },

  TabLine         = { gui='NONE',        guibg='NONE',    guifg='#999999'  },
  TabLineSel      = { gui='NONE',        guibg='NONE',    guifg='#00ff00'  },
  TermCursor      = { gui='NONE',        guibg='NONE',    guifg='#00aa00'  },
  WinSeparator    = { gui='NONE',        guibg='NONE',    guifg='#888888'  },
  lCursor         = { gui='NONE',        guibg='NONE',    guifg='NONE'     },
  --- Tree Sitter --
  TS              = {
    CurrentScope  = { gui='NONE', guibg='#090909' },
  },
  -- Custom ---
  -- LuaDocLine = { gui='NONE', guibg='#FF0000', guifg='#0099FF' },
} -- }}}

HighlightMap.TabLine = { -- {{{
  Active = {
    ['']  = { gui='none', guibg='#44D044', guifg='#000000', },
    Path  = {             guibg='#22A022', guifg='#000000', },
    Index = {             guibg='#498049', guifg='#000000', },
  },
  Inactive = {
    ['']  = { gui='none', guibg='#999999', guifg='#000000', },
    Path  = {             guibg='#555555', guifg='#000000', },
    Index = {             guibg='#010101', guifg='#777777', },
  },
  -- Index    = { guibg='#292924', guifg='#AAAAAA', },
} -- }}}

HighlightMap.man = { -- {{{
  Bold           = { gui='underline', guisp='#FFAA00' },
  Italic         = { gui='italic',    guibg='black', guifg='#999999' },
  SectionHeading = { gui='none',                     guifg='#44FF44' },
} -- }}}

HighlightMap.Window = { -- {{{
  Active   = { guibg='NONE' },
  Inactive = { gui='NONE', guibg='#040404' },
} -- }}}

HighlightMap.StatusLine = { -- {{{
  ['']      = { gui='BOLD,reverse', guibg='NONE', guifg='#555555' },
  NC        = { gui='NONE',         guibg='NONE', guifg='#999999' },
  _Session  = { gui='NONE',         guibg='NONE', guifg='#ff9900' },
  _Lsp      = { gui='NONE',         guibg='NONE', guifg='#444444' },
  _File     = { gui='NONE',         guibg='NONE', guifg='#009999' },
  _Git      = { gui='NONE',         guibg='NONE', guifg='#009900' },
  _FullFile = { gui='NONE',         guibg='NONE', guifg='#999999' },
} -- }}}

HighlightMap.MarkSign = { -- {{{
  NumHL      = { gui='NONE', guibg='NONE', guifg='NONE'    },
  VirtTextHL = { gui='NONE', guibg='NONE', guifg='#00ff00' },
} -- }}}

HighlightMap.Floatterm = { -- {{{
  ['']   = { guibg='black' },
  Border = { guibg='black', guifg='black' },
} -- }}}

HighlightMap.CursorLine = { -- {{{
  [''] = { gui='bold,underline', guisp='#004400', guibg='NONE', guifg='NONE' },
  Nr   = { gui='NONE',      guibg='#111111', guifg='#ff9900' },
  Sign = { gui='NONE',      guibg='black', guifg='black' },
} -- }}}

HighlightMap.Diagnostic = { -- {{{
  Error          = { guifg='black', guibg='#990000' },
  Hint           = { guifg='black', guibg='#888888' },
  Info           = { guifg='black', guibg='#aaaaaa' },
  Warn           = { guifg='black', guibg='#aa8500' },
  UnderlineWarn  = { gui='underdouble', guisp='#999999' },
  UnderlineError = { gui='underdouble', guisp='#ff0000' },
  DiagnosticUnderlineHint = { gui='underline', guisp='#999999' },
} -- }}}

HighlightMap.LspReference = { -- {{{
  Text   = { gui='reverse' }, -- , 'guibg=#009999' ,
  Read   = { gui='reverse' }, -- , 'guibg=#009999' ,
  Target = { gui='reverse' }, -- , 'guibg=#009999' ,
} -- }}}

HighlightMap.GitSigns = { -- {{{
  Add = { guifg='#00dd00' },
} -- }}}

HighlightMap.WhichKey = { -- {{{
  ['']      = { guibg='#010101', guifg='#229922' },
  Title     = { guibg='#010101', guifg='#774400' },
  Normal    = { gui='NONE', guibg='#010101', guifg='#119911' },
  Float     = { guibg='#010101' },
  Border    = { guibg='NONE', guifg='#444444' },
  Group     = { guibg='#777777', guifg='black' },
  Separator = { guibg='black', guifg='#0099ff' },
  Desc      = { guibg='black', guifg='#aaaaaa' },
  -- ['Value']      = { gui='italic', guibg='NONE', guifg='#777777', },
} -- }}}

HighlightMap.Telescope = { -- {{{
  Border    = { gui='BOLD', guibg='NONE', guifg='#005544' },
  Selection = { gui='dim,underline', guisp='#224422', guibg='NONE', guifg='NONE' },
  Matching  = { gui='NONE,bold,nocombine,underline', guibg='#222222', guifg='#FF77FF' },
} -- }}}

HighlightMap['@function.'] = { -- {{{
  -- ['@function'] = {  gui='bold', guibg='#00dd00', guifg='black' },
  call = { gui='NONE', guifg='#55bbbb' },
} -- }}}

HighlightMap.RainbowDelimiter = { -- {{{ rainbow delimiters
  _1 = { gui='NONE', guifg='#e6194b' }, -- Red
  _2 = { gui='NONE', guifg='#f58231' }, -- Orange
  _3 = { gui='NONE', guifg='#ffe119' }, -- Yellow
  _4 = { gui='NONE', guifg='#3cb44b' }, -- Green
  _5 = { gui='NONE', guifg='#4363d8' }, -- Blue
  _6 = { gui='NONE', guifg='#B13FD4' }, -- Purple
  _7 = { gui='NONE', guifg='#f032e6' }, -- Magenta
} -- }}}

HighlightMap.My = { -- {{{ Personal Highlights
  TextYank     = { gui='bold', guibg='#FFFF00', guifg='#000000' },
  BlackOnGreen = { gui='none', guibg='NONE',    guifg='#22AA55' },
  LightGray    = { gui='none', guibg='NONE',    guifg='#999999' },
} -- }}}

--[[ 
  -------------------- language specific --------------------
--]]

HighlightMap['.lua$'] = { -- lua {{{
  ['@comment.'] = {
    documentation = { gui='bold,italic', guibg='#000000' },
  },
} -- }}}

HighlightMap['.cpp$'] = { -- cpp {{{
  ['@lsp.'] = {
    ['type.'] = {
      class = { gui='NONE', guibg='NONE', guifg='#aa0099' },
    },
  },
} -- }}}

HighlightMap.Lisp = { -- lisp {{{
  Func = { gui="bold", guisp="#449944" },
}
HighlightMap['.commonlisp$'] = {
  ['@loop.'] =  {
    -- ['macro'] = { gui='NONE', guibg='NONE', guifg='#f58231' },
    -- ['clause'] = { gui='NONE', guibg='NONE', guifg='#f58231' },
    ['clause.'] = {
      ['named']      = { gui='NONE', guibg='NONE', guifg='#2277DD' },
      ['named.name'] = { gui='NONE', guibg='#111111', guifg='#0099FF' },
    },
  },
  ['@function.'] = {
    -- commonlisp = { gui='NONE', guibg='#0c942b', guifg='black' },
    ['macro'] = { gui='NONE', guifg='#eebb00' },
  },
  ['@string.'] = {
    ['special.symbol'] = { gui='none', guibg='black', guifg='#DD5555' },
  },
  ['@variable.'] = {
    ['parameter.'] = { gui='underline', guisp='#004400' },
    --  { gui='NONE', guibg='#003300', guifg='#aaaaaa' },
  },
} -- }}}

HighlightMap['.java$'] = { -- {{{ java
  [ '@lsp.' ] = {
    [ 'type.' ] = {
      modifier = { gui='none' },
    },
  },
  [ '@keyword.modifier.access' ] = { gui='NONE', guibg='NONE', guifg='#999999' },
  -- '@keyword.modifier.access.java gui=NONE guibg=NONE guifg=#999999'
} -- }}}

HighlightMap["@markup."] = { -- markup / markdown  {{{
  ["heading."] = {
    ["1.markdown"] = { gui="bold", guibg="black", guifg="#00ffff", guisp="black" },
    ["2.markdown"] = { gui="bold", guibg="black", guifg="#00dddd" },
    ["3.markdown"] = { gui="bold", guibg="black", guifg="#00aaaa" },
    ["4.markdown"] = { gui="bold", guibg="black", guifg="#009999" },
    ["5.markdown"] = { gui="bold", guibg="black", guifg="#009900" },
    ["6.markdown"] = { gui="bold", guibg="black", guifg="#004400" },
  },
  link = {
    ["label.markdown_inline"] = { guibg="#d070a0", guifg="black" },
    ["url.markdown_inline"]   = { guibg="#00aaaa", guifg="black" },
  },
} -- }}}

vim.g.my_highlight = HighlightMap
--[[
  -------------------- commented out --------------------
--]]
-- ["EndOfBuffer"]     = { gui="NONE",      guibg="NONE",    guifg="#333333",   },
-- ["Normal"]          = { gui="NONE",      guibg="NONE",    guifg="#d0d0d0",   },
