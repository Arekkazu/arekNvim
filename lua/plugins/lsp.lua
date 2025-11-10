return {
	{
		"williamboman/mason.nvim",
		lazy = false,
		config = function()
			require("mason").setup({
				ui = {
					icons = {
						package_installed = "✓",
						package_pending = "➜",
						package_uninstalled = "✗",
					},
				},
			})
		end,
	},
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = { "neovim/nvim-lspconfig" },
		config = function()
			-- Lista de servidores a instalar
			local ensure_installed = {
				--HTML
				"html",
				--CSS
				"cssls",
				--LUA LSP
				"lua_ls",
				--JAVSCRIPT / TYPESCRIPT LSP -- FRONT VUE LSP
				"ts_ls",
				"vuels",
				-- C/C++ LSP
				"clangd",
				--python LSP
				"pylsp",
				--RUST LSP :D
				"rust_analyzer",
				--EMMET
				"emmet_ls",
				"bashls",
				"prismals",
			}

			require("mason-lspconfig").setup({
				ensure_installed = ensure_installed,
				handlers = {
					function(server_name)
						-- Configurar cada servidor usando la nueva API nativa
						require("plugins.lsp.servers")[server_name]()
					end,
				},
			})
		end,
	},
	{
		"neovim/nvim-lspconfig",
		config = function()
			-- Keymaps globales para LSP
			vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Show documentation" })
			vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
			vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action" })
		end,
	},


	--RUST
	{
  'mrcjkb/rustaceanvim',
  version = '^6', -- Recommended
  lazy = false, -- This plugin is already lazy
}
}
