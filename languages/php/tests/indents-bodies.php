<?php
if ($a &&
    $b)
    c();
elseif ($c)
    d();
else
    e();

if ($a)
    b();
else if ($c)
    d();

for (;;)
    a();

foreach ($a as $b)
    c();

while ($a)
    b();

do
    a();
while ($b);

if ($a)
    b(
        $c
    );
else {
    d();
}
