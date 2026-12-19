return {
	"mfussenegger/nvim-lint",
	lazy = true,
	ft = { "go", "sh", "lua", "dockerfile", "yaml", "helm" },
	config = function()
		local lint = require("lint")

		lint.linters.kube_linter = {
			name = "kube_linter",
			cmd = "kube-linter",
			args = { "lint", "--format", "json", "-" },
			stdin = true,
			stream = "stdout",
			ignore_exitcode = true,
			parser = function(output, bufnr)
				local diagnostics = {}
				local ok, data = pcall(vim.json.decode, output)
				if not ok or not data.Reports then
					return diagnostics
				end
				for _, report in ipairs(data.Reports) do
					local obj = report.Object and report.Object.K8sObject
					local kind = obj and string.format("%s/%s", obj.GroupVersionKind.Kind, obj.Name) or "unknown"
					table.insert(diagnostics, {
						bufnr = bufnr,
						lnum = 0,
						col = 0,
						message = string.format(
							"[%s] %s\nRemediation: %s",
							report.Check,
							report.Diagnostic.Message,
							report.Remediation
						),
						severity = vim.diagnostic.severity.WARN,
						source = string.format("kube-linter(%s)", kind),
					})
				end
				return diagnostics
			end,
		}

		lint.linters_by_ft = {
			-- cmake = { "cmakelint" },
			-- javascript = { "eslint" },
			-- typescript = { "eslint" },
			-- javascriptreact = { "eslint" },
			-- typescriptreact = { "eslint" },
			-- svelte = { "eslint" },
			yaml = { "kube_linter" },
			helm = { "kube_linter" },
			go = { "golangcilint" },
			sh = { "shellcheck" },
			lua = { "selene" },
			dockerfile = { "hadolint" },
		}

		local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })

		vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
			group = lint_augroup,
			callback = function()
				lint.try_lint()
			end,
		})
	end,
}
