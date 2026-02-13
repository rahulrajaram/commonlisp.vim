if exists("b:amoebum_commonlisp_loaded") || exists("b:amoebum_commonlisp_loading")
  finish
endif

let b:amoebum_commonlisp_loading = 1

" Replace baseline lisp syntax with the richer Common Lisp syntax.
unlet! b:current_syntax
runtime! syntax/commonlisp.vim

unlet b:amoebum_commonlisp_loading
let b:amoebum_commonlisp_loaded = 1
