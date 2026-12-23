DeclareOperation( "KeepItem", [ IsStore ] );
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
                  ^^^^^^^^^^ @parameter.around
                  ^^^^^^^^^^ @parameter.inside
                   ^^^^^^^^ @name
                              ^^^^^^^^^^^ @parameter.around
                              ^^^^^^^^^^^ @parameter.inside
                                ^^^^^^^ @entry.around
                                ^^^^^^^ @entry.inside
DeclareCategory( "IsStore", IsObject );
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.class
                 ^^^^^^^^^ @parameter.around
                 ^^^^^^^^^ @parameter.inside
                  ^^^^^^^ @name
                            ^^^^^^^^ @parameter.around
                            ^^^^^^^^ @parameter.inside
BindGlobal( "MAX_SIZE", 10 );
^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.constant
            ^^^^^^^^^^ @parameter.around
            ^^^^^^^^^^ @parameter.inside
             ^^^^^^^^ @name
                        ^^ @parameter.around
                        ^^ @parameter.inside

# It keeps one,
^ @comment.around +1
^ @comment.inside +1
# and no more
InstallMethod( KeepItem, "for a store",
^ @definition.function +5
               ^^^^^^^^ @name
               ^^^^^^^^ @parameter.around
               ^^^^^^^^ @parameter.inside
                         ^^^^^^^^^^^^^ @parameter.around
                         ^^^^^^^^^^^^^ @parameter.inside
    function( store, item )
    ^ @fold +4
    ^ @function.around +4
    ^ @parameter.around +4
    ^ @parameter.inside +4
              ^^^^^ @parameter.around
              ^^^^^ @parameter.inside
                     ^^^^ @parameter.around
                     ^^^^ @parameter.inside
        local size;
        size := 1;
        ^ @function.inside +1
        return size;
    end );

Keep := function( a )
^ @definition.function +4
^^^^ @name
        ^ @fold +4
        ^ @function.around +4
                  ^ @parameter.around
                  ^ @parameter.inside
    if a then
    ^ @fold +2
    ^ @function.inside +2
        return rec( first := a );
                    ^^^^^^^^^^ @entry.around
                             ^ @entry.inside
    fi;
end;

Size := 10;
^^^^ @name
^^^^^^^^^^ @definition.constant
