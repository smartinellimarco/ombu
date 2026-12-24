rule a:
^^^^^^^ @snakemake
    shell:
    ^^^^^^ @snakemake
        "cat {input} | "
        ^ @snakemake
         ^^^^ @bash
             ^^^^^^^ @snakemake
                     ^^ @bash
                       ^ @snakemake
        "sort > {output}; "
        ^ @snakemake
         ^^^^^^^ @bash
                ^^^^^^^^ @snakemake
                        ^^ @bash
                          ^ @snakemake
        "echo '{{x}}'"
        ^ @snakemake
         ^^^^^^ @bash
               ^^ @snakemake
                 ^ @bash
                  ^^ @snakemake
                    ^ @bash
                     ^ @snakemake
rule b:
^^^^^^^ @snakemake
    wildcard_constraints: x="[a-z]+"
    ^^^^^^^^^^^^^^^^^^^^^^^^^ @snakemake
                             ^^^^^^ @regex
                                   ^ @snakemake
    shell: "if true; then ls {input:q}; fi"
    ^^^^^^^^ @snakemake
            ^^^^^^^^^^^^^^^^^ @bash
                             ^^^^^^^^^ @snakemake
                                      ^^^^ @bash
                                          ^ @snakemake
