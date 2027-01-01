" Vim syntax file
" Language:    Justfile
" Maintainer:  Naomi Bogart <noah.bogart@hey.com>
" URL:         https://github.com/NoahTheDuke/vim-just.git
" Last Change: 2026 Dec 20

if exists('b:current_syntax')
  finish
endif

let b:current_syntax = 'just'

" Ensure the Vim syntaxes required by this file are enabled.
" Setting and restoring 'cpoptions' is documented not to have side effects,
" so this does not need to be conditionally gated.
let s:cpo_save = &cpo
set cpo&vim

" syncing fromstart prevents mismatched highlighting when jumping around in a justfile
" linebreaks= keeps multi-line constructs highlighted correctly while typing
syn sync fromstart linebreaks=10

" a-zA-Z0-9_-
syn iskeyword @,48-57,_,-

syn match justComment "#.*$" contains=@Spell,justCommentTodo
syn match justCommentInBody '#.*$' contained contains=justCommentTodo,justInterpolation,@justOtherCurlyBraces
syn keyword justCommentTodo TODO FIXME XXX contained
syn match justShebang "^\s*#!.*$" contains=justInterpolation,@justOtherCurlyBraces
syn match justName "\h\k*" contained

syn match justNamepath "\v\h\k*%(%(\s|\\\n)*::%(\s|\\\n)*\h\k*)*"
   \ contained
   \ contains=justNamepathComponent,justNamepathSep
syn match justNamepathComponent "\h\k*" contained
syn match justNamepathSep '\V::' contained

syn match justPreBodyComment "\v%(\s|\\\n)*%([^\\]\n)@3<!#%([^!].*)?\n%(\t+| +)@=" transparent contained contains=justComment
   \ nextgroup=@justBodies skipnl

syn region justBacktick start=/`/ end=/`/
syn region justBacktick start=/```/ end=/```/
syn region justRawString start=/'/ end=/'/
syn region justRawString start=/'''/ end=/'''/
syn region justString start=/"/ skip=/\\\\\|\\"/ end=/"/ contains=justStringEscapeSequence,justStringUEscapeSequence,justStringEscapeError
syn region justString start=/"""/ skip=/\\\\\|\\"/ end=/"""/ contains=justStringEscapeSequence,justStringUEscapeSequence,justStringEscapeError

syn region justShellExpandRawString start=/\v\k@1<!x'/ end=/'/
   \ contains=justShellExpandVarRaw,justDollarEscape
syn region justShellExpandRawString start=/\v\k@1<!x'''/ end=/'''/
   \ contains=justShellExpandVarRaw,justDollarEscape
syn region justShellExpandString
   \ start=/\v\k@1<!x"/ skip=/\\\\\|\\"/ end=/"/
   \ contains=justStringEscapeSequence,justStringUEscapeSequence,justStringEscapeError,justShellExpandVar,justDollarEscape,justDollarEscapeSplit
syn region justShellExpandString
   \ start=/\v\k@1<!x"""/ skip=/\\\\\|\\"/ end=/"""/
   \ contains=justStringEscapeSequence,justStringUEscapeSequence,justStringEscapeError,justShellExpandVar,justDollarEscape,justDollarEscapeSplit

syn region justFStringRaw start=/\v\k@1<!f'/ end=/'/
   \ contains=justInterpolation,@justOtherCurlyBraces
syn region justFStringRaw start=/\v\k@1<!f'''/ end=/'''/
   \ contains=justInterpolation,@justOtherCurlyBraces
syn region justFString
   \ start=/\v\k@1<!f"/ skip=/\\\\\|\\"/ end=/"/
   \ contains=justStringEscapeSequence,justStringUEscapeSequence,justStringEscapeError,justInterpolation,@justOtherCurlyBraces
syn region justFString
   \ start=/\v\k@1<!f"""/ skip=/\\\\\|\\"/ end=/"""/
   \ contains=justStringEscapeSequence,justStringUEscapeSequence,justStringEscapeError,justInterpolation,@justOtherCurlyBraces

syn cluster justStringLiterals
   \ contains=justRawString,justString,justShellExpandRawString,justShellExpandString
syn cluster justAllStrings contains=justBacktick,justFStringRaw,justFString,@justStringLiterals

syn match justRegexReplacement
   \ /\v,%(\_s|%(\\|#.*)\n)*%('\_[^']*'|'''%(\_.%(''')@!)*\_.?''')%(\_s|%(\\|#.*)\n)*%(,%(\_s|%(\\|#.*)\n)*)?\)/me=e-1
   \ transparent contained contains=@justExpr,@justStringsWithRegexCapture
syn match justRegexReplacement
   \ /\v,%(\_s|%(\\|#.*)\n)*%("%(\_[^"]|\\")*"|"""%(\_.%(""")@!)*\_.?""")%(\_s|%(\\|#.*)\n)*%(,%(\_s|%(\\|#.*)\n)*)?\)/me=e-1
   \ transparent contained contains=@justExpr,@justStringsWithRegexCapture

syn region justRawStrRegexRepl start=/\v'/ end=/'/ contained contains=justRegexCapture,justDollarEscape
syn region justRawStrRegexRepl start=/\v'''/ end=/'''/ contained contains=justRegexCapture,justDollarEscape
syn region justStringRegexRepl start=/\v"/ skip=/\\\\\|\\"/ end=/"/ contained contains=justStringEscapeSequence,justStringUEscapeSequence,justStringEscapeError,justRegexCapture,justDollarEscape,justDollarEscapeSplit
syn region justStringRegexRepl start=/\v"""/ skip=/\\\\\|\\"/ end=/"""/ contained contains=justStringEscapeSequence,justStringUEscapeSequence,justStringEscapeError,justRegexCapture,justDollarEscape,justDollarEscapeSplit
syn match justRegexCapture '\v\$%(\w+|\{\w+\})' contained
syn cluster justStringsWithRegexCapture contains=justRawStrRegexRepl,justStringRegexRepl

syn cluster justRawStrings contains=justRawString,justRawStrRegexRepl

syn region justStringInsideBody start=/\v\\@1<!'/ end=/'/ contained contains=justInterpolation,@justOtherCurlyBraces,justIndentError
syn region justStringInsideBody start=/\v\\@1<!"/ skip=/\v\\@1<!\\"/ end=/"/ contained contains=justInterpolation,@justOtherCurlyBraces,justIndentError
syn region justStringInShebangBody start=/\v\\@1<!'/ end=/'/ contained contains=justInterpolation,@justOtherCurlyBraces,justShebangIndentError
syn region justStringInShebangBody start=/\v\\@1<!"/ skip=/\v\\@1<!\\"/ end=/"/ contained contains=justInterpolation,@justOtherCurlyBraces,justShebangIndentError

syn match justStringEscapeError '\\.' contained
syn match justStringEscapeSequence '\v\\[tnr"\\]' contained
syn match justStringUEscapeSequence '\v\\u\{[0-9A-Fa-f]{1,6}\}' contained

syn match justAssignmentOperator "\V:=" contained

syn region justExprParen start='\V(' end='\V)' transparent contains=@justExpr
syn region justExprParenInInterp start='\V(' end='\V)' transparent contained contains=@justExprInInterp

syn region justList
   \ start='\V[' end='\V]'
   \ contains=@justExpr
syn region justListInInterp
   \ start='\V[' end='\V]'
   \ contained
   \ contains=@justExprInInterp

syn match justRecipeAt "\V@" contained
syn match justRecipeColon ":" contained

syn match justRecipeAttributes '\v^%(\\\n)@3<!\s*\[@='
   \ transparent
   \ contains=justIndentError
   \ nextgroup=justRecipeAttributesBlock

syn region justRecipeAttributesBlock
   \ contained
   \ matchgroup=justRecipeAttr start='\V[' end='\V]'
   \ contains=justRecipeAttr,justRecipeAttrSep,justRecipeAttrArgsGeneric,justRecipeAttrArgError,justRecipeAttrValueShort,justArgRecipeAttrName

syn keyword justRecipeAttr
   \ android cache confirm continue default doc dotenv dragonfly env exit-message extension freebsd group linux macos metadata netbsd no-cd no-exit-message no-quiet openbsd parallel positional-arguments private script shell timestamp unix windows working-directory
   \ contained
syn match justRecipeAttrSep ',' contained
syn match justRecipeAttrValueShort '\v:%(\_s|\\\n)*' transparent contained
   \ contains=justRecipeAttrValueColon nextgroup=@justExpr
syn match justRecipeAttrValueColon '\V:' contained
syn region justRecipeAttrArgsGeneric matchgroup=justRecipeAttr start='\V(' end='\V)' contained
   \ contains=@justExpr,justRecipeAttrKeywordArg
syn match justRecipeAttrArgError '\v\(%(\s|\\?\n)*\)' contained

syn match justArgRecipeAttrKeywords '\v\k@1<!%(short|long|flag)\k@!' contained

syn match justRecipeAttrKeywordArg '\v\h\k*%(\s|\\?\n)*\=%([=~])@!' contained
   \ contains=justRecipeAttrArgName,justParameterOperator
syn match justRecipeAttrArgName '\h\k*' contained

syn match justArgRecipeAttrName '\v\k@1<!arg%(\s|\\\n)*\(@='he=s+3 contained
   \ nextgroup=justArgRecipeAttrArgs
syn region justArgRecipeAttrArgs matchgroup=justRecipeAttr start='\V(' end='\V)' contained
   \ contains=@justStringLiterals,justRecipeAttrKeywordArg,justArgRecipeAttrKeywords

syn match justConditional '\v\k@1<!%(if|else%(%(\s|\\\n)+if)?)\k@!'
syn region justConditionalBraces start="\v\{\{@!" end="\v\}" transparent contains=@justExpr
syn region justConditionalBracesInInterp start="\v\{\{@!" end="\V}" transparent contained contains=@justExprInInterp

syn region justRecipeDecl
   \ start="\v^%(\\\n)@3<!\@?\h\k*%(%(\s|\\\n)+%([+*$]+%(\s|\\\n)*)*\h|%(\s|\\\n)*%(:\=@!)@=)"
   \ end="\v%(:\=@!)@=|$"
   \ contains=justRecipeName,justParameter
   \ nextgroup=justRecipeNoDeps,justRecipeDeps

syn region justRecipeDefInInlineModule
   \ start="\v^%(\\\n)@3<!\z(\s*)\@?\h\k*%(%(\s|\\\n)+%([+*$]+%(\s|\\\n)*)*\h|%(\s|\\\n)*%(:\=@!)@=)"
   \ skip='^\s*\n'
   \ end="\v^%(\\\n)@3<!%(\z1@!|\z1\S)@="
   \ contained
   \ contains=justRecipeName,justParameter,justRecipeNoDeps,justRecipeDeps,justComment

syn match justParameter "\v%(\s|\\\n)@3<=%(%([*+]%(\s|\\\n)*)?%(\$%(\s|\\\n)*)?|\$%(\s|\\\n)*[*+]%(\s|\\\n)*)\h\k*"
   \ transparent contained
   \ contains=justName,justVariadicPrefix,justParamExport,justVariadicPrefixError
   \ nextgroup=justPreParamValue

syn match justRecipeName "\v^%(\\\n)@3<!\s*\@?\h\k*" contained contains=justRecipeAt,justNamepathComponent,justIndentError

syn match justPreParamValue '\v%(\s|\\\n)*\=%(\s|\\\n)*'
   \ contained transparent
   \ contains=justParameterOperator
   \ nextgroup=justParamValue

syn region justParamValue contained transparent
   \ start="\v\S"
   \ skip="\\\n"
   \ end="\v%(\s|^)%([*+$:]|\h)@=|:@=|$"
   \ contains=@justAllStrings,justRecipeParenDefault,@justExprFunc
   \ nextgroup=justParameterError
syn match justParameterOperator "\V=" contained

syn match justVariadicPrefix "\v%(\s|\\\n)@3<=[*+]%(%(\s|\\\n)*\$?%(\s|\\\n)*\h)@=" contained
syn match justParamExport '\V$' contained
syn match justVariadicPrefixError "\v\$%(\s|\\\n)*[*+]" contained

syn match justParameterError "\v%(%([+$]+%(\s|\\\n)*)*\h\k*)@>%(%(\s|\\\n)*\=)@!" contained

syn region justRecipeParenDefault
   \ matchgroup=justRecipeDepParamsParen start='\v%(\=%(\s|\\\n)*)@<=\(' end='\V)'
   \ contained
   \ contains=@justExpr
syn match justRecipeSubsequentDeps '\V&&' contained

syn match justRecipeNoDeps '\v:%(\s|\\\n)*\n|:#@=|:%(\s|\\\n)+#@='
   \ transparent contained
   \ contains=justRecipeColon
   \ nextgroup=justPreBodyComment,@justBodies
syn region justRecipeDeps start="\v:@1<!:%(\s|\\\n)*%([a-zA-Z_(*]|\&\&)" skip='\\\n' end="\v#@=|\\@1<!\n"
   \ transparent contained
   \ contains=justNamepath,justRecipeColon,justRecipeSubsequentDeps,justRecipeParamDep,justRecipeListDepIter
   \ nextgroup=justPreBodyComment,@justBodies

syn region justRecipeParamDep contained transparent
   \ matchgroup=justRecipeDepParamsParen
   \ start="\V("
   \ end="\V)"
   \ contains=justRecipeDepParenName,@justExpr,justRecipeDepList

syn match justRecipeListDepIter '\v\*%(%(\s|\\\n)*\()@=' contained
syn match justRecipeDepList '\V*' contained

syn keyword justBoolean true false contained

syn match justAssignment "\v^%(\\\n)@3<!\s*\h\k*%(\s|\\\n)*:\=" transparent contains=justAssignmentOperator,justIndentError
syn match justContainedAssignment "\v\h\k*%(\s|\\\n)*:\=" transparent contained contains=justAssignmentOperator

syn match justSpecialAssignment "\v^%(\\\n)@3<!\s*\h\k*%(\s|\\\n)+%(\h\k*%(\s|\\\n)*:\=)@="
   \ transparent
   \ contains=justAssignmentQualifier,justIndentError
   \ nextgroup=justContainedAssignment
syn keyword justAssignmentQualifier contained
   \ export eager

syn keyword justSet set contained
syn keyword justSetKeywords
   \ allow-duplicate-recipes allow-duplicate-variables default-list default-script dotenv-command dotenv-load dotenv-filename dotenv-override dotenv-path dotenv-required dry-run export fallback guards ignore-comments indentation lazy lists minimum-version no-cd no-exit-message positional-arguments quiet script-interpreter shell tempdir unstable windows-shell working-directory
   \ contained
syn keyword justSetDeprecatedKeywords windows-powershell contained

syn match justStringSet '\v^%(\\\n)@3<!\s*set%(\s|\\\n)+\k+%(\s|\\\n)*:\=' transparent contains=justSet,justSetKeywords,justAssignmentOperator,justIndentError

syn match justBooleanSet "\v^%(\\\n)@3<!\s*set%(\s|\\\n)+%(allow-duplicate-%(recip|variabl)es|d%(efault-%(lis|scrip)t|otenv-%(load|override|required))|export|fallback|guards|ignore-comments|l%(azy|ists)|no-%(cd|exit-message)|positional-arguments|quiet|unstable|windows-powershell)%(%(\s|\\\n)*:\=%(\s|\\\n)*%(true|false))?%(\s|\\\n)*%($|#@=)"
   \ contains=justSet,justSetKeywords,justSetDeprecatedKeywords,justAssignmentOperator,justBoolean,justIndentError
   \ transparent

syn match justShellSet
   \ "\v^%(\\\n)@3<!\s*set%(\s|\\\n)+%(s%(hell|cript-interpreter)|windows-shell)%(\s|\\\n)*:\=%(\s|\\\n)*\[@="
   \ contains=justSet,justSetKeywords,justAssignmentOperator,justIndentError
   \ transparent skipwhite

syn match justAliasDecl "\v^%(\\\n)@3<!\s*alias%(\s|\\\n)+\h\k*%(\s|\\\n)*:\=%(\s|\\\n)*"
   \ transparent
   \ contains=justAliasStatement,justNamepathComponent,justAssignmentOperator,justIndentError
   \ nextgroup=justAliasRes
syn match justAliasStatement '\v^%(\s|\\\n)@3<!\s*alias' transparent contained
   \ contains=justAlias,justIndentError
syn keyword justAlias alias contained
syn match justAliasRes '\v\h\k*%(%(\s|\\\n)*::%(\s|\\\n)*\h\k*)*%(\s|\\\n)*%(#@=|$)'
   \ contained transparent
   \ contains=justNamepath

syn match justUnexportStatement '\v^%(\\\n)@3<!\s*unexport%(\s|\\\n)+%(\w+\s*%(#|$))@=' contains=justUnexport,justIndentError
syn keyword justUnexport unexport  contained

syn match justLineLeadingSymbol "\v^%(\\\n)@3<!\s+\zs%(\@%(-\??|\?-?)|-%(\?\@?|\@\??)|\?%(-\@?|\@-?)|[@?-])" contained
   \ contains=justLineLeadingSymbolError
syn match justLineLeadingSymbolError "\v\?\@?-|-\@?\?" contained

syn match justLineContinuation "\\$"
   \ containedin=ALLBUT,justComment,justCommentInBody,justShebang,@justRawStrings,justRecipeAttrArgError,justShellExpandRawDefaultValue

syn region justBody
   \ start=/\v^\z(\s+)%(#!)@!\S/
   \ skip='\v\\\n|\n\s*$'
   \ end="\v\n\z1@!|%(^\S)@2<=\_.@="
   \ contains=justInterpolation,@justOtherCurlyBraces,justLineLeadingSymbol,justCommentInBody,justStringInsideBody,justIndentError
   \ contained

syn region justShebangBody
   \ start="\v^\z( +|\t+)#!"
   \ skip='\v\\\n|\n\s*$'
   \ end="\v\n\z1@!|%(^\S)@2<=\_.@="
   \ contains=justInterpolation,@justOtherCurlyBraces,justCommentInBody,justShebang,justStringInShebangBody,justShebangIndentError
   \ contained

syn cluster justBodies contains=justBody,justShebangBody

syn match justInlineModDecl '\v^%(\\\n)@3<!\s*mod%(\s|\\\n)+\h\k*%(\s|\\\n)*::%(%(\s|\\\n)*#.*$)?%(\_s|\\\n)*\n'
   \ contains=justModStatement,justName,justInlineModColonColon,justComment,justIndentError
   \ nextgroup=justInlineModBody
syn match justInlineModColonColon '\V::' contained

syn region justInlineModBody
   \ start=/\v^\z(\s+)\S/
   \ skip='^\s*\n'
   \ end="\v^%(\\\n)@3<!\z1@!"
   \ contains=@justExpr,justRecipeDefInInlineModule,justRecipeAttributes,justAssignment,justSpecialAssignment,justStringSet,justBooleanSet,justShellSet,justAliasDecl,justUnexportStatement,justInlineMOdDecl,justImportStatement,justModule
   \ contained

syn match justIndentError '\v^%(\\\n)@3<!%( +\zs\t|\t+\zs )\s*\S@='
syn match justShebangIndentError '\v^ +\zs\t\s*\S@='

syn region justInterpolation
   \ matchgroup=justInterpolationDelim
   \ start="\v\{\{\{@!" end="\V}}"
   \ contained
   \ contains=@justExprInInterp

syn match justBadCurlyBraces '\v\{{3}\ze[^{]' contained
syn match justCurlyBraces '\v\{{4}' contained
syn cluster justOtherCurlyBraces contains=justCurlyBraces,justBadCurlyBraces

syn match justFunctionCall "\v\w+%(\s|\\\n)*\(@=" transparent
   \ contains=justBuiltInFunction,justDeprecatedFunction,justUserDefinedError,justUserFunctionName

syn region justUserDefinedFunction
   \ skip='\\\n' end='\v#@=|\\@1<!\n'
   \ start="\v^%(\\\n)@3<!\s*\h\k*%(%(\s|\\\n)*\(%(\s|\h\k*|,|\\?\n)*\)%(\s|\\\n)*:\=)@="
   \ transparent
   \ contains=justAssignmentOperator,justUserFunctionDecl,@justExprInInterp,justIndentError

syn match justUserFunctionDecl '\v\h\k*%(%(\s|\\\n)*\(%(\s|\h\k*|,|\\?\n)*\)%(\s|\\\n)*:\=)@=' contained
   \ contains=justUserFunctionName

syn match justUserFunctionName '\h\k*' contained

" error, env_var, and env_var_or_default are intentionally not included in this list
syn keyword justBuiltInFunction
   \ absolute_path append arch blake3 blake3_file bool cache_dir cache_directory canonicalize capitalize choose clean config_dir config_directory config_local_dir config_local_directory data_dir data_directory data_local_dir data_local_directory datetime datetime_utc encode_uri_component env executable_dir executable_directory extension file_name file_stem home_dir home_directory invocation_dir invocation_dir_native invocation_directory invocation_directory_native is_dependency join join_list just_executable just_pid just_version justfile justfile_dir justfile_directory kebabcase len lowercamelcase lowercase module_dir module_directory module_file module_path num_cpus num_jobs os os_family parent_dir parent_directory path_exists prepend quote read recipe_name replace replace_regex require runtime_dir runtime_directory semver_matches sha256 sha256_file shell shoutykebabcase shoutysnakecase show snakecase source_dir source_directory source_file split style titlecase trim trim_end trim_end_match trim_end_matches trim_start trim_start_match trim_start_matches uppercamelcase uppercase uuid which without_extension
   \ contained

syn keyword justDeprecatedFunction env_var env_var_or_default
   \ contained
syn keyword justUserDefinedError assert error
   \ contained

syn match justReplaceRegex '\vreplace_regex%(\s|\\\n)*\(@=' transparent contains=justBuiltInFunction nextgroup=justReplaceRegexCall
syn match justReplaceRegexInInterp '\vreplace_regex%(\s|\\\n)*\(@=' transparent contained contains=justBuiltInFunction nextgroup=justReplaceRegexCallInInterp

syn region justReplaceRegexCall
   \ matchgroup=justReplaceRegexCall
   \ start='\V(' end='\V)'
   \ transparent contained
   \ contains=@justExpr,justRegexReplacement
syn region justReplaceRegexCallInInterp
   \ matchgroup=justReplaceRegexCall
   \ start='\V(' end='\V)'
   \ transparent contained
   \ contains=@justExprInInterp,justRegexReplacement

syn match justParameterLineContinuation '\v%(\s|\\\n)*' contained nextgroup=justParameterError

syn match justRecipeDepParenName '\v%(\(\n?)@3<=%(\_s|\\\n)*\h\k*%(%(\s|\\\n)*::%(\s|\\\n)*\h\k*)*'
   \ transparent contained
   \ contains=justNamepath

syn cluster justBuiltInFunctions contains=justFunctionCall,justUserDefinedError

syn match justOperator "\V!"

syn match justConditionalOperator "\V=="
syn match justConditionalOperator "\V!="
syn match justConditionalOperator "\V=~"
syn match justConditionalOperator "\V!~"

syn match justOperator "\V+"
syn match justOperator "\V/"
syn match justOperator "\V&&"
syn match justOperator "\V||"

syn keyword justConstant
   \ HEX HEXLOWER HEXUPPER
   \ PATH_SEP PATH_VAR_SEP
   \ CLEAR NORMAL BOLD ITALIC UNDERLINE INVERT HIDE STRIKETHROUGH
   \ BLACK RED GREEN YELLOW BLUE MAGENTA CYAN WHITE
   \ BG_BLACK BG_RED BG_GREEN BG_YELLOW BG_BLUE BG_MAGENTA BG_CYAN BG_WHITE

syn match justShellExpandVarRaw '\v\$%(\{\_[^}]*\}|\w+)' contained contains=justShellExpandRawDefaultDelimiter
syn match justShellExpandRawDefaultDelimiter '\V:-' contained nextgroup=justShellExpandRawDefaultValue
syn match justShellExpandRawDefaultValue '\v\_[^}]*' contained
syn match justShellExpandVar '\v\$%(\w|\\\n\s*)+' contained
syn region justShellExpandVar start='\v\$%(\\\n\s*)*\{' end='\V}' contains=justShellExpandDefaultDelimiter,justStringEscapeSequence,justStringUEscapeSequence,justStringEscapeError
syn match justShellExpandDefaultDelimiter '\v:%(\\\n\s*)*-@=' contained nextgroup=justShellExpandDefault
syn region justShellExpandDefault
   \ matchgroup=justShellExpandDefaultDelimiter start='\V-' end='\v\}@='
   \ contained
   \ contains=justStringEscapeSequence,justStringUEscapeSequence,justStringEscapeError

syn match justDollarEscape '\V$$' contained
syn match justDollarEscapeSplit '\v\$%(\\\n\s*)*\$' contained

syn cluster justExprBase contains=@justAllStrings,@justBuiltInFunctions,justConditional,justConditionalOperator,justOperator,justConstant,justComment
syn cluster justExpr contains=@justExprBase,justExprParen,justConditionalBraces,justReplaceRegex,justList
syn cluster justExprInInterp contains=@justExprBase,justName,justExprParenInInterp,justConditionalBracesInInterp,justReplaceRegexInInterp,justListInInterp

syn cluster justExprFunc contains=@justBuiltInFunctions,justReplaceRegex,justExprParen

syn match justImportStatement /\v^%(\\\n)@3<!\s*import%(%(\s|\\\n)*\?%(\s|\\\n)*|%(\s|\\\n)+)%(glob%(\s|\\\n)*['"]@=|%(x?['"])@=)/ transparent
   \ contains=justImportStart,justOptionalFile,justImportGlob,justIndentError
syn match justImportStart '^\s*import' transparent contained
   \ contains=justImport,justIndentError
syn keyword justImport import contained

syn keyword justImportGlob glob
   \ contained

syn match justImportGlobError /\v^%(\\\n)@3<!\s*import%(%(\s|\\\n)*\?%(\s|\\\n)*|%(\s|\\\n)+)glob%(\s|\\\n)+x/
   \ contains=justIndentError

syn match justModule /\v^%(\\\n)@3<!\s*mod%(%(\s|\\\n)*\?)?%(\s|\\\n)+\h\k*\s*%($|%(\s|\\\n)*%(x?['"]|#)@=)/
   \ transparent contains=justModStatement,justName,justOptionalFile,justIndentError
syn match justModStatement '\v^%(\s|\\\n)@3<!\s*mod' transparent contained
   \ contains=justModKeyword,justIndentError
syn keyword justModKeyword mod contained

syn match justOptionalFile '\V?' contained


let &cpo = s:cpo_save
unlet s:cpo_save

" Most linked colorscheme colors are chosen based on semantics of the color name.
" Some are for parity with other syntax files (for example, Number for recipe body highlighting
" is to align with the make.vim distributed with Vim).
" Deprecated `just` syntaxes are highlighted as Underlined.
"
" Colors are linked 'def'(ault) so that users who prefer other colors
" can override them, e.g. in ~/.vim/after/syntax/just.vim
"
" Note that vim-just's highlight groups are an implementation detail and may be subject to change.

" The list of highlight links is sorted alphabetically,
" and is placed at the very end of the file to simplify keeping it sorted.

hi def link justAlias                            Statement
hi def link justArgRecipeAttrKeywords            Keyword
hi def link justArgRecipeAttrName                Type
hi def link justAssignmentOperator               Operator
hi def link justAssignmentQualifier              Statement
hi def link justBacktick                         Special
hi def link justBadCurlyBraces                   Error
hi def link justBody                             Number
hi def link justBoolean                          Boolean
hi def link justBuiltInFunction                  Function
hi def link justComment                          Comment
hi def link justCommentInBody                    Comment
hi def link justCommentTodo                      Todo
hi def link justConditional                      Conditional
hi def link justConditionalOperator              Conditional
hi def link justConstant                         Constant
hi def link justCurlyBraces                      Special
hi def link justDeprecatedFunction               Underlined
hi def link justDollarEscape                     Special
hi def link justDollarEscapeSplit                Special
hi def link justFString                          String
hi def link justFStringRaw                       String
hi def link justImport                           Include
hi def link justImportGlob                       StorageClass
hi def link justImportGlobError                  Error
hi def link justIndentError                      Error
hi def link justInlineModColonColon              Delimiter
hi def link justInterpError                      Error
hi def link justInterpolationDelim               Delimiter
hi def link justLineContinuation                 Special
hi def link justLineLeadingSymbol                Special
hi def link justLineLeadingSymbolError           Error
hi def link justModKeyword                       Keyword
hi def link justName                             Identifier
hi def link justNamepathComponent                Function
hi def link justNamepathSep                      Delimiter
hi def link justOperator                         Operator
hi def link justOptionalFile                     Conditional
hi def link justParameterError                   Error
hi def link justParameterOperator                Operator
hi def link justParamExport                      Statement
hi def link justRawString                        String
hi def link justRawStrRegexRepl                  String
hi def link justRecipeAt                         Special
hi def link justRecipeAttr                       Type
hi def link justRecipeAttrArgError               Error
hi def link justRecipeAttrArgName                Keyword
hi def link justRecipeAttrSep                    Operator
hi def link justRecipeAttrValueColon             Operator
hi def link justRecipeColon                      Operator
hi def link justRecipeDepList                    Repeat
hi def link justRecipeDepParamsParen             Delimiter
hi def link justRecipeListDepIter                Repeat
hi def link justRecipeSubsequentDeps             Delimiter
hi def link justRegexCapture                     Identifier
hi def link justSet                              Statement
hi def link justSetDeprecatedKeywords            Underlined
hi def link justSetKeywords                      Keyword
hi def link justShebang                          SpecialComment
hi def link justShebangBody                      Number
hi def link justShebangIndentError               Error
hi def link justShellExpandDefault               Character
hi def link justShellExpandDefaultDelimiter      Operator
hi def link justShellExpandRawDefaultDelimiter   Operator
hi def link justShellExpandRawDefaultValue       Character
hi def link justShellExpandRawString             String
hi def link justShellExpandString                String
hi def link justShellExpandVar                   PreProc
hi def link justShellExpandVarRaw                PreProc
hi def link justString                           String
hi def link justStringEscapeError                Error
hi def link justStringEscapeSequence             Special
hi def link justStringInShebangBody              String
hi def link justStringInsideBody                 String
hi def link justStringRegexRepl                  String
hi def link justStringUEscapeSequence            Special
hi def link justUnexport                         Statement
hi def link justUserDefinedError                 Exception
hi def link justUserFunctionName                 Macro
hi def link justVariadicPrefix                   Statement
hi def link justVariadicPrefixError              Error
