
-- function CPPComments()
--     set
-- endfu
-- 
-- function ToggleCPPComments()
--     " Prevents error when `b:cpp_commented_out` hasn't been set.
--     let l:val=get(b:, "cpp_commented_out")
--     if l:val
--         setlocal
--         let b:fold
--     else
--     endif
--     let b:cpp_commented_out=!l:val
-- endfu
-- let b:cpp_commented_out=0

vim.g.cpp_keymap_leader = {
  n =  {
    x   =  { desc='make run',         cmd='!"$HOME/bin/make_run_cpp.sh" %',      },
    X   =  { desc='make run (args)',  default=':!"$HOME/bin/make_run_cpp.sh" %', },
    xv  =  { desc='make run (auto)',  cmd=':!"$HOME/bin/make_run_cpp.sh" <esc>', },
    cF  =  { desc='clang format',     cmd='%!clang-format',                      },
    -- ["cT"]  =  { false, 'ToggleComments', ':call ToggleCPPComments()<CR>',        },
    },
    v = {
      cF  =  { desc='clang format',     cmd='%!clang-format', },
    },
}

KeyMapSetter2(vim.g.cpp_keymap_leader, "<leader>", true, true)

vim.bo.tabstop=2
vim.bo.shiftwidth=2
vim.bo.softtabstop=4
vim.bo.expandtab=true
vim.bo.keywordprg="cppman"


