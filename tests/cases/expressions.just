xdg_cache := cache_directory()
xdg_config := config_directory()
xdg_config_local := config_local_directory()
xdg_data := data_directory()
xdg_data_local := data_local_directory()
xdg_executable := executable_directory()
xdg_home := home_directory()
xdg_runtime := runtime_directory()

mydir := justfile_dir()
invoked_from := invocation_dir_native()

random1 := choose('10', HEXLOWER + replace_regex(HEXUPPER, '\d+', ''))

example_url := 'https://foo.example/?parameter=' + encode_uri_component(
  prepend('/', append('/', 'foo bar baz ' + HEX))
)

shell_expanded1 := x'$SHELL -c '
shell_expanded2 := x"${SHELL:-/bin/sh} -c "
shell_expanded3 := x'''
  $_'''
shell_expanded4 := x"""
  ${FOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO:-foo\r\n
  bar
     baz}
  $DIS\
  PLAY
  Foo
"""
shell_expanded5 := x'''
  ${FOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO:-foo\r\n
  bar
     baz}
'''
shell_expanded6 := x'$$$$not_an_env_var $$$${also_not_an_env_var}'
shell_expanded7 := x'''
  ${FOOOOOOOOOOOOOOOOO:-bar \
  baz
  }
'''
shell_expanded8 := x"""
  $\
  $\
  $\
  {\
  F\
  O\
  O\
  :\
  -\
  f\
  o\
  o\
  }\
"""

_true := assert('1' != '0', '1 is not 0')

shell_command := shell('echo "$@"', _true, random1)

this_source := source_directory() + "\n -> " + source_file()
current_module := module_directory() + "\n -> " + module_file()
current_module_path := module_path()

unexport QT_QPA_PLATFORMTHEME
unexport JUST_ALIAS_STYLE  # comment

now := datetime('%Y-%m-%d %H:%M:%S %Z')
now_utc := datetime_utc('%Y-%m-%d %H:%M:%S %Z')

[private]
hidden := 'foo'
not_hidden := '-' + hidden

u_escape := "test \u{1F916} test"
u_escape_triple_quoted := """
  test
  \u{1f9Ea}
  test
"""
u_escape_shell_expanded := x"shell ${FOO:-(\u{1f41a})} shell"
u_escape_shell_expanded_name := x"""
  TERM=${\u{000054}\u{00045}\u{0052}\u{04d}}"""
u_escape_in_replace_regex := replace_regex('foo', '^.', "\u{46}")
not_u_escape := '\u{1F916}'

_regex_mismatch := assert('foo' !~ '^ba', "foo is not bar or baz")

test_path := PATH_SEP + 'bin' + PATH_VAR_SEP + env("PATH")

fstring1 := f'{{u_escape}} {{not_u_escape}}'
fstring2 := f"{{u_escape + " " + not_u_escape}} test"
fstring3 := f'{{u_escape + '.' + not_u_escape}} '
fstring4 := f'''
{{ random1 +
test_path + " '' " + choose('8', 'abcdefghij')
 + \
uuid()
}}'''
fstring5 := f"""
  Foo {{random1
+ uuid() + test_path}}
  bar baz {{'foo' + "Foo" + """foo""" + random1}}
"""

version_str := just_version()

set lazy
eager not_lazy := `echo not lazy`

comments_in_parens := ("a" #foo
  + "b")
comments_in_fstring := f"foo {{"bar" #bar
}}"
comments_in_paren_in_fstring := f'foo {{
  "b" + (
  "a" #comment
   + "r"
)}}'

comments_in_function_call := replace(
  # comment
  'bar',
  'r', #comment \
  'z' # comment
)
comments_in_function_call_in_fstring := f'foo {{replace(
  # comment
  'bar',
  'r', #comment \
  'z' # comment
)}}'

comments_in_conditional := if "true" == "true" {
  # comment
  "foo"
} else {
  "foo" # foo
}
comments_in_conditional_in_fstring := f'just {{if "true" == 'true' {
  #comment
  version_str
} else {
  ''}}}'
