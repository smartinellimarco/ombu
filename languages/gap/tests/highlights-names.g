#! @Chapter Stores
^^^^^^^^^^^^^^^^^^ @comment.line
# It keeps items
^^^^^^^^^^^^^^^^ @comment.line
DeclareOperation( "KeepItem", [ IsStore, IsObject ] );
^^^^^^^^^^^^^^^^ @function.macro
                  ^^^^^^^^^^ @string
                                ^^^^^^^ @variable
                                         ^^^^^^^^ @variable
BindGlobal( "MAX_SIZE", 10 );
^^^^^^^^^^ @function.macro
            ^^^^^^^^^^ @string
                        ^^ @constant.numeric.integer

InstallMethod( KeepItem, "for a store",
^^^^^^^^^^^^^ @function.macro
               ^^^^^^^^ @function
                         ^^^^^^^^^^^^^ @string
    [ IsStore, IsObject ],
      ^^^^^^^ @variable
               ^^^^^^^^ @variable
    function( store, item )
    ^^^^^^^^ @keyword.function
              ^^^^^ @variable.parameter
                     ^^^^ @variable.parameter
        local size, i;
        ^^^^^ @keyword.storage.modifier
              ^^^^ @variable
                    ^ @variable
        size := Length( store!.items );
        ^^^^ @variable
             ^^ @operator
                ^^^^^^ @function
                        ^^^^^ @variable.parameter
                               ^^^^^ @variable.other.member
        if size = MAX_SIZE and not item in store.items then
        ^^ @keyword.control.conditional
           ^^^^ @variable
                ^ @operator
                  ^^^^^^^^ @constant
                           ^^^ @keyword.operator
                               ^^^ @keyword.operator
                                   ^^^^ @variable.parameter
                                        ^^ @keyword.operator
                                           ^^^^^ @variable.parameter
                                                 ^^^^^ @variable.other.member
                                                       ^^^^ @keyword.control.conditional
            Error( "it is full:\n", size );
            ^^^^^ @function.builtin
                   ^^^^^^^^^^^^ @string
                               ^^ @constant.character.escape
                                 ^ @string
                                    ^^^^ @variable
        elif store!.closed <> fail then
        ^^^^ @keyword.control.conditional
             ^^^^^ @variable.parameter
                    ^^^^^^ @variable.other.member
                           ^^ @operator
                              ^^^^ @constant.builtin
                                   ^^^^ @keyword.control.conditional
            return true;
            ^^^^^^ @keyword.control.return
                   ^^^^ @constant.builtin.boolean
        fi;
        ^^ @keyword.control.conditional
        for i in [ 1 .. size ] do
        ^^^ @keyword.control.repeat
            ^ @variable
              ^^ @keyword.operator
                   ^ @constant.numeric.integer
                     ^^ @operator
                        ^^^^ @variable
                               ^^ @keyword.control.repeat
            Add( store!.items, i^2 mod 3 : quiet := false );
            ^^^ @function
                 ^^^^^ @variable.parameter
                        ^^^^^ @variable.other.member
                               ^ @variable
                                ^ @operator
                                 ^ @constant.numeric.integer
                                   ^^^ @keyword.operator
                                       ^ @constant.numeric.integer
                                           ^^^^^ @variable.parameter
                                                 ^^ @operator
                                                    ^^^^^ @constant.builtin.boolean
        od;
        ^^ @keyword.control.repeat
        repeat i := i - 1; until i <= 0;
        ^^^^^^ @keyword.control.repeat
               ^ @variable
                 ^^ @operator
                    ^ @variable
                      ^ @operator
                        ^ @constant.numeric.integer
                           ^^^^^ @keyword.control.repeat
                                 ^ @variable
                                   ^^ @operator
                                      ^ @constant.numeric.integer
        while i < 1.5e3 do break; od;
        ^^^^^ @keyword.control.repeat
              ^ @variable
                ^ @operator
                  ^^^^^ @constant.numeric.float
                        ^^ @keyword.control.repeat
                           ^^^^^ @keyword.control.repeat
                                  ^^ @keyword.control.repeat
        store.at := x -> x * i;
        ^^^^^ @variable.parameter
              ^^ @function.method
                 ^^ @operator
                    ^ @variable.parameter
                      ^^ @operator
                         ^ @variable.parameter
                           ^ @operator
                             ^ @variable
        store.names[ 1 ]{[ 1, 2 ]} := rec( first := 'a', last := (1,2)(3,4), get := function() end );
        ^^^^^ @variable.parameter
              ^^^^^ @variable.other.member
                     ^ @constant.numeric.integer
                           ^ @constant.numeric.integer
                              ^ @constant.numeric.integer
                                   ^^ @operator
                                      ^^^ @keyword.storage.type
                                           ^^^^^ @variable.other.member
                                                 ^^ @operator
                                                    ^^^ @constant.character
                                                         ^^^^ @variable.other.member
                                                              ^^ @operator
                                                                  ^ @constant.numeric.integer
                                                                    ^ @constant.numeric.integer
                                                                       ^ @constant.numeric.integer
                                                                         ^ @constant.numeric.integer
                                                                             ^^^ @function.method
                                                                                 ^^ @operator
                                                                                    ^^^^^^^^ @keyword.function
                                                                                               ^^^ @keyword.function
        store![ 1 ] := ~;
        ^^^^^ @variable.parameter
                ^ @constant.numeric.integer
                    ^^ @operator
                       ^ @variable.builtin
        return store.at( 1 );
        ^^^^^^ @keyword.control.return
               ^^^^^ @variable.parameter
                     ^^ @function.method
                         ^ @constant.numeric.integer
    end );
    ^^^ @keyword.function

keep := { a, rest... } -> Print( a, rest );
^^^^ @function
     ^^ @operator
          ^ @variable.parameter
             ^^^^ @variable.parameter
                 ^^^ @operator
                       ^^ @operator
                          ^^^^^ @function.builtin
                                 ^ @variable.parameter
                                    ^^^^ @variable.parameter
atomic function( readonly x, readwrite y ) end;
^^^^^^ @keyword.storage.modifier
       ^^^^^^^^ @keyword.function
                 ^^^^^^^^ @keyword.storage.modifier
                          ^ @variable.parameter
                             ^^^^^^^^^ @keyword.storage.modifier
                                       ^ @variable.parameter
                                           ^^^ @keyword.function
Unbind( keep );
^^^^^^ @function.builtin
        ^^^^ @variable
?Reference: Size
^ @keyword
 ^^^^^^^^^ @string.special
            ^^^^ @string.special
quit;
^^^^ @keyword.control.return
