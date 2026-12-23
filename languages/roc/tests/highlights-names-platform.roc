platform "cli"
^^^^^^^^ @keyword
         ^^^^^ @string
	requires { [Model : model] for program : { init! : () => model } }
 ^^^^^^^^ @keyword
             ^^^^^ @type
                     ^^^^^ @type.parameter
                            ^^^ @keyword
                                ^^^^^^^ @variable
                                            ^^^^ @variable.other.member
                                                ^ @variable.other.member
                                                       ^^ @operator
	exposes [Stdout, File.read!]
 ^^^^^^^ @keyword
          ^^^^^^ @namespace
                  ^^^^ @namespace
                       ^^^^ @variable
                           ^ @variable
	packages { json: "json.roc" }
 ^^^^^^^^ @keyword
            ^^^^ @variable.other.member
                  ^^^^^^^^^^ @string
	provides { "roc_main": main_for_host! }
 ^^^^^^^^ @keyword
            ^^^^^^^^^^ @string
                        ^^^^^^^^^^^^^ @variable
	hosted { "roc_line": Stdout.line! }
 ^^^^^^ @keyword
          ^^^^^^^^^^ @string
                             ^^^^ @variable
	targets: { files: "targets/" }
 ^^^^^^^ @keyword
            ^^^^^ @variable.other.member
                   ^^^^^^^^^^ @string

import Stdout
^^^^^^ @keyword.control.import

main_for_host! : I32 => I32
^^^^^^^^^^^^^ @function
             ^ @function
                 ^^^ @type.builtin
main_for_host! = |code| code
               ^ @operator
                 ^ @punctuation.bracket
                  ^^^^ @variable.parameter
