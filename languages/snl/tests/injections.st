/* TODO */
^^^^^^^^^^ @comment
program a
^^^^^^^^^ @snl
%%#include <stdio.h>
^^ @snl
  ^^^^^^^^^^^^^^^^^^ @c
%{
^^ @snl
int b;
^^^^^^ @c
}%
^^ @snl
#define C(d) d + 1
^^^^^^^^^^^^ @snl
             ^^^^^ @c
