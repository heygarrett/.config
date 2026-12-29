---@type vim.lsp.Config
return {
	root_dir = function(bufnr, on_dir)
		local _, closest_config = next((vim.fs.find(function(name)
			return name:match("oxlint") ~= nil
		end, {
			path = vim.api.nvim_buf_get_name(bufnr),
			upward = true,
			limit = 1,
			type = "file",
		})))

		if closest_config then
			on_dir(vim.fs.dirname(closest_config))
		end
	end,
}
