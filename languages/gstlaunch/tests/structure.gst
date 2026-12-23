filesrc location="a b" ! decodebin name=d
^^^^^^^^^^^^^^^^^^^^^^ @function.around
^^^^^^^^^^^^^^^^^^^^^^ @function.inside
        ^^^^^^^^^^^^^^ @entry.around
                 ^^^^^ @entry.inside
                         ^^^^^^^^^^^^^^^^ @function.around
                         ^^^^^^^^^^^^^^^^ @function.inside
                                   ^^^^^^ @entry.around
                                        ^ @entry.inside
bin. (
^ @fold +3
^ @function.around +3
^ @function.inside +3
  latency=200
  ^^^^^^^^^^^ @entry.around
          ^^^ @entry.inside
  audiotestsrc ! autoaudiosink
  ^^^^^^^^^^^^ @function.around
  ^^^^^^^^^^^^ @function.inside
                 ^^^^^^^^^^^^^ @function.around
                 ^^^^^^^^^^^^^ @function.inside
)
