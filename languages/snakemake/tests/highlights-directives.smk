shell.executable("bash")
^^^^^ @variable
      ^^^^^^^^^^ @function.method
                 ^^^^^^ @string
storage s3:
^^^^^^^ @keyword
        ^^ @namespace
    provider="s3"
    ^^^^^^^^ @variable.parameter
            ^ @operator
             ^^^^ @string
localrules: all, map
^^^^^^^^^^ @keyword
            ^^^ @type
                 ^^^ @type
ruleorder: map > all
^^^^^^^^^ @keyword
           ^^^ @type
               ^ @operator
                 ^^^ @type
module:
^^^^^^ @keyword.storage.type
    name: "m"
    ^^^^ @label
          ^^^ @string
    snakefile: github("a/b", path="c")
    ^^^^^^^^^ @label
               ^^^^^^ @function
                      ^^^^^ @string
                             ^^^^ @variable.parameter
                                 ^ @operator
                                  ^^^ @string
use rule * from m exclude all as m_*
^^^ @keyword.control.import
    ^^^^ @keyword.control.import
         ^ @operator
           ^^^^ @keyword.control.import
                ^ @namespace
                  ^^^^^^^ @keyword.control.import
                          ^^^ @type
                              ^^ @keyword.control.import
                                 ^^^ @type
rule map:
^^^^ @keyword.storage.type
     ^^^ @type
    input: "{sample}.bam".format(sample=s) for s in config["samples"]
    ^^^^^ @label
           ^ @string
             ^^^^^^ @variable
                    ^^^^^ @string
                          ^^^^^^ @function.method
                                 ^^^^^^ @variable.parameter
                                       ^ @operator
                                        ^ @variable
                                           ^^^ @keyword.control.repeat
                                               ^ @variable
                                                 ^^ @keyword.control.repeat
                                                    ^^^^^^ @variable.builtin
                                                           ^^^^^^^^^ @string
    output: "{sample,\d+}/{{x}}/\d{4}.txt"
    ^^^^^^ @label
            ^ @string
              ^^^^^^ @variable
                     ^^ @constant.character.escape
                       ^ @operator
                         ^ @string
                          ^^ @constant.character.escape
                            ^ @string
                             ^^ @constant.character.escape
                               ^^^^^^^^^^^ @string
    conda: "envs/a.yaml"
    ^^^^^ @label
           ^^^^^^^^^^^^^ @string
    run:
    ^^^ @label
        shell("cat {input} > {output[0]!r}")
        ^^^^^ @function
              ^ @string
               ^^^ @function
                    ^^^^^ @variable.builtin
                           ^ @operator
                              ^^^^^^ @variable.builtin
                                     ^ @constant.numeric.integer
                                       ^^ @constant.character
                                          ^ @string
subworkflow b:
^^^^^^^^^^^ @keyword.storage.type
            ^ @namespace
    workdir: "c"
    ^^^^^^^ @label
             ^^^ @string
