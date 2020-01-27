" Vundle
filetype off
set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()

Plugin 'scrooloose/nerdtree'
Plugin 'ryanoasis/vim-devicons'
Plugin 'neomake/neomake'
" Plugin 'jakedouglas/exuberant-ctags'

Plugin 'vim-airline/vim-airline'
Plugin 'vim-airline/vim-airline-themes'
Plugin 'tpope/vim-fugitive'
Plugin 'tpope/vim-git'
Plugin 'jewes/Conque-Shell'
Plugin 'whatyouhide/vim-gotham'
Plugin 'vim-scripts/gdbmgr'
Plugin 'fatih/vim-go'
Plugin 'buoto/gotests-vim'
Plugin 'majutsushi/tagbar'
Plugin 'amiorin/vim-project'
Plugin 'klen/python-mode'
Plugin 'wakatime/vim-wakatime'
Plugin 'tpope/vim-ragtag'
Plugin 'tpope/vim-surround'
Plugin 'adelarsq/vim-matchit'
Plugin 'scrooloose/nerdcommenter'

call vundle#end()          
filetype plugin indent on    

syntax enable
set nocompatible
set cindent
set noexpandtab
set tabstop=4
set shiftwidth=4
set et
set sw=4
set smarttab
set bs=2
set sm!
set number
set hidden
" colors dracula
colors gotham
set background=dark
set termguicolors

" Transparent background in vim:
" hi Normal guibg=NONE ctermbg=NONE
" hi Normal guibg=NONE ctermbg=gray

" Highlight current line 
set cursorline

" Airline
set t_Co=256
set laststatus=2
let g:airline_powerline_fonts = 1
if !exists('g:airline_symbols')
    let g:airline_symbols = {}
endif
"let g:airline_theme = 'dracula'
let g:airline_theme = 'gotham'
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#buffer_nr_show = 1

" unicode symbols
let g:airline_left_sep = '»'
let g:airline_left_sep = '▶'
let g:airline_right_sep = '«'
let g:airline_right_sep = '◀'
let g:airline_symbols.linenr = '␊'
let g:airline_symbols.linenr = '␤'
let g:airline_symbols.linenr = '¶'
let g:airline_symbols.branch = '⎇'
let g:airline_symbols.paste = 'ρ'
let g:airline_symbols.paste = 'Þ'
let g:airline_symbols.paste = '∥'
let g:airline_symbols.whitespace = 'Ξ'

" airline symbols
let g:airline_left_sep = ''
let g:airline_left_alt_sep = ''
let g:airline_right_sep = ''
let g:airline_right_alt_sep = ''
let g:airline_symbols.branch = ''
let g:airline_symbols.readonly = ''
let g:airline_symbols.linenr = ''

" NERDTree
map <C-n> :NERDTreeToggle<CR>
autocmd bufenter * if (winnr("$") == 1 && exists("b:NERDTree") && b:NERDTree.isTabTree()) | q | endif

" tagbar
nmap <C-m> :TagbarToggle<CR>

" YouCompleteMe
let g:ycm_autoclose_preview_window_after_insertion = 1

" Tab control
nnoremap <C-S-tab> :tabprevious<CR>
nnoremap <C-tab>   :tabnext<CR>
nnoremap <C-t>     :tabnew<CR>
inoremap <C-S-tab> <Esc>:tabprevious<CR>i
inoremap <C-tab>   <Esc>:tabnext<CR>i
inoremap <C-t>     <Esc>:tabnew<CR>

" Split contorl
nnoremap <C-j> <C-W>j
nnoremap <C-k> <C-W>k
nnoremap <C-h> <C-W>h
nnoremap <C-l> <C-W>l

" Disable arrow keys
for prefix in ['i', 'n', 'v']
    for key in ['<Up>', '<Down>', '<Left>', '<Right>']
        execute prefix . "noremap " . key . " <Nop>"
    endfor
endfor

" Folding
set foldenable
set foldclose=""
set foldcolumn=1
set foldlevel=10
set foldlevelstart=10
set foldmethod=indent
set foldopen=block,hor,mark,percent,quickfix,search,tag,undo

" nercommenter
let g:NERDCustomDelimiters = { 'c': { 'left': '// ','right': '' } }
let g:NERDSpaceDelims = 1
