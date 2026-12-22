local gitsigns = require('gitsigns')
gitsigns.setup {}
vim.keymap.set('n', '<leader>gB', gitsigns.blame, { desc = 'Toggle git blame' })
vim.keymap.set('n', '[c', function() gitsigns.nav_hunk('prev') end, { desc = 'Jump to previous git Change (hunk)' })
vim.keymap.set('n', ']c', function() gitsigns.nav_hunk('next') end, { desc = 'Jump to next git Change (hunk)' })

vim.keymap.set('n', '<leader>gd', ':CodeDiff<CR>', { desc = 'Toggle git split code diff' })
vim.keymap.set('n', '<leader>gD', ':DiffBanditGit<CR>', { desc = 'Toggle DiffBandit git diff' })
vim.keymap.set('n', '<leader>gl', ':Gitsigns toggle_linehl<CR>', { desc = 'Toggle git line highlight' })
