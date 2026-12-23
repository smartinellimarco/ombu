POST https://example.org/api/{{id}}
^^^^ @keyword
    ^^^^^^^^^^^^^^^^^^^^^^^^^ @string.special.url
                             ^^ @punctuation.special
                               ^^ @variable
                                 ^^ @punctuation.special
Accept: text/html
^^^^^^ @variable.other.member
      ^ @punctuation.delimiter
       ^^^^^^^^^^ @string
[Options]
^^^^^^^^^ @markup.heading
retry: 3
^^^^^ @variable.other.member
       ^ @constant.numeric.integer
variable: host=example.net
^^^^^^^^ @variable.other.member
          ^^^^ @variable
[Form]
^^^^^^ @markup.heading
q: a\tb
    ^^ @constant.character.escape
HTTP 200
^^^^ @constant
     ^^^ @constant.numeric.integer
[Captures]
^^^^^^^^^^ @markup.heading
token: jsonpath "$.a" regex /a/ redact
^^^^^ @variable
       ^^^^^^^^ @function.builtin
                ^^^^^ @string
                      ^^^^^ @function.builtin
                            ^^^ @string.regexp
                                ^^^^^^ @keyword.storage.modifier
[Asserts]
^^^^^^^^^ @markup.heading
status == 200
^^^^^^ @function.builtin
       ^^ @operator
header "Location" exists
                  ^^^^^^ @keyword.operator
jsonpath "$.a" count >= 2
               ^^^^^ @function.builtin
body not contains "x"
     ^^^ @keyword.operator
         ^^^^^^^^ @keyword.operator

PUT http://a.b
{
  "a": [1, true, null],
  ^^^ @variable.other.member
     ^ @punctuation.delimiter
        ^ @constant.numeric.float
           ^^^^ @constant.builtin.boolean
                 ^^^^ @constant.builtin
  "b": "x"
       ^^^ @string
}

PUT http://a.b
<a b="c">d</a>
^ @punctuation.bracket
 ^ @tag
   ^ @attribute
     ^^^ @string
          ^^ @punctuation.bracket
            ^ @tag

PUT http://a.b
file,data.txt;
^^^^^ @keyword
     ^^^^^^^^ @string.special.path
# note
^^^^^^ @comment.line
