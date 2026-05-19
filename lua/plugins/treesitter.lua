return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").setup({
      ensure_installed = { "c", "cpp", "python", "ruby", "lua", "vim", "vimdoc", "javascript", "html" },
    })
  end,
}

