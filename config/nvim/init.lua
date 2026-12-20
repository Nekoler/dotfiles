vim.api.nvim_set_hl(0, 'Normal', { bg = 'none' })
vim.api.nvim_set_hl(0, 'Whitespace', { fg = '#606060' })
vim.opt.cursorline = true
vim.opt.expandtab = true
vim.opt.foldenable = false
vim.opt.list = true
vim.opt.listchars = { space = '·', tab = '¦ ' }
vim.opt.number = true
vim.opt.numberwidth = 1
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.tabstop = 4
vim.opt.wrap = false

vim.keymap.set('n', '<C-q>', ':q<CR>')
vim.keymap.set('n', 'q', ':q<CR>')
vim.keymap.set('n', 'w', ':w<CR>')

vim.api.nvim_create_autocmd('FileType', {
    pattern = { 'sh' },
    callback = function(argv)
        vim.opt.expandtab = false
    end
})

local MAX_SIZE = 10 * 1024 * 1024
vim.api.nvim_create_autocmd('BufReadPre', {
    callback = function(argv)
        local stat = vim.uv.fs_stat(argv.file)
        if stat.size > MAX_SIZE then
            vim.fn.confirm('Too Large File', '&Quit')
            vim.cmd('q')
        end
    end
})
