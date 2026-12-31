mod tabs_then_spaces::

	  set unstable
	  export FOO := '123'
	  alias fooo := foo
	  unexport FOO
	  [no-cd]
	  recipe-start:
	  	echo body

mod spaces_then_tabs::
  	eager foo := 'dsa'

  	@recipe-start:
  	  echo NOT valid recipe body..

  	import? 'foo.just'
  	mod foo

mod mixed::
 	 a := b

 	 set tempdir := '/tmp'

mod mixed-only-in-recipe-body::
  recipe:
  	echo module is fine but recipe body is not
