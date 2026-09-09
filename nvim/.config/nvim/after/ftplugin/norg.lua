vim.cmd('IBLDisable')
vim.keymap.set("n", "<CR>", "<Plug>(neorg.esupports.hop.hop-link.drop)", { buffer = true })
vim.keymap.set("n", "<M-CR>", "<Plug>(neorg.esupports.hop.hop-link.tab-drop)", { buffer = true })
vim.keymap.set("n", "<leader>x", "<cmd>Neorg toggle-concealer<cr>", { buffer = true })
vim.keymap.set("n", "<leader>t", "<cmd>Neorg toc<cr>", { buffer = true })
vim.opt.list = false
vim.opt.spell = true
vim.opt.wrap = true
vim.opt.softtabstop = 2
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
