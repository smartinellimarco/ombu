kubectl get ...$pods -o jsonpath={.spec.containers[*].name} | split row ' '
^^^^^^^ @function
        ^^^ @string
                ^^^^ @variable
                     ^^ @variable.parameter
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @string
                                                            ^ @operator
                                                              ^^^^^ @function.builtin
                                                                    ^^^ @string
                                                                        ^^^ @string
export alias gdup = git diff @{upstream}
^^^^^^ @keyword.storage.modifier
       ^^^^^ @keyword.storage.type
             ^^^^ @function
                  ^ @operator
                    ^^^ @function
                        ^^^^ @string
                             ^^^^^^^^^^^ @string
extern "a" [
^^^^^^ @keyword.function
       ^^^ @string
  --stage@"nu stages"   # the stage
  ^^^^^^^ @variable.parameter
         ^ @operator
          ^^^^^^^^^^^ @string
                        ^^^^^^^^^^^ @comment.line.documentation
  --port: int (-p)      # the port
  ^^^^^^ @variable.parameter
          ^^^ @type.builtin
               ^^ @variable.parameter
                        ^^^^^^^^^^ @comment.line.documentation
]
print $"a (# nothing) b"
^^^^^ @function.builtin
      ^^^^ @string
           ^^^^^^^^^ @comment.line
                      ^^ @string
