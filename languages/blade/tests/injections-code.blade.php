<div x-show="open || @js($a)" style="width: {{ $b }}%" x-trap{{ $c ? '.d' : '' }}="e"></div>
^^^^^^^^^^^^^ @blade
             ^^^^^^^^ @javascript
                     ^^^^ @blade
                         ^^ @php_only
                           ^^^^^^^^^^ @blade
                                     ^^^^^^^ @css
                                            ^^^ @blade
                                               ^^^ @php_only
                                                  ^^ @blade
                                                    ^ @css
                                                     ^^^^^^^^^^^ @blade
                                                                ^^^^^^^^^^^^^^^ @php_only
                                                                               ^^^^^^^^^^^^^ @blade
<script>
^^^^^^^^ @blade
const a = {{ Js::from($b) }};
^^^^^^^^^^ @javascript
          ^^^ @blade
             ^^^^^^^^^^^^^ @php_only
                          ^^ @blade
                            ^ @javascript
let c = @json($d), mail = "a@js.org";
^^^^^^^^ @javascript
        ^^^^^^ @blade
              ^^ @php_only
                ^ @blade
                 ^^^^^^^^^^^^^^^^^^^^ @javascript
@if ($e)
^^^^^ @blade
     ^^ @php_only
       ^ @blade
f();
^^^^ @javascript
@endif
^^^^^^ @blade
</script>
^^^^^^^^^ @blade
<style>
^^^^^^^ @blade
@@media print { a { --h: {{ $i }}px } }
^ @blade
 ^^^^^^^^^^^^^^^^^^^^^^^^ @css
                         ^^^ @blade
                            ^^^ @php_only
                               ^^ @blade
                                 ^^^^^^ @css
@media screen { b { color: red } }
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @css
</style>
^^^^^^^^ @blade
