sub f {
    my $a = $b
        ->c()
        ->d();

    $a = $b->c()
        ->d();

    $b->c(1)
        ->d();

    return $b
        ->c();

    return $b == $c
        && $d;

    my $e = $b
        ? $c
        : $d;
}
