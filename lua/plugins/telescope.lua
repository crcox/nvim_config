return {
  "nvim-telescope/telescope.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  config = function()
    local telescope = require("telescope")
    local builtin = require("telescope.builtin")
    local actions = require("telescope.actions")

    telescope.setup({
      defaults = {
        mappings = {
          i = {
            ["<C-q>"] = actions.send_to_qflist + actions.open_qflist,
          },
          n = {
            ["<C-q>"] = actions.send_to_qflist + actions.open_qflist,
          },
        },
      },
    })

    telescope.load_extension("aerial")

    vim.keymap.set("n", "<leader>ff", function()
      builtin.find_files()
    end, {desc = "Find files"})

    vim.keymap.set("n", "<leader>fb", function()
      builtin.buffers()
    end, {desc = "Find buffers"})

    vim.keymap.set("n", "<leader>fg", function()
      builtin.live_grep()
    end, {desc = "Find patterns via live grep"})

    vim.keymap.set("n", "<leader>fa", function()
      telescope.extensions.aerial.aerial()
    end, {desc = "Find symbol via aerial"})
  end,
}
