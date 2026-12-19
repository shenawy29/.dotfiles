local M = {}

local QUERY = [[
(
  (await_expression) @n_plus_one_await
    (#has-ancestor? @n_plus_one_await
      "for_statement"
      "for_in_statement"
      "while_statement"
      "do_statement")
)

(
  (call_expression
    function: (member_expression
      property: (property_identifier) @method)
    arguments: (arguments
      (arrow_function
        body: (_) @body))
    (#match? @method "^(map|forEach|flatMap|filter|reduce|some|every|find)$")
    (#match? @body "await")
  ) @array_callback
)
]]

local EXT_TO_LANG = {
	jsx = "javascript",
	ts = "typescript",
	mts = "typescript",
	cts = "typescript",
	tsx = "tsx",
}

local DEFAULT_GLOBS = { "*.js", "*.jsx", "*.ts", "*.tsx", "*.mjs", "*.cjs", "*.mts", "*.cts" }

local CAPTURES = { n_plus_one_await = true, array_callback = true }

local KINDS = {
	n_plus_one_await = "loop",
	array_callback = "callback",
}

local query_cache = {}

local function get_query(lang)
	if not query_cache[lang] then
		local ok, q = pcall(vim.treesitter.query.parse, lang, QUERY)
		if not ok then
			return nil
		end
		query_cache[lang] = q
	end
	return query_cache[lang]
end

local function list_files(args)
	if vim.fn.executable("rg") ~= 1 then
		vim.notify("NPlusOne: ripgrep is required", vim.log.levels.ERROR)
		return {}
	end

	local cmd = { "rg", "--files" }
	for _, glob in ipairs(vim.tbl_isempty(args) and DEFAULT_GLOBS or args) do
		vim.list_extend(cmd, { "-g", glob })
	end

	local ok, files = pcall(vim.fn.systemlist, cmd)
	if not ok then
		vim.notify("NPlusOne: failed to list files", vim.log.levels.ERROR)
		return {}
	end
	return files
end

local function shorten(line)
	line = line:gsub("^%s+", "")
	if line:len() > 120 then
		line = line:sub(1, 117) .. "..."
	end
	return line
end

local function add_item(items, seen, path, lines, node, kind)
	local sr, sc = node:start()
	local er, ec = node:end_()
	local lnum = sr + 1
	local key = ("%s:%d:%d"):format(path, lnum, sc)
	if seen[key] then
		return
	end
	seen[key] = true

	table.insert(items, {
		filename = vim.fn.fnamemodify(path, ":."),
		lnum = lnum,
		col = sc + 1,
		end_lnum = er + 1,
		end_col = ec + 1,
		text = ("[%s] %s"):format(kind, shorten(lines[lnum] or "")),
		type = "W",
	})
end

local function scan_file(path, items, seen)
	local lang = EXT_TO_LANG[vim.fn.fnamemodify(path, ":e")]
	if not lang then
		return
	end

	local ok, content = pcall(function()
		return table.concat(vim.fn.readfile(path), "\n")
	end)
	if not ok or content == "" then
		return
	end

	local ok, tree = pcall(function()
		local parser = vim.treesitter.get_string_parser(content, lang)
		return parser:parse()[1]
	end)

	if not ok or not tree then
		return
	end

	local root = tree:root()
	local lines = vim.fn.split(content, "\n")

	local q = get_query(lang)
	if not q then
		return
	end
	for id, node in q:iter_captures(root, content, 0, -1) do
		local name = q.captures[id]
		if CAPTURES[name] then
			add_item(items, seen, path, lines, node, KINDS[name])
		end
	end
end

M.run = function(opts)
	opts = opts or {}
	local args = (opts.args and opts.args ~= "") and vim.fn.split(opts.args) or {}

	local files = list_files(args)
	if #files == 0 then
		vim.notify("NPlusOne: no files found", vim.log.levels.WARN)
		return
	end

	local items = {}
	local seen = {}
	for _, path in ipairs(files) do
		scan_file(path, items, seen)
	end

	if #items == 0 then
		vim.notify(("NPlusOne: no N+1 patterns found in %d file(s)"):format(#files), vim.log.levels.INFO)
		return
	end

	table.sort(items, function(a, b)
		if a.filename ~= b.filename then
			return a.filename < b.filename
		end
		return a.lnum < b.lnum
	end)

	vim.fn.setqflist({}, "r", { title = "N+1 patterns", items = items })
	vim.notify(("NPlusOne: %d match(es) in %d file(s)"):format(#items, #files), vim.log.levels.INFO)

	local ok_snacks = pcall(require, "snacks")

	if ok_snacks then
		Snacks.picker.qflist()
	else
		vim.cmd("copen")
	end
end

vim.api.nvim_create_user_command("NPlusOne", function(opts)
	M.run(opts)
end, { nargs = "*", desc = "Find N+1 patterns: awaits in loops and array callbacks" })

return M
