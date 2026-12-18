-- Make commands and mappings work while the system keyboard layout is Russian (ЙЦУКЕН).
--
-- 'langmap' alone only covers built-in commands: Neovim applies it to mapping lookup for
-- single-byte characters only, and Cyrillic is multibyte in UTF-8, so no mapping would fire.
-- langmapper.nvim fills that gap by registering a Russian-layout copy of every mapping.
local M = {}

-- Characters produced by the same physical keys, in the same order. Punctuation that both
-- layouts can produce ('.', ',', '/', '?', ';', ...) is deliberately absent: translating it
-- would break those commands on the English layout.
local ru = [[ёйцукенгшщзхъфывапролджэячсмитьбюЁЙЦУКЕНГШЩЗХЪФЫВАПРОЛДЖЭЯЧСМИТЬБЮ]]
local en = [[`qwertyuiop[]asdfghjkl;'zxcvbnm,.~QWERTYUIOP{}ASDFGHJKL:"ZXCVBNM<>]]

-- Lua patterns for the sources of plugins that read *command* keys with `getcharstr()` instead
-- of going through mappings: which-key reads every key after a prefix such as <leader>, mini.ai
-- reads the textobject id. Other readers (mini.jump, mini.surround) read a target character
-- from the text, so they must keep receiving Cyrillic untouched.
local command_key_readers = { '/which%-key/', '/mini/ai%.lua$' }

--- Does `lhs` contain Cyrillic, i.e. is it a Russian-layout copy of a mapping?
---@param lhs string
---@return boolean
function M.is_translated_lhs(lhs) return lhs:find '[\208\209]' ~= nil end

--- Translate a single Cyrillic character to the Latin character on the same key.
---@param char string
---@return string
function M.to_latin(char)
  if vim.fn.strchars(char) ~= 1 or not M.is_translated_lhs(char) then return char end
  return vim.fn.tr(char, ru, en)
end

local function langmap()
  local function escape(char) return (char:gsub('[;,"|\\]', '\\%0')) end
  local en_chars = vim.fn.split(en, '\\zs')
  local parts = {}
  for i, ru_char in ipairs(vim.fn.split(ru, '\\zs')) do
    table.insert(parts, escape(ru_char) .. escape(en_chars[i]))
  end
  return table.concat(parts, ',')
end

local function called_from_command_key_reader()
  -- 1 is this function, 2 the `getcharstr` wrapper, 3+ its caller (possibly through `pcall`).
  for level = 3, 5 do
    local info = debug.getinfo(level, 'S')
    if not info then return false end
    for _, pattern in ipairs(command_key_readers) do
      if info.source:find(pattern) then return true end
    end
  end
  return false
end

--- Must run after the leaders are set and before any mapping is defined: langmapper wraps the
--- keymap API, so only mappings created after this call are copied automatically.
function M.setup()
  vim.o.langmap = langmap()

  vim.pack.add { 'https://github.com/Wansmer/langmapper.nvim' }
  require('langmapper').setup { use_layouts = { 'ru' } }

  local getcharstr = vim.fn.getcharstr
  vim.fn.getcharstr = function(...) ---@diagnostic disable-line: duplicate-set-field
    local char = getcharstr(...)
    if called_from_command_key_reader() then return M.to_latin(char) end
    return char
  end
end

--- Copy mappings that were created before `setup()` or not through the Lua keymap API
--- (Neovim's default mappings, Vimscript plugins). Call at the very end of 'init.lua'.
function M.copy_remaining_mappings() require('langmapper').automapping { global = true, buffer = false } end

return M
