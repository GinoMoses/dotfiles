return {
    -- colorscheme
    { 
        'Mofiqul/dracula.nvim',
        opts = {
            transparent_bg = true,
            colors = {
                bg        = '#121811',
                fg        = '#cacecd',
                selection = '#26301f',
                comment   = '#6b7370',
                pink      = '#8fb573', -- keywords
                purple    = '#a7b99a', -- constants, numbers
                green     = '#b5d19a', -- functions
                cyan      = '#7fb3a5', -- types
                yellow    = '#d1c28a', -- strings
            }
        },
    },

    -- markdown syntax highlighting
    {
      'MeanderingProgrammer/render-markdown.nvim',
      dependencies = { 'nvim-treesitter/nvim-treesitter' },
      ft = { 'markdown' },
        opts = {},
    },

    -- Telescope
  {
    'nvim-telescope/telescope.nvim',
    dependencies = { 'nvim-lua/plenary.nvim' },
  },

  -- Treesitter
  {
    'nvim-treesitter/nvim-treesitter',
    branch = main,
    lazy = false,
    build = ':TSUpdate',
  },

  -- Utilities
  { 'nvim-tree/nvim-web-devicons' },
  { 'theprimeagen/harpoon' },
  { 'mbbill/undotree' },
  { 'tpope/vim-fugitive' },
  { 'lambdalisue/suda.vim' },
  { 'vyfor/cord.nvim' },
  {
    "folke/lazydev.nvim",
    ft = "lua", -- only load on lua files
    opts = {
      library = {
        -- See the configuration section for more details
        -- Load luvit types when the `vim.uv` word is found
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
  },
  -- LSP (lsp-zero)
  -- {
    -- 'VonHeikemen/lsp-zero.nvim',
    -- branch = 'v3.x',
    -- dependencies = {
      -- { 'williamboman/mason.nvim' },
      -- { 'williamboman/mason-lspconfig.nvim' },
      -- { 'neovim/nvim-lspconfig' },
      -- { 'hrsh7th/nvim-cmp' },
      -- { 'hrsh7th/cmp-nvim-lsp' },
      -- { 'L3MON4D3/LuaSnip' },
    -- },
  -- },

    {
        'neovim/nvim-lspconfig',
        dependencies = {
            { 'mason-org/mason.nvim', opts = {} },
            {
                "mason-org/mason-lspconfig.nvim",
                opts = {
                    ensure_installed = {'lua_ls', 'rust_analyzer', 'clangd', 'pyright', 'eslint', 'ts_ls' }
                },

            },
        },
    },
    {
        'hrsh7th/nvim-cmp',
        dependencies = { 'hrsh7th/cmp-nvim-lsp' }
    },

  -- Autopairs
  { 'windwp/nvim-autopairs', event = 'InsertEnter', opts = {} },

  -- Copilot
  { 'github/copilot.vim' },

  -- Aerial (symbol outline panel)
  {
    'stevearc/aerial.nvim',
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    config = function()
      require('aerial').setup({
        placement          = 'right',
        width              = 35,
        backends           = { 'lsp', 'treesitter', 'markdown', 'man' },
        open_automatic     = true,
        focus_on_jump      = false,
        layout             = { default_direction = 'right', placement = 'edge' },
        highlight_on_hover = true,
        autoscroll         = true,
      })
    end,
  },
}
