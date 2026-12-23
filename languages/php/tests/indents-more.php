<?php

if ($a):
    b();
elseif ($c):
    d();
else:
    e();
endif;

$x = $a
    ->b()
    ->c(function ($d) use ($e) {
        return $d;
    });

$y = [
    'a' => [
        1,
    ],
];

$z = match ($a) {
    1 => 2,
    default => 3,
};

if (
    $a &&
    $b
) {
    c();
}

foreach ($a as $b) {
    while ($c) {
        d();
    }
}
