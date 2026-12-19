return {
	"catgoose/nvim-colorizer.lua",
	lazy = true,
	ft = { "html", "svelte", "jsx", "tsx" },
	config = function()
		require("colorizer").setup({
			filetypes = { "html", "svelte", "jsx", "tsx" },
			user_default_options = {
				RGB = true,
				RRGGBB = true,
				names = false,
				RRGGBBAA = true,
				AARRGGBB = false,
				rgb_fn = true,
				hsl_fn = true,
				css = false,
				css_fn = false,

				mode = "background",

				tailwind = true,

				sass = { enable = false, parsers = { "css" } },
				virtualtext = "■",

				always_update = false,
			},

			buftypes = {},
		})
	end,
}
