" Syntax higlighting
syntax off

" Parens matching
set matchpairs=

" Cursor look
let &t_ti .= "\<Esc>[2 q" " On Vim startup (normal mode): block
let &t_SI  = "\<Esc>[6 q" " Insert mode: vertical line
let &t_EI  = "\<Esc>[2 q" " Back to normal mode: block
let &t_te .= "\<Esc>[2 q" " Leave terminal with block after quitting Vim

" Cursor change speed when switching normal/insert mode
set timeoutlen=50

" Indentation
set tabstop=4    " tab is 4 columns
set autoindent
set shiftwidth=4 " for autoident

" Toggle coding mode with F3 
nnoremap <F3> :call CodeMode()<CR>

" Toggle coding mode
function! CodeMode()
    if &textwidth == 0
        set textwidth=79
        set colorcolumn=80
        set number
        set cursorline
    else
        set textwidth=0
        set colorcolumn=
        set nonumber
        set nocursorline
    endif
endfunction

" Handle Go imports and format on save
autocmd BufWritePre *.go call s:GoImports()

" Run goimports preserving cursor and scroll position
function! s:GoImports()
  let l:view = winsaveview()
  silent! %!goimports
  call winrestview(l:view)
endfunction
