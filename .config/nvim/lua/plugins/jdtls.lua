return {
  {
    "mfussenegger/nvim-jdtls",
    opts = function(_, opts)
      local java = vim.fn.expand("~/.sdkman/candidates/java/25.0.5.0+9-amzn/bin/java")
      assert(vim.fn.executable(java) == 1, "Java 25 not found: " .. java)
      vim.list_extend(opts.cmd, { "--java-executable", java })
    end,
  },
}
