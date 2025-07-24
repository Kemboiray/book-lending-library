let SessionLoad = 1
let s:so_save = &g:so | let s:siso_save = &g:siso | setg so=0 siso=0 | setl so=-1 siso=-1
let v:this_session=expand("<sfile>:p")
silent only
silent tabonly
cd ~/Projects/book-lending-library
if expand('%') == '' && !&modified && line('$') <= 1 && getline(1) == ''
  let s:wipebuf = bufnr('%')
endif
let s:shortmess_save = &shortmess
set shortmess+=aoO
badd +26 ~/Projects/book-lending-library/app/policies/user_policy.rb
badd +9 ~/Projects/book-lending-library/app/controllers/users_controller.rb
badd +1 ~/Projects/book-lending-library/app/controllers/application_controller.rb
badd +1 ~/Projects/book-lending-library/app/controllers/books_controller.rb
argglobal
%argdel
$argadd ~/Projects/book-lending-library/app/policies/application_policy.rb
$argadd ~/Projects/book-lending-library/app/policies/book_policy.rb
$argadd ~/Projects/book-lending-library/app/policies/borrowing_policy.rb
$argadd ~/Projects/book-lending-library/app/policies/user_policy.rb
edit ~/Projects/book-lending-library/app/controllers/books_controller.rb
wincmd t
let s:save_winminheight = &winminheight
let s:save_winminwidth = &winminwidth
set winminheight=0
set winheight=1
set winminwidth=0
set winwidth=1
argglobal
if bufexists(fnamemodify("~/Projects/book-lending-library/app/controllers/books_controller.rb", ":p")) | buffer ~/Projects/book-lending-library/app/controllers/books_controller.rb | else | edit ~/Projects/book-lending-library/app/controllers/books_controller.rb | endif
if &buftype ==# 'terminal'
  silent file ~/Projects/book-lending-library/app/controllers/books_controller.rb
endif
balt ~/Projects/book-lending-library/app/controllers/application_controller.rb
setlocal foldmethod=expr
setlocal foldexpr=v:lua.require'lazyvim.util'.ui.foldexpr()
setlocal foldmarker={{{,}}}
setlocal foldignore=#
setlocal foldlevel=99
setlocal foldminlines=1
setlocal foldnestmax=20
setlocal foldenable
1
sil! normal! zo
51
sil! normal! zo
52
sil! normal! zo
53
sil! normal! zo
let s:l = 1 - ((0 * winheight(0) + 21) / 42)
if s:l < 1 | let s:l = 1 | endif
keepjumps exe s:l
normal! zt
keepjumps 1
normal! 0
tabnext 1
if exists('s:wipebuf') && len(win_findbuf(s:wipebuf)) == 0 && getbufvar(s:wipebuf, '&buftype') isnot# 'terminal'
  silent exe 'bwipe ' . s:wipebuf
endif
unlet! s:wipebuf
set winheight=1 winwidth=20
let &shortmess = s:shortmess_save
let &winminheight = s:save_winminheight
let &winminwidth = s:save_winminwidth
let s:sx = expand("<sfile>:p:r")."x.vim"
if filereadable(s:sx)
  exe "source " . fnameescape(s:sx)
endif
let &g:so = s:so_save | let &g:siso = s:siso_save
set hlsearch
nohlsearch
doautoall SessionLoadPost
unlet SessionLoad
" vim: set ft=vim :
