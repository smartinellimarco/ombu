POST https://example.org/api/{{id}}
^ @keyword
     ^^^^^^^^^^^^^^^^^^^^^^^^ @string.special.url
                               ^^ @variable
Content-Type: application/json
^ @variable.other.member
[Options]
 ^^^^^^^ @markup.heading
retry: 3
       ^ @constant.numeric.integer
insecure: true
          ^^^^ @constant.builtin.boolean

HTTP 200
^ @constant
     ^^^ @constant.numeric.integer
[Asserts]
jsonpath "$.name" == "x"
^ @function.builtin
         ^^^^^^^^ @string
                  ^^ @operator
duration < 1.5
^ @function.builtin
