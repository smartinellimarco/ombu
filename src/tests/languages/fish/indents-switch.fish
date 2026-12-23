function f
    switch $a
        case b
            c
#                                       ^ 12
        case d
            e
#                                       ^ 12
    end
    begin
        g
    end
    if a
        b
    else if c
        d
    else
        e
    end
end
