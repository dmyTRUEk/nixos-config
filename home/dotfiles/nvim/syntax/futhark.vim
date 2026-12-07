" futhark syntax for neovim by chatgpt

if exists('b:current_syntax')
  finish
endif

syntax case match
" An apostrophe can be part of a name, as in flatmap' or xs'.
syntax iskeyword @,48-57,_,39,192-255

syntax keyword futharkKeyword def let in entry val type module open local import include with
syntax keyword futharkKeyword if then else match case loop for while do assert
syntax keyword futharkBoolean true false
syntax keyword futharkMain main
syntax keyword futharkType i8 i16 i32 i64 u8 u16 u32 u64 f16 f32 f64 bool nextgroup=futharkModuleDot

" Public, unqualified functions from the standard prelude.
syntax keyword futharkBuiltin map map1 map2 map3 map4 map5 reduce reduce_comm scan exscan
syntax keyword futharkBuiltin hist reduce_by_index reduce_by_index_2d reduce_by_index_3d
syntax keyword futharkBuiltin scatter scatter_2d scatter_3d spread filter partition partition2
syntax keyword futharkBuiltin all any flatmap flatmap'
syntax keyword futharkBuiltin length null head last tail init take drop sized split reverse concat
syntax keyword futharkBuiltin iota indices rotate replicate rep copy manifest transpose
syntax keyword futharkBuiltin flatten flatten_3d flatten_4d unflatten unflatten_3d unflatten_4d
syntax keyword futharkBuiltin and or foldl foldr tabulate tabulate_2d tabulate_3d
syntax keyword futharkBuiltin zip zip2 zip3 zip4 zip5 unzip unzip2 unzip3 unzip4 unzip5
syntax keyword futharkBuiltin flip curry uncurry const id iterate iterate_until iterate_while
syntax keyword futharkBuiltin jvp vjp jmp mjp jvp2 vjp2 jmp2 mjp2 with_vjp with_vjp_tape
syntax keyword futharkBuiltin r32 t32 r64 t64 not opaque trace break

" Members of built-in modules, e.g. f32.sqrt, i64.sum, io.loadbytes.
syntax keyword futharkModule io nextgroup=futharkModuleDot
syntax match futharkModuleDot /\./ contained nextgroup=futharkMember,futharkMemberType
syntax match futharkMember /[[:alpha:]_][[:alnum:]_']*/ contained
syntax keyword futharkMemberType t int_t contained

syntax match futharkOperator #[-+*/%=!<>&|^~]#
syntax match futharkBracket /[][(){}]/
syntax match futharkPunctuation /[:,.?#\\`]/
syntax match futharkOperator /\.\.\%([.<>]\)\?/

" Decimal, hexadecimal and binary integers; decimal and hexadecimal floats.
syntax match futharkNumber /\v<(\d[0-9_]*|0[xX]\x[[:xdigit:]_]*|0[bB][01][01_]*)([iu](8|16|32|64))?>/
syntax match futharkNumber /\v<\d[0-9_]*(\.\d[0-9_]*)?([eE][+-]?\d[0-9_]*)?(f(16|32|64))?>/
syntax match futharkNumber /\v[[:alnum:]_.]@<!\.\d[0-9_]*([eE][+-]?\d[0-9_]*)?(f(16|32|64))?>/
syntax match futharkNumber /\v<0[xX]\x[[:xdigit:]_]*\.\x[[:xdigit:]_]*[pP][+-]?\d[0-9_]*(f(16|32|64))?>/

syntax region futharkString start=/"/ skip=/\\./ end=/"/ oneline
syntax match futharkCharacter /'\%([^'\\]\|\\.\)'/
syntax match futharkComment /--.*$/ contains=@Spell

" Change the group on the right to reuse another color from your colorscheme.
highlight default link futharkComment     Comment
highlight default link futharkKeyword     Keyword
highlight default link futharkType        Type
highlight default link futharkOperator    Operator
highlight default link futharkBracket     Delimiter
highlight default link futharkPunctuation Special
highlight default link futharkNumber      Number
highlight default link futharkBoolean     Boolean
highlight default link futharkBuiltin     Function
"highlight default link futharkMain        Special
highlight default link futharkModule      Type
highlight default link futharkModuleDot   futharkPunctuation
highlight default link futharkMember      futharkBuiltin
highlight default link futharkMemberType  futharkType
highlight default link futharkString      String
highlight default link futharkCharacter   Character

let b:current_syntax = 'futhark'

