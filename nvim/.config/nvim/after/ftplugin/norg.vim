IBLDisable
nmap <buffer> <CR> <Plug>(neorg.esupports.hop.hop-link.drop)
nmap <buffer> <M-CR> <Plug>(neorg.esupports.hop.hop-link.tab-drop)
nmap <buffer> <, <Plug>(neorg.promo.demote)
nmap <buffer> << <Plug>(neorg.promo.demote.nested)
nmap <buffer> >; <Plug>(neorg.promo.promote)
nmap <buffer> >> <Plug>(neorg.promo.promote.nested)
vmap <buffer> < <Plug>(neorg.promo.demote.range)
vmap <buffer> > <Plug>(neorg.promo.promote.range)
nmap <buffer> <C-Space> <Plug>(neorg.qol.todo-items.todo.task-cycle)
nnoremap <buffer> <leader>x <cmd>Neorg toggle-concealer<cr>
nnoremap <buffer> <leader>t <cmd>Neorg toc<cr>
imap <buffer> <M-CR> <Plug>(neorg.itero.next-iteration)
set nolist
set spell
set wrap
set softtabstop=2
set tabstop=2
set shiftwidth=2
