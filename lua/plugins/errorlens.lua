return {
    {
      "chikko80/error-lens.nvim",
      event = "LspAttach",
      config = function()
        require("error-lens").setup({
          enabled = true,
        })
      end,
    },
  }
  