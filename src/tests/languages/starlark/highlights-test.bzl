# split
  ^ @comment.line
assert_eq('foo bar'.split(' '), ['foo', 'bar'])
  ^ @function
         ^ @punctuation.bracket
           ^ @string
                   ^ @punctuation.delimiter
assert_eq('foo bar foo'.rsplit(' ', 1), ['foo bar', 'foo'])
                                    ^ @constant.numeric.integer
assert_eq("foo %s bar %d" % ("arg1", 2), "foo arg1 bar 2")
               ^ @string
