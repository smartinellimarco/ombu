configfile: "config.yaml"
^^^^^^^^^^ @keyword
SAMPLES = ["a"]
^^^^^^^ @constant
rule all:
^^^^ @keyword.storage.type
     ^^^ @type
    input: expand("{s}.bam", s=SAMPLES)
    ^^^^^ @label
           ^^^^^^ @function
                   ^ @punctuation.special
                    ^ @variable
                     ^ @punctuation.special
                             ^ @variable.parameter
rule map:
    input: a="x/{sample}.fq", b=lambda wc: wc.x
                                ^^^^^^ @keyword.function
                                       ^^ @variable.parameter
    output: temp("m/{sample}.bam")
    params: extra=config["p"]
                  ^^^^^^ @variable.builtin
    shell:
        "bwa {input.a:q} > {output}"
              ^^^^^ @variable.builtin
                    ^ @variable.other.member
                      ^ @constant.character
                            ^^^^^^ @variable.builtin
rule plot:
    run:
        print(input[0])
              ^^^^^ @variable.builtin
use rule map from m as other with:
^^^ @keyword.control.import
    ^^^^ @keyword.control.import
         ^^^ @type
             ^^^^ @keyword.control.import
                  ^ @namespace
                    ^^ @keyword.control.import
                       ^^^^^ @type
                             ^^^^ @keyword.control.import
    input: 2
module m:
^^^^^^ @keyword.storage.type
       ^ @namespace
    snakefile: "x.smk"
    ^^^^^^^^^ @label
checkpoint c:
^^^^^^^^^^ @keyword.storage.type
    script: "s.py"
onsuccess:
^^^^^^^^^ @keyword
    print("ok")
