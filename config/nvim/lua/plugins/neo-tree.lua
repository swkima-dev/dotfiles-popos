-- Customize Neo-Tree

---@type LazySpec
return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    filesystem = {
      filtered_items = {
        visible = true, -- show filtered items (dimmed) instead of hiding them
        hide_dotfiles = false, -- show dotfiles such as `.config`
        hide_gitignored = false, -- show files ignored by git (AstroNvim hides these by default)
      },
    },
  },
}
