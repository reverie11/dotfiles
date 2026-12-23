return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        explorer = {
          hidden = true, -- show dotfiles
          ignored = true, -- show files/folders listed in .gitignore
        },
      },
      actions = {
        cwd_up = function(p)
          p:set_cwd(vim.fs.dirname(p:cwd()))
          p:find()
        end,

        cwd_down = function(p)
          local path = Snacks.picker.util.path(p:current())
          local cwd = p:cwd():gsub("/$", "")
          if not path or path:sub(1, #cwd + 1) ~= cwd .. "/" then
            return
          end
          local next = path:sub(#cwd + 2):match("^([^/]+)/")
          if next then
            p:set_cwd(cwd .. "/" .. next)
            p:find()
          end
        end,
      },
      win = {
        input = {
          keys = {
            ["<a-k>"] = { "cwd_up", mode = { "n", "i" } },
            ["<a-j>"] = { "cwd_down", mode = { "n", "i" } },
          },
        },
      },
    },
  },
}
