{{-- TODO --}}
     ^^^^ @comment
@if ($a > 1)
     ^^ @php_only
@endif
<div @click="f()"></div>
             ^ @javascript
<x-alert :m="$x"/>
             ^^ @php_only
<script>let a</script>
        ^^^ @javascript
