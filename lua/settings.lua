
--[[ vim {{{ --]]
-- vim.fn.sign_define("DiagnosticSignHint", { text="", texthl="" })
vim.g.mapleader         = " "
vim.g.maplocalleader    = ","
vim.g.python3_host_prog = "/usr/bin/python"
vim.filetype.add({
  extension = {
    ex     = "elixir",
    exs    = "elixir",
    hs     = "haskell",
    kalker = "kalker",
    lisp   = "lisp",
    page   = "markdown",
    schema = "sql",
    scm    = "scheme",
    sh     = "bash",
    md     = "markdown",
    ["kitty-session"] = "kitty-session",
  },
  pattern = {
    ["${HOME}/bashrc_files/.*"]            = "bash",
    ["${XDG_CONFIG_HOME}/polybar/.*%.ini"] = "dosini",
    ["${XDG_CONFIG_HOME}/i3/.*"]           = "i3",
    ["${XDG_CONFIG_HOME}/zathura/.*"]      = "zathurarc",
  },
})
-- }}}

--[[ plugin options {{{ --]]
-- misc
-- vim-autoformat (:Autoformat)
vim.g.NERDTreeIgnore             = { "\\.o$", ".cache$", ".git$" }
vim.g.floaterm_opener            = "edit"
vim.g.html_mode                  = 1
vim.g.is_bash                    = 1
vim.g.markdown_recommended_style = 0
vim.g.vimwiki_global_ext         = 0 -- Prevent vimwiki from running on markdown not in ~/vimwiki dir.
vim.g.neoterm_automap_keys       = ",Tt"
--[[ lf --]]
vim.g.lf_height           = 0.9
vim.g.lf_map_keys         = 0
vim.g.lf_width            = 0.9
vim.g.NERDTreeHijackNetrw = 0 -- Add this line if you use NERDTree
vim.g.lf_replace_netrw    = 1
vim.g.loaded_netrw        = 1
--[[ fzf --]]
vim.g.fzf_vim = {
  ["buffers_options"] = { "--style", "full", "--border-label", "Buffers", }, -- '--nth',  '-1', '--with-nth',  '{-1}',
  ["colors_options"]  = { "--style", "full", "--border-label", "Colors", },
  ["preview_window"]  = { "right,50%,<70(up,40%)", "ctrl-/", },
}
vim.g.fzf_colors = {
  hl      = { "bg", "Search" },
  ["hl+"] = { "bg", "Search" },
  -- [ 'border' ] = { 'bg', 'Ignore' },
}
vim.g.fzf_layout = {
  window = { width = 0.9, height = 0.9, border = "sharp" }, --, border = 'no' }
}
-- }}}

--[[ My Settings {{{ --]]
--[[ colorscheme --]]
vim.g.DefaultColorScheme = "pop-punk"
vim.g.ColorSchemes = {
  "pop-punk", "habamax", "tokyonight-storm", "wildcharm", "cyberpunk-neon", "eldar", "elflord", "delek",
  "morning",  "blue", "peachpuff", "industry", "murphy", "vividchalk",
}
--[[ treesitter --]]
vim.g.treesitter_disable                     = { tex = true, kitty = true }
vim.g.treesitter_with_vim_regex_highlighting = { lua = true }
--[[ misc --]]
vim.g.mapping_file        = vim.fs.joinpath(vim.g.dir_config, "lua/mappings.lua")
vim.g.my_statuslines      = { default = "%!v:lua.StatusLineFunc()" }
vim.g.my_tabline          = {
  default   = "%!v:lua.TabLineFunc({'partition': ' ', 'only_basename': 1})",
  with_path = "%!v:lua.TabLineFunc({'partition': ' '})",
}
vim.g.my_titlestring      = { default = "%{v:lua.TitleStringFunc()}" }
vim.g.personal_dictionary = FS.joinpath(vim.env.XDG_DATA_HOME, "dict/en_words")
vim.g.my_floating_preview_options = {
  border     = "rounded",
  max_height = 200,
  max_width  = 200,
  offset_x   = 20,
}
-- }}}

--[[ toggles {{{ --]]
vim.g.my_toggles = {
  ToggleFullscreen = {
    command_name = "ToggleFullscreen",
    namespace    = "MyToggle",
    scope        = "t",
    var          = "Fullscreen",
    on = function()
      vim.t.fullscreen_previous_state = vim.fn.winrestcmd()
      vim.cmd([[
      vertical resize
      horizontal resize
      ]])
    end,
    off = function()
      vim.cmd.execute("t:fullscreen_previous_state")
    end,
  },
  DisplayImages = {
    command_name = "ToggleDisplayImages",
    namespace = "MyToggle",
    scope     = "g",
    var       = BindRequire("image", "is_enabled"),
    on        = BindRequire("image", "enable"),
    off       = BindRequire("image", "disable"),
  },
  TabLineShowPath = {
    command_name = "ToggleTabLineShowPath",
    namespace = "MyToggle",
    scope = "g",
    var   = "TabLineShowPath",
    on  = Bind(API.nvim_set_option_value, "tabline", vim.g.my_tabline.with_path, {}),
    off = Bind(API.nvim_set_option_value, "tabline", vim.g.my_tabline.default, {}),
  },
} -- }}}

--[[ setting options {{{ --]]
API.nvim_set_option_value("statusline",  vim.g.my_statuslines.default, {})
API.nvim_set_option_value("titlestring", vim.g.my_titlestring.default, {})
API.nvim_set_option_value("tabline",     vim.g.my_tabline.default,     {})


vim.opt.backup         = true
vim.opt.exrc           = true -- "enable project-local configuration | vim.opt.exrc |
vim.opt.hidden         = true
vim.opt.magic          = true
vim.opt.number         = true
vim.opt.relativenumber = true
vim.opt.ruler          = true
vim.opt.secure         = true
vim.opt.splitbelow     = false
vim.opt.splitright     = false
vim.opt.wildmenu       = true
vim.opt.wrap           = false
vim.opt.wildmode       = {"longest","list","full"}
vim.opt.wildoptions    = {"fuzzy"}
vim.opt.wildignore     = {"*.o", "*.a", "__pycache__"}
vim.opt.lispwords:append({
  "define-compiler-macro",
  -- fiveam
  "def-suite", "test",
  -- mine
  "λ", "bind-places", "bindm", "defun-memoize", "pipe-arrow",
  "defstruct-with-helpers", "defclass-with-helpers",
})
-- }}}

--[[ backup/swap files {{{ --]]
-- creates swap dir at ~/.mynvim
-- backupdir at ~/.mynvim/$PID/
vim.g.my_nvim_swap_dir           = FN.expand("~/.mynvim/")
FN.mkdir(vim.g.my_nvim_swap_dir, "p", "0700") -- ensure swap dir exists
vim.g.my_nvim_backup_dir_current = Printf("%s/%s", vim.g.my_nvim_swap_dir, FN.getpid())
vim.opt.backupdir                = vim.nvim_backup_swap
vim.opt.directory                = vim.nvim_backup_swap
vim.opt.undodir                  = FN.expand("~/.mynvim/undo_dir")
--}}}
