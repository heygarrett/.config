---@type vim.lsp.Config
return {
	root_dir = function(bufnr, on_dir)
		local _, closest_config = next((vim.fs.find(function(name)
			return vim.tbl_contains({
				"biome.json",
				"deno.json",
				"deno.lock",
				"eslint",
				"prettier",
				"oxfmt",
				"oxlint",
			}, function(marker)
				return name:match(marker) ~= nil
			end, { predicate = true })
		end, {
			path = vim.api.nvim_buf_get_name(bufnr),
			upward = true,
			limit = 1,
			type = "file",
		})))

		if not closest_config then
			on_dir(vim.uv.cwd())
			return
		end

		local config_basename = vim.fs.basename(closest_config)
		if config_basename:match("biome") ~= nil then
			on_dir(vim.fs.dirname(closest_config))
		end
	end,
}
