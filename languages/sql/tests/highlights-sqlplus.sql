REM a comment of SQL*Plus
^^^^^^^^^^^^^^^^^^^^^^^^^ @comment.line
PROMPT a text for who runs it
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @keyword.directive
SELECT 1 FROM rem;
^^^^^^ @keyword
       ^ @constant.numeric.integer
         ^^^^ @keyword
              ^^^ @type
<<a>>
^^^^^ @label
FOR b IN 1..10 LOOP
^^^ @keyword.control.repeat
    ^ @variable
      ^^ @keyword.operator
         ^^^^^ @constant.numeric.integer
               ^^^^ @keyword.control.repeat
  EXIT a WHEN b > 3;
  ^^^^ @keyword.control.repeat
       ^ @variable
         ^^^^ @keyword.control.conditional
              ^ @variable
                ^ @operator
                  ^ @constant.numeric.integer
END LOOP;
^^^^^^^^ @keyword.control.repeat
