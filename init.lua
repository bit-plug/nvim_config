require("core.options") -- Load general options
require("core.keymaps") -- Load general keymaps
require("core.snippets") -- Custom code snippets

-- Set up the Lazy plugin manager
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		error("Error cloning lazy.nvim:\n" .. out)
	end
end

-- Highlight -- TODO, FIXME, NOTE, PANIC inside comments
-- NOTE
vim.cmd([[
  syntax match TodoKeyword /\v<(TODO|FIXME|NOTE|PANIC)>/
  highlight TodoKeyword ctermfg=Red guifg=Red gui=bold
]])

vim.opt.rtp:prepend(lazypath)

vim.api.nvim_set_hl(0, "comment", { fg = "#aaaaaa" }) -- normal comment color
vim.api.nvim_set_hl(0, "HighlightTodoRed", { fg = "#ff0000", bold = true })

-- Set up plugins
require("lazy").setup({
	require("plugins.neotree"),
	require("plugins.colortheme"),
	require("plugins.bufferline"),
	require("plugins.lualine"),
	require("plugins.treesitter"),
	require("plugins.telescope"),
	require("plugins.lsp"),
	require("plugins.autocompletion"),
	require("plugins.none-ls"),
	require("plugins.gitsigns"),
	require("plugins.alpha"),
	require("plugins.indent-blankline"),
	require("plugins.misc"),
	require("plugins.comment"),
})
