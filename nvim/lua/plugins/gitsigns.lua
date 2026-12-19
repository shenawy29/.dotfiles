return {
	"lewis6991/gitsigns.nvim",
	lazy = true,
	event = { "BufReadPre", "BufNewFile" },
	config = true,
	opts = {
		on_attach = function(bufnr)
			local gitsigns = require("gitsigns")

			local function map(mode, l, r, opts)
				opts = opts or {}
				opts.buffer = bufnr
				vim.keymap.set(mode, l, r, opts)
			end

			-- Navigation
			local nav_opts = {
				target = "all",
				wrap = true,
				foldopen = true,
				navigation_message = true,
				greedy = true,
				count = 1,
			}

			map("n", "]h", function()
				if vim.wo.diff then
					vim.cmd.normal({ "]c", bang = true })
				else
					gitsigns.nav_hunk("next", nav_opts)
				end
			end)

			map("n", "[h", function()
				if vim.wo.diff then
					vim.cmd.normal({ "[c", bang = true })
				else
					gitsigns.nav_hunk("prev", nav_opts)
				end
			end)

			-- Actions
			map("n", "<leader>hs", gitsigns.stage_hunk)
			map("n", "<leader>hr", gitsigns.reset_hunk)

			map("v", "<leader>hs", function()
				gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
			end)

			map("v", "<leader>hr", function()
				gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
			end)

			map("n", "<leader>hS", gitsigns.stage_buffer)
			map("n", "<leader>hR", gitsigns.reset_buffer)
			map("n", "<leader>hp", gitsigns.preview_hunk)
			map("n", "<leader>hi", gitsigns.preview_hunk_inline)

			map("n", "<leader>hb", function()
				gitsigns.blame_line({
					full = true,
					ignore_whitespace = false,
					win_config = { border = "rounded" },
				})
			end)

			map("n", "<leader>hd", gitsigns.diffthis)

			map("n", "<leader>hD", function()
				gitsigns.diffthis("~")
			end)

			map("n", "<leader>hQ", function()
				gitsigns.setqflist("all")
			end)
			map("n", "<leader>hq", gitsigns.setqflist)

			map("n", "<leader>hB", gitsigns.toggle_current_line_blame)
			map("n", "<leader>hw", gitsigns.toggle_word_diff)

			map({ "o", "x" }, "ih", gitsigns.select_hunk)
		end,

		sign_priority = 0,

		current_line_blame_opts = {
			virt_text = true,
			virt_text_pos = "eol",
			delay = 500,
			ignore_whitespace = false,
		},

		preview_config = {
			border = "rounded",
			style = "minimal",
			relative = "cursor",
			row = 0,
			col = 1,
		},

		current_line_blame_formatter = "<author>, <author_time:%Y-%m-%d> - <summary>",

		-- current_line_blame_formatter = function(blame_info)
		-- 	local date = os.date("!%Y-%m-%d", blame_info.author_time)
		-- 	return string.format("  %s, %s — %s", blame_info.author, date, blame_info.summary)
		-- end,
	},
	-- config = function(_, opts)
	-- 	require("gitsigns").setup(opts)
	--
	-- end,
}
