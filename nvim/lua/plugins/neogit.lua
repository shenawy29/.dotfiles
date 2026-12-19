return {
	"NeogitOrg/neogit",
	lazy = true,
	dependencies = {
		"dlyongemallo/diffview-plus.nvim",
		"m00qek/baleia.nvim",
		"folke/snacks.nvim",
	},
	cmd = "Neogit",
	keys = {
		{ "<leader>lg", "<cmd>Neogit<CR>", desc = "Show Neogit UI" },
	},

	config = function()
		local neogit = require("neogit")

		neogit.setup({
			treesitter_diff_highlight = true,
			word_diff_highlight = true,
			process_spinner = true,
			-- kind = "floating",

			integrations = {
				diffview = true,
				snacks = true,
			},

			graph_style = "kitty",
		})
	end,
}
