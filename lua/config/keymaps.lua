-- Leader key
vim.g.mapleader = " "

-- ===============================
-- 🤖 CodeCompanion Keymaps
-- ===============================

-- Open AI chat
vim.keymap.set("n", "<leader>ac", "<cmd>CodeCompanionChat<CR>", {
  desc = "AI Chat",
})

-- Inline edit / refactor (VISUAL MODE)
vim.keymap.set("v", "<leader>ae", "<cmd>CodeCompanion<CR>", {
  desc = "AI Edit / Refactor",
})

-- AI actions menu
vim.keymap.set("n", "<leader>aa", "<cmd>CodeCompanionActions<CR>", {
  desc = "AI Actions",
})
