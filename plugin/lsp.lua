vim.pack.add({
	-- Core LSP
	"https://github.com/neovim/nvim-lspconfig",

	"https://github.com/saghen/blink.cmp",

	-- Mason tools
	"https://github.com/williamboman/mason.nvim",
	"https://github.com/williamboman/mason-lspconfig.nvim",
	"https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
})

-- Mason setup
require("mason").setup()

require("mason-lspconfig").setup({
	automatic_installation = true,
})

require("mason-tool-installer").setup({
	ensure_installed = { "stylua", "ruff", "ty" },
})

require("blink.cmp").setup()

-- Servers configuration
local servers = {
	bashls = true,
	ruff = true,
	lua_ls = true,
	svelte = true,
}

-- Configure each server using vim.lsp.config
for name, config in pairs(servers) do
	if config == true then
		config = {}
	end

	config = vim.tbl_deep_extend("force", {}, {
		capabilities = require("blink.cmp").get_lsp_capabilities(vim.lsp.protocol.make_client_capabilities()),
	}, config)

	vim.lsp.config(name, config)
end

-- LSP Keymaps
vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local bufnr = args.buf

		vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = bufnr, desc = "Go to definition" })
		vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = bufnr, desc = "References" })
		vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { buffer = bufnr, desc = "Go to declaration" })
		vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = bufnr, desc = "Hover" })
		vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, { buffer = bufnr, desc = "Rename" })
		vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = bufnr, desc = "Code action" })
		vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { buffer = bufnr, desc = "Show diagnostics" })

		-- Built-in completion trigger (Ctrl+X Ctrl+O)
		vim.keymap.set("i", "<C-x><C-o>", function()
			vim.lsp.buf.complete()
		end, { buffer = bufnr, desc = "Trigger completion" })
	end,
})

-- Auto format on save with vim.lsp.buf.format
vim.api.nvim_create_autocmd("BufWritePre", {
	callback = function(args)
		vim.lsp.buf.format({
			bufnr = args.buf,
			timeout_ms = 3000,
		})
	end,
})

-- Built-in comment operator: gc + motion (e.g., gc$ to comment to end of line)
-- gcU = uncomment current line
