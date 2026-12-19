local map = vim.keymap.set

local highlight_group = vim.api.nvim_create_augroup("YankHighlight", {
	clear = true,
})

vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.highlight.on_yank()
	end,
	group = highlight_group,
	pattern = "*",
})

map("n", "<leader>\\", "<C-w>v")
map("n", "<leader>-", "<C-w>s")
map("n", "<leader>=", "<C-w>=")

map("n", "<leader>w", function()
	local qf_exists = false
	for _, win in pairs(vim.fn.getwininfo()) do
		if win.quickfix == 1 then
			qf_exists = true
		end
	end
	if qf_exists then
		vim.cmd("cclose")
	else
		vim.cmd("copen")
	end
end, { desc = "Toggle Quickfix List" })

map("n", "]q", function()
	vim.cmd("cnext")
end, { desc = "Next quickfix item" })
map("n", "[q", function()
	vim.cmd("cprev")
end, { desc = "Previous quickfix item" })

map("x", "@", function()
	return ":norm @" .. vim.fn.getcharstr() .. "<cr>"
end, { expr = true })

map("v", "<S-ـ>", ":m '>+1<CR>gv=gv", { silent = true })
map("v", "<S-،>", ":m '<-2<CR>gv=gv", { silent = true })

map("c", "<C-h>", "<Left>")
map("c", "<C-k>", "<Up>")
map("c", "<C-j>", "<Down>")
map("c", "<C-l>", "<Right>")
map("c", "<C-u>", "<S-Left>")
map("c", "<C-d>", "<S-Right>")

map("n", "<C-u>", "<C-u>zz")
map("n", "<C-d>", "<C-d>zz")
map("i", "<C-d>", "<C-d>zz")

map("n", "<leader><leader>", function()
	vim.cmd("w")
end)

map({ "n", "x", "o" }, "<C-Space>", function()
	if vim.treesitter.get_parser(nil, nil, { error = false }) then
		require("vim.treesitter._select").select_parent(vim.v.count1)
	else
		vim.lsp.buf.selection_range(vim.v.count1)
	end
end, { desc = "Select parent treesitter node or outer incremental lsp selections" })

map({ "n", "x", "o" }, "<BS>", function()
	if vim.treesitter.get_parser(nil, nil, { error = false }) then
		require("vim.treesitter._select").select_child(vim.v.count1)
	else
		vim.lsp.buf.selection_range(-vim.v.count1)
	end
end, { desc = "Select child treesitter node or inner incremental lsp selections" })

map({ "n", "v", "o" }, "<S-z>", function()
	vim.cmd("normal %")
end)

map({ "n", "v", "o" }, "<S-h>", "^")
map({ "n", "v", "o" }, "<S-l>", "$")

map({ "n", "v", "o" }, "أ", "^")
-- map({ "n", "v", "o" }, "/", "$")

vim.keymap.del("s", "L")
vim.keymap.del("s", "H")

map("n", "<leader>q", "<C-^>")

local opts = { noremap = true, silent = true }

map("n", "<leader>r", function()
	vim.lsp.buf.rename()
end, opts)

map("n", "<leader>vd", function()
	vim.diagnostic.open_float({ focusable = true })
end, opts)

map("n", "]d", function()
	vim.diagnostic.jump({ count = 1 })
end, opts)

map("n", "[d", function()
	vim.diagnostic.jump({ count = -1 })
end, opts)

map("n", "K", "<cmd>lua vim.lsp.buf.hover()<CR>", opts)

vim.keymap.del("n", "gri")
vim.keymap.del("n", "gra")

vim.keymap.set("n", "k", function()
	return vim.v.count > 0 and "m'" .. vim.v.count .. "k" or "gk"
end, { expr = true })

map("t", "<Esc>", [[<C-\><C-n>]], { silent = true })

vim.keymap.set("n", "j", function()
	return vim.v.count > 0 and "m'" .. vim.v.count .. "j" or "gj"
end, { expr = true })
