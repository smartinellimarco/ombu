#@local store, item
^^^^^^^ @keyword.directive
        ^^^^^ @variable
               ^^^^ @variable
#@exec LoadPackage( "stores" );
^^^^^^ @keyword.directive
       ^^^^^^^^^^^ @function
                    ^^^^^^^^ @string
gap> START_TEST( "store.tst" );
     ^^^^^^^^^^ @function
                 ^^^^^^^^^^^ @string

# It keeps one
^^^^^^^^^^^^^^ @comment.line
gap> store := Store( 10,
     ^^^^^ @variable
           ^^ @operator
              ^^^^^ @function
                     ^^ @constant.numeric.integer
>                    "a" );
                     ^^^ @string
<store with 0 items>
^^^^^^^^^^^^^^^^^^^^ @markup.raw.block
gap> for i in [ 1 .. 3 ] do
     ^^^ @keyword.control.repeat
         ^ @variable
           ^^ @keyword.operator
                ^ @constant.numeric.integer
                  ^^ @operator
                     ^ @constant.numeric.integer
                         ^^ @keyword.control.repeat
> Add( store, i );
  ^^^ @function
       ^^^^^ @variable
              ^ @variable
> od;
  ^^ @keyword.control.repeat
#@if IsBound( MAX_SIZE )
^^^^ @keyword.control.conditional
     ^^^^^^^ @function.builtin
              ^^^^^^^^ @constant
gap> Size( store );
     ^^^^ @function
           ^^^^^ @variable
3
^ @markup.raw.block
#@elif MAX_SIZE = 3
^^^^^^ @keyword.control.conditional
       ^^^^^^^^ @constant
                ^ @operator
                  ^ @constant.numeric.integer
gap> 1;
     ^ @constant.numeric.integer
1
^ @markup.raw.block
#@else
^^^^^^ @keyword.control.conditional
gap> 2;
     ^ @constant.numeric.integer
2
^ @markup.raw.block
#@fi
^^^^ @keyword.control.conditional
gap> Size( fail );
     ^^^^ @function
           ^^^^ @constant.builtin
Error, no method found!
^^^^^^^^^^^^^^^^^^^^^^^ @markup.raw.block
