return {
	"https://forge.barrettruth.com/barrettruth/canola.nvim",
	branch = "canola",

	lazy = false,

	keys = {
		{ "-", "<cmd>Canola<cr>" },
	},

	dependencies = {
		{
			"https://forge.barrettruth.com/barrettruth/canola-collection",
			lazy = false,
		},
	},

	init = function()
		vim.g.canola_trash = {}

		vim.g.canola_git = {
			show = {
				untracked = true,
				ignored = false,
			},
			format = "compact",
		}

		local columns = {
			"git_status",
			"icon",
		}

		local detail = false

		vim.g.canola = {
			adapters = {
				["canola-trash://"] = "trash",
			},

			columns = columns,

			keymaps = {
				["<C-s>"] = false,
				["<C-h>"] = false,
				["<C-t>"] = false,
				["<C-l>"] = false,
				["g~"] = false,
				["gy"] = false,
				["q"] = false,

				["gd"] = {
					desc = "Toggle file detail view",
					callback = function()
						detail = not detail

						if detail then
							require("canola").set_columns(
								vim.list_extend(vim.deepcopy(columns), { "permissions", "size", "mtime" })
							)
						else
							require("canola").set_columns(columns)
						end
					end,
				},

				["g?"] = "actions.show_help",
				["<Tab>"] = "actions.select",
				["<CR>"] = "actions.select",
				["<C-p>"] = "actions.preview",
				["<C-c>"] = "actions.close",
				["<C-g>"] = "actions.refresh",
				["-"] = "actions.parent",
				["_"] = "actions.open_cwd",
				["`"] = "actions.cd",
				["gs"] = "actions.change_sort",
				["gx"] = "actions.open_external",
				["g."] = "actions.toggle_hidden",
				["g\\"] = "<cmd>edit canola-trash:///<cr>",
			},
		}
	end,
}
