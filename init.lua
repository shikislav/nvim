-- ~/.config/nvim/init.lua

-- Faster Lua module loading
vim.loader.enable()

-- Load core config (options, keymaps, etc.)
require("config")

-- Hook: update tree-sitter parsers when nvim-treesitter is updated
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == "nvim-treesitter" and kind == "update" then
			if not ev.data.active then
				vim.cmd.packadd("nvim-treesitter")
			end
			vim.cmd("TSUpdate")
		end
	end,
})

-- Auto-update plugins on first buffer open (non-blocking)
-- :lua vim.pack.update(nil, { force = true })
