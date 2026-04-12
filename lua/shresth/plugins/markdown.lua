return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons",
    },
    ft = { "markdown" },
    opts = {
      heading = {
        -- render headings with distinct signs and highlights
        enabled = true,
        sign = true,
        icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
      },
      code = {
        -- render code blocks with a background
        enabled = true,
        sign = false,
        style = "full",
        border = "thin",
      },
      bullet = {
        -- replace list bullets with nicer icons
        enabled = true,
        icons = { "●", "○", "◆", "◇" },
      },
      checkbox = {
        -- render [ ] and [x] as actual checkboxes
        enabled = true,
        unchecked = { icon = "󰄱 " },
        checked = { icon = "󰱒 " },
      },
      -- toggle with :RenderMarkdown toggle
    },
    keys = {
      { "<leader>mt", "<cmd>RenderMarkdown toggle<CR>", desc = "Toggle markdown render" },
    },
  },
}
