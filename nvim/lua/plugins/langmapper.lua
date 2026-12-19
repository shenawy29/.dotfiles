return {
	"Wansmer/langmapper.nvim",
	lazy = false,
	priority = 9999,
	config = function()
		if not vim.g._langmapper_tr_patched then
			local orig_tr = vim.fn.tr
			vim.fn.tr = function(src, from, to)
				if type(src) ~= "string" or type(from) ~= "string" or type(to) ~= "string" then
					return orig_tr(src, from, to)
				end
				if vim.fn.strchars(from) ~= vim.fn.strchars(to) then
					return orig_tr(src, from, to)
				end
				local map = {}
				local n = vim.fn.strchars(from)
				for i = 0, n - 1 do
					map[vim.fn.strcharpart(from, i, 1)] = vim.fn.strcharpart(to, i, 1)
				end
				local out = {}
				local sn = vim.fn.strchars(src)
				for i = 0, sn - 1 do
					local c = vim.fn.strcharpart(src, i, 1)
					out[#out + 1] = map[c] or c
				end
				return table.concat(out)
			end
			vim.g._langmapper_tr_patched = true
		end

		local ar = [[ذضصثقفغعهخحجدشسيبلاتنمكطئءؤرﻻىةوزظ]]
		local en = [[`qwertyuiop[]asdfghjkl;'zxcvbnm,./]]
		require("core.arabic").setup()
		require("langmapper").setup({
			hack_keymap = true,
			disable_hack_modes = { "i" },
			map_all_ctrl = true,
			default_layout = en,
			use_layouts = { "ar" },
			layouts = {
				ar = {
					id = "Arabic (Egypt)",
					layout = ar,
				},
			},
			os = {
				Linux = {
					get_current_layout_id = function()
						local ok, result = pcall(vim.fn.system, "hyprctl devices -j")
						if not ok or vim.v.shell_error ~= 0 then
							return nil
						end
						local ok2, decoded = pcall(vim.json.decode, result)
						if not ok2 or not decoded.keyboards then
							return nil
						end
						for _, kb in ipairs(decoded.keyboards) do
							if kb.main then
								return kb.active_keymap
							end
						end
					end,
				},
			},
		})
	end,
}
