vim.api.nvim_set_hl(0, "ColorColumn", {
	update = true,
	bg = "NvimDarkGrey1",
})

vim.api.nvim_set_hl(0, "DiffChange", {
	update = true,
	fg = "NvimLightGrey1",
	bg = "NvimDarkGrey3",
})

vim.api.nvim_set_hl(0, "StatusLine", {
	update = true,
	bold = true,
	fg = "NvimLightGrey3",
	bg = "NvimDarkGrey1",
})

vim.api.nvim_set_hl(0, "StatusLineNC", {
	update = true,
	fg = "NvimLightGrey4",
	bg = "NvimDarkGrey1",
})

vim.api.nvim_set_hl(0, "TabLineSel", {
	update = true,
	bg = "NvimDarkGrey1",
})

-- prevent HTML tags from changing the rendering of whitespace listchars
vim.api.nvim_set_hl(0, "NonText", {
	update = true,
	nocombine = true,
})

-- clear syntax highlights
for _, group in ipairs(vim.fn.getcompletion("@", "highlight")) do
	if not group:match("comment") then
		vim.api.nvim_set_hl(0, group, {})
	end
end

-- intentional syntax highlights
-- https://tonsky.me/blog/syntax-highlighting/
vim.api.nvim_set_hl(0, "Constant", { fg = "NvimLightMagenta" })
vim.api.nvim_set_hl(0, "@boolean", { link = "Constant" })
vim.api.nvim_set_hl(0, "@character", { link = "Constant" })
vim.api.nvim_set_hl(0, "@number", { link = "Constant" })

vim.api.nvim_set_hl(0, "Declaration", { fg = "NvimLightBlue" })
vim.api.nvim_set_hl(0, "@lsp.mod.declaration", { link = "Declaration" })
vim.api.nvim_set_hl(0, "@lsp.mod.definition", { link = "Declaration" })

vim.api.nvim_set_hl(0, "Keyword", { bold = true })
vim.api.nvim_set_hl(0, "@keyword", { link = "Keyword" })

vim.api.nvim_set_hl(0, "String", { fg = "NvimLightGreen" })
vim.api.nvim_set_hl(0, "@string", { link = "String" })

vim.api.nvim_set_hl(0, "Symbol", {
	fg = "NvimLightGrey3",
	update = true,
})
vim.api.nvim_set_hl(0, "@punctuation", { link = "Symbol" })
vim.api.nvim_set_hl(0, "@operator", { link = "Symbol" })

-- HTML
vim.api.nvim_set_hl(0, "@spell.html", { fg = "NvimLightBlue" })

-- fish
vim.api.nvim_set_hl(0, "@function.call.fish", { italic = true, fg = "NvimLightCyan" })
vim.api.nvim_set_hl(0, "@function.builtin.fish", { italic = false, nocombine = true })

-- bash
vim.api.nvim_set_hl(0, "@function.call.bash", { italic = true, fg = "NvimLightCyan" })
vim.api.nvim_set_hl(0, "@function.builtin.bash", { italic = false, nocombine = true })
