vim.pack.add({
	"https://github.com/folke/zen-mode.nvim",
})

require("zen-mode").setup({
	window = {
		backdrop = 0.95,
		width = 180,
		height = 65,
	},
})

vim.keymap.set("n", "<leader>z", function()
	require("zen-mode").toggle()
end, { desc = "Toggle Zen Mode" })
