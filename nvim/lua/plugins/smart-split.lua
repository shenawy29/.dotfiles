return {
	"smart-splits-nvim/smart-splits.nvim",
	version = "^3.0.0",
	lazy = false,
	dependencies = {
		{ "smart-splits-nvim/backend-wezterm" },
	},
	opts = {
		mux = { backend = "smart-splits-backend-wezterm" },
	},
	config = function(_, opts)
		local ss = require("smart-splits")
		ss.setup(opts)

		-- ALT + hjkl: move between splits
		vim.keymap.set({ "n", "t" }, "<C-h>", ss.move_cursor_left)
		vim.keymap.set({ "n", "t" }, "<C-j>", ss.move_cursor_down)
		vim.keymap.set({ "n", "t" }, "<C-k>", ss.move_cursor_up)
		vim.keymap.set({ "n", "t" }, "<C-l>", ss.move_cursor_right)

		-- SUPER + hjkl: resize splits
		vim.keymap.set({ "n", "t" }, "<D-h>", ss.resize_left)
		vim.keymap.set({ "n", "t" }, "<D-j>", ss.resize_down)
		vim.keymap.set({ "n", "t" }, "<D-k>", ss.resize_up)
		vim.keymap.set({ "n", "t" }, "<D-l>", ss.resize_right)
	end,
}
