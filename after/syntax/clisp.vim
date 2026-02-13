if exists("b:amoebum_commonlisp_loaded") || exists("b:amoebum_commonlisp_loading")
  finish
endif

let b:amoebum_commonlisp_loading = 1

" Ensure clisp filetype gets the same richer Common Lisp syntax.
unlet! b:current_syntax
runtime! syntax/commonlisp.vim

unlet b:amoebum_commonlisp_loading
let b:amoebum_commonlisp_loaded = 1
