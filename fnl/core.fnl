(local {: autoload} (require :nfnl.module))
(local core (autoload :nfnl.core))

(import-macros { : register-binding : register-binding-multiple } :macros)
(local mod {})

(register-binding-multiple {} {
  "" {
      :<C-S-F>  [:autoformat             [:cmd :Autoformat]        {}]
      :<C-l>    [:redraw_checktime       [:cmd "mode | checktime"] {:silent true}]
      :+        [:end_of_line            :g_                       {:remap true}]
      ","       [:<leader>               :<leader>                 {:remap true}]
      ",;"      [:prev_motion_backwards  ","                       {}]
      :<enter>  [:prev_motion_backwards  ","                       {}]
      :x        [:<delete>_character     "\"xx"                    {}]
  }
  :c {
      :<C-S-k>    [""  :<C-c>D<C-c>  {}]
  }
  :i {
      :<C-S-b>    [:backward_whole_word           :<C-o>B       {}]
      :<C-S-f>    [:forward_whole_word            :<C-o>W       {}]
      :<C-S-g>    [:new_undo_point                :<C-g>u       {}]
      :<C-S-k>    [:delete_to_end_of_line         :<C-g>u<C-o>D {}]
      :<C-S-t>    [:remove_indent                 :<C-d>        {}]
      :<C-S-u>a   [:new_undo_point                :<C-g>u       {}]
      :<C-S-u>r   [:redo                          :<C-o><C-r>   {}]
      :<C-S-u>u   [:undo                          :<C-o>u       {}]
      :<C-u>      [:<del>_chars_before_cursor     :<C-g>u<C-u>  {}]
      :jk         [:exit_insert                   :<ESC>        {}]
    ; :<C-5>      { :desc "" }
  }
  :n {
      "`"         [:fold                "@=(foldlevel('.')?'za':\"<Space>\")<CR>" {}]
      :/          [:search_vmagic       "/\\v\\c"                                 {}]
      :<C-S-E>    [:end_of_prev_word    :ge                                       {}]
      :<C-S-Tab>  [:previous_tab        [:vim_command :tabprevious]               {}]
      :<C-S-g>    [:!>float_term        [:vim_command "FloatermToggle"]           {}]
      :<C-S-n>    [:!>outline           [:vim_command :Outline]                   {}]
      :<C-S-s>    [:sub>_+char_+vmagic  ":%s/\\v"                                 {}]
      :<C-Tab>    [:next_tab            [:vim_command :tabnext]                   {}]
      :<C-n>      [:!>FileExplorer      [:vim_command :NvimTreeToggle]            {}]
      :<C-s>      [:substitute_i        ":%s/\\v\\c"                              {}]
      :<C-w>n     [:buf>new_right       :new<ESC><C-w>L                           {}]
      :<esc>      [:clear               [:cmd :nohlsearch]                        {}]
      :<C-esc>    [:clear-all           :<C-l>                                    {:silent true}]
      :?          [:se>_+back_+vmag     "?\\v\\c"                                 {}]
      :ZC         [:del>buffer          [:vim_command :bd]                        {}]
      :ZG         [:write_quit_all      [:vim_command :wqall]                     {}]
      :ZQ         [:!>quit_all          [:vim_command :q!]                        {}]
      :gne        [:next_func_end       [:vim_command :GotoNextFunctionEnd]       {}]
      :|          [:se>nomagic          "/\\V\\c"                                 {}]
  }
  :t {
    :<C-S-g>    [:<!>Float_Term   "<C-w>:FloatermToggle<ESC>" {:remap true}]
    :<C-w>      [:normal_mode     "<C-\\><C-n>"               {:remap true}]
  }
  :v {
      :<C-S-s>  [:sub_+vmagic     ":s/\\%V\\v"    {}]
      :<C-s>    [:sub_+i_+vmagic  ":s/\\%V\\v\\c" {}]
      "`"       [:toggle_fold     :zf             {}]
  }
  [:n :v] {
      "]("        ["previous (" [:vim_function "search('(', 'Wsz')"]  {}]
      "])"        ["previous )" [:vim_function "search(')', 'Wsz')"]  {}]
      "[("        ["next ("     [:vim_function "search('(', 'bWsz')"] {}]
      "[)"        ["next )"     [:vim_function "search(')', 'bWsz')"] {}]
  }
  [:x :n] {
      :ga         ["easy align"  "<Plug>(EasyAlign)" {}]
  }
  [:c :i] {
      :<C-a>      [:start_of_line         :<home>     {}]
      :<C-b>      [:backward_char         :<left>     {}]
      :<C-e>      [:end_of_line           :<end>      {}]
      :<C-f>      [:forward_char          :<right>    {}]
      :<C-w>      [:forward_word          :<S-right>  {}]
      :<C-S-w>    [:backward_word         :<S-left>   {}]
      :<C-BS>     [:<del>_word_backwards  :<C-w>      {}]
  }
  [ :n :v :t :i ] {
      :<C-1>      [:goto_tab_1         [:cmd :tabfirst]                 {}]
      :<C-2>      [:goto_tab_2         [:cmd "tabnext 2"]               {}]
      :<C-3>      [:goto_tab_3         [:cmd "tabnext 3"]               {}]
      :<C-4>      [:goto_tab_4         [:cmd "tabnext 4"]               {}]
      :<C-5>      [:goto_tab_5         [:cmd "tabnext 5"]               {}]
      :<C-6>      [:goto_tab_6         [:cmd "tabnext 6"]               {}]
      :<C-7>      [:goto_tab_7         [:cmd "tabnext 7"]               {}]
      :<C-8>      [:goto_tab_8         [:cmd "tabnext 8"]               {}]
      :<C-9>      [:goto_tab_last      [:cmd :tablast]                  {}]
      :<C-0>      [:goto_last_used_tab [:cmd "exe \"tabn \".g:LastTab"] {}]
      :<C-S-H>    [:left_pane          :<C-w>h {}]
      :<C-S-J>    [:down_pane          :<C-w>j {}]
      :<C-S-K>    [:up_Pane            :<C-w>k {}]
      :<C-S-L>    [:right_pane         :<C-w>l {}]
  }
  [ :n :x :o ] {
      "{"         [:prev_func_start [:cmd_lua "require('nvim-treesitter-textobjects.move').goto_previous_start('@fn_decl.outer', 'textobjects')"] {}]
      "}"         [:next_func_start [:cmd_lua "require('nvim-treesitter-textobjects.move').goto_next_start('@fn_decl.outer', 'textobjects')"]     {}]
  }
})

mod

; (fn mod.read_in_file [file] {{{
;   (var lines {})
;   (each [l (io.lines file) {}]
;     (table.insert lines l))
;   lines)
;
; (fn mod.line_bind [start end lines {}]
;   )
;
; (fn mod.bindit [lines {}]
;   (local size (length lines))
;   (var i 1)
;   (while (<= i size)
;     (local l (. lines i))
;     (when (string.find l "^|.*|$" )
;       (mod.line_bind (+ i 2) size lines))
;     (set i (+ i 1))))
;
; (-> "mappings.md"
;  (mod.read_in_file)
;  (mod.bindit)) }}}
