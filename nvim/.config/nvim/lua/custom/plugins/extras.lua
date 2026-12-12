local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add {
  gh 'mikavilpas/yazi.nvim',
  gh 'kdheepak/lazygit.nvim',
  gh 'stevearc/oil.nvim',
  gh 'folke/trouble.nvim',
  gh 'folke/flash.nvim',
}

local hipatterns = require 'mini.hipatterns'
hipatterns.setup { highlighters = { hex_color = hipatterns.gen_highlighter.hex_color() } }

require('oil').setup {}
vim.keymap.set('n', '-', '<cmd>Oil<CR>', { desc = 'Open parent directory (Oil)' })

require('trouble').setup {}
vim.keymap.set('n', '<leader>xx', '<cmd>Trouble diagnostics toggle<CR>', { desc = 'Diagnostics (Trouble)' })

require('flash').setup {}
vim.keymap.set({ 'n', 'x', 'o' }, '<leader>j', function() require('flash').jump() end, { desc = 'Flash jump' })

vim.keymap.set('n', '<leader>y', function() require('yazi').yazi() end, { desc = 'Open [Y]azi' })
vim.keymap.set('n', '<leader>gg', '<cmd>LazyGit<CR>', { desc = 'Lazy[G]it' })
