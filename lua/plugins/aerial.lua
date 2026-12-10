return {
  "stevearc/aerial.nvim",
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    local aerial = require("aerial")

    aerial.setup({
      on_attach = function(bufnr)
        vim.keymap.set("n", "{a", "<cmd>AerialPrev<CR>", { buffer = bufnr })
        vim.keymap.set("n", "}a", "<cmd>AerialNext<CR>", { buffer = bufnr })
      end,
    })
  end,
}

