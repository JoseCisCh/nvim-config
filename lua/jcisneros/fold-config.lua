vim.api.nvim_create_autocmd("FileType", {
  pattern = "*",
  callback = function()
    -- Check if a Treesitter parser is available for this file type
    local ok, parser = pcall(vim.treesitter.get_parser)
    if ok and parser then
      -- 1. Enable native Treesitter folding
      vim.wo.foldmethod = "expr"
      vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"

      -- 2. NEW in 0.12: Native highlighted folds (Syntax coloring inside the fold line)
      vim.wo.foldtext = "v:lua.vim.treesitter.foldtext()"
    else
      -- Fallback to standard indentation folding if no parser exists
      vim.wo.foldmethod = "indent"
    end
  end,
})
