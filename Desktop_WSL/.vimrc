" GUI configuratio
set guifont=Consolas:h9:cANSI
set mousehide
set ttymouse=xterm2
set grepprg=internal

set cindent
set nosmartindent
set autoindent
set expandtab
set shiftwidth=2
set softtabstop=2
set tabstop=2
set cinkeys=!^F
set nobackup
set nowritebackup
set noswapfile
set nowrap
set ruler
set diffopt+=iwhite
set nu
syntax on

set <Del>=
set <Home>=
set <End>=

"Matches the pairs listed below
"source /users/pghamami/bin/matchit.vim
"  let b:match_ignorecase=0
"  let b:match_words=
"    \ '\<begin\>:\<end\>,' .
"    \ '\<ROGUE_TABLE_BEGIN\>:\<ROGUE_TABLE_END\>,' .
"    \ '\<ROGUE_DECLARATIONS_BEGIN\>:\<ROGUE_DECLARATIONS_END\>,' .
"    \ '\<ROGUE_LOGIC_BEGIN\>:\<ROGUE_LOGIC_END\>,' .
"    \ '\<case\>\|\<casex\>\|\<casez\>:\<endcase\>,' .
"    \ '\<module\>:\<endmodule\>,' .
"    \ '\<if.*begin\>:\<end\>,' .
"    \ '\<else if.*begin\>:\<end\>,' .
"    \ '\<function\>:\<endfunction\>,' .
"    \ '\<generate\>:\<endgenerate\>,' .
"    \ '\<task\>:\<endtask\>,' .
"    \ '\<package\>:\<endpackage\>,' .
"    \ '\<property\>:\<endproperty\>,' .
"    \ '\<specify\>:\<endspecify\>'

"Adds Tabular path
set runtimepath+=$HOME/.vim/ftplugin/godlygeek-tabular-ad2a5a1/

" CtrlP
set runtimepath+=$HOME/.vim/bundle/ctrlp.vim
let g:ctrlp_map = '<c-p>'
"let g:ctrlp_cmd = 'CtrlP d:/mtip_proj'
"let g:ctrlp_root_markers = ['bluepearl_mtip_defaults.tcl', 'CVS']
let g:ctrlp_root_markers = ['.git']
"let g:ctrlp_root_markers = ['mtip_proj']
"let g:ctrlp_user_command = 'dir %s /-n /b /s /a-d'  " Windows
"let g:ctrlp_user_command = 'dir d:\\mtip_proj /-n /b /s /a-d | findstr /l /c:".sv" /c:".verilog" /c:".v"' 
let g:ctrlp_custom_ignore = {
  \ 'dir':  '\v[\/](CVS|work|Results|simulation|simulation_verilog|synthesis|lint|bluepearl|backup|vcs|quartus|quartus_verilog)$',
  \ 'file': '\v\.(exe|so|dll|prj|pui|log|bat|bps|sdc|xml|bak|do|txt|vhd|html|gif|lnk)$'
  \ }


set pastetoggle=<f12>
map <F5> :set hls!<bar>set hls?<CR>
map <F6> :set diffopt+=iwhite<CR>
map <F7> :set diffopt-=iwhite<CR>
map <F8> :windo set scrollbind<bar>windo set noscrollbind<CR>

"disable the f$3king bell
set visualbell t_vb=

"opens a module as long as it is in the same directory
"cmap gf :bel sp <cfile>.*<CR>

highlight Search term=reverse ctermbg=lightblue
set hlsearch

colorscheme desert
"colorscheme torte
"colorscheme koehler
"colorscheme carbonized-dark

" echo $VIMRUNTIME
" so $VIMRUNTIME/syntax/systemverilog.vim
" so $HOME/.vim/syntax/systemverilog.vim

" au BufRead,BufNewFile *.v,*.vh,*.sv,*.svh,*.vm,*.vf,*.vpp,*.vp,*.vnew,*.verilog       set filetype=systemverilog

"au Syntax v runtime! syntax/systemverilog.vim
"au Syntax sv runtime! syntax/systemverilog.vim
"au Syntax svh runtime! syntax/systemverilog.vim
"au Syntax vpp runtime! syntax/systemverilog.vim
"au Syntax svpp runtime! syntax/systemverilog.vim
"au Syntax svhpp runtime! syntax/systemverilog.vim

"au Syntax vm runtime! syntax/systemverilog.vim
"au Syntax vf runtime! syntax/systemverilog.vim
"au Syntax vc runtime! syntax/systemverilog.vim

" Do not break lines:
set textwidth=0

" Remember the last position of a file
if has("autocmd")
  au BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g'\"" | endif
endif

command! -nargs=? -range Dec2hex call s:Dec2hex(<line1>, <line2>, '<args>')
function! s:Dec2hex(line1, line2, arg) range
  if empty(a:arg)
    if histget(':', -1) =~# "^'<,'>" && visualmode() !=# 'V'
      let cmd = 's/\%V\<\d\+\>/\=printf("0x%x",submatch(0)+0)/g'
    else
      let cmd = 's/\<\d\+\>/\=printf("0x%x",submatch(0)+0)/g'
    endif
    try
      execute a:line1 . ',' . a:line2 . cmd
    catch
      echo 'Error: No decimal number found'
    endtry
  else
    echo printf('%x', a:arg + 0)
  endif
endfunction

command! -nargs=? -range Hex2dec call s:Hex2dec(<line1>, <line2>, '<args>')
function! s:Hex2dec(line1, line2, arg) range
  if empty(a:arg)
    if histget(':', -1) =~# "^'<,'>" && visualmode() !=# 'V'
      let cmd = 's/\%V0x\x\+/\=submatch(0)+0/g'
    else
      let cmd = 's/0x\x\+/\=submatch(0)+0/g'
    endif
    try
      execute a:line1 . ',' . a:line2 . cmd
    catch
      echo 'Error: No hex number starting "0x" found'
    endtry
  else
    echo (a:arg =~? '^0x') ? a:arg + 0 : ('0x'.a:arg) + 0
  endif
endfunction

