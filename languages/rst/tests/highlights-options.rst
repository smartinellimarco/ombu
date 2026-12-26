-a            b
^^ @variable.parameter
-c d          e
^^ @variable.parameter
   ^ @markup.italic
              f
-g, --hij=<k l>  m
^^ @variable.parameter
    ^^^^^ @variable.parameter
         ^ @operator
          ^^^^^ @markup.italic
/N            o
^^ @variable.parameter

-p q is text

.. figure:: r
   ^^^^^^ @function.macro
            ^ @string.special.path
   :alt: s
    ^^^ @variable.parameter
   :scale: 2
    ^^^^^ @variable.parameter

        t
     u

.. _v:
   ^^^ @markup.link.label

   w

.. _x: http://y.com/
   ^^^ @markup.link.label
       ^^^^^^^^^^^^^ @markup.link.url
   z.html
   ^^^^^^ @markup.link.url

1. a
goes on

b.c
::

  d

:ref:`d is text, and e::f too

g : h
^ @markup.bold
    ^ @markup.italic
  i

j : k
is text
