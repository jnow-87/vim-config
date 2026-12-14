if exists("b:current_syntax")
	syntax clear
endif

setlocal foldnestmax=3
setlocal foldmethod=syntax
setlocal formatoptions+=r
setlocal iskeyword+=-
setlocal commentstring=//%s

let b:current_syntax = "dts"

" clusters
syntax cluster	dts_contained		contains=dts_comment,@dts_preproc
syntax cluster	dts_pp_contained	contains=dts_comment
syntax cluster	dts_preproc			contains=dts_pp,dts_pp_block,dts_pp_if0
syntax cluster	dts_blocks			contains=@dts_contained,@dts_pp_contained,@dts_preproc,dts_reference,dts_node_name,dts_typedef

" device tree syntax
syntax keyword	dts_attr_type		addr string int8 int16 int32 int64 contained
syntax match	dts_node_name		"\zs\k\+\ze\s*=\s*\k\+\s*("
syntax match	dts_node_type		"\k\+\ze\s*(" nextgroup=dts_node
syntax match	dts_assert			"assert\ze\s*(\s*.*\s*,\s*\".*\"\s*);" contained
syntax match	dts_reference		"\k\+\.\k\+"

syntax region	dts_typedef			matchgroup=dts_keyword start="typedef\ze\s*{" matchgroup=dts_type end="}\s*\zs\k\+\ze;" contains=@dts_contained,dts_assert,dts_attr_type fold
syntax region	dts_node			start="(" end=")" contains=@dts_contained,dts_node_name,dts_node_type,dts_reference,dts_node,dts_expr,dts_attr_type,becomplete_arg fold

" comments
syntax region	dts_comment			start="//" skip="\\$" end="$" contains=dts_todo
syntax region	dts_comment			start="/\*" end="\*/" contains=dts_todo,dts_comment_heading
syntax match	dts_comment_heading	" \(macros\|types\|\) "

syntax keyword	dts_todo			TODO FIXME XXX NOTE contained

" preprocessor
syntax match	dts_header			"[\"<].*[\">]" contained
syntax match	dts_pp				"^\s*\(%:\|#\)\s*include\s*\ze[<\"].*[>\"]" nextgroup=dts_header
syntax region	dts_pp				start="^\s*\(%:\|#\)\s*undef\>" skip="\\$" end="$" end="//"me=s-1 keepend fold contains=@dts_contained,@dts_pp_contained
syntax region	dts_pp				start="^\s*\(%:\|#\)\s*\(define\|pragma\|line\|warning\|warn\|error\)" skip="\\$" end="$" keepend fold contains=@dts_contained,@dts_pp_contained
syntax match	dts_pp				"^\s*\(%:\|#\)\s*\(if\s\+\|ifdef\s\+\|ifndef\s\+\)" contains=@dts_blocks
syntax match	dts_pp				"^\s*\(%:\|#\)\s*\(else\|elif.\+\|endif\)" contains=@dts_blocks

" #if | #ifdef | #ifndef macro blocks with first line not ending on '_DTS'
syntax region	dts_pp_block		matchgroup=dts_pp start="^\s*\(%:\|#\)\s*\(if\|ifdef\|ifndef\)\s\+[ \ta-zA-Z0-9!<>|&=_()]\+" matchgroup=dts_pp end="^\s*\(%:\|#\)\s*endif" transparent contains=@dts_blocks fold
syntax region	dts_pp_block_none	matchgroup=dts_pp start="^\s*\(%:\|#\)\s*\(if\|ifdef\|ifndef\)\s\+\S\+_DTS$" matchgroup=dts_pp end="^\s*\(%:\|#\)\s*endif" transparent contains=@dts_blocks
syntax region	dts_pp_if0			start="^\s*\(%:\|#\)\s*if\s\+0" end="^\s*\(%:\|#\)\s*\(endif\|else\|elif\)" contains=None fold


" highlighting
hi def link dts_attr_type			dts_keyword
hi def link dts_node_name			dts_idfr
hi def link dts_node_type			dts_type
hi def link dts_assert				mdred
hi def link dts_reference			dts_idfr
hi def link dts_keyword				mblue
hi def link dts_idfr				mlblue
hi def link dts_type				mlpurple
hi def link dts_comment				mgreen
hi def link dts_comment_heading		mgreenHeading
hi def link dts_todo				Todo
hi def link dts_header				None
hi def link dts_pp					PreProc
hi def link dts_pp_if0				PreProc
