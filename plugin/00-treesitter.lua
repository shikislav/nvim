vim.pack.add({
	"https://github.com/nvim-treesitter/nvim-treesitter",
	"https://github.com/nvim-treesitter/nvim-treesitter-context",
})

-- Auto-start treesitter highlighting for all filetypes with a parser
vim.api.nvim_create_autocmd("FileType", {
	callback = function()
		pcall(vim.treesitter.start)
	end,
})

-- Ensure these parsers are installed.
vim.api.nvim_create_autocmd("VimEnter", {
	once = true,
	callback = function()
		local wanted =
			{ "lua", "vim", "vimdoc", "query", "javascript", "typescript", "python", "svelte", "html", "css" }
		local installed = require("nvim-treesitter.config").get_installed("parsers")
		local to_install = vim.tbl_filter(function(lang)
			return not vim.tbl_contains(installed, lang)
		end, wanted)
		if #to_install > 0 then
			vim.cmd("TSInstall " .. table.concat(to_install, " "))
		end
	end,
})
