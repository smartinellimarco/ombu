{{-- note --}}
^^^^^^^^^^^^^^ @comment.block
@extends('layout')
^^^^^^^^ @keyword.control.import
         ^^^^^^^^ @string
@section('content')
^^^^^^^^ @keyword.directive
  <h1 class="a">{{ $title }}</h1>
   ^^ @tag
      ^^^^^ @attribute
                ^^ @punctuation.special
                   ^^^^^^ @variable
  @if ($a > 1)
  ^^^ @keyword.control.conditional
    {!! $raw !!}
    ^^^ @punctuation.special
  @else
  ^^^^^ @keyword.control.conditional
    y
  @endif
  ^^^^^^ @keyword.control.conditional
  @foreach ($xs as $x)
  ^^^^^^^^ @keyword.control.repeat
  @endforeach
  @csrf
  ^^^^^ @keyword.directive
@endsection
