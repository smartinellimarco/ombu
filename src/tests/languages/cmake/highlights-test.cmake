cmake_minimum_required(VERSION 3.20)
^ @function.builtin
                       ^^^^^^^ @constant
                      ^ @punctuation.bracket

set(SOURCES main.c "${CMAKE_SOURCE_DIR}/a.c")
    ^^^^^^^ @variable
                      ^^^^^^^^^^^^^^^^ @variable

if(NOT WIN32 AND ON)
^ @keyword.control.conditional
   ^^^ @keyword.operator
             ^^^ @keyword.operator
                 ^^ @constant.builtin.boolean
  message(STATUS "hello\n")
  ^^^^^^^ @function.builtin
                 ^^^^^^ @string
                       ^^ @constant.character.escape
elseif(DEFINED ENV{HOME})
^ @keyword.control.conditional
endif()
^ @keyword.control.conditional

foreach(f IN LISTS SOURCES)
^ @keyword.control.repeat
endforeach()

function(add_thing name)
^ @keyword.function
         ^^^^^^^^^ @function
                   ^^^^ @variable.parameter
  return()
  ^^^^^^ @keyword.control.return
endfunction()
