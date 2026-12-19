return {
	"kylechui/nvim-surround",
	lazy = true,
	event = "VeryLazy",
	version = "*",
	config = function()
		require("nvim-surround").setup({
			surrounds = {
				["g"] = {
					find = "[%w_%.]+%b<>",
					delete = "^([%w_%.]+<)().-(>)()$",
				},
			},
		})
	end,
}
