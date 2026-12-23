@section('a')
^ @class.around +4
^ @definition.module +4
^ @fold +4
         ^^^ @name
  @if ($b)
  ^ @class.around +2
  ^ @fold +2
    c
  @endif
@endsection
