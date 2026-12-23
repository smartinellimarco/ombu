-- c
^^^^ @comment.line
with Ada.Text_IO; use Ada.Text_IO;
^^^^ @keyword.control.import
     ^^^ @namespace
         ^^^^^^^ @namespace
                  ^^^ @keyword.control.import
package body P is
^^^^^^^ @keyword.storage.type
        ^^^^ @keyword
             ^ @namespace
               ^^ @keyword
   type Color is (Red, Green);
   ^^^^ @keyword.storage.type
        ^^^^^ @type
                  ^^^ @type.enum.variant
   type R is tagged record
             ^^^^^^ @keyword.storage.modifier
                    ^^^^^^ @keyword.storage.type
      A : Integer := 1;
      ^ @variable.other.member
          ^^^^^^^ @type.builtin
                  ^^ @operator
                     ^ @constant.numeric.integer
   end record with Pack;
   ^^^ @keyword
              ^^^^ @keyword
                   ^^^^ @attribute
   type T is array (1 .. 3) of Color;
             ^^^^^ @keyword.storage.type
                      ^^ @operator
                            ^^ @keyword
                               ^^^^^ @type
   Max : constant Integer := 16#FF#;
   ^^^ @constant
         ^^^^^^^^ @keyword.storage.modifier
                             ^^^^^^ @constant.numeric.integer
   E : exception;
   ^ @type
       ^^^^^^^^^ @keyword.control.exception
   procedure Foo (X : in out Integer; Y : Float := 1.5E3) is
   ^^^^^^^^^ @keyword.function
             ^^^ @function
                  ^ @variable.parameter
                      ^^^^^^ @keyword.storage.modifier
                                          ^^^^^ @type.builtin
                                                   ^^^^^ @constant.numeric.float
      Z : Character := 'a';
      ^ @variable
                       ^^^ @constant.character
   begin
   ^^^^^ @keyword
      if X = 1 and then not B then
      ^^ @keyword.control.conditional
         ^ @variable.parameter
           ^ @operator
               ^^^ @keyword.operator
                   ^^^^ @keyword.operator
                        ^^^ @keyword.operator
         Put_Line ("a" & Integer'Image (X));
         ^^^^^^^^ @function
                   ^^^ @string
                       ^ @operator
                                 ^^^^^ @attribute
      elsif X = 2 then
      ^^^^^ @keyword.control.conditional
         null;
         ^^^^ @keyword
      end if;
      ^^^ @keyword.control.conditional
      for I in 1 .. 10 loop
      ^^^ @keyword.control.repeat
            ^^ @keyword.control.repeat
                       ^^^^ @keyword.control.repeat
         exit when I = 5;
         ^^^^ @keyword.control.repeat
              ^^^^ @keyword.control.repeat
      end loop;
      ^^^ @keyword.control.repeat
      case C is
      ^^^^ @keyword.control.conditional
         when Red => P.Q (A => 1);
         ^^^^ @keyword.control.conditional
                     ^ @variable
                       ^ @function
                          ^ @variable.parameter
                            ^^ @operator
         when others => raise E;
              ^^^^^^ @keyword
                        ^^^^^ @keyword.control.exception
                              ^ @type
      end case;
      goto L;
      ^^^^ @keyword.control
           ^ @label
      P.C := new R'(1, 2);
        ^ @variable.other.member
             ^^^ @keyword.operator
                 ^ @type
   exception
   ^^^^^^^^^ @keyword.control.exception
      when E => null;
      ^^^^ @keyword.control.exception
   end Foo;
       ^^^ @function
   function "+" (L, R : T) return Boolean is (True);
   ^^^^^^^^ @keyword.function
            ^^^ @function
                    ^ @variable.parameter
                           ^^^^^^ @keyword.function
                                  ^^^^^^^ @type.builtin
                                              ^^^^ @constant.builtin.boolean
   pragma Inline (F);
   ^^^^^^ @keyword.directive
          ^^^^^^ @attribute
   package I2 is new Gen (G => Integer);
   ^^^^^^^ @keyword.storage.type
           ^^ @namespace
                 ^^^ @keyword.operator
                     ^^^ @function
end P;
    ^ @namespace
