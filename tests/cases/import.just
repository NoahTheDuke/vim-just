import 'recipes-simple.just'

import\
'line-continuations.just'

import ?	"""
  a.just"""

import? x'${FOOOOOOOOO:-.}/foo.just'
import x"${FOOOOOOOOO:-.}/expressions.just"

import?'foo.just'
import?x"${FOOOOOOOO:-foo}.just"
