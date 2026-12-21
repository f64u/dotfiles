return {
  "HiPhish/rainbow-delimiters.nvim",
  event = { "BufReadPost", "BufNewFile" },

  -- Where this differs from the plugin's defaults. Strategies by module name:
  -- a `require` here would load the plugin at startup.
  init = function()
    vim.g.rainbow_delimiters = {
      strategy = { vim = "rainbow-delimiters.strategy.local" },
      query = { lua = "rainbow-blocks" },
    }
  end,
}
