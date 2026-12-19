-- Lazy
return {
	"dlyongemallo/diffview-plus.nvim",
	cmd = {
		"DiffviewOpen",
		"DiffviewToggle",
		"DiffviewFileHistory",
		"DiffviewClose",
		"DiffviewDiffFiles",
		"DiffviewMergeFiles",
		"DiffviewDiffDirs",
		"DiffviewRefresh",
	},
	dependencies = {
		"rickhowe/diffchar.vim",
		config = function()
			vim.g.DiffDelPosVisible = 1
			vim.keymap.set("n", "<leader>dv", "<cmd>DiffviewToggle<CR>")

			vim.cmd([[
      nmap <leader>g <Nop>
      nmap <leader>p <Nop>
    ]])

			require("diffview").setup({
				enhanced_diff_hl = true,
				use_icons = true,
				default_args = {
					DiffviewOpen = { "--imply-local" },
					DiffviewToggle = { "--imply-local" },
				},
				keymaps = {
					view = {
						["q"] = "<Cmd>DiffviewClose<CR>",
					},
				},
				view = {
					["q"] = "<Cmd>DiffviewClose<CR>",
					-- default = { layout = "diff2_horizontal" },
					merge_tool = {
						-- layout = ""diff1_plain"|"diff3_horizontal"|"diff3_vertical"|"diff3_mixed"|"diff4_mixed"",
						layout = "diff3_mixed",
					},
					cycle_layouts = {
						default = { "diff2_horizontal", "diff1_inline" },
					},

					default = { layout = "diff1_inline" },
					inline = { style = "overleaf" },
				},
				file_panel = {
					listing_style = "tree",
					win_config = { position = "left", width = 35 },
				},
				hooks = {},
			})
		end,
	},
}
