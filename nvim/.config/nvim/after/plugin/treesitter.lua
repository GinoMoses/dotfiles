require('nvim-treesitter').install({
  'c', 'cpp', 'java', 'python', 'lua', 'vim', 'vimdoc', 'query',
  'markdown', 'markdown_inline', 'javascript', 'rust', 'bash', 'json',
})

-- main branch doesn't auto-start highlighting, Neovim does it
vim.api.nvim_create_autocmd('FileType', {
  callback = function(args)
    local lang = vim.treesitter.language.get_lang(args.match)
    if lang then
      pcall(vim.treesitter.start, args.buf, lang)
    end
  end,
})
