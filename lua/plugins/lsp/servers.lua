-- lua/plugins/lsp/servers.lua
local M = {}

-- Capabilities comunes para todos los servidores
local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- Configuración específica para cada servidor
M.lua_ls = function()
	vim.lsp.config.lua_ls = {
		capabilities = capabilities,
		settings = {
			Lua = {
				completion = {
					callSnippet = "Replace",
				},
				diagnostics = {
					globals = { "vim" },
				},
				workspace = {
					library = {
						[vim.fn.expand("$VIMRUNTIME/lua")] = true,
						[vim.fn.expand("$VIMRUNTIME/lua/vim/lsp")] = true,
					},
				},
			},
		},
	}
end

M.html = function()
	vim.lsp.config.html = {
		capabilities = capabilities,
	}
end

M.cssls = function()
	vim.lsp.config.cssls = {
		capabilities = capabilities,
	}
end

M.ts_ls = function()
	vim.lsp.config.ts_ls = {
		capabilities = capabilities,
	}
end

M.vuels = function()
	vim.lsp.config.vuels = {
		capabilities = capabilities,
	}
end

M.clangd = function()
	vim.lsp.config.clangd = {
		capabilities = capabilities,
		cmd = { "clangd", "--background-index" },
	}
end

M.pylsp = function()
	vim.lsp.config.pylsp = {
		capabilities = capabilities,
	}
end

M.rust_analyzer = function()
	vim.lsp.config.rust_analyzer = {
		capabilities = capabilities,
		settings = {
			["rust-analyzer"] = {
				checkOnSave = {
					command = "clippy",
				},
			},
		},
	}
end

M.emmet_ls = function()
	vim.lsp.config.emmet_ls = {
		capabilities = capabilities,
		filetypes = { "html", "css", "javascript", "typescript", "vue" },
	}
end

M.bashls = function()
	vim.lsp.config.bashls = {
		capabilities = capabilities,
	}
end

M.prismals = function()
	vim.lsp.config.prismals = {
		capabilities = capabilities,
	}
end

-- Función fallback para servidores no configurados específicamente
function M[server_name]()
	if not vim.lsp.config[server_name] then
		vim.lsp.config[server_name] = {
			capabilities = capabilities,
		}
	end
end

return M
