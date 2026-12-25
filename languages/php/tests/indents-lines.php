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
