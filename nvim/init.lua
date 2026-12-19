require("config.lazy")

vim.lsp.enable({
	"mdx_analyzer",
	"svelte",
	"astro",
	"basedpyright",
	"bashls",
	"buf_ls",
	"clangd",
	"neocmake",
	"dartls",
	"dockerls",
	"yamlls",
	"docker_compose_language_service",
	"gopls",
	"jdtls",
	"lua_ls",
	"tailwindcss",
	"marksman",
	"ocamllsp",
	"roslyn",
	"nixd",
	"sqls",
	"vtsls",
	-- "tsc",
	"zls",
	"tinymist",
	-- "elixirls",
	"expert",
	"texlab",
})

require("langmapper").automapping({ buffer = false })
