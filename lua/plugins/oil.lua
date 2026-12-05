return {
  {
    "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    lazy = false,
    opts = {
      default_file_explorer = true,
      columns = {
        { "icon", directory = "󰉋 ", default_file = "󰈚 " },
        "size",
        "mtime",
      },
      view_options = { show_hidden = true },
    },
    keys = {
      {
        "-",
        function()
          if vim.bo.filetype == "oil" then
            return
          end

          require("oil").open_float(
            nil,
            ---@type oil.OpenOpts
            {
              preview = {
                vertical = true,
              },
              max_width = math.floor(vim.o.columns * 0.8),
              max_height = math.floor(vim.o.lines * 0.8),
            }
          )
        end,
        desc = "親フォルダを oil で開く",
      },
    },
  },
  { "nvim-neo-tree/neo-tree.nvim", enabled = false },
}
