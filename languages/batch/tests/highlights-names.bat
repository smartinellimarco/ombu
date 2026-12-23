@echo off
^^^^^^^^^ @keyword.directive
REM c
^^^^^ @comment.line
setlocal enabledelayedexpansion
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @keyword.directive
set FOO=bar
^^^ @keyword.storage.type
    ^^^ @variable
       ^ @operator
        ^^^ @string
set /a X=1+2
       ^^^^^ @string.special
if "%FOO%"=="bar" (
^^ @keyword.control.conditional
   ^^^^^^^ @string
          ^^ @operator
                  ^ @punctuation.bracket
  echo hi %FOO% > out.txt
  ^^^^ @function
       ^^ @string
          ^^^^^ @variable
                ^ @operator
                  ^^^^^^^ @string.special.path
) else (
  ^^^^ @keyword.control.conditional
  goto end
  ^^^^ @keyword.control
)
for %%i in (a b c) do echo %%i
^^^ @keyword.control.repeat
    ^^^ @variable.parameter
            ^^^^^ @string
                           ^^^ @variable
call other.bat 1 2
^^^^ @keyword.control
     ^^^^^^^^^ @function
               ^ @string
dir /b | findstr "x"
    ^^ @variable.parameter
       ^ @operator
copy a.txt b.txt 2>&1
                 ^^^^ @operator
:sub
^^^^ @label
exit /b 0
^^^^ @keyword.control
        ^ @constant.numeric.integer
echo %CD% && pause
     ^^^^ @variable.builtin
          ^^ @operator
             ^^^^^ @function
