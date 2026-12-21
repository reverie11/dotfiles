return {
  "folke/snacks.nvim",
  init = function()
    vim.api.nvim_create_autocmd("ColorScheme", {
      callback = function()
        vim.api.nvim_set_hl(0, "SnacksDashboardHeader", { link = "Function" })
        vim.api.nvim_set_hl(0, "SnacksDashboardFooter",  { link = "Comment" })
        vim.api.nvim_set_hl(0, "SnacksDashboardSpecial", { link = "Keyword" })
      end,
    })
  end,
  opts = {
    dashboard = {
      -- your existing dashboard config
    },
  },
}
