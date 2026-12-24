function A {
    param(
        [string] $b
    )

    if ($c) {
        $d = @{
            e = 1
        }
    } else {
        Get-Item |
            ForEach-Object {
                $_
            }
    }

    switch ($f) {
        1 {
            "g"
        }
    }

    $h.I(
        1
    )
}

class J {
    [int] K() {
        return 1
    }
}

Describe "a" -ForEach @(
    1
) {
    It "b" {
        $c = $d -and
            $e
    }

    $f = @{
        g = $(
            1
        )
    }

    $h |
        Get-Item `
            -Path $i |
        Where-Object {
            $_
        }
}

[Validate(
    'j'
)]
param()

if ($k) {
    $l
}
else {
    $m
}

try
{
    $n
}
catch
{
    $o
}
