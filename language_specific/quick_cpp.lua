

vim.g.quick_cpp_leader_mappings = {
  n = {
    -- A  = { group = "buffer specific" },
    Sq = { desc="run", cmd="%:p" },
  },
}
-- nnoremap <buffer> <leader>Sq :!%:p<esc>

KeyMapSetter2(vim.g.quick_cpp_leader_mappings, "<leader>", true, true)
