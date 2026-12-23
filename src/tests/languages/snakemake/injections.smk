rule a:
    # TODO
      ^^^^ @comment
    input: "{s,[a-z]+}"
               ^^^^^ @regex
    shell: "ls {input}"
