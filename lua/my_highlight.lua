--- Highlighting that runs on starting vim and with CorrectColors.
local h = {}

-- {{{ colors
local BLACK0    = '#000000'
local BLACK_S   = '#010101'
local BLUE9_2   = '#222299'
local BLUEF     = '#0000FF'
local BLUEF_9D  = '#99DDFF'
local BLUE9_15  = '#115599'
local GRAY7     = '#777777'
local GRAY8     = '#888888'
local GRAY9     = '#999999'
local GRAYA     = '#AAAAAA'
local GRAYB     = '#BBBBBB'
local GREEN9    = '#009900'
local GREEN92   = '#229922'
local GREENA    = '#00AA00'
local GREENF    = '#00FF00'
local ORANGEC_7 = '#CC7700'
local PINKF_94  = '#FF94FF'
local PINKF_7   = '#FF77FF'
local RED9_2    = '#992222'
local RED9_09   = '#990099'
local REDF      = '#FF0000'
local WHITEF    = '#FFFFFF'
local YELLOWF   = '#FFFF00'

local UD       = 'UNDERDOTTED'
local UL       = 'UNDERLINE'
local IT       = 'ITALIC'
local BO       = 'BOLD'
local NONE     = 'NONE'
local BLACK    = BLACK0
local BLUE     = BLUEF
local GRAY     = GRAY9
local GREEN    = GREENF
local ORANGE   = ORANGEC_7
local RED      = REDF
local WHITE    = WHITEF
local YELLOW   = YELLOWF
local PINK     = PINKF_94
-- }}}

h[''] = { -- {{{
  htmlTag         = { gui=NONE,               guibg=NONE,       guifg=NONE  },
  CmpBorder       = { gui=NONE,               guibg=NONE,       guifg='#009999'  },
  ColorColumn     = { gui=UD,                 guibg='#222222',  guifg=GRAY  },
  Comment         = { gui=IT,                 guibg=NONE,       guifg='#0077ff'  },
  ExtraWhiteSpace = { gui=NONE,               guibg='#0099ff',  guifg=NONE     },
  Function        = { gui=UL,                 guibg=NONE,       guifg=NONE,   guisp='#095509' }, -- guibg='#002244', guifg=BLACK  },
  FoldColumn      = { gui=NONE,               guibg=NONE,       guifg=GREEN  },
  Folded          = { gui=NONE,               guibg='#222222',  guifg=GRAY  },
  IncSearch       = { gui=NONE,               guibg=YELLOW,     guifg=BLACK  },
  Keyword         = { gui=NONE,               },
  LineNr          = { gui=NONE,               guibg=NONE,       guifg=GRAY  },
  LineNrAbove     = { gui=NONE,               guibg=NONE,       guifg=RED9_09    },
  MatchParen      = { gui=NONE,               guibg=GRAYB,      guifg=BLACK    },
  ModeMsg         = { gui=NONE,               guibg=GREEN9,     guifg=BLACK,  cterm = NONE    },

  Search          = { gui='NONE,nocombine',   guibg=PINKF_94,    guifg=BLACK, guisp=GRAY,  },
  SpellBad        = { gui='undercurl,italic', guibg=NONE,       guifg=NONE,    guisp='#ff4444',  },

  SignColumn      = { gui=NONE,               guibg=NONE,       guifg=NONE     },

  TabLine         = { gui=NONE,               guibg=NONE,       guifg=GRAY  },
  TabLineSel      = { gui=NONE,               guibg=NONE,       guifg=GREEN  },
  TermCursor      = { gui=NONE,               guibg=NONE,       guifg=GREENA     },
  WinSeparator    = { gui=NONE,               guibg=BLUE9_15,   guifg=BLACK,     },
  lCursor         = { gui=NONE,               guibg=NONE,       guifg=NONE     },
  --- Tree Sitter --
  -- Custom ---
  -- LuaDocLine = { gui=NONE, guibg='#FF0000', guifg='#0099FF' },
} -- }}}

h.TS = { -- {{{ treesitter
  CurrentScope  = { gui=NONE, guibg='#090909' },
} -- }}}

h.TabLine = { -- {{{
  Active = {
    ['']  = { gui=NONE, guibg='#44D044', guifg=BLACK, },
    Path  = {           guibg='#22A022', guifg=BLACK, },
    Index = {           guibg='#498049', guifg=BLACK, },
  },
  Inactive = {
    ['']  = { gui=NONE, guibg=GRAY,      guifg=BLACK, },
    Path  = {           guibg='#555555',  guifg=BLACK, },
    Index = {           guibg='#010101',  guifg='#777777', },
  },
  -- Index    = { guibg='#292924', guifg='#AAAAAA', },
} -- }}}

h.man = { -- {{{
  Bold           = { gui='underline', guisp='#FFAA00' },
  Italic         = { gui='italic',    guibg='black', guifg=GRAY },
  SectionHeading = { gui=NONE,                     guifg='#44FF44' },
} -- }}}

h.Window = { -- {{{
  Active   = { guibg=NONE },
  Inactive = { gui=NONE, guibg='#040404' },
} -- }}}

h.StatusLine = { -- {{{
  ['']      = { gui='BOLD,reverse', guibg=NONE, guifg='#555555' },
  NC        = { gui=NONE,         guibg=NONE, guifg=GRAY },
  _Session  = { gui=NONE,         guibg=NONE, guifg='#ff9900' },
  _Lsp      = { gui=NONE,         guibg=NONE, guifg='#444444' },
  _File     = { gui=NONE,         guibg=NONE, guifg='#009999' },
  _Git      = { gui=NONE,         guibg=NONE, guifg='#009900' },
  _FullFile = { gui=NONE,         guibg=NONE, guifg=GRAY },
} -- }}}

h.MarkSign = { -- {{{
  NumHL      = { gui=NONE, guibg=NONE, guifg=NONE    },
  VirtTextHL = { gui=NONE, guibg=NONE, guifg=GREEN },
} -- }}}

h.Floatterm = { -- {{{
  ['']   = { guibg='black' },
  Border = { guibg='black', guifg='black' },
} -- }}}

h.CursorLine = { -- {{{
  [''] = { gui='bold,underline', guisp='#004400', guibg=NONE, guifg=NONE },
  Nr   = { gui=NONE,      guibg='#111111', guifg='#ff9900' },
  Sign = { gui=NONE,      guibg='black', guifg='black' },
} -- }}}

h.Diagnostic = { -- {{{
  Error          = { guifg='black', guibg='#990000' },
  Hint           = { guifg='black', guibg='#888888' },
  Info           = { guifg='black', guibg='#aaaaaa' },
  Warn           = { guifg='black', guibg='#aa8500' },
  UnderlineWarn  = { gui='underdouble', guisp=GRAY },
  UnderlineError = { gui='underdouble', guisp='#ff0000' },
  DiagnosticUnderlineHint = { gui='underline', guisp=GRAY },
} -- }}}

h.LspReference = { -- {{{
  Text   = { gui='reverse' }, -- , 'guibg=#009999' ,
  Read   = { gui='reverse' }, -- , 'guibg=#009999' ,
  Target = { gui='reverse' }, -- , 'guibg=#009999' ,
} -- }}}

h.GitSigns = { -- {{{
  Add = { guifg='#00dd00' },
} -- }}}

h.WhichKey = { -- {{{
  ['']      = { guibg='#010101', guifg=GREEN92 },
  Title     = { guibg='#010101', guifg='#774400' },
  Normal    = { gui=NONE, guibg='#010101', guifg='#119911' },
  Float     = { guibg='#010101' },
  Border    = { guibg=NONE, guifg='#444444' },
  Group     = { guibg='#777777', guifg='black' },
  Separator = { guibg='black', guifg='#0099ff' },
  Desc      = { guibg='black', guifg='#aaaaaa' },
  -- ['Value']      = { gui='italic', guibg=NONE, guifg='#777777', },
} -- }}}

h.Telescope = { -- {{{
  Border    = { gui='BOLD', guibg=NONE, guifg='#005544' },
  Selection = { gui='dim,underline', guisp='#224422', guibg=NONE, guifg=NONE },
  Matching  = { gui='NONE,bold,nocombine,underline', guibg='#222222', guifg='#FF77FF' },
} -- }}}

h['@function.'] = { -- {{{
  -- ['@function'] = {  gui='bold', guibg='#00dd00', guifg='black' },
  call = { gui=NONE, guifg='#55bbbb' },
} -- }}}

h.RainbowDelimiter = { -- {{{ rainbow delimiters
  _1 = { gui=NONE, guifg='#e6194b' }, -- Red
  _2 = { gui=NONE, guifg='#f58231' }, -- Orange
  _3 = { gui=NONE, guifg='#ffe119' }, -- Yellow
  _4 = { gui=NONE, guifg='#3cb44b' }, -- Green
  _5 = { gui=NONE, guifg='#4363d8' }, -- Blue
  _6 = { gui=NONE, guifg='#B13FD4' }, -- Purple
  _7 = { gui=NONE, guifg='#f032e6' }, -- Magenta
} -- }}}

h.My = { -- {{{ Personal Highlights
  TextYank     = { gui='bold', guibg=YELLOW, guifg=BLACK },
  BlackOnGreen = { gui=NONE, guibg=NONE,    guifg='#22AA55' },
  LightGray    = { gui=NONE, guibg=NONE,    guifg=GRAY },
} -- }}}

--[[ -------------------- language specific -------------------- {{{ --]] 

h['.lua$'] = { -- lua {{{
  ['@comment.'] = {
    documentation = { gui='bold,italic', guibg=BLACK },
  },
} -- }}}

h['.cpp$'] = { -- cpp {{{
  ['@lsp.'] = {
    ['type.'] = {
      class = { gui=NONE, guibg=NONE, guifg='#aa0099' },
    },
  },
} -- }}}

h.Lisp = { -- lisp {{{
  Func = { gui="bold", guisp="#449944" },
}
h['.commonlisp$'] = {
  ['@loop.'] =  {
    -- ['macro'] = { gui=NONE, guibg=NONE, guifg='#f58231' },
    -- ['clause'] = { gui=NONE, guibg=NONE, guifg='#f58231' },
    ['clause.'] = {
      ['named']      = { gui=NONE, guibg=NONE, guifg='#2277DD' },
      ['named.name'] = { gui=NONE, guibg='#111111', guifg='#0099FF' },
    },
  },
  ['@function.'] = {
    -- commonlisp = { gui=NONE, guibg='#0c942b', guifg='black' },
    ['macro'] = { gui=NONE, guifg='#eebb00' },
  },
  ['@string.'] = {
    ['special.symbol'] = { gui=NONE, guibg='black', guifg='#DD5555' },
  },
  ['@variable.'] = {
    ['parameter.'] = { gui='underline', guisp='#004400' },
    --  { gui=NONE, guibg='#003300', guifg='#aaaaaa' },
  },
} -- }}}

h['.java$'] = { -- {{{ java
  [ '@lsp.' ] = {
    [ 'type.' ] = {
      modifier = { gui=NONE },
    },
  },
  [ '@keyword.modifier.'] = {
    ['access.'] = {
      public    = { gui=NONE, guibg=GREEN92, guifg=BLACK },
      private   = { gui=NONE, guibg=RED9_2,   guifg=BLACK },
      protected = { gui=NONE, guibg=BLUE9_2,  guifg=BLACK },
    },
    special = { gui=NONE, guibg=ORANGE, guifg=BLACK },
  },
  -- '@keyword.modifier.access.java gui=NONE guibg=NONE guifg=#999999'
} -- }}}

h["@markup."] = { -- markup / markdown  {{{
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
-- }}}

vim.g.my_highlight = h

--[[ -------------------- commented out -------------------- {{{ --]]
-- ["EndOfBuffer"]     = { gui=NONE,      guibg=NONE,    guifg="#333333",   },
-- ["Normal"]          = { gui=NONE,      guibg=NONE,    guifg="#d0d0d0",   },
-- }}}
