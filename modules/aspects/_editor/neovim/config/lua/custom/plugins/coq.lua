return {
  ft = "coq",
  "whonore/Coqtail",
  dependencies = {
    {
      "tomtomjhj/coq-lsp.nvim",
      opts = {
        lsp = {
          init_options = {
            show_notices_as_diagnostics = true,
          },
          -- autostart = false,
        },
      },
    },
  },
}
