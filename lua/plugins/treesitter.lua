-- if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- Customize Treesitter

---@type LazySpec
return {
  "nvim-treesitter/nvim-treesitter",
  opts = {
    ensure_installed = {
      "bash",
      "c",
      "cpp",
      "diff",
      "dockerfile",
      "gitcommit",
      "git_config",
      "gitignore",
      "groovy",
      "ini",
      "json",
      "lua",
      "make",
      "markdown",
      "markdown_inline",
      "pem",
      "properties",
      "python",
      "query",
      "requirements",
      "ssh_config",
      "tmux",
      "toml",
      "vim",
      "vimdoc",
      "yaml",
      "xml",
      -- add more arguments for adding more treesitter parsers
    },
  },
}
