return {
	"nvim-mini/mini.operators",
	event = "VeryLazy",
	version = false,
	config = function()
		require("mini.operators").setup()
	end,
}
