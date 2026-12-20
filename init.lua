--[[

=====================================================================
==================== READ THIS BEFORE CONTINUING ====================
=====================================================================
========                                    .-----.          ========
========         .----------------------.   | === |          ========
========         |.-""""""""""""""""""-.|   |-----|          ========
========         ||                    ||   | === |          ========
========         ||   KICKSTART.NVIM   ||   |-----|          ========
========         ||                    ||   | === |          ========
========         ||                    ||   |-----|          ========
========         ||:Tutor              ||   |:::::|          ========
========         |'-..................-'|   |____o|          ========
========         `"")----------------(""`   ___________      ========
========        /::::::::::|  |::::::::::\  \ no mouse \     ========
========       /:::========|  |==hjkl==:::\  \ required \    ========
========      '""""""""""""'  '""""""""""""'  '""""""""""'   ========
========                                                     ========
=====================================================================
=====================================================================

What is Kickstart?

  Kickstart.nvim is *not* a distribution.

  Kickstart.nvim is a starting point for your own configuration.
    The goal is that you can read every line of code, top-to-bottom, understand
    what your configuration is doing, and modify it to suit your needs.

    Once you've done that, you can start exploring, configuring and tinkering to
    make Neovim your own! That might mean leaving Kickstart just the way it is for a while
    or immediately breaking it into modular pieces. It's up to you!

    If you don't know anything about Lua, I recommend taking some time to read through
    a guide. One possible example which will only take 10-15 minutes:
      - https://learnxinyminutes.com/docs/lua/

    After understanding a bit more about Lua, you can use `:help lua-guide` as a
    reference for how Neovim integrates Lua.
    - :help lua-guide
    - (or HTML version): https://neovim.io/doc/user/lua-guide.html

Kickstart Guide:

  TODO: The very first thing you should do is to run the command `:Tutor` in Neovim.

    If you don't know what this means, type the following:
      - <escape key>
      - :
      - Tutor
      - <enter key>

    (If you already know the Neovim basics, you can skip this step.)

  Once you've completed that, you can continue working through **AND READING** the rest
  of the kickstart init.lua.

  Next, run AND READ `:help`.
    This will open up a help window with some basic information
    about reading, navigating and searching the builtin help documentation.

    This should be the first place you go to look when you're stuck or confused
    with something. It's one of my favorite Neovim features.

    MOST IMPORTANTLY, we provide a keymap "<space>sh" to [s]earch the [h]elp documentation,
    which is very useful when you're not exactly sure of what you're looking for.

  I have left several `:help X` comments throughout the init.lua
    These are hints about where to find more information about the relevant settings,
    plugins or Neovim features used in Kickstart.

   NOTE: Look for lines like this

    Throughout the file. These are for you, the reader, to help you understand what is happening.
    Feel free to delete them once you know what you're doing, but they should serve as a guide
    for when you are first encountering a few different constructs in your Neovim config.

If you experience any errors while trying to install kickstart, run `:checkhealth` for more info.

I hope you enjoy your Neovim journey,
- TJ

P.S. You can delete this when you're done too. It's your config now! :)
--]]

-- ============================================================
-- SECTION 1: OPTIONS
-- Core Neovim settings, leaders, options
-- ============================================================
do
  -- Enable faster startup by caching compiled Lua modules
  vim.loader.enable()

  -- Set <space> as the leader key
  -- See `:help mapleader`
  --  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
  vim.g.mapleader = ' '
  vim.g.maplocalleader = ' '

  -- Set to true if you have a Nerd Font installed and selected in the terminal
  vim.g.have_nerd_font = true

  -- [[ Setting options ]]
  --  See `:help vim.o`
  -- NOTE: You can change these options as you wish!
  --  For more options, you can see `:help option-list`

  -- Make line numbers default
  vim.o.number = true
  -- You can also add relative line numbers, to help with jumping.
  --  Experiment for yourself to see if you like it!
  vim.o.relativenumber = true

  -- Enable mouse mode, can be useful for resizing splits for example!
  vim.o.mouse = 'a'

  -- Don't show the mode, since it's already in the status line
  vim.o.showmode = false

  -- Sync clipboard between OS and Neovim.
  --  Schedule the setting after `UiEnter` because it can increase startup-time.
  --  Remove this option if you want your OS clipboard to remain independent.
  --  See `:help 'clipboard'`
  vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)

  -- Enable break indent
  vim.o.breakindent = true

  -- Enable undo/redo changes even after closing and reopening a file
  vim.o.undofile = true

  -- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
  vim.o.ignorecase = true
  vim.o.smartcase = true

  -- Keep signcolumn on by default
  vim.o.signcolumn = 'yes'

  -- Decrease update time
  vim.o.updatetime = 250

  -- Decrease mapped sequence wait time
  vim.o.timeoutlen = 300

  -- Configure how new splits should be opened
  vim.o.splitright = true
  vim.o.splitbelow = true

  -- Sets how neovim will display certain whitespace characters in the editor.
  --  See `:help 'list'`
  --  and `:help 'listchars'`
  --
  --  Notice listchars is set using `vim.opt` instead of `vim.o`.
  --  It is very similar to `vim.o` but offers an interface for conveniently interacting with tables.
  --   See `:help lua-options`
  --   and `:help lua-guide-options`
  vim.o.list = true
  vim.opt.listchars = { tab = '│ ', trail = '·', nbsp = '␣' }

  -- Preview substitutions live, as you type!
  vim.o.inccommand = 'split'

  -- Show which line your cursor is on
  vim.o.cursorline = true

  -- Minimal number of screen lines to keep above and below the cursor.
  vim.o.scrolloff = 5

  -- if performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
  -- instead raise a dialog asking if you wish to save the current file(s)
  -- See `:help 'confirm'`
  vim.o.confirm = true
  vim.o.title = true
  vim.o.titlestring = [[v %F]]

  -- Keep commands and mappings working on the Russian keyboard layout.
  --  Must run before any mapping is defined. See `lua/custom/keyboard_layout.lua`.
  require('custom.keyboard_layout').setup()
end

-- ============================================================
-- SECTION 2: KEYMAPS & AUTOCMDS
-- basic keymaps, basic autocmds
-- ============================================================
do
  -- [[ Basic Keymaps ]]
  --  See `:help vim.keymap.set()`

  -- Center view after jumping up and down
  vim.keymap.set('n', '<C-d>', '<C-d>zz')
  vim.keymap.set('n', '<C-u>', '<C-u>zz')
  vim.keymap.set('n', 'n', 'nzzzv')
  vim.keymap.set('n', 'N', 'Nzzzv')

  -- For terminal mode, I want only C-u, since C-d is useful for sending EOF
  vim.keymap.set('t', '<C-u>', [[<C-\><C-n><C-u>zz]], { desc = 'Scroll up' })

  -- QoL mappings for ctrl+bcksp and ctrl-del functionality in input and command mode
  vim.keymap.set('i', '<C-BS>', '<C-w>', { noremap = true })
  vim.keymap.set('i', '<C-Del>', '<C-o>dw', { noremap = true })
  vim.keymap.set('c', '<C-BS>', '<C-w>', { noremap = true })
  vim.keymap.set('c', '<C-Del>', '<C-right><C-w>', { noremap = true })
  vim.keymap.set('t', '<C-BS>', '<C-w>', { noremap = true })
  vim.keymap.set('t', '<C-Del>', '<M-d>', { noremap = true })

  -- Clear highlights on search when pressing <Esc> in normal mode
  --  See `:help hlsearch`
  vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

  -- Diagnostic Config & Keymaps
  --  See `:help vim.diagnostic.Opts`
  vim.diagnostic.config {
    update_in_insert = false,
    severity_sort = true,
    float = { border = 'rounded', source = true },
    underline = { severity = { min = vim.diagnostic.severity.WARN } },
    signs = vim.g.have_nerd_font and {
      text = {
        [vim.diagnostic.severity.ERROR] = '󰅚 ',
        [vim.diagnostic.severity.WARN] = '󰀪 ',
        [vim.diagnostic.severity.INFO] = '󰋽 ',
        [vim.diagnostic.severity.HINT] = '󰌶 ',
      },
    } or {},

    -- Can switch between these as you prefer
    virtual_text = true, -- Text shows up at the end of the line
    virtual_lines = false, -- Text shows up underneath the line, with virtual lines

    -- Auto open the float, so you can easily read the errors when jumping with `[d` and `]d`
    jump = {
      on_jump = function(_, bufnr)
        vim.diagnostic.open_float {
          bufnr = bufnr,
          scope = 'cursor',
          focus = false,
        }
      end,
    },
  }

  vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = '[E]rrors and diagnostics' })
  vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

  -- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
  -- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
  -- is not what someone will guess without a bit more experience.
  --
  -- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
  -- or just use <C-\><C-n> to exit terminal mode
  vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

  -- Keybinds to make split navigation easier.
  --  Use CTRL+<hjkl> to switch between windows
  --
  --  See `:help wincmd` for a list of all window commands
  vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
  vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
  vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
  vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

  -- Same window command mappings for terminal mode (need to exit terminal mode and go to last line first)
  vim.keymap.set('t', '<C-h>', [[<C-\><C-n>G<C-w>h]], { desc = 'Move focus to the left window' })
  vim.keymap.set('t', '<C-l>', [[<C-\><C-n>G<C-w>l]], { desc = 'Move focus to the right window' })
  vim.keymap.set('t', '<C-j>', [[<C-\><C-n>G<C-w>j]], { desc = 'Move focus to the lower window' })
  vim.keymap.set('t', '<C-k>', [[<C-\><C-n>G<C-w>k]], { desc = 'Move focus to the upper window' })

  vim.keymap.set('n', '<leader>wh', '<Cmd>split<CR><C-w>H', { desc = 'Split left' })
  vim.keymap.set('n', '<leader>wj', '<Cmd>split<CR>', { desc = 'Split down' })
  vim.keymap.set('n', '<leader>wk', '<Cmd>split<CR><C-w>K', { desc = 'Split up' })
  vim.keymap.set('n', '<leader>wl', '<Cmd>vsplit<CR>', { desc = 'Split right' })

  -- Keybind for quick access to the terminal
  vim.keymap.set('n', '<leader>tt', '<Cmd>vsplit<CR><Cmd>term<CR>', { desc = '[T]oggle [T]erminal right' })
  vim.keymap.set('n', '<leader>tT', '<Cmd>split<CR><Cmd>term<CR>', { desc = '[T]oggle [T]erminal down' })
  vim.keymap.set('n', '<leader>crc', '<Cmd>tab term cargo run<CR>', { desc = '[C]ommand [R]un [C]argo run' })
  vim.keymap.set('n', '<leader>crt', '<Cmd>tab term uv run pytest<CR>', { desc = '[C]ommand [R]un py[T]est' })

  -- [[ Working directory history ]]
  -- Plugins (sessions, file trees, ...) can move the cwd out from under you, sometimes
  -- without an obvious way back. Keep a bounded, most-recent-first history so there always is one.
  do
    local history = { assert(vim.uv.cwd()) }
    local max_entries = 20

    local function record(dir)
      if not dir or dir == history[1] then return end
      for i, entry in ipairs(history) do
        if entry == dir then
          table.remove(history, i)
          break
        end
      end
      table.insert(history, 1, dir)
      while #history > max_entries do
        table.remove(history)
      end
    end

    vim.api.nvim_create_autocmd('DirChanged', {
      desc = 'Record working directory history',
      pattern = '*',
      group = vim.api.nvim_create_augroup('custom-cwd-history', { clear = true }),
      callback = function() record(vim.fn.getcwd()) end,
    })

    --- Change directory globally. `:cd` also clears any window/tab-local dir that would shadow it.
    local function goto_dir(dir)
      vim.cmd('cd ' .. vim.fn.fnameescape(dir))
      vim.notify('cwd: ' .. vim.fn.fnamemodify(dir, ':~'))
    end

    vim.keymap.set('n', '<leader>cdd', function()
      local previous = history[2]
      if not previous then
        vim.notify('No previous working directory.', vim.log.levels.WARN)
        return
      end
      goto_dir(previous)
    end, { desc = '[C]hange [D]irectory: back to previous' })

    vim.keymap.set('n', '<leader>cdl', function()
      if #history < 2 then
        vim.notify('No working directory history yet.', vim.log.levels.WARN)
        return
      end
      vim.ui.select(vim.list_slice(history, 2), {
        prompt = 'Change working directory to:',
        format_item = function(dir) return vim.fn.fnamemodify(dir, ':~') end,
      }, function(choice)
        if choice then goto_dir(choice) end
      end)
    end, { desc = '[C]hange [D]irectory: from [L]ist' })
  end

  -- [[ Basic Autocommands ]]
  --  See `:help lua-guide-autocommands`

  -- Highlight when yanking (copying) text
  --  Try it with `yap` in normal mode
  --  See `:help vim.hl.hl_op()`
  vim.api.nvim_create_autocmd('TextYankPost', {
    desc = 'Highlight when yanking (copying) text',
    group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
    callback = function() vim.hl.hl_op() end,
  })

  vim.api.nvim_create_autocmd({ 'WinEnter', 'TermOpen' }, {
    desc = 'Automatically enter term mode in terminals',
    pattern = { 'term://*' },
    group = vim.api.nvim_create_augroup('kickstart-autoenter-terminal', { clear = true }),
    callback = function(args)
      if vim.api.nvim_get_current_buf() == args.buf then vim.cmd 'startinsert' end
    end,
  })
end

-- ============================================================
-- SECTION 3: PLUGIN MANAGER INTRO
-- vim.pack intro, build hooks
-- ============================================================
do
  -- [[ Intro to `vim.pack` ]]
  -- `vim.pack` is a new plugin manager built into Neovim,
  --  which provides a Lua interface for installing and managing plugins.
  --
  --  See `:help vim.pack`, `:help vim.pack-examples` or the
  --  excellent blog post from the creator of vim.pack and mini.nvim:
  --  https://echasnovski.com/blog/2026-03-13-a-guide-to-vim-pack
  --
  --  To inspect plugin state and pending updates, run
  --    :lua vim.pack.update(nil, { offline = true })
  --
  --  To update plugins, run
  --    :lua vim.pack.update()
  --
  --
  --  Throughout the rest of the config there will be examples
  --  of how to install and configure plugins using `vim.pack`.
  --
  --  In this section we set up some autocommands to run build
  --  steps for certain plugins after they are installed or updated.

  local function run_build(name, cmd, cwd)
    local result = vim.system(cmd, { cwd = cwd }):wait()
    if result.code ~= 0 then
      local stderr = result.stderr or ''
      local stdout = result.stdout or ''
      local output = stderr ~= '' and stderr or stdout
      if output == '' then output = 'No output from build command.' end
      vim.notify(('Build failed for %s:\n%s'):format(name, output), vim.log.levels.ERROR)
    end
  end

  -- This autocommand runs after a plugin is installed or updated and
  --  runs the appropriate build command for that plugin if necessary.
  --
  -- See `:help vim.pack-events`
  vim.api.nvim_create_autocmd('PackChanged', {
    callback = function(ev)
      local name = ev.data.spec.name
      local kind = ev.data.kind
      if kind ~= 'install' and kind ~= 'update' then return end

      if name == 'telescope-fzf-native.nvim' and vim.fn.executable 'make' == 1 then
        run_build(name, { 'make' }, ev.data.path)
        return
      end

      if name == 'LuaSnip' then
        if vim.fn.has 'win32' ~= 1 and vim.fn.executable 'make' == 1 then run_build(name, { 'make', 'install_jsregexp' }, ev.data.path) end
        return
      end

      if name == 'nvim-treesitter' then
        if not ev.data.active then vim.cmd.packadd 'nvim-treesitter' end
        vim.cmd 'TSUpdate'
        return
      end
    end,
  })
end

--- Because most plugins are hosted on GitHub, you can use the helper
--- function to have less repetition in the following sections.
---@param repo string
---@return string
local function gh(repo) return 'https://github.com/' .. repo end

-- ============================================================
-- SECTION 4: UI / CORE UX PLUGINS
-- guess-indent, gitsigns, which-key, colorscheme, todo-comments, mini modules
-- ============================================================
do
  -- [[ Installing and Configuring Plugins ]]
  --
  -- To install a plugin simply call `vim.pack.add` with its git url.
  -- This will download the default branch of the plugin, which will usually be `main` or `master`
  -- You can also have more advanced specs, which we will talk about later.
  --
  -- For most plugins its not enough to install them, you also need to call their `.setup()` to start them.
  --
  -- For example, lets say we want to install `guess-indent.nvim` - a plugin for
  -- automatically detecting and setting the indentation.
  --
  -- We first install it from https://github.com/NMAC427/guess-indent.nvim
  -- and then call its `setup()` function to start it with default settings.
  vim.pack.add { gh 'NMAC427/guess-indent.nvim' }
  require('guess-indent').setup {}

  -- Here is a more advanced configuration example that passes options to `gitsigns.nvim`
  --
  -- See `:help gitsigns` to understand what each configuration key does.
  -- Adds git related signs to the gutter, as well as utilities for managing changes
  vim.pack.add { gh 'lewis6991/gitsigns.nvim' }
  local gitsigns = require 'gitsigns'
  gitsigns.setup {
    signs = {
      add = { text = '+' }, ---@diagnostic disable-line: missing-fields
      change = { text = '~' }, ---@diagnostic disable-line: missing-fields
      delete = { text = '_' }, ---@diagnostic disable-line: missing-fields
      topdelete = { text = '‾' }, ---@diagnostic disable-line: missing-fields
      changedelete = { text = '~' }, ---@diagnostic disable-line: missing-fields
    },
    -- gitsigns.nvim's recommended keymaps:
    on_attach = function(bufnr)
      -- Navigation
      vim.keymap.set('n', ']c', function()
        if vim.wo.diff then
          vim.cmd.normal { ']c', bang = true }
        else
          gitsigns.nav_hunk 'next'
        end
      end, { desc = 'Jump to next git [c]hange', buf = bufnr })

      vim.keymap.set('n', '[c', function()
        if vim.wo.diff then
          vim.cmd.normal { '[c', bang = true }
        else
          gitsigns.nav_hunk 'prev'
        end
      end, { desc = 'Jump to previous git [c]hange', buf = bufnr })

      -- Visual mode actions
      vim.keymap.set('v', '<leader>hs', function() gitsigns.stage_hunk { vim.fn.line '.', vim.fn.line 'v' } end, { desc = 'git [s]tage hunk', buf = bufnr })
      vim.keymap.set('v', '<leader>hr', function() gitsigns.reset_hunk { vim.fn.line '.', vim.fn.line 'v' } end, { desc = 'git [r]eset hunk', buf = bufnr })
      -- Normal mode actions
      vim.keymap.set('n', '<leader>hs', gitsigns.stage_hunk, { desc = 'git [s]tage hunk', buf = bufnr })
      vim.keymap.set('n', '<leader>hr', gitsigns.reset_hunk, { desc = 'git [r]eset hunk', buf = bufnr })
      vim.keymap.set('n', '<leader>hS', gitsigns.stage_buffer, { desc = 'git [S]tage buffer', buf = bufnr })
      vim.keymap.set('n', '<leader>hR', gitsigns.reset_buffer, { desc = 'git [R]eset buffer', buf = bufnr })
      vim.keymap.set('n', '<leader>hp', gitsigns.preview_hunk, { desc = 'git [p]review hunk', buf = bufnr })
      vim.keymap.set('n', '<leader>hi', gitsigns.preview_hunk_inline, { desc = 'git preview hunk [i]nline', buf = bufnr })
      vim.keymap.set('n', '<leader>hb', function() gitsigns.blame_line { full = true } end, { desc = 'git [b]lame line', buf = bufnr })
      vim.keymap.set('n', '<leader>hd', gitsigns.diffthis, { desc = 'git [d]iff against index', buf = bufnr })
      vim.keymap.set('n', '<leader>hD', function() gitsigns.diffthis '~' end, { desc = 'git [D]iff against last commit', buf = bufnr })
      vim.keymap.set('n', '<leader>hQ', function() gitsigns.setqflist 'all' end, { desc = 'git hunk [Q]uickfix list (all files in repo)', buf = bufnr })
      vim.keymap.set('n', '<leader>hq', gitsigns.setqflist, { desc = 'git hunk [q]uickfix list (all changes in this file)', buf = bufnr })
      -- Toggles
      vim.keymap.set('n', '<leader>tb', gitsigns.toggle_current_line_blame, { desc = '[T]oggle git show [b]lame line', buf = bufnr })
      vim.keymap.set('n', '<leader>tw', gitsigns.toggle_word_diff, { desc = '[T]oggle git intra-line [w]ord diff', buf = bufnr })
      -- Text object
      vim.keymap.set({ 'o', 'x' }, 'ih', gitsigns.select_hunk, { desc = 'text object [i]nside [h]unk', buf = bufnr })
    end,
  }

  -- Useful plugin to show you pending keybinds.
  vim.pack.add { gh 'folke/which-key.nvim' }
  vim.keymap.set('n', '<leader>?', function() require('which-key').show { global = false } end, { desc = 'Which key[?]' })
  require('which-key').setup {
    -- Delay between pressing a key and opening which-key (milliseconds)
    delay = 0,
    icons = { mappings = vim.g.have_nerd_font },
    -- Hide the Russian-layout copies of mappings; which-key gets those keys translated anyway.
    filter = function(mapping) return not (mapping.lhs and require('custom.keyboard_layout').is_translated_lhs(mapping.lhs)) end,
    -- Existing key chains
    spec = {
      { '<leader>a', group = '[A]vante' },
      { '<leader>c', group = '[C]ommands & [C]wd' },
      { '<leader>cd', group = '[C]hange [D]irectory' },
      { '<leader>cr', group = '[C]ommand [R]un' },
      { '<leader>d', group = '[D]: Debug/Delete' },
      { '<leader>g', group = '[G]it' },
      { '<leader>gc', group = '[G]it [C]ommit' },
      { '<leader>gR', group = '[G]it [R]ebase' },
      { '<leader>gS', group = '[G]it [S]tash' },
      { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } },
      { '<leader>ih', group = '[I]nlay [H]ints' },
      { '<leader>l', group = '[L]SP' },
      { '<leader>ls', group = '[L]SP [S]ymbols' },
      { '<leader>o', group = '[O]pencode' },
      { '<leader>p', group = '[P]lugins' },
      { '<leader>q', group = '[Q]uickfix' },
      { '<leader>r', group = 'Git [R]esolve' },
      { '<leader>s', group = '[S]earch' },
      { '<leader>t', group = '[T]: Toggle/Tests' },
      { '<leader>w', group = '[W]indow' },
    },
  }

  -- Add descriptions for the custom textobjects configured on `mini.ai` below,
  -- so which-key can show them for the `i`/`a` operator-pending mappings.
  do
    local wk = require 'which-key'
    local defined_textobjects = {
      [' '] = 'Whitespace',
      ['"'] = 'Balanced "',
      ["'"] = "Balanced '",
      ['`'] = 'Balanced `',
      ['('] = 'Balanced (',
      [')'] = 'Balanced ) including white-space',
      ['>'] = 'Balanced > including white-space',
      ['<lt>'] = 'Balanced <',
      [']'] = 'Balanced ] including white-space',
      ['['] = 'Balanced [',
      ['}'] = 'Balanced } including white-space',
      ['{'] = 'Balanced {',
      ['?'] = 'User Prompt',
      _ = 'Underscore',
      a = 'Argument',
      b = 'Balanced ), ], }',
      c = 'Class',
      d = 'Digit(s)',
      e = 'Assignment (R/L)',
      f = 'Function',
      F = 'Call',
      g = 'Entire file',
      o = 'Block, conditional, loop',
      q = 'Quote `, ", \'',
      r = 'Return',
    }
    local around_mappings = vim.deepcopy(defined_textobjects)
    local defined_mappings = {}

    for k, v in pairs(around_mappings) do
      table.insert(defined_mappings, { 'i' .. k, desc = 'inner ' .. v, mode = { 'o', 'x' } })
      around_mappings[k] = v:gsub(' including.*', '')
      table.insert(defined_mappings, { 'a' .. k, desc = around_mappings[k], mode = { 'o', 'x' } })
    end

    for key, name in pairs { n = 'Next', l = 'Last' } do
      table.insert(defined_mappings, { 'i' .. key, desc = 'inner ' .. name .. ' textobject', mode = { 'o', 'x' } })
      table.insert(defined_mappings, { 'a' .. key, desc = name .. ' textobject', mode = { 'o', 'x' } })
      for subkey, subname in pairs(defined_textobjects) do
        table.insert(defined_mappings, { 'i' .. key .. subkey, desc = subname, mode = { 'o', 'x' } })
      end
      for subkey, subname in pairs(around_mappings) do
        table.insert(defined_mappings, { 'a' .. key .. subkey, desc = subname, mode = { 'o', 'x' } })
      end
    end
    wk.add {
      defined_mappings,
    }
  end

  -- [[ Colorscheme ]]
  -- You can easily change to a different colorscheme.
  -- Change the name of the colorscheme plugin below, and then
  -- change the command under that to load whatever the name of that colorscheme is.
  --
  -- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
  vim.pack.add { gh 'folke/tokyonight.nvim' }
  ---@diagnostic disable-next-line: missing-fields
  require('tokyonight').setup {
    styles = {
      comments = { italic = false }, -- Disable italics in comments
    },
  }

  -- Load the colorscheme here.
  --
  -- The variant (dark/light) follows the system-wide dark/light preference from
  -- `gsettings get org.gnome.desktop.interface color-scheme` (the dconf setting
  -- your desktop's theme toggle writes), and a `gsettings monitor` process keeps
  -- it in sync when that setting changes mid-session.
  --
  -- Like many other themes, tokyonight has different styles, and you could load
  -- any other, such as 'tokyonight-storm' or 'tokyonight-moon' for dark.
  local SYSTEM_SCHEME_SETTINGS_NS = 'org.gnome.desktop.interface'
  local SYSTEM_SCHEME_SETTINGS_KEY = 'color-scheme'

  --- Is the system currently configured for a dark interface?
  --- Anything other than 'prefer-dark' ('default', 'prefer-light', or gsettings
  --- being unavailable) falls back to light, matching GTK's own behavior.
  ---@return boolean
  local function system_prefers_dark()
    local ok, out = pcall(function() return vim.system({ 'gsettings', 'get', SYSTEM_SCHEME_SETTINGS_NS, SYSTEM_SCHEME_SETTINGS_KEY }):wait().stdout or '' end)
    return ok and out:find "'prefer%-dark'" ~= nil
  end

  ---@type boolean
  local current_dark = system_prefers_dark()

  local dark_scheme = 'tokyonight-night'
  local light_scheme = 'tokyonight-day'

  local function apply_scheme(dark)
    if vim.g.colors_name ~= (dark and dark_scheme or light_scheme) then vim.cmd.colorscheme(dark and dark_scheme or light_scheme) end
  end

  apply_scheme(current_dark)

  -- Follow live system-wide theme changes.
  do
    local monitor = vim.system({ 'gsettings', 'monitor', SYSTEM_SCHEME_SETTINGS_NS, SYSTEM_SCHEME_SETTINGS_KEY }, {
      -- Neovim 0.12: the stdout option doubles as the stream callback, which
      -- receives `(err, data)` string chunks (data is nil at EOF).
      stdout = function(_, data)
        if data == nil then return end
        -- Monitor writes e.g. `color-scheme: 'prefer-dark'` on every change.
        local value = data:match "^color%-scheme:%s*'([%w%-]+)'"
        if value == nil then return end

        vim.schedule(function()
          local dark = value == 'prefer-dark'
          if dark == current_dark then return end
          current_dark = dark
          apply_scheme(dark)
        end)
      end,
    })

    vim.api.nvim_create_autocmd('VimLeavePre', {
      group = vim.api.nvim_create_augroup('custom-system-scheme-watcher', { clear = true }),
      callback = function() monitor:kill() end,
    })
  end

  -- Highlight todo, notes, etc in comments
  vim.pack.add { gh 'folke/todo-comments.nvim' }
  require('todo-comments').setup { signs = false }

  -- [[ mini.nvim ]]
  --  A collection of various small independent plugins/modules
  vim.pack.add { gh 'nvim-mini/mini.nvim', gh 'nvim-treesitter/nvim-treesitter-textobjects' }

  -- Disable entire built-in ftplugin mappings to avoid conflicts.
  -- See https://github.com/neovim/neovim/tree/master/runtime/ftplugin for built-in ftplugins.
  vim.g.no_plugin_maps = true

  -- Or, disable per filetype (add as you like)
  -- vim.g.no_python_maps = true
  -- vim.g.no_ruby_maps = true
  -- vim.g.no_rust_maps = true
  -- vim.g.no_go_maps = true

  -- If a nerd font is available, load the icons module for pretty icons in various plugins.
  if vim.g.have_nerd_font then
    require('mini.icons').setup()
    -- Used for backwards compatibility with plugins that require `nvim-web-devicons` (e.g. telescope.nvim)
    MiniIcons.mock_nvim_web_devicons()
  end

  -- Better Around/Inside textobjects
  --
  -- Examples:
  --  - va)  - [V]isually select [A]round [)]paren
  --  - yinq - [Y]ank [I]nside [N]ext [Q]uote
  --  - ci'  - [C]hange [I]nside [']quote
  --  PLUS custom treesitter textobjects based on queries from nvim-treesitter-textobjects
  local spec_treesitter = require('mini.ai').gen_spec.treesitter
  require('mini.ai').setup {
    n_lines = 500,
    custom_textobjects = {
      a = spec_treesitter { a = '@parameter.outer', i = '@parameter.inner' },
      c = spec_treesitter { a = '@class.outer', i = '@class.inner' },
      f = spec_treesitter { a = '@function.outer', i = '@function.inner' },
      F = spec_treesitter { a = '@call.outer', i = '@call.inner' },
      o = spec_treesitter {
        a = { '@block.outer', '@conditional.outer', '@loop.outer' },
        i = { '@block.inner', '@conditional.inner', '@loop.inner' },
      },
      r = spec_treesitter { a = '@return.outer', i = '@return.inner' },
      -- Note that usage of lhs/rhs here breaks the a/i logic, but this is more useful i think
      e = spec_treesitter { a = '@assignment.lhs', i = '@assignment.rhs' },
    },
  }

  -- Add/delete/replace surroundings (brackets, quotes, etc.)
  --
  -- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
  -- - sd'   - [S]urround [D]elete [']quotes
  -- - sr)'  - [S]urround [R]eplace [)] [']
  require('mini.surround').setup()

  _MiniJump = require 'mini.jump'
  _MiniJump.setup()
  -- Allow jumping in opposit directions with ',' (counterpart to ';')
  vim.keymap.set('n', ',', function()
    _MiniJump.jump(nil, not MiniJump.state.backward)
    -- We have to flip the state back because the jump just altered it
    _MiniJump.state.backward = not MiniJump.state.backward
  end)

  -- Simple and easy statusline.
  --  You could remove this setup call if you don't like it,
  --  and try some other statusline plugin
  local statusline = require 'mini.statusline'
  -- Set `use_icons` to true if you have a Nerd Font
  statusline.setup { use_icons = vim.g.have_nerd_font }

  -- You can configure sections in the statusline by overriding their
  -- default behavior. For example, here we set the section for
  -- cursor location to LINE:COLUMN
  ---@diagnostic disable-next-line: duplicate-set-field
  statusline.section_location = function() return '%2l:%-2v' end

  -- ... and there is more!
  --  Check out: https://github.com/nvim-mini/mini.nvim
end

-- ============================================================
-- SECTION 5: SEARCH & NAVIGATION
-- Telescope setup, keymaps, LSP picker mappings
-- ============================================================
do
  -- [[ Fuzzy Finder (files, lsp, etc) ]]
  --
  -- Telescope is a fuzzy finder that comes with a lot of different things that
  -- it can fuzzy find! It's more than just a "file finder", it can search
  -- many different aspects of Neovim, your workspace, LSP, and more!
  --
  -- There are lots of other alternative pickers (like snacks.picker, or fzf-lua)
  -- so feel free to experiment and see what you like!
  --
  -- The easiest way to use Telescope, is to start by doing something like:
  --  :Telescope help_tags
  --
  -- After running this command, a window will open up and you're able to
  -- type in the prompt window. You'll see a list of `help_tags` options and
  -- a corresponding preview of the help.
  --
  -- Two important keymaps to use while in Telescope are:
  --  - Insert mode: <c-/>
  --  - Normal mode: ?
  --
  -- This opens a window that shows you all of the keymaps for the current
  -- Telescope picker. This is really useful to discover what Telescope can
  -- do as well as how to actually do it!

  ---@type (string | vim.pack.Spec)[]
  local telescope_plugins = {
    gh 'nvim-lua/plenary.nvim',
    gh 'nvim-telescope/telescope.nvim',
    gh 'nvim-telescope/telescope-ui-select.nvim',
    gh 'nvim-telescope/telescope-live-grep-args.nvim',
  }
  if vim.fn.executable 'make' == 1 then table.insert(telescope_plugins, gh 'nvim-telescope/telescope-fzf-native.nvim') end

  -- NOTE: You can install multiple plugins at once
  vim.pack.add(telescope_plugins)

  -- Cache/vendor/build directories to keep out of both file search and grep.
  -- NOTE: Hidden files/dotfiles are intentionally still searched (via `--hidden`
  -- below); only these specific noisy directories are excluded.
  local search_ignore_glob = '!**/{.git,.mypy_cache,.ropeproject,__pycache__,.venv,node_modules,target,.zig-cache,.build}/*'

  -- See `:help telescope` and `:help telescope.setup()`
  require('telescope').setup {
    -- You can put your default mappings / updates / etc. in here
    --  All the info you're looking for is in `:help telescope.setup()`
    --
    pickers = {
      oldfiles = {
        cwd_only = true,
      },
      find_files = {
        find_command = {
          'rg',
          '--files',
          '--hidden',
          '--glob',
          search_ignore_glob,
          '--unrestricted',
        },
      },
    },
    extensions = {
      ['ui-select'] = { require('telescope.themes').get_dropdown() },
    },
    defaults = {
      -- Applies to live_grep, grep_string, live_grep_args, etc.
      -- Same as Telescope's built-in default, plus `--hidden` (so dotfiles are
      -- searched) and a glob to keep cache/vendor/build directories out.
      vimgrep_arguments = {
        'rg',
        '--color=never',
        '--no-heading',
        '--with-filename',
        '--line-number',
        '--column',
        '--smart-case',
        '--hidden',
        '--glob',
        search_ignore_glob,
      },
      layout_config = {
        horizontal = {
          preview_width = 0.6,
        },
      },
      mappings = {
        i = {
          ['<C-BS>'] = function() vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes('<C-w>', true, false, true), 'i', false) end,
          ['<C-Del>'] = function() vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes('<C-o>dw', true, false, true), 'i', false) end,
        },
      },
    },
  }

  -- Enable Telescope extensions if they are installed
  pcall(require('telescope').load_extension, 'fzf')
  pcall(require('telescope').load_extension, 'ui-select')
  pcall(require('telescope').load_extension, 'live_grep_args')

  -- See `:help telescope.builtin`
  local builtin = require 'telescope.builtin'
  vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = '[S]earch [H]elp' })
  vim.keymap.set('n', '<leader>sk', builtin.keymaps, { desc = '[S]earch [K]eymaps' })
  vim.keymap.set('n', '<leader>sf', builtin.find_files, { desc = '[S]earch [F]iles' })
  vim.keymap.set('n', '<leader>ss', builtin.builtin, { desc = '[S]earch [S]elect Telescope' })
  vim.keymap.set({ 'n', 'v' }, '<leader>sw', builtin.grep_string, { desc = '[S]earch current [W]ord' })
  vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = '[S]earch by [G]rep' })
  vim.keymap.set('n', '<leader>sa', require('telescope').extensions.live_grep_args.live_grep_args, { desc = '[S]earch with grep [A]rgs' })
  vim.keymap.set('n', '<leader>sd', builtin.diagnostics, { desc = '[S]earch [D]iagnostics' })
  vim.keymap.set('n', '<leader>sr', builtin.resume, { desc = '[S]earch [R]esume' })
  vim.keymap.set('n', '<leader>s.', builtin.oldfiles, { desc = '[S]earch Recent Files' })
  vim.keymap.set('n', '<leader>sc', builtin.commands, { desc = '[S]earch [C]ommands' })
  vim.keymap.set('n', '<leader><leader>', builtin.buffers, { desc = '[ ] Open buffers' })

  -- Add Telescope-based LSP pickers when an LSP attaches to a buffer.
  -- If you later switch picker plugins, this is where to update these mappings.
  vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('telescope-lsp-attach', { clear = true }),
    callback = function(event)
      local buf = event.buf

      -- Find references for the word under your cursor.
      vim.keymap.set('n', '<leader>lr', builtin.lsp_references, { buffer = buf, desc = '[L]SP: [R]eferences' })

      -- Jump to the implementation of the word under your cursor.
      -- Useful when your language has ways of declaring types without an actual implementation.
      vim.keymap.set('n', '<leader>lI', builtin.lsp_implementations, { buffer = buf, desc = '[L]SP: [I]mplementation' })

      -- Jump to the definition of the word under your cursor.
      -- This is where a variable was first declared, or where a function is defined, etc.
      -- To jump back, press <C-t>.
      vim.keymap.set('n', '<leader>ld', builtin.lsp_definitions, { buffer = buf, desc = '[L]SP: [D]efinition' })

      -- Fuzzy find all the symbols in your current document.
      -- Symbols are things like variables, functions, types, etc.
      vim.keymap.set('n', '<leader>lsd', builtin.lsp_document_symbols, { buffer = buf, desc = '[L]SP: [D]ocument [S]ymbols' })

      -- Fuzzy find all the symbols in your current workspace.
      -- Similar to document symbols, except searches over your entire project.
      vim.keymap.set('n', '<leader>lsw', builtin.lsp_dynamic_workspace_symbols, { buffer = buf, desc = '[L]SP: [W]orkspace [S]ymbols' })

      -- Jump to the type of the word under your cursor.
      -- Useful when you're not sure what type a variable is and you want to see
      -- the definition of its *type*, not where it was *defined*.
      vim.keymap.set('n', '<leader>ltd', builtin.lsp_type_definitions, { buffer = buf, desc = '[L]SP: Type [D]efinition' })
    end,
  })

  -- Override default behavior and theme when searching
  vim.keymap.set('n', '<leader>/', function()
    -- You can pass additional configuration to Telescope to change the theme, layout, etc.
    builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
      winblend = 10,
      previewer = false,
    })
  end, { desc = '[/] Fuzzily search in current buffer' })

  -- It's also possible to pass additional configuration options.
  --  See `:help telescope.builtin.live_grep()` for information about particular keys
  vim.keymap.set(
    'n',
    '<leader>s/',
    function()
      builtin.live_grep {
        grep_open_files = true,
        prompt_title = 'Live Grep in Open Files',
      }
    end,
    { desc = '[S]earch [/] in Open Files' }
  )

  -- Shortcut for searching your Neovim configuration files
  vim.keymap.set('n', '<leader>sn', function() builtin.find_files { cwd = vim.fn.stdpath 'config', follow = true } end, { desc = '[S]earch [N]eovim files' })
end

-- ============================================================
-- SECTION 6: LSP
-- LSP keymaps, server configuration, Mason tools installations
-- ============================================================
do
  -- [[ LSP Configuration ]]
  -- Brief aside: **What is LSP?**
  --
  -- LSP is an initialism you've probably heard, but might not understand what it is.
  --
  -- LSP stands for Language Server Protocol. It's a protocol that helps editors
  -- and language tooling communicate in a standardized fashion.
  --
  -- In general, you have a "server" which is some tool built to understand a particular
  -- language (such as `gopls`, `lua_ls`, `rust_analyzer`, etc.). These Language Servers
  -- (sometimes called LSP servers, but that's kind of like ATM Machine) are standalone
  -- processes that communicate with some "client" - in this case, Neovim!
  --
  -- LSP provides Neovim with features like:
  --  - Go to definition
  --  - Find references
  --  - Autocompletion
  --  - Symbol Search
  --  - and more!
  --
  -- Thus, Language Servers are external tools that must be installed separately from
  -- Neovim. This is where `mason` and related plugins come into play.
  --
  -- If you're wondering about lsp vs treesitter, you can check out the wonderfully
  -- and elegantly composed help section, `:help lsp-vs-treesitter`

  -- Useful status updates for LSP.
  vim.pack.add { gh 'j-hui/fidget.nvim' }
  require('fidget').setup {}

  --  This function gets run when an LSP attaches to a particular buffer.
  --    That is to say, every time a new file is opened that is associated with
  --    an lsp (for example, opening `main.rs` is associated with `rust_analyzer`) this
  --    function will be executed to configure the current buffer
  vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('kickstart-lsp-attach', { clear = true }),
    callback = function(event)
      -- NOTE: Remember that Lua is a real programming language, and as such it is possible
      -- to define small helper and utility functions so you don't have to repeat yourself.
      --
      -- In this case, we create a function that lets us more easily define mappings specific
      -- for LSP related items. It sets the mode, buffer and description for us each time.
      local map = function(keys, func, desc, mode)
        mode = mode or 'n'
        vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
      end

      -- Rename the variable under your cursor.
      --  Most Language Servers support renaming across files, etc.
      map('<leader>lR', vim.lsp.buf.rename, '[L]SP: [R]ename')

      -- Execute a code action, usually your cursor needs to be on top of an error
      -- or a suggestion from your LSP for this to activate.
      map('<leader>la', vim.lsp.buf.code_action, '[L]SP: Code [A]ction', { 'n', 'x' })

      -- WARN: This is not Goto Definition, this is Goto Declaration.
      --  For example, in C this would take you to the header.
      map('<leader>lD', vim.lsp.buf.declaration, '[L]SP: [D]eclaration')

      -- The following two autocommands are used to highlight references of the
      -- word under your cursor when your cursor rests there for a little while.
      --    See `:help CursorHold` for information about when this is executed
      --
      -- When you move your cursor, the highlights will be cleared (the second autocommand).
      local client = vim.lsp.get_client_by_id(event.data.client_id)
      if client and client:supports_method('textDocument/documentHighlight', event.buf) then
        local highlight_augroup = vim.api.nvim_create_augroup('kickstart-lsp-highlight', { clear = false })
        vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
          buffer = event.buf,
          group = highlight_augroup,
          callback = vim.lsp.buf.document_highlight,
        })

        vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
          buffer = event.buf,
          group = highlight_augroup,
          callback = vim.lsp.buf.clear_references,
        })

        vim.api.nvim_create_autocmd('LspDetach', {
          group = vim.api.nvim_create_augroup('kickstart-lsp-detach', { clear = true }),
          callback = function(event2)
            vim.lsp.buf.clear_references()
            vim.api.nvim_clear_autocmds { group = 'kickstart-lsp-highlight', buffer = event2.buf }
          end,
        })
      end

      -- The following code creates a keymap to toggle inlay hints in your
      -- code, if the language server you are using supports them
      --
      -- This may be unwanted, since they displace some of your code
      if client and client:supports_method('textDocument/inlayHint', event.buf) then
        map('<leader>li', function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf }) end, '[L]SP: Toggle [I]nlay hints')
      end
    end,
  })

  -- Loaded up here rather than next to the mason setup below because the `servers` table
  -- reads `vim.lsp.config`, which only resolves once nvim-lspconfig is on the runtimepath.
  vim.pack.add {
    gh 'neovim/nvim-lspconfig',
    gh 'mason-org/mason.nvim',
    gh 'mason-org/mason-lspconfig.nvim',
    gh 'WhoIsSethDaniel/mason-tool-installer.nvim',
  }

  -- [[ lspmux ]]
  -- https://codeberg.org/p2502/lspmux
  --
  -- Instead of nvim spawning (and killing) a language server per session, connect to a
  -- multiplexer that owns long-lived servers keyed by workspace. Closing nvim drops the
  -- client but leaves the server warm, so reopening the project skips re-indexing.
  local lspmux_host, lspmux_port = '127.0.0.1', 27631

  --- Is something accepting connections on the lspmux socket?
  ---@param timeout_ms integer
  ---@return boolean
  local function lspmux_up(timeout_ms)
    local tcp = assert(vim.uv.new_tcp())
    local connected = nil ---@type boolean?
    tcp:connect(lspmux_host, lspmux_port, function(err)
      connected = err == nil
      tcp:close()
    end)
    vim.wait(timeout_ms, function() return connected ~= nil end, 5)
    if connected == nil then
      pcall(function() tcp:close() end)
      return false
    end
    return connected
  end

  --- Bring the mux up if it isn't already, so a stopped unit doesn't cost you an LSP.
  ---@return boolean
  local function ensure_lspmux()
    if lspmux_up(100) then return true end
    vim.system({ 'systemctl', '--user', 'start', 'lspmux.service' }):wait(5000)
    local ok = vim.wait(5000, function() return lspmux_up(50) end, 100)
    return ok
  end

  --- Build a `vim.lsp.Config` fragment that routes `server` through lspmux.
  ---@param name string `vim.lsp.config` name, used to chain the distributed default config.
  ---@param server string Binary name, resolved in the *lspmux service's* PATH.
  ---@param args string[]? Arguments for the language server.
  ---@return vim.lsp.Config
  local function via_lspmux(name, server, args)
    -- Indexing `vim.lsp.config` resolves the `lsp/<name>.lua` shipped by nvim-lspconfig.
    -- Its `rust_analyzer.before_init` *replaces* `initializationOptions` wholesale with
    -- `settings['rust-analyzer']`, so `init_options` alone gets silently discarded and
    -- lspMux has to be injected afterwards. Chain rather than clobber: that hook also
    -- registers the `rust-analyzer.runSingle` code lens command.
    local inherited_before_init = (vim.lsp.config[name] or {}).before_init

    return {
      cmd = function(dispatchers, config)
        config.lspmux = ensure_lspmux()
        if config.lspmux then return vim.lsp.rpc.connect(lspmux_host, lspmux_port)(dispatchers) end

        vim.notify(('lspmux is unreachable, running %s directly'):format(server), vim.log.levels.WARN)
        return vim.lsp.rpc.start(vim.list_extend({ server }, args or {}), dispatchers)
      end,

      before_init = function(params, config)
        if inherited_before_init then inherited_before_init(params, config) end
        if not config.lspmux then return end
        params.initializationOptions = vim.tbl_deep_extend('force', params.initializationOptions or {}, {
          lspMux = { version = '1', method = 'connect', server = server, args = args or {} },
        })
      end,
    }
  end

  -- Enable the following language servers
  --  Feel free to add/remove any LSPs that you want here. They will automatically be installed.
  --  See `:help lsp-config` for information about keys and how to configure
  ---@type table<string, vim.lsp.Config>
  local servers = {
    -- clangd = {},
    gopls = {},
    basedpyright = {
      settings = {
        basedpyright = {
          analysis = {
            diagnosticMode = 'openFilesOnly',
            typeCheckingMode = 'off',
            diagnosticSeverityOverrides = {
              reportUnusedImport = 'warning',
              reportUnusedVariable = 'info',
              reportUnusedParameter = 'info',
              reportMissingTypeStubs = 'none',
              reportUnknownVariableType = 'none',
              reportUnannotatedClassAttribute = 'none',
            },
          },
        },
      },
    },
    ruff = {
      trace = 'messages',
      init_options = {
        settings = {
          logLevel = 'debug',
        },
      },
    },
    -- rust-analyzer does not run as a child of nvim. It is owned by `lspmux`, a
    -- multiplexer running as the `lspmux.service` systemd user unit, which keeps one
    -- warm, already-indexed server per cargo workspace alive across nvim restarts.
    --   systemctl --user status lspmux    -- is it up?
    --   lspmux status                     -- live instances, clients, idle time
    --   lspmux reload                     -- rust-analyzer/reloadWorkspace
    -- Idle timeout lives in ~/.config/lspmux/config.toml.
    rust_analyzer = via_lspmux('rust_analyzer', 'rust-analyzer'),
    qmlls = {
      cmd = { 'qmlls6', '-E' },
    },
    zls = {},
    --
    -- Some languages (like typescript) have entire language plugins that can be useful:
    --    https://github.com/pmizio/typescript-tools.nvim
    --
    -- But for many setups, the LSP (`ts_ls`) will work just fine
    -- ts_ls = {},

    stylua = {}, -- Used to format Lua code

    -- Special Lua Config, as recommended by neovim help docs
    lua_ls = {
      on_init = function(client)
        client.server_capabilities.documentFormattingProvider = false -- Disable formatting (formatting is done by stylua)

        local path = client.workspace_folders and client.workspace_folders[1].name
        if path and path ~= vim.fn.stdpath 'config' and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc')) then return end

        -- Only the library files that are actually useful for editing Lua:
        -- Neovim's runtime (for `vim.*` APIs), lspconfig's settings type
        -- annotations, and Hyprland's `hl` API stubs in Hyprland workspaces.
        -- Indexing *all* of `runtimepath` adds thousands of plugin files and
        -- makes each cold start take tens of seconds to minutes.
        local library = { vim.env.VIMRUNTIME }
        local lspconfig_types = vim.api.nvim_get_runtime_file('lua/lspconfig/types', false)[1]
        if lspconfig_types then table.insert(library, lspconfig_types) end
        local hypr_stubs = '/usr/share/hypr/stubs'
        if path and vim.uv.fs_stat(path .. '/hyprland.lua') and vim.uv.fs_stat(hypr_stubs) then table.insert(library, hypr_stubs) end

        local current_settings = client.config.settings --[[@as lspconfig.settings.lua_ls]]
        client.config.settings.Lua = vim.tbl_deep_extend('force', current_settings.Lua, {
          runtime = {
            version = 'LuaJIT',
            path = { 'lua/?.lua', 'lua/?/init.lua' },
          },
          workspace = {
            checkThirdParty = false,
            library = library,
          },
        })
      end,
      ---@type lspconfig.settings.lua_ls
      settings = {
        Lua = {
          format = { enable = false }, -- Disable formatting (formatting is done by stylua)
        },
      },
    },
  }

  -- Mason is only a fallback: its bin dir goes at the *end* of PATH so system binaries
  -- win, and it only installs servers that the system doesn't provide (see below).
  require('mason').setup { PATH = 'append' }
  vim.keymap.set('n', '<leader>mn', '<Cmd>Mason<CR>', { desc = '[M]aso[n]' })

  -- Translates between nvim-lspconfig server names and mason.nvim package names (e.g. lua_ls <-> lua-language-server)
  require('mason-lspconfig').setup {
    automatic_enable = false, -- Change this to true if you want to automatically enable servers that are installed manually (e.g. via :Mason / :MasonInstall)
  }

  -- Servers that are configured above but must never be installed through Mason.
  local not_from_mason = {
    rust_analyzer = true, -- From rustup (`rustup component add rust-analyzer`), spawned by lspmux.
  }

  -- Ensure the servers and tools above are installed, unless the system already has them
  --
  -- To check the current status of installed tools and/or manually install
  -- other tools, you can run
  --    :Mason
  --
  -- You can press `g?` for help in this menu.
  local system_bin = require 'custom.system_bin'
  local ensure_installed = vim.tbl_filter(function(name)
    if not_from_mason[name] then return false end
    -- `cmd` overrides above take precedence over nvim-lspconfig's defaults (e.g. qmlls6).
    local cmd = servers[name].cmd or (vim.lsp.config[name] or {}).cmd
    return type(cmd) ~= 'table' or not system_bin.on_system(cmd[1])
  end, vim.tbl_keys(servers))
  vim.list_extend(ensure_installed, {
    -- You can add other tools here that you want Mason to install
  })

  require('mason-tool-installer').setup { ensure_installed = ensure_installed }

  for name, server in pairs(servers) do
    vim.lsp.config(name, server)
    vim.lsp.enable(name)
  end

  -- Typescript plugin
  vim.pack.add { gh 'pmizio/typescript-tools.nvim' }
  require('typescript-tools').setup {}
end

-- ============================================================
-- SECTION 7: FORMATTING
-- conform.nvim setup and keymap
-- ============================================================
do
  -- [[ Formatting ]]
  vim.pack.add { gh 'stevearc/conform.nvim' }
  require('conform').setup {
    notify_on_error = false,
    format_on_save = function(bufnr)
      -- Disable "format_on_save lsp_fallback" for languages that don't
      -- have a well standardized coding style. You can add additional
      -- languages here or re-enable it for the disabled ones.
      local disable_filetypes = { c = true, cpp = true, html = true }
      if disable_filetypes[vim.bo[bufnr].filetype] then
        return nil
      else
        return { timeout_ms = 500 }
      end
    end,
    default_format_opts = {
      lsp_format = 'fallback', -- Use external formatters if configured below, otherwise use LSP formatting. Set to `false` to disable LSP formatting entirely.
    },
    -- You can also specify external formatters in here.
    formatters_by_ft = {
      lua = { 'stylua' },
      -- Conform can also run multiple formatters sequentially
      python = { 'ruff_format', 'ruff_fix' },
      --
      -- You can use 'stop_after_first' to run the first available formatter from the list
      -- javascript = { "prettierd", "prettier", stop_after_first = true },
    },
  }

  vim.keymap.set({ 'n', 'v' }, '<leader>f', function() require('conform').format { async = true } end, { desc = '[F]ormat buffer' })
end

-- ============================================================
-- SECTION 8: AUTOCOMPLETE & SNIPPETS
-- blink.cmp and luasnip setup
-- ============================================================
do
  -- [[ Snippet Engine ]]

  -- NOTE: You can also specify plugin using a version range for its git tag.
  --  See `:help vim.version.range()` for more info
  vim.pack.add { { src = gh 'L3MON4D3/LuaSnip', version = vim.version.range '2.*' } }
  require('luasnip').setup {}

  -- `friendly-snippets` contains a variety of premade snippets.
  --    See the README about individual language/framework/plugin snippets:
  --    https://github.com/rafamadriz/friendly-snippets
  vim.pack.add { gh 'rafamadriz/friendly-snippets' }
  do
    local ls = require 'luasnip'
    -- the shortcuts for snippet jumps that i am used to
    vim.keymap.set({ 'i', 's' }, '<C-L>', function() ls.jump(1) end, { silent = true })
    vim.keymap.set({ 'i', 's' }, '<C-H>', function() ls.jump(-1) end, { silent = true })

    require('luasnip.loaders.from_vscode').lazy_load()
  end

  -- [[ Autocomplete Engine ]]
  vim.pack.add { { src = gh 'saghen/blink.cmp', version = vim.version.range '1.*' } }
  require('blink.cmp').setup {
    keymap = {
      -- 'default' (recommended) for mappings similar to built-in completions
      --   <c-y> to accept ([y]es) the completion.
      --    This will auto-import if your LSP supports it.
      --    This will expand snippets if the LSP sent a snippet.
      -- 'super-tab' for tab to accept
      -- 'enter' for enter to accept
      -- 'none' for no mappings
      --
      -- For an understanding of why the 'default' preset is recommended,
      -- you will need to read `:help ins-completion`
      --
      -- No, but seriously. Please read `:help ins-completion`, it is really good!
      --
      -- All presets have the following mappings:
      -- <tab>/<s-tab>: move to right/left of your snippet expansion
      -- <c-space>: Open menu or open docs if already open
      -- <c-n>/<c-p> or <up>/<down>: Select next/previous item
      -- <c-e>: Hide menu
      -- <c-k>: Toggle signature help
      --
      -- See `:help blink-cmp-config-keymap` for defining your own keymap
      preset = 'default',

      -- For more advanced Luasnip keymaps (e.g. selecting choice nodes, expansion) see:
      --    https://github.com/L3MON4D3/LuaSnip?tab=readme-ov-file#keymaps
    },

    appearance = {
      -- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
      -- Adjusts spacing to ensure icons are aligned
      nerd_font_variant = 'mono',
    },

    completion = {
      -- By default, you may press `<c-space>` to show the documentation.
      -- Optionally, set `auto_show = true` to show the documentation after a delay.
      documentation = { auto_show = false, auto_show_delay_ms = 500 },
    },

    sources = {
      default = { 'lsp', 'path', 'snippets' },
    },

    snippets = { preset = 'luasnip' },

    -- Blink.cmp includes an optional, recommended rust fuzzy matcher,
    -- which automatically downloads a prebuilt binary when enabled.
    --
    -- By default, we use the Lua implementation instead, but you may enable
    -- the rust implementation via `'prefer_rust_with_warning'`
    --
    -- See `:help blink-cmp-config-fuzzy` for more information
    fuzzy = { implementation = 'prefer_rust_with_warning' },

    -- Shows a signature help window while you type arguments for a function
    signature = { enabled = true },
  }
end

-- ============================================================
-- SECTION 9: TREESITTER
-- Parser installation, syntax highlighting, folds, indentation
-- ============================================================
do
  -- [[ Configure Treesitter ]]
  --  Used to highlight, edit, and navigate code
  --
  --  See `:help nvim-treesitter-intro`

  -- NOTE: You can also specify a branch or a specific commit
  vim.pack.add { { src = gh 'nvim-treesitter/nvim-treesitter', version = 'main' } }

  -- Ensure basic parsers are installed
  local parsers = { 'bash', 'c', 'diff', 'html', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'query', 'vim', 'vimdoc' }
  require('nvim-treesitter').install(parsers)

  ---@param buf integer
  ---@param language string
  local function treesitter_try_attach(buf, language)
    -- Check if the buffer is valid (might not be after install completes)
    if not vim.api.nvim_buf_is_valid(buf) then return end

    -- Check if a parser exists and load it
    if not vim.treesitter.language.add(language) then return end

    -- Enable syntax highlighting and other treesitter features
    vim.treesitter.start(buf, language)

    -- Enable treesitter based folds
    -- For more info on folds see `:help folds`
    -- vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    -- vim.wo.foldmethod = 'expr'

    -- Check if treesitter indentation is available for this language, and if so enable it
    -- in case there is no indent query, the indentexpr will fallback to the vim's built in one
    local has_indent_query = vim.treesitter.query.get(language, 'indents') ~= nil

    -- Enable treesitter based indentation
    if has_indent_query then vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()" end
  end

  local available_parsers = require('nvim-treesitter').get_available()
  vim.api.nvim_create_autocmd('FileType', {
    callback = function(args)
      local buf, filetype = args.buf, args.match

      local language = vim.treesitter.language.get_lang(filetype)
      if not language then return end

      local installed_parsers = require('nvim-treesitter').get_installed 'parsers'

      if vim.tbl_contains(installed_parsers, language) then
        -- Enable the parser if it is already installed
        treesitter_try_attach(buf, language)
      elseif vim.tbl_contains(available_parsers, language) then
        -- If a parser is available in `nvim-treesitter`, auto-install it and enable it after the installation is done
        require('nvim-treesitter').install(language):await(function() treesitter_try_attach(buf, language) end)
      else
        -- Try to enable treesitter features in case the parser exists but is not available from `nvim-treesitter`
        treesitter_try_attach(buf, language)
      end
    end,
  })
end

-- ============================================================
-- SECTION 10: OPTIONAL EXAMPLES / NEXT STEPS
-- kickstart.plugins.* examples
-- ============================================================
do
  -- The following comments only work if you have downloaded the kickstart repo, not just copy pasted the
  -- init.lua. If you want these files, they are in the repository, so you can just download them and
  -- place them in the correct locations.

  -- NOTE: Next step on your Neovim journey: Add/Configure additional plugins for Kickstart
  --
  --  Here are some example plugins that I've included in the Kickstart repository.
  --  Uncomment any of the lines below to enable them (you will need to restart nvim).
  --
  require 'kickstart.plugins.debug'
  -- require 'kickstart.plugins.indent_line'
  -- require 'kickstart.plugins.lint'
  require 'kickstart.plugins.autopairs'
  require 'kickstart.plugins.neo-tree'

  -- NOTE: You can add your own plugins, configuration, etc. in `lua/custom/plugins/*.lua`.
  --
  -- For independent modules, uncomment the convenience loader:
  require 'custom.plugins'
  --
  -- `custom.plugins` automatically loads files from that directory, but their
  -- order is unspecified. If plugins depend on each other, keep them in the same
  -- file and put their `vim.pack.add()` and `setup()` calls in the required order.
  --
  -- If separate modules need a specific order, require them explicitly instead:
  -- require 'custom.plugins.colorscheme'
  -- require 'custom.plugins.ui'
  -- require 'custom.plugins.git'
end

vim.keymap.set('n', '<leader>pp', function() vim.pack.update() end, { desc = '[P]lugins: check for u[p]dates' })

-- Dropping a `vim.pack.add()` call leaves the plugin installed: it stays on disk and in the
-- lockfile forever, just never loaded. This collects everything nothing claims any more.
-- Safe to run only because this config has no lazy-loading, so by the time a keymap can
-- fire, every `vim.pack.add()` that will ever run has already run.
vim.keymap.set('n', '<leader>pc', function()
  local installed = vim.pack.get(nil, { info = false })

  -- No separate sweep for directories missing from the lockfile is needed: `vim.pack.add()`
  -- repairs the lockfile from whatever is on disk at startup, so an untracked plugin either
  -- gets adopted into the lockfile (and shows up right here) or makes nvim fail to start
  -- outright, which no keymap could help with anyway.
  local orphans = {} ---@type string[]
  for _, plugin in ipairs(installed) do
    if not plugin.active then table.insert(orphans, plugin.spec.name) end
  end
  table.sort(orphans)

  if #orphans == 0 then
    vim.notify(('vim.pack: nothing to clean, all %d plugins are in use.'):format(#installed))
    return
  end

  local pack_dir = installed[1] and vim.fs.dirname(installed[1].path) or '?'
  local prompt = { ('Delete %d unused plugin(s) from %s?'):format(#orphans, vim.fn.fnamemodify(pack_dir, ':~')), '' }
  for _, name in ipairs(orphans) do
    table.insert(prompt, '  ' .. name)
  end

  if vim.fn.confirm(table.concat(prompt, '\n'), '&Delete\n&Cancel', 2) ~= 1 then
    vim.notify 'vim.pack: clean cancelled.'
    return
  end

  -- Removes the plugin directory and drops its lockfile entry.
  vim.pack.del(orphans)
end, { desc = '[P]lugins: [C]lean unused' })

vim.api.nvim_create_user_command('LspInfo', function()
  local clients = vim.lsp.get_clients { bufnr = 0 }

  if #clients == 0 then
    vim.print 'No LSP clients attached to this buffer'
    return
  end

  local lines = { 'LSP clients attached:' }

  for _, client in ipairs(clients) do
    table.insert(lines, string.format('• %s (id: %d)', client.name, client.id))
  end

  vim.print(table.concat(lines, '\n'))
end, {})

require('custom.keyboard_layout').copy_remaining_mappings()

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
