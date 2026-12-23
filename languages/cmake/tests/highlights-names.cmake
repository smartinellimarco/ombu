cmake_minimum_required(VERSION 3.10)
^^^^^^^^^^^^^^^^^^^^^^ @function.builtin
                       ^^^^^^^ @constant
                               ^^^^ @constant.numeric
set(FOO "a${BAR}\n" CACHE STRING "doc")
^^^ @function.builtin
    ^^^ @variable
          ^ @punctuation.special
            ^^^ @variable
               ^ @punctuation.special
                ^^ @constant.character.escape
                    ^^^^^ @constant
if(NOT FOO AND $ENV{X} STREQUAL "b")
^^ @keyword.control.conditional
   ^^^ @keyword.operator
       ^^^ @constant
           ^^^ @keyword.operator
               ^ @punctuation.special
                ^^^ @namespace
                   ^ @punctuation.special
                    ^ @variable
elseif(TRUE)
^^^^^^ @keyword.control.conditional
       ^^^^ @constant.builtin.boolean
  target_link_libraries(app PRIVATE lib-a)
  ^^^^^^^^^^^^^^^^^^^^^ @function.builtin
                            ^^^^^^^ @constant
else()
^^^^ @keyword.control.conditional
  return()
  ^^^^^^ @keyword.control.return
endif()
^^^^^ @keyword.control.conditional
foreach(x IN LISTS y)
^^^^^^^ @keyword.control.repeat
        ^ @variable
          ^^ @keyword.control.repeat
             ^^^^^ @keyword.control.repeat
  break()
  ^^^^^ @keyword.control.repeat
endforeach()
function(my_fn a b)
^^^^^^^^ @keyword.function
         ^^^^^ @function
               ^ @variable.parameter
  list(APPEND a ${b})
  ^^^^ @function.builtin
       ^^^^^^ @constant
              ^ @variable
endfunction()
^^^^^^^^^^^ @keyword.function
find_package(Foo REQUIRED)
^^^^^^^^^^^^ @keyword.control.import
#[[ note ]]
^^^^^^^^^^^ @comment.block
my_fn(1)
^^^^^ @function
      ^ @constant.numeric
# note
^^^^^^ @comment.line
