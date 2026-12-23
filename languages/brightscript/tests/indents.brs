function Load(url as String) as Object
    options = {
        name: "a"
        sizes: [
            1,
            2
        ]
    }
    for i = 0 to 10
        if i > 5 then
            print i
        else if i > 3 then
            print 3
        else
            print 0
        end if
    end for
    for each port in ports
        port.Close()
    end for
    while true
        exit while
    end while
    try
        Open(
            url,
            options
        )
    catch problem
        print problem
    end try
    #if debug
        print url
    #else
        print options
    #end if
    show = sub(row)
        row.Show()
    end sub
    return options
end function
