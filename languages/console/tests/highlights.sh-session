$ cargo check
  ^^^^^ @function
        ^^^^^ @variable.parameter
   Checking hello_cargo v0.1.0 (file:///x)

$ A=1 \
  ^ @constant
   ^ @operator
    ^ @constant.numeric.integer
	B=2 run
 ^ @constant
  ^ @operator
   ^ @constant.numeric.integer
     ^^^ @function
root@host:~/dir# ls -la | grep $x
                 ^^ @function
                    ^^^ @variable.parameter
                        ^ @operator
                          ^^^^ @function
                                ^ @variable
total 5 > 3
[me@host dir]$ if true; then
               ^^ @keyword.control.conditional
                  ^^^^ @function.builtin
                        ^^^^ @keyword.control.conditional
> echo a
  ^^^^ @function.builtin
       ^ @variable.parameter
> fi
  ^^ @keyword.control.conditional
a
(venv) $ pip install x
         ^^^ @function
             ^^^^^^^ @variable.parameter
                     ^ @variable.parameter
bash-5.1$ exit
          ^^^^ @keyword.control.return
PS C:\Users> Get-Item `
             ^^^^^^^^ @function.builtin
>> -Path x
^^ @operator
   ^^^^^ @string
         ^ @string
C:\Windows>dir %TEMP%
           ^^^ @function
               ^^^^^^ @variable
 Volume in drive C
% zsh
  ^^^ @function
~/x $ git log
      ^^^ @function
          ^^^ @variable.parameter
