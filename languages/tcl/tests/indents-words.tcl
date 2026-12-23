switch -- $a {
    b {
        c
    }
    d -
    default {
        e
    }
}

for {set f 0} {$f < 3} {incr f} {
    g $f \
        -h {
            i
        }
}

if {$j &&
    $k} {
    l {
        m
    }
}

set n {
    o
    {
        p
    }
}

proc q {
    r
    {s 1}
} {
    return [t \
        $r]
}
