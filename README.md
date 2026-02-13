# commonlisp.vim

Common Lisp-focused Vim syntax bundle with richer highlighting for forms, reader macros, symbols, package notation, and `format` directives.

![Common Lisp syntax highlighting in Vim](commonlispvim.png)

## Layout

- `ftdetect/commonlisp.vim`
- `syntax/commonlisp.vim`
- `syntax/clisp.vim`
- `after/syntax/lisp.vim`
- `after/syntax/clisp.vim`

## Install

### Option 1: runtimepath

Add this to your `~/.vimrc`:

```vim
set runtimepath^=/home/rahul/Documents/commonlisp.vim
set runtimepath+=/home/rahul/Documents/commonlisp.vim/after
filetype plugin indent on
syntax on
```

### Option 2: Pathogen/Vundle/plug style

Install the repo under your Vim bundle/plug directory and ensure it is on `runtimepath`.

## Verify

Open a `.lisp` file and check:

```vim
:set ft?
:echo hlexists('clSymbol')
:echo synIDattr(synID(line('.'), col('.'), 1), 'name')
```

Expected:

- `filetype=commonlisp`
- `hlexists('clSymbol')` returns `1`

## Notes

- This plugin intentionally maps `*.lisp`, `*.lsp`, `*.cl`, and `*.asd` to `commonlisp`.
- If another plugin sets `filetype=lisp` or `filetype=clisp`, the `after/syntax` overlays keep Common Lisp highlighting active.

## License

MIT
