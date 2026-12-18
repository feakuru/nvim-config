-- `main` supports OpenCode v2; the latest release (`vim.version.range '*'`) only supports v1.
vim.pack.add { { src = 'https://github.com/nickjvandyke/opencode.nvim', version = 'main' } }

---@type opencode.Opts
vim.g.opencode_opts = {
  -- Your configuration, if any; goto definition on the type for details
}

-- OpenCode v2 has no API to append to the TUI prompt or drive TUI actions such as scrolling,
-- so these send immediately. Use `<leader>oa` to edit the prompt first.
vim.keymap.set({ 'n', 'x' }, '<leader>oa', function() require('opencode').ask '@this: ' end, { desc = 'Ask OpenCode…' })
vim.keymap.set({ 'n', 'x' }, '<leader>os', function() require('opencode').select() end, { desc = 'Select OpenCode…' })
vim.keymap.set({ 'n', 'x' }, '<leader>or', function() return require('opencode').operator '@this ' end, { desc = 'Send range to OpenCode', expr = true })
vim.keymap.set({ 'n' }, '<leader>ol', function() return require('opencode').operator '@this ' .. '_' end, { desc = 'Send line to OpenCode', expr = true })
