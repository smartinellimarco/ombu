
gap> f := function( n )
^ @fold +4
^ @test.around +4
^ @test.inside +4
     ^ @name
     ^ @definition.function +4
          ^ @fold +4
          ^ @function.around +4
                    ^ @parameter.around
                    ^ @parameter.inside
> 
>     # it is one
      ^^^^^^^^^^^ @comment.around
      ^^^^^^^^^^^ @comment.inside
>     return n;
      ^^^^^^^^^ @function.inside
> end;;
gap> 
^^^^^ @test.around
^^^^^ @test.inside
gap> ####
^^^^^^^^^ @test.around
^^^^^^^^^ @test.inside
     ^^^^ @comment.around
     ^^^^ @comment.inside
gap> f( 1 );
^ @fold +1
^ @test.around +1
^ @test.inside +1
        ^ @parameter.around
        ^ @parameter.inside
1

#@if IsHPCGAP
^ @fold +4

gap> f( 2 );
^ @fold +1
^ @test.around +1
^ @test.inside +1
        ^ @parameter.around
        ^ @parameter.inside
2
#@fi
