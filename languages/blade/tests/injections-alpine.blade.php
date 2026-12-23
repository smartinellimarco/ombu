<div x-data="f({ a: {{ $x }}, b: @js(g()->h()) })"></div>
^^^^^^^^^^^^^ @blade
             ^^^^^^ @javascript
                    ^^^ @blade
                       ^^^ @php_only
                          ^^ @blade
                            ^^^^ @javascript
                                 ^^^^ @blade
                                     ^^^^^^^^ @php_only
                                             ^ @blade
                                               ^^ @javascript
                                                 ^^^^^^^^ @blade
