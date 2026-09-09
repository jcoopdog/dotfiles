IBLDisable
nnoremap <buffer> <CR> <Plug>(neorg.esupports.hop.hop-link.drop)
nnoremap <buffer> <M-CR> <Plug>(neorg.esupports.hop.hop-link.tab-drop)
nnoremap <buffer> <, <Plug>(neorg.promo.demote)
nnoremap <buffer> << <Plug>(neorg.promo.demote.nested)
nnoremap <buffer> >; <Plug>(neorg.promo.promote)
nnoremap <buffer> >> <Plug>(neorg.promo.promote.nested)
vnoremap <buffer> < <Plug>(neorg.promo.demote.range)
vnoremap <buffer> > <Plug>(neorg.promo.promote.range)
nnoremap <buffer> <C-Space> <Plug>(neorg.qol.todo-items.todo.task.cycle)
nnoremap <buffer> <leader>x <cmd>Neorg toggle-concealer<cr>
nnoremap <buffer> <leader>t <cmd>Neorg toc<cr>
inoremap <buffer> <M-CR> <Plug>(neorg.itero.next-iteration)
set nolist
set spell
set wrap
set softtabstop=2
set tabstop=2
set shiftwidth=2
