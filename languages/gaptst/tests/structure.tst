# It is one,
^ @comment.around +1
^ @comment.inside +1
# and more
gap> f( 1,
^ @fold +2
^ @test.around +2
^ @test.inside +2
        ^ @parameter.around
        ^ @parameter.inside
> 2 );
  ^ @parameter.around
  ^ @parameter.inside
3
#@if true
^ @fold +5
gap> 1;
^ @fold +1
^ @test.around +1
^ @test.inside +1
1
#@else
^ @fold +1
gap> 2;
^^^^^^^ @test.around
^^^^^^^ @test.inside
#@fi
