require('multicursor-next')
require('configs')
require('keymaps')
require('autocmds')
require('plugins')
require('lsp')

-- SSH setup note for `:connect`
-- cat ~/.ssh/id_ed25519.pub | ssh name@host 'umask 077; mkdir -p ~/.ssh; cat >> ~/.ssh/authorized_keys'
