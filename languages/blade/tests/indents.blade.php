@section('a')
    <div>
        b
    </div>
    @if ($c)
        d
    @else
        e
    @endif
    @foreach ($f as $g)
        h
    @endforeach
@endsection
