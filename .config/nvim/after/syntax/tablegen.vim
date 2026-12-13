" Additions to the upstream syntax/tablegen.vim, kept separate so that file
" can be synced with llvm-project as is

syn match tgPreProc  /^\s*#\s*\(ifdef\|ifndef\|define\|else\|endif\)\>/ nextgroup=tgMacro skipwhite
syn match tgMacro    /\h\w*/ contained

" Most TableGen classes and records are CamelCase
syn match tgClassRef /\<\u\w*\>/
syn match tgDefName  /\(\<\(def\|defm\|defset\|defvar\|class\|multiclass\)\s\+\)\@<=\h\w*/
syn match tgBangOp   /!\h\w*/

hi def link tgPreProc  PreProc
hi def link tgMacro    Macro
hi def link tgClassRef Type
hi def link tgDefName  Function
hi def link tgBangOp   Function
