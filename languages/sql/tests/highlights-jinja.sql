{% set a = 1 %}
   ^^^ @keyword.storage.type
       ^ @variable
         ^ @operator
           ^ @constant.numeric.integer
SELECT {{ a }} AS b FROM {{ ref('c') }} WHERE d = {{ a }}
^^^^^^ @keyword
          ^ @variable
               ^^ @keyword
                  ^ @variable
                    ^^^^ @keyword
                            ^^^ @function
                                ^^^ @string
                                        ^^^^^ @keyword
                                              ^ @variable
                                                ^ @operator
                                                     ^ @variable
