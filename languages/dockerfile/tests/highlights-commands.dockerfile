# escape=\
^^^^^^^^^^ @comment.line
FROM --platform=$BUILDPLATFORM a:1 AS b
^^^^ @keyword
     ^^^^^^^^^^^ @variable.parameter
                 ^^^^^^^^^^^^^ @variable
                               ^ @type
                                 ^ @string.special
                                   ^^ @keyword
                                      ^ @label
ARG A B=1 C=
^^^ @keyword
    ^ @variable
      ^ @variable
       ^ @operator
        ^ @string
          ^ @variable
           ^ @operator
LABEL maintainer "Someone <a@b.c>"
^^^^^ @keyword
      ^^^^^^^^^^ @variable.other.member
                 ^^^^^^^^^^^^^^^^^ @string
LABEL "a.b"='c' d=$A
^^^^^ @keyword
      ^^^^^ @variable.other.member
           ^ @operator
            ^^^ @string
                ^ @variable.other.member
                 ^ @operator
                   ^ @variable
ENV KEY 100 $A Kbytes
^^^ @keyword
    ^^^ @variable
        ^^^^ @string
             ^ @variable
               ^^^^^^ @string
ENV PACKAGES \
^^^ @keyword
    ^^^^^^^^ @variable
    # one of them
    ^^^^^^^^^^^^^ @comment.line
    make \
    ^^^^^ @string
    gcc
    ^^^ @string
COPY --link --from=b ["a b", "c"]
^^^^ @keyword
     ^^^^^^ @variable.parameter
            ^^^^^^^^ @variable.parameter
                      ^^^^^ @string
                             ^^^ @string
RUN --mount=type=bind,target=$HOME/a,readonly set -eux; \
^^^ @keyword
    ^^^^^^^ @variable.parameter
           ^ @operator
            ^^^^^^^^^ @variable.parameter
                      ^^^^^^^ @variable.parameter
                              ^^^^ @variable
                                  ^^ @variable.parameter
                                     ^^^^^^^^ @variable.parameter
                                              ^^^ @function.builtin
                                                  ^^^^ @variable.parameter
  \
  # a comment, and an empty line
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @comment.line

  [ -f "a" ]; \
    ^^ @operator
       ^^^ @string
  echo "\"#"; \
  ^^^^ @function.builtin
       ^ @string
        ^^ @constant.character.escape
          ^^ @string
  cat <<< $A
  ^^^ @function
      ^^^ @operator
           ^ @constant
RUN [ -e /x ] && echo $((1 << 2))
^^^ @keyword
      ^^ @operator
         ^^ @string
              ^^ @operator
                 ^^^^ @function.builtin
                         ^ @constant.numeric.integer
                           ^^ @operator
                              ^ @constant.numeric.integer
RUN ["ls", "-l"]
^^^ @keyword
     ^^^^ @string
           ^^^^ @string
CMD ls
^^^ @keyword
    ^^ @function
