vim.pack.add {
  'https://github.com/folke/noice.nvim',
  'https://github.com/MunifTanjim/nui.nvim',
  'https://github.com/rcarriga/nvim-notify',
}

require('notify').setup {
  fps = 60,
  level = 1,
  render = 'compact',
  stages = 'fade',
  timeout = 700,
  merge_duplicates = 3,
}

require('noice').setup {
  lsp = {
    override = {
      ['vim.lsp.util.convert_input_to_markdown_lines'] = true,
      ['vim.lsp.util.stylize_markdown'] = true,
      ['cmp.entry.get_documentation'] = true,
    },
  },
  presets = {
    bottom_search = true,
    long_message_to_split = true,
    inc_rename = false,
    lsp_doc_border = false,
  },
}

-- Work around https://github.com/folke/noice.nvim/issues/1009: Noice's notify
-- renderer reassigns the captured `messages` upvalue when adding the compact
-- prefix offset, so re-rendering a notification (e.g. in `:Telescope notify`)
-- prepends the padding again. On notifications with highlighted text that
-- makes the extmark column exceed the buffer line (`Invalid 'col': out of range`).
local NotifyView = require 'noice.view.backend.notify'
local NoiceUtil = require 'noice.util'
local NuiText = require 'nui.text'

---@param messages NoiceMessage[]
---@param render? string|notify.RenderFun
---@param content? string
function NotifyView:notify_render(messages, render, content)
  ---@param config notify.Config
  return function(buf, notif, hl, config)
    self:get_render(config, render)(buf, notif, hl, config)
    NoiceUtil.tag(buf, 'notify')

    local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
    local text = table.concat(lines, '\n')
    local idx = content and text:find(content, 1, true) or nil

    if idx then
      local before = text:sub(1, idx - 1)
      local offset = #vim.split(before, '\n')
      local offset_col = #before:match '[^\n]*$'

      local render_messages = messages
      if offset_col > 0 then
        render_messages = vim.deepcopy(messages)
        table.insert(render_messages[1]._lines[1]._texts, 1, NuiText(string.rep(' ', offset_col)))
      end

      self:render(buf, { offset = offset, highlight = true, messages = render_messages })
    end

    local win = vim.fn.bufwinid(buf)
    if win ~= -1 then
      local width = config.minimum_width()
      for _, line in pairs(lines) do
        width = math.max(width, vim.str_utfindex(line))
      end
      width = math.min(config.max_width() or 1000, width)
      local height = math.min(config.max_height() or 1000, #lines)
      NoiceUtil.win_apply_config(win, { width = width, height = height })
    end
  end
end

vim.keymap.set('n', '<leader>n', '<Cmd>Telescope notify<CR>', { desc = 'Telescope: [N]otifications' })

-- Notifications opened from the list are read-only floating buffers; make
-- `q` and `<Esc>` close them the same way `:q` does.
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('custom-notify-buffer', { clear = true }),
  pattern = 'notify',
  callback = function(args)
    local opts = { buffer = args.buf, silent = true, nowait = true, desc = 'Close notification' }
    vim.keymap.set('n', 'q', '<Cmd>q<CR>', opts)
    vim.keymap.set('n', '<Esc>', '<Cmd>q<CR>', opts)
  end,
})
