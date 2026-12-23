.. c
^^^^ @comment.line

=====
^^^^^ @markup.heading.marker
Title
^^^^^ @markup.heading
=====
^^^^^ @markup.heading.marker

Some *em* **st** ``lit`` `ref`_ :role:`x` |sub| [1]_ http://a.com _`tgt`
     ^^^^ @markup.italic
          ^^^^^^ @markup.bold
                 ^^^^^^^ @markup.raw.inline
                         ^^^^^^ @markup.link.text
                                ^^^^^^ @function.macro
                                      ^^^ @markup.raw.inline
                                          ^^^^^ @markup.link.label
                                                ^^^^ @markup.link.label
                                                     ^^^^^^^^^^^^ @markup.link.url
                                                                  ^^^^^^ @markup.link.label

.. note:: Hey
^^ @punctuation.special
   ^^^^ @function.macro
       ^^ @punctuation.special
   body

.. include:: a.rst
   ^^^^^^^ @keyword.control.import
             ^^^^^ @string.special.path

.. code-block:: python
   ^^^^^^^^^^ @function.macro
                ^^^^^^ @label
   :linenos:
    ^^^^^^^ @variable.parameter

   def f(): pass

- a
^ @markup.list.unnumbered

1. b
^^ @markup.list.numbered

term
^^^^ @markup.bold
  def

:field: v
 ^^^^^ @variable.other.member

.. _t: http://b.com
^^ @punctuation.special
   ^^^ @markup.link.label
       ^^^^^^^^^^^^ @markup.link.url
.. [1] foot
   ^^^ @markup.link.label
.. |sub| image:: a.png
   ^^^^^ @markup.link.label
         ^^^^^ @function.macro
                 ^^^^^ @string.special.path

::

  lit
  ^^^ @markup.raw.block
