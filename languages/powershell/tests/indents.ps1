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
