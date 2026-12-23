# note
^^^^^^ @comment.line
ARG V=3
^^^ @keyword
    ^ @variable
     ^ @operator
      ^ @string
FROM python:3.$V AS base
^^^^ @keyword
     ^^^^^^ @type
           ^^^^^ @punctuation.delimiter
                 ^^ @keyword
                    ^^^^ @label
ENV A=b C="${V}"
^^^ @keyword
    ^ @variable
      ^ @string
           ^ @punctuation.special
             ^ @variable
              ^ @punctuation.special
COPY --from=base /a ./b
^^^^ @keyword
     ^^^^^^^^^^^ @variable.parameter
                 ^^ @string.special.path
RUN --mount=type=cache,target=/x pip install \
^^^ @keyword
    ^^^^^^^^^^^^^^^^^^ @variable.parameter
                      ^ @punctuation.delimiter
                                 ^^^ @function
                                     ^^^^^^^ @variable.parameter
                                             ^ @none
  && ls
     ^^ @function
EXPOSE 80/tcp
^^^^^^ @keyword
       ^^ @constant.numeric.integer
USER me
^^^^ @keyword
     ^^ @string.special
LABEL a="b"
^^^^^ @keyword
      ^ @variable.other.member
CMD ["ls", "-l"]
^^^ @keyword
    ^ @punctuation.bracket
     ^^^^ @string
         ^ @punctuation.delimiter
