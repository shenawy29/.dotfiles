return {
	"nickjvandyke/opencode.nvim",
	version = "*", -- Latest stable release
	keys = {
		{ "<leader>oq", mode = { "n", "x" }, desc = "Ask opencode…" },
		{ "<leader>os", mode = { "n", "x" }, desc = "Execute opencode action…" },
		{ "<leader>ot", mode = { "n", "x" }, desc = "Toggle opencode" },
		{ "go", mode = { "n", "x" }, desc = "Add range to opencode" },
		{ "goo", mode = { "n" }, desc = "Add line to opencode" },
		{ "<C-u>", mode = { "n" }, desc = "Scroll opencode up" },
		{ "<C-d>", mode = { "n" }, desc = "Scroll opencode down" },
	},
	dependencies = {
		{
			-- `snacks.nvim` integration is recommended, but optional
			---@module "snacks" <- Loads `snacks.nvim` types for configuration intellisense
			"folke/snacks.nvim",
			optional = true,
			opts = {
				input = {}, -- Enhances `ask()`
				picker = { -- Enhances `select()`
					actions = {
						opencode_send = function(...)
							return require("opencode").snacks_picker_send(...)
						end,
					},
					win = {
						input = {
							keys = {
								["<a-a>"] = { "opencode_send", mode = { "n", "i" } },
							},
						},
					},
				},
			},
		},
	},
	config = function()
		---@type opencode.Opts
		vim.g.opencode_opts = {
			-- Your configuration, if any; goto definition on the type or field for details
		}

		vim.o.autoread = true -- Required for `opts.events.reload`

		-- Recommended/example keymaps
		vim.keymap.set({ "n", "x" }, "<leader>oq", function()
			require("opencode").ask("@this: ")
		end, { desc = "Ask opencode…" })
		vim.keymap.set({ "n", "x" }, "<leader>os", function()
			require("opencode").select()
		end, { desc = "Execute opencode action…" })
		vim.keymap.set({ "n", "x" }, "<leader>ot", function()
			require("opencode").toggle()
		end, { desc = "Toggle opencode" })

		vim.keymap.set({ "n", "x" }, "go", function()
			return require("opencode").operator("@this ")
		end, { desc = "Add range to opencode", expr = true })
		vim.keymap.set("n", "goo", function()
			return require("opencode").operator("@this ") .. "_"
		end, { desc = "Add line to opencode", expr = true })

		-- Buffer-local scroll keymaps, applied only to opencode's buffer(s).
		-- No filetype exists for opencode buffers, so match on the buffer name/path instead.
		vim.api.nvim_create_autocmd("BufWinEnter", {
			pattern = "*opencode*",
			callback = function(args)
				vim.keymap.set({ "n", "t" }, "<C-u>", function()
					require("opencode").command("session.half.page.up")
				end, { buffer = args.buf, desc = "Scroll opencode up" })
				vim.keymap.set({ "n", "t" }, "<C-d>", function()
					require("opencode").command("session.half.page.down")
				end, { buffer = args.buf, desc = "Scroll opencode down" })
			end,
		})
	end,
}
