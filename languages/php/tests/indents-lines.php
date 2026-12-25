<?php

class A
{
    use B,
        C,
        D;

    /**
     * e
     */
    protected $f;

    use G;

    public function h()
    {
        i(
            'j'
            ."k"
            .$l,
            'm'
                ?? $n
        );

        $o = 'p'
            ."q"
            .$r;
    }
}

final class S extends T implements
    U,
    V
{
    public $w;
}

class X
       ^ 0 eof
    extends Y
    implements Z
{
    public $a;
}
