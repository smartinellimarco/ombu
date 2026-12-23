@role('admin')
^^^^^ @keyword.directive
      ^^^^^^^ @string
    @livewire('nav', ['a' => fn() => f(1)])
    ^^^^^^^^^ @keyword.directive
              ^^^^^ @string
                      ^^^ @string
                          ^^ @operator
                             ^^ @keyword.function
                                  ^^ @operator
                                     ^ @function
                                       ^ @constant.numeric.integer
    <{{ $tag }} class="b">c</{{ $tag }}>
        ^^^^ @variable
                ^^^^^ @attribute
                      ^^^ @string
                                ^^^^ @variable
@endrole
^^^^^^^^ @keyword.directive
{!! '<b>' . $x !!}
    ^^^^^ @string
          ^ @operator
            ^^ @variable
@if ((! $id) && f($x)) d @endif
^^^ @keyword.control.conditional
      ^ @operator
        ^^^ @variable
             ^^ @operator
                ^ @function
                  ^^ @variable
                         ^^^^^^ @keyword.control.conditional
me@example.com
