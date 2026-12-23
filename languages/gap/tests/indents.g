Keep := function( store, item )
    local size, i;
    if size = 1 then
        Error( "full" );
    elif size = 2 then
        return rec(
            first := 1,
            last := 2
        );
    else
        size := 1;
    fi;
    for i in [ 1 .. size ] do
        Add( store, [
            1,
            2
        ] );
    od;
    repeat
        i := i - 1;
    until i = 0;
    while i < 3 do
        i := i + 1;
    od;
end;

InstallMethod( KeepItem, "for a store",
    [ IsStore ],
    function( store )
        return store;
    end );
