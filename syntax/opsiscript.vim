if exists("b:current_syntax")
  finish
endif

syn case ignore

syntax match opsiscriptCommandLineProgram /^\s*[A-Za-z_][A-Za-z0-9._-]*\ze\s/

syntax match opsiscriptCommentSemicolon /^\s*;.*$/
syntax match opsiscriptCommentSlash /^\s*\/\/.*$/

syntax region opsiscriptSectionHeader start=/^\s*\[/ end=/\]/ oneline keepend transparent contains=opsiscriptSectionBracket,opsiscriptGenericSectionName,opsiscriptSectionPrimaryKeyword,opsiscriptSectionType,opsiscriptTypedSectionName
syntax match opsiscriptSectionBracket /[\[\]]/ contained
syntax match opsiscriptGenericSectionName /\%(\[\)\@<=[A-Za-z][A-Za-z0-9_]*/ contained
syntax match opsiscriptSectionPrimaryKeyword /\%(Initial\|Actions\|ProfileActions\)/ contained
syntax match opsiscriptSectionType /\%(Sub\|Files\|WinBatch\|ShellScript\|ExecWith\|ExecPython\|Registry\|XMLPatch\|PatchTextFile\|PatchIniFile\|LinkFolder\|OpsiServiceCall\)\ze[A-Za-z0-9_]*\]/ contained
syntax match opsiscriptTypedSectionName /_[A-Za-z0-9_]\+\ze\]/ contained

syntax region opsiscriptStringDouble start=/"/ end=/"/ contains=opsiscriptVariable,opsiscriptConstant
syntax region opsiscriptStringSingle start=/'/ end=/'/ contains=opsiscriptVariable,opsiscriptConstant

syntax match opsiscriptVariable /\$[A-Za-z_][A-Za-z0-9_]*\$/
syntax match opsiscriptConstant /%[A-Za-z_][A-Za-z0-9_]*%/

syntax keyword opsiscriptControl if elseif else endif for in to do not and or

syntax keyword opsiscriptCommand DefVar DefStringList DefStringlist Set SetLogLevel requiredOpsiscriptVersion requiredWinstVersion encoding ExitOnError ScriptErrorMessages FatalOnSyntaxError FatalOnRuntimeError AutoActivityDisplay forceLogInAppendMode Message comment LogError LogWarning includelog SetConfidential Pause Stop include_insert include_append NormalizeWinst IconizeWinst MaximizeWinst RestoreWinst SetSkinDirectory reloadProductList sleepseconds executeSection sub ShowBitMap copy delete del SourcePath CheckTargetPath chmod hardlink symlink rename move zipfile unzipfile Registry Add DeleteKey delsec
syntax match opsiscriptEscapeString /\<EscapeString:\>/

syntax match opsiscriptSectionCall /\%(\[\)\@<!\<\%(sub\|files\|winbatch\|shellscript\|execwith\|execpython\|registry\|xmlpatch\|patchtextfile\|patchinifile\|linkfolder\|opsiservicecall\)_[A-Za-z0-9_]\+\>/
syntax match opsiscriptFunction /\<[A-Za-z_][A-Za-z0-9_]*\s*\ze(/

syntax keyword opsiscriptBoolean true false on off
syntax match opsiscriptNumber /\<\d\+\%(\.\d\+\)\?\>/

syntax match opsiscriptComparisonOperator /<>\|<=\|>=\|=\|<\|>/
syntax match opsiscriptArithmeticOperator /[+*\/-]/
syntax match opsiscriptCommandLineOption /\%(^\|\s\)\zs[-\/][A-Za-z0-9][A-Za-z0-9*?!-]*/

hi def link opsiscriptCommentSemicolon Comment
hi def link opsiscriptCommentSlash Comment
hi def link opsiscriptSectionBracket Delimiter
hi def link opsiscriptSectionPrimaryKeyword Keyword
hi def link opsiscriptSectionType Type
hi def link opsiscriptTypedSectionName Identifier
hi def link opsiscriptGenericSectionName Identifier
hi def link opsiscriptStringDouble String
hi def link opsiscriptStringSingle String
hi def link opsiscriptVariable Identifier
hi def link opsiscriptConstant Constant
hi def link opsiscriptControl Conditional
hi def link opsiscriptCommand Statement
hi def link opsiscriptEscapeString Operator
hi def link opsiscriptSectionCall Function
hi def link opsiscriptCommandLineOption Special
hi def link opsiscriptCommandLineProgram Function
hi def link opsiscriptFunction Function
hi def link opsiscriptBoolean Boolean
hi def link opsiscriptNumber Number
hi def link opsiscriptComparisonOperator Operator
hi def link opsiscriptArithmeticOperator Operator

let b:current_syntax = "opsiscript"
