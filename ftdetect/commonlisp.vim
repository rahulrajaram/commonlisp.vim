augroup amoebum_commonlisp_ftdetect
  autocmd!

  " Common Lisp source/system files.
  autocmd BufRead,BufNewFile *.lisp,*.lsp,*.cl,*.asd set filetype=commonlisp

  " Common Lisp startup files.
  autocmd BufRead,BufNewFile .sbclrc,.clisprc,.ccl-init.lisp set filetype=commonlisp

  " Shebang-based detection for executable scripts.
  autocmd BufRead,BufNewFile * if getline(1) =~# '^#!.\{-}\<\(sbcl\|clisp\|ecl\|ccl\|ros\)\>' | set filetype=commonlisp | endif
augroup END
