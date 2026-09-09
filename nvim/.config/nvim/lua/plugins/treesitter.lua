return {

      "nvim-treesitter/nvim-treesitter",
      version = "0.9.3",  -- the last supported version
      build = ":TSUpdate",
      opts = {
        ensure_installed = { "c", "lua", "vim", "vimdoc", "query" },
        highlight = { enable = true },
      },
      config = function(_, opts)
        require("nvim-treesitter.configs").setup(opts)
      end,
    }
