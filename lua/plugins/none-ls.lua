return {
	{
		"jay-babu/mason-null-ls.nvim",
		dependencies = {
			"mason-org/mason.nvim",
			"nvimtools/none-ls.nvim",
		},
		config = function()
			require("mason-null-ls").setup({
				ensure_installed = {
					"stylua", -- Lua formatter
					"rubocop", -- Ruby linter & formatter
					"prettier", -- JS/HTML/CSS formatter
				},
				automatic_installation = true,
			})
		end,
	},
	{
		"nvimtools/none-ls.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			local null_ls = require("null-ls")

			null_ls.setup({
				sources = {
					-- Lua
					null_ls.builtins.formatting.stylua,

					-- Ruby
					null_ls.builtins.formatting.rubocop,
					null_ls.builtins.diagnostics.rubocop,

					-- JS / HTML / CSS
					null_ls.builtins.formatting.prettier,
				},
			})

			-- Format on save
			vim.api.nvim_create_autocmd("BufWritePre", {
				callback = function()
					vim.lsp.buf.format({ async = false })
				end,
			})

			-- Manual format keybind
			vim.keymap.set({ "n", "v" }, "<leader>f", vim.lsp.buf.format, { desc = "Format file" })
		end,
	},
}
