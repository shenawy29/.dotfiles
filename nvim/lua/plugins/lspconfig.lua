return {
	"neovim/nvim-lspconfig",
	dependencies = {
		{
			"folke/neoconf.nvim",
			config = function()
				require("neoconf").setup()
			end,
		},

		{
			"cenk1cenk2/schema-companion.nvim",
			dependencies = {
				"nvim-lua/plenary.nvim",
			},
			config = function()
				require("schema-companion").setup({})
			end,
		},
	},

	config = function()
		local capabilities = vim.lsp.protocol.make_client_capabilities()
		capabilities.textDocument.completion.completionItem.snippetSupport = true

		local schema_companion = require("schema-companion")

		vim.lsp.config("neocmake", {
			capabilities = capabilities,
		})

		vim.lsp.config("yamlls", {
			capabilities = capabilities,
		})

		vim.lsp.config("astro", {
			capabilities = capabilities,
			before_init = function(_, config)
				local util = require("lspconfig.util")
				local tsdk = util.get_typescript_server_path(config.root_dir)

				if tsdk == "" and config.root_dir then
					local store = vim.fn.glob(
						config.root_dir .. "/node_modules/.pnpm/typescript@*/node_modules/typescript/lib",
						false,
						true
					)
					tsdk = store[1] or ""
				end

				config.init_options = config.init_options or {}
				config.init_options.typescript = config.init_options.typescript or {}
				config.init_options.typescript.tsdk = tsdk
			end,
		})

		vim.lsp.config(
			"yamlls",
			schema_companion.setup_client(
				schema_companion.adapters.yamlls.setup({
					sources = {
						schema_companion.sources.matchers.backstage.setup({ version = "latest" }),
						schema_companion.sources.matchers.kubernetes.setup({ version = "master" }),
					},
				}),
				{
					capabilities = capabilities,
					flags = { debounce_text_changes = 150 },
					single_file_support = true,
					settings = {
						yaml = {
							trace = { server = "verbose" },
							schemaStore = { enable = false },
							schemaDownload = { enable = false },
							validate = true,
						},
					},
				}
			)
		)
	end,
}
