set unstable

mod standard::
  recipe:
    @echo standard

mod   extraspaces ::
  recipe:
    @echo extraspaces

mod backslash \
::
  recipe:
    @echo backslash

mod commented::#inline comment
  recipe:
    @echo commented

mod commented_space::  # trailing comment
  recipe:
    @echo commented_space

mod tabindented::
	recipe:
		@echo tab indented

mod backslash_comment \
::  # comment after backslash+colons
  recipe:
    @echo bc

mod backslash2 ::\

  recipe:
    echo recipe

mod\
backslash3_with_blanklines\
::


	recipe:
		echo recipe

		echo still the recipe
	other_recipe:

mod outer::
  set unstable

  outer_recipe:
    echo outer

  mod inner::
    set unstable

    inner_recipe:
      echo inner

    mod leaf::
      leaf_recipe:
        echo leaf

      # leaf can also have its own features
      [doc("leaf doc")]
      leaf_doc:
        echo leaf-doc

      leaf_var := 'leafval'


mod deepnest::
  set unstable
  set export := true

  mod level1::
    set unstable
    mod level2 ::
      set unstable
      leaf:
        echo deep
      mod level3::
        set unstable
        deepest:
          echo deepest
        mod level4 \
        ::
          deepest_deeper:
            echo deeper

    l3dep: level2::level3::deepest \
		level2::leaf
       seq 0 3


# This module is documented
[doc("a documented inline module")]
mod docmod::
  [doc('''
    Multi-line documentation
    for the recipe
  ''')]
  multi_doc:
    echo multi-doc

mod settingsmod::
  set quiet
  set no-cd := false
  set positional-arguments
  set working-directory := '/tmp'
  set quiet:
    echo {{quiet}}

mod exportmod::
  set export := true

  exp_var := 'exp-val'
  export EXP := exp_var
  unexport UNEXP

  recipe $AN_ENV_VAR:
    env | grep -F AN_ENV_VAR

mod aliasmod::
  real:
    echo real

  alias short := real
  alias aliased := real

mod importmod::
  set unstable

  import? 'nonexistent1.just'
  import? \
  'nonexistent2.just'

  import?x'nonexistent3.just'

  recipe:
    echo after imports

mod shebangmod::
  set unstable

  mod script-mod::
    set unstable

    run foo:
      #!/usr/bin/env bash
      echo "shebang inside module"
      echo "arg: $1"

  recipe-after-nested-mod:
    #!/bin/bash
    echo "shebang after nested module"

  [extension: '.py']
  python-datetime:
    #!/usr/bin/env python3
    import datetime
    print(datetime.datetime.utcnow())
  alias s := script-mod::run


mod creative2::
  myvar := \
  'hello' + \
  PATH_VAR_SEP + \
  'world'

  var1 := 'hello'
  var2 := \
  var1 + ' ' + 'world'

  _assertion := assert("true" =~ 'true', 'true is supposed to match true')

  cond := if "foo" != "Foo" {
      '''
 case-sensitive
'''
} else \
   { 'Not case-sensitive' \
 }

  greet name="stranger":
    @echo "Hello, {{name}}! from {{var2}}"

  depends: space2
  chained: (greet 'alice')
    echo done

  cont_recipe:
    echo 'line one' \
    'line two' \
    'line three'

  cont_param param1="foo" \
  param2='bar' \
  param3 = "baz":
    echo {{quote(param1)}} {{quote(param2)}} {{quote(param3)}}

  space2 :
    echo space before colon

  multi_dep: (cont_recipe \
  ) (variadic_param1 \
  'test')
    echo multi dep

  variadic_param1 \
*param:
    echo variadic with {{quote(param)}}

  variadic_param2 + param:
    echo variadic with {{ quote(
param)
}}

  foo: cont_recipe space2
  [no-cd]
  bar:
    echo Bar recipe body

  baz: cont_recipe && space2
    -@echo baz

  [arg("verbose", \
 long,

)]
  long_flag verbose="default":
    echo {{verbose}}

  alias l := long_flag

  foo2: (cont_param
 'Fooo'
      'Bazz')
  after_foo2:
    echo after foo2

mod attr_colons::
  [metadata: 'data']
  with_meta:
    echo meta

  [ \
  doc:
    "Multi-line colon-style docstring",

  group:'another group']
  multiline_colon_attrs:
    echo multiline attrs

mod settings_req::
  set guards
  set lazy := true

  eager foo := `echo 123`

  guarded:
    ?exit 1
