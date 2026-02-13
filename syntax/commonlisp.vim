if exists("b:current_syntax")
  finish
endif

" Start from Vim's built-in lisp syntax, then add Common Lisp specific groups.
runtime! syntax/lisp.vim
unlet! b:current_syntax

" The builtin lisp syntax aggressively classifies almost everything as lispFunc/lispDecl/lispKey.
" Clear those broad groups so Common Lisp-specific groups below can take effect.
silent! syn clear lispFunc
silent! syn clear lispDecl
silent! syn clear lispKey
silent! syn clear lispSymbol

" Ensure our Common Lisp groups are considered inside list regions.
syn cluster lispAtomCluster add=clReaderConditional,clReaderMacro,clDispatchMacro,clUninternedSymbol
syn cluster lispBaseListCluster add=clReaderConditional,clReaderMacro,clDispatchMacro,clUninternedSymbol,clKeywordSymbol,clPackageSymbol,clSpecialVar,clGlobalConst,clCharLiteral,clQuote,clUnquote,clQuotedSymbol,clRatio,clInteger,clFloat,clHex,clOct,clBin,clLambdaList,clSpecialForm,clDefForm,clDefKeyword,clPkgKeyword,clDeclareSpec,clLambdaVar,clControl,clBinding,clSequence,clIO,clCondition,clObjectSystem,clType,clPackage
syn cluster lispListCluster add=clReaderConditional,clReaderMacro,clDispatchMacro,clUninternedSymbol,clKeywordSymbol,clPackageSymbol,clSpecialVar,clGlobalConst,clCharLiteral,clQuote,clUnquote,clQuotedSymbol,clRatio,clInteger,clFloat,clHex,clOct,clBin,clLambdaList,clSpecialForm,clDefForm,clDefKeyword,clPkgKeyword,clDeclareSpec,clLambdaVar,clControl,clBinding,clSequence,clIO,clCondition,clObjectSystem,clType,clPackage

syn case ignore
syn sync minlines=200

" Reader conditionals and reader macros.
syn match clReaderConditional /#[-+]\s*\(:\)\?\k\+/ containedin=ALL
syn match clReaderMacro /#['`,.]\|#\\\k\+\|#\\./ containedin=ALL
syn match clDispatchMacro /#\([0-9]*[ARBSXCDO]\)\|#\([*.:]\)/ containedin=ALL
syn match clUninternedSymbol /#:\k\(\k\|[-+*/<>=!?$%_&~^.]\)*/ containedin=ALL

" Block comments are nestable in CL.
syn region clBlockComment start=/#|/ end=/|#/ contains=clBlockComment,@Spell
syn keyword clTodo TODO FIXME XXX NOTE HACK BUG contained
syn keyword clTodo TODO FIXME XXX NOTE HACK BUG containedin=clBlockComment,lispComment

" Core lexical items.
syn match clSymbol /\%((\s*\)\@<!\%(\a\|[-+*/<>=!?$%_&^.]\)\%(\k\|[-+*/<>=!?$%_&^.]\)*/ containedin=ALLBUT,lispComment,lispString,clBlockComment,clLetBindingList,clMVBindVars,clLambdaParams,clFormHead,clFormatDirective,clDefName,clPackageName,clDeclareVar,clLetVar,clParamVar,clMVBindVar
syn match clFormHead /\%((\s*\)\@<=\%(\a\|[-+*/<>=!?$%_&^.]\)\%(\k\|[-+*/<>=!?$%_&^.]\)*/ containedin=ALLBUT,lispComment,lispString,clBlockComment,clLetBindingList,clMVBindVars,clLambdaParams
syn match clKeywordSymbol /:\k\(\k\|[-+*/<>=!?$%_&~^.]\)*/ containedin=ALL
syn match clPackageInternal /\<\(\k\|[-+*/<>=!?$%_&~^.]\)\+::\(\k\|[-+*/<>=!?$%_&~^.]\)\+\>/ containedin=ALL
syn match clPackageExternal /\<\(\k\|[-+*/<>=!?$%_&~^.]\)\+:\(\k\|[-+*/<>=!?$%_&~^.]\)\+\>/ containedin=ALL
syn match clPackageSymbol /\<\(\k\|[-+*/<>=!?$%_&~^.]\)\+\(::\|:\)\(\k\|[-+*/<>=!?$%_&~^.]\)\+\>/ containedin=ALL
syn match clSpecialVar /\*\(\k\|[-+*/<>=!?$%_&~^.]\)\+\*/ containedin=ALL
syn match clGlobalConst /+\(\k\|[-*/<>=!?$%_&~^.]\)*+/ containedin=ALL
syn match clCharLiteral /#\\\(\k\+\|.\)/ containedin=ALL
syn match clQuote /['`]/ containedin=ALL
syn match clUnquote /,@\|,/ containedin=ALL
syn match clQuotedSymbol /['`]\s*\zs\(\k\|[-+*/<>=!?$%_&~^.]\)\+/ containedin=ALL

" Number forms.
syn match clRatio /\<[-+]\=\d\+\/\d\+\>/ containedin=ALL
syn match clInteger /\<[-+]\=\d\+\>/ containedin=ALL
syn match clFloat /\<[-+]\=\d\+\.\d*\([defls][-+]\=\d\+\)\=\>/ containedin=ALL
syn match clFloat /\<[-+]\=\d\+[defls][-+]\=\d\+\>/ containedin=ALL
syn match clHex /\<#x[0-9a-f]\+\>/ containedin=ALL
syn match clOct /\<#o[0-7]\+\>/ containedin=ALL
syn match clBin /\<#b[01]\+\>/ containedin=ALL

" Contextual variable lists.
syn region clLetBindingList start=/\%((\s*\%(let\|let\*\)\s*\)\@<=(/ end=/)/ containedin=ALL contains=@lispListCluster,clLetVar,lispComment,clBlockComment
syn match clLetVar /(\s*(\s*\zs\%(\a\|[-+*/<>=!?$%_&^.]\)\%(\k\|[-+*/<>=!?$%_&^.]\)*\ze\s*(/ containedin=clLetBindingList,lispList
syn match clLetVar /^\s*(\zs\%(\a\|[-+*/<>=!?$%_&^.]\)\%(\k\|[-+*/<>=!?$%_&^.]\)*\ze\s*(/ containedin=clLetBindingList,lispList
syn region clMVBindVars start=/\%((\s*multiple-value-bind\s*\)\@<=(/ end=/)/ containedin=ALL contains=clParamVar,clLambdaList,@lispListCluster
syn region clLambdaParams start=/\%((\s*lambda\s*\)\@<=(/ end=/)/ containedin=ALL contains=clParamVar,clLambdaList,@lispListCluster
syn match clParamVar /\%(\a\|[-+*/<>=!?$%_&^.]\)\%(\k\|[-+*/<>=!?$%_&^.]\)*/ containedin=clMVBindVars,clLambdaParams
syn match clMVBindVar /\<multiple-value-bind\>\s*(\s*\zs\%(\a\|[-+*/<>=!?$%_&^.]\)\%(\k\|[-+*/<>=!?$%_&^.]\)*/ containedin=ALL
syn match clMVBindVar /\<multiple-value-bind\>\s*(\s*\%(\a\|[-+*/<>=!?$%_&^.]\)\%(\k\|[-+*/<>=!?$%_&^.]\)*\s\+\zs\%(\a\|[-+*/<>=!?$%_&^.]\)\%(\k\|[-+*/<>=!?$%_&^.]\)*/ containedin=ALL
syn match clDeclareVar /\<\(ignore\|ignorable\|special\)\>\s\+\zs\%(\a\|[-+*/<>=!?$%_&^.]\)\%(\k\|[-+*/<>=!?$%_&^.]\)*/ containedin=ALL

" Lambda list markers.
syn keyword clLambdaList
      \ &optional &rest &body &key &allow-other-keys &aux &whole &environment contained containedin=ALL

" Special operators and core forms.
syn keyword clSpecialForm
      \ block catch declare eval-when flet function go if labels let let*
      \ locally macrolet multiple-value-call multiple-value-prog1 progn progv
      \ quote return-from setq symbol-macrolet tagbody the throw unwind-protect contained containedin=ALL

" Common defining forms.
syn keyword clDefForm
      \ define-modify-macro define-setf-expander define-compiler-macro
      \ define-symbol-macro defsetf deftest contained containedin=ALL

" Dedicated defining keywords + next symbol/package token.
syn keyword clDefKeyword
      \ defun defmacro defvar defparameter defconstant defclass defstruct
      \ defmethod defgeneric define-condition deftype
      \ define-modify-macro define-setf-expander define-compiler-macro
      \ define-symbol-macro defsetf deftest
      \ contained containedin=ALL nextgroup=clDefName skipwhite
syn keyword clPkgKeyword
      \ defpackage in-package
      \ contained containedin=ALL nextgroup=clPackageName skipwhite
syn match clDefName /\(\k\|[-+*/<>=!?$%_&~^.]\)\+/ contained
syn match clPackageName /'*\(:\)\=\(\k\|[-+*/<>=!?$%_&~^.]\)\+/ contained

" Declaration specifiers and lambda-list-bound vars.
syn match clDeclareSpec /\<\(optimize\|type\|ftype\|special\|ignorable\|ignore\|inline\|notinline\|declaration\|dynamic-extent\)\>/ contained containedin=ALL
syn match clLambdaVar /&\(optional\|rest\|body\|key\|aux\|whole\|environment\)\s\+\zs\(\k\|[-+*/<>=!?$%_&~^.]\)\+/ contained containedin=ALL

" Control flow / iteration.
syn keyword clControl
      \ cond case ecase ccase typecase etypecase ctypecase when unless
      \ and or loop do do* dolist dotimes prog prog* contained containedin=ALL

" Binding and assignment.
syn keyword clBinding
      \ setf psetf shiftf rotatef incf decf push pop pushnew remf contained containedin=ALL

" Sequence and collection ops.
syn keyword clSequence
      \ map mapcar mapc mapcan maplist mapl mapcon reduce remove remove-if
      \ remove-if-not delete delete-if delete-if-not position position-if
      \ position-if-not find find-if find-if-not count count-if count-if-not
      \ sort stable-sort merge concatenate copy-seq subseq elt length reverse nreverse contained containedin=ALL

" I/O and streams.
syn keyword clIO
      \ read read-line read-char unread-char write write-line write-char
      \ format princ prin1 print pprint terpri fresh-line finish-output force-output
      \ with-open-file with-open-stream with-input-from-string with-output-to-string
      \ make-string-input-stream make-string-output-stream get-output-stream-string contained containedin=ALL

" Runtime/introspection helpers often used as call heads.
syn keyword clRuntime
      \ load require funcall apply symbol-function symbol-value fdefinition boundp
      \ fboundp makunbound fmakunbound contained containedin=ALL

" Condition system.
syn keyword clCondition
      \ error cerror warn signal handler-case handler-bind ignore-errors
      \ restart-case restart-bind invoke-restart find-restart abort continue contained containedin=ALL

" CLOS/MOP-adjacent common symbols.
syn keyword clObjectSystem
      \ make-instance slot-value with-slots with-accessors call-next-method
      \ next-method-p change-class class-of slot-boundp slot-makunbound contained containedin=ALL

" Type and predicate symbols.
syn keyword clType
      \ t nil null atom consp listp symbolp keywordp numberp integerp floatp
      \ stringp characterp hash-table-p arrayp vectorp functionp pathnamep streamp contained containedin=ALL

" Feature expressions and package operations.
syn keyword clPackage
      \ use-package import export shadow shadowing-import find-package
      \ make-package rename-package delete-package contained containedin=ALL

" FORMAT directives inside strings (~A, ~S, ~%, ~~ ...).
syn match clFormatDirective /\~\%([0-9vV#,'+\-:.@]*\)\%([[:alpha:]%&|~_^*?;{}()\[\]]\)/ contained containedin=lispString

" Highlight palette (forced so it stays distinct across colorschemes).
hi! clReaderConditional ctermfg=208 cterm=bold guifg=#ff8700 gui=bold
hi! clReaderMacro ctermfg=171 guifg=#d787ff
hi! clDispatchMacro ctermfg=170 guifg=#d75fd7
hi! clUninternedSymbol ctermfg=180 guifg=#d7af87
hi! clBlockComment ctermfg=244 guifg=#808080
hi! clTodo ctermfg=16 ctermbg=226 cterm=bold guifg=#1d2021 guibg=#fabd2f gui=bold
hi! clKeywordSymbol ctermfg=45 cterm=bold guifg=#00d7ff gui=bold
hi! clSymbol ctermfg=250 guifg=#bcbcbc
hi! clPackageInternal ctermfg=201 cterm=bold,underline guifg=#ff5fff gui=bold,underline
hi! clPackageExternal ctermfg=141 cterm=underline guifg=#af87ff gui=underline
hi! clPackageSymbol ctermfg=141 cterm=underline guifg=#af87ff gui=underline
hi! clSpecialVar ctermfg=214 cterm=bold guifg=#ffaf00 gui=bold
hi! clGlobalConst ctermfg=220 cterm=bold guifg=#ffd700 gui=bold
hi! clCharLiteral ctermfg=178 guifg=#d7af5f
hi! clQuote ctermfg=203 cterm=bold guifg=#ff5f5f gui=bold
hi! clUnquote ctermfg=203 cterm=bold guifg=#ff5f5f gui=bold
hi! clQuotedSymbol ctermfg=180 guifg=#d7af87
hi! clRatio ctermfg=221 cterm=bold guifg=#ffd75f gui=bold
hi! clInteger ctermfg=221 cterm=bold guifg=#ffd75f gui=bold
hi! clFloat ctermfg=221 cterm=bold guifg=#ffd75f gui=bold
hi! clHex ctermfg=221 cterm=bold guifg=#ffd75f gui=bold
hi! clOct ctermfg=221 cterm=bold guifg=#ffd75f gui=bold
hi! clBin ctermfg=221 cterm=bold guifg=#ffd75f gui=bold
hi! clFormHead ctermfg=39 cterm=bold,underline guifg=#00afff gui=bold,underline
hi! clLetVar ctermfg=118 cterm=bold guifg=#87ff00 gui=bold
hi! clParamVar ctermfg=119 cterm=bold guifg=#87ff5f gui=bold
hi! clMVBindVar ctermfg=119 cterm=bold guifg=#87ff5f gui=bold
hi! clDeclareVar ctermfg=191 cterm=underline guifg=#d7ff5f gui=underline
hi! clLambdaList ctermfg=121 cterm=bold guifg=#87ffaf gui=bold
hi! clLambdaVar ctermfg=150 guifg=#afd787
hi! clSpecialForm ctermfg=196 cterm=bold guifg=#ff0000 gui=bold
hi! clDefForm ctermfg=51 cterm=bold guifg=#00ffff gui=bold
hi! clDefName ctermfg=229 cterm=bold,underline guifg=#ffffaf gui=bold,underline
hi! clPackageName ctermfg=219 cterm=bold,underline guifg=#ffafff gui=bold,underline
hi! clDeclareSpec ctermfg=203 cterm=underline guifg=#ff5f5f gui=underline
hi! clPkgKeyword ctermfg=177 cterm=bold guifg=#d787ff gui=bold
hi! clControl ctermfg=208 cterm=bold guifg=#ff8700 gui=bold
hi! clBinding ctermfg=214 guifg=#ffaf00
hi! clSequence ctermfg=81 guifg=#5fd7ff
hi! clIO ctermfg=45 guifg=#00d7ff
hi! clRuntime ctermfg=50 cterm=bold guifg=#00ffd7 gui=bold
hi! clCondition ctermfg=197 cterm=bold guifg=#ff005f gui=bold
hi! clObjectSystem ctermfg=111 guifg=#87afff
hi! clType ctermfg=120 guifg=#87ff87
hi! clPackage ctermfg=177 guifg=#d787ff
hi! clFormatDirective ctermfg=226 cterm=bold guifg=#ffff00 gui=bold

let b:current_syntax = "commonlisp"
