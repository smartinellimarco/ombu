# one
^ @comment.around +1
^ @fold +1
^^^^^ @comment.inside
# two
^^^^^ @comment.inside
FROM a AS b
^^^^^^^^^^^ @definition.section
          ^ @name
RUN c && \
^ @fold +1
^ @function.around +1
    ^ @function.inside +1
  d
ENV A=1 B=2
    ^^^ @entry.around
      ^ @entry.inside
        ^^^ @entry.around
          ^ @entry.inside
CMD ["a", "b"]
^^^^^^^^^^^^^^ @function.around
    ^^^^^^^^^^ @function.inside
     ^^^ @parameter.inside
     ^^^^ @parameter.around
          ^^^ @parameter.around
          ^^^ @parameter.inside
