namespace eval ::web::cache {
^^^^^^^^^ @keyword.storage.type
          ^^^^ @keyword.storage.type
               ^^^^^^^^^^^^ @namespace
    # The braces of a comment count {
    ^ @comment.line
      ^^^ @comment.line
          ^^^^^^ @comment.line
                 ^^ @comment.line
                    ^ @comment.line
                      ^^^^^^^ @comment.line
                              ^^^^^ @comment.line
                                    ^ @comment.line
    # }
      ^ @comment.line
    variable ttl [expr {1.5e3*$::web::rate(max)/0x10}]
    ^^^^^^^^ @keyword
             ^^^ @variable
                  ^^^^ @function.builtin
                        ^^^^^ @constant.numeric
                             ^ @operator
                              ^ @punctuation.special
                               ^^ @variable
                                 ^^^ @variable
                                      ^^^^ @variable
                                           ^^^ @variable.other.member
                                               ^ @operator
                                                ^^^^ @constant.numeric
}

proc ::web::cache::get {url {params {}} args} {
^^^^ @keyword.function
     ^^ @function
       ^^^ @function
            ^^^^^ @function
                   ^^^ @function
                        ^^^ @variable.parameter
                             ^^^^^^ @variable.parameter
                                        ^^^^ @variable.parameter
    set size [expr $::web::width * 2 + round([llength $args] / 3.)]
    ^^^ @keyword
        ^^^^ @variable
                           ^^^^^ @variable
                                   ^ @constant.numeric
                                     ^ @operator
                                       ^^^^^ @function.builtin
                                              ^^^^^^^ @function.builtin
                                                               ^^ @constant.numeric
    set best($size,$url) $a:$b
        ^^^^ @variable
                  ^ @variable.other.member
                          ^ @variable
                             ^ @variable
    set key ${url}?[join $params &]
        ^^^ @variable
             ^ @punctuation.special
                 ^ @punctuation.special
                    ^^^^ @function.builtin
    if {![info exists cache($key)] || $size**2 >= max(1, $limit)} then {
    ^^ @keyword.control.conditional
        ^ @operator
          ^^^^ @function.builtin
                                   ^^ @operator
                                           ^^ @operator
                                               ^^ @operator
                                                  ^^^ @function.builtin
                                                      ^ @constant.numeric
                                                          ^^^^^ @variable
                                                                  ^^^^ @keyword.control.conditional
        return
        ^^^^^^ @keyword.control.return
    }
}

proc check {value list} {
     ^^^^^ @function
            ^^^^^ @variable.parameter
                  ^^^^ @variable.parameter
    if {![string is integer $value] && $value ni $list} then {
          ^^^^^^ @function.builtin
                                    ^^ @operator
                                              ^^ @keyword.operator
        return -code error "wrong value: $value"
               ^ @variable.parameter
                ^^^^ @variable.parameter
                           ^^^^^^ @string
                                  ^^^^^^ @string
                                               ^ @string
    } elseif {$value > 1 ? $value<<2:~$value} continue
      ^^^^^^ @keyword.control.conditional
                     ^ @operator
                         ^ @operator
                                 ^^ @operator
                                    ^^ @operator
                                              ^^^^^^^^ @keyword.control.repeat
    foreach {name age} $list {+ $age 1}
    ^^^^^^^ @keyword.control.repeat
             ^^^^ @variable
                  ^^^ @variable
    foreach item $list break
            ^^^^ @variable
                       ^^^^^ @keyword.control.repeat
    for {set i 0} {$i < 10} {incr i} {puts $i}
    ^^^ @keyword.control.repeat
             ^ @variable
               ^ @constant.numeric
                      ^ @operator
                        ^^ @constant.numeric
                             ^^^^ @function.builtin
                                      ^^^^ @function.builtin
    switch -regexp -matchvar found -- $value {
    ^^^^^^ @keyword.control.conditional
            ^^^^^^ @variable.parameter
                    ^^^^^^^^ @variable.parameter
        {^[a-z]+$} -
         ^^^^^^^^ @string
                   ^ @operator
        ^\d+$ {puts [lindex $found 0]}
        ^^^^^ @string
                     ^^^^^^ @function.builtin
                             ^^^^^ @variable
        default {exit 1}
        ^^^^^^^ @keyword.control.conditional
                 ^^^^ @function.builtin
    }
    switch $value one {puts 1} {two three} {puts 2}
                  ^^^ @string
                                ^^^ @string
                                    ^^^^^ @string
    try {
    ^^^ @keyword.control.exception
        open $value
        ^^^^ @function.builtin
    } trap {POSIX ENOENT} {message options} {
      ^^^^ @keyword.control.exception
            ^^^^^ @string
                  ^^^^^^ @string
                           ^^^^^^^ @variable
                                   ^^^^^^^ @variable
        puts $message
    } on ok file {
      ^^ @keyword.control.exception
         ^^ @keyword.control.exception
            ^^^^ @variable
        close $file
        ^^^^^ @function.builtin
    } finally {
      ^^^^^^^ @keyword.control.exception
        incr count
             ^^^^^ @variable
    }
    catch {parse $value} result options
    ^^^^^ @keyword.control.exception
           ^^^^^ @function
                         ^^^^^^ @variable
    eval {*}$list {puts done}
    ^^^^ @function.builtin
         ^^^ @operator
    connect -net {^VDD$} -pin {a b} -clock clk[0] $value$list
    ^^^^^^^ @function
             ^^^ @variable.parameter
                  ^^^^^ @string
                          ^^^ @variable.parameter
                               ^ @string
                                 ^ @string
                                     ^^^^^ @variable.parameter
    puts {no $substitution [here]}
          ^^ @string
             ^^^^^^^^^^^^^ @string
                           ^^^^^^ @string
}
