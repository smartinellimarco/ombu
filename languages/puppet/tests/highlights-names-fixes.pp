class web (
^^^^^ @keyword.storage.type
      ^^^ @type
  Optional[Stdlib::Port] $port = undef,
  ^^^^^^^^ @type
           ^^^^^^ @namespace
                   ^^^^ @type
                         ^^^^^ @variable.parameter
                               ^ @operator
                                 ^^^^^ @constant.builtin
  Hash[String, Integer[0, default]] $limits = {},
  ^^^^ @type.builtin
       ^^^^^^ @type.builtin
               ^^^^^^^ @type.builtin
                       ^ @constant.numeric.integer
                          ^^^^^^^ @constant.builtin
                                    ^^^^^^^ @variable.parameter
  *$rest,
  ^ @operator
   ^^^^^ @variable.parameter
) {
  ::apache::mod { 'ssl': }
    ^^^^^^ @namespace
            ^^^ @type
                  ^^^^^ @string
  include ::apache, profile::base
  ^^^^^^^ @keyword.control.import
            ^^^^^^ @type
                    ^^^^^^^ @namespace
                             ^^^^ @type
  contain web::service
  ^^^^^^^ @keyword.control.import
          ^^^ @namespace
               ^^^^^^^ @type

  class { 'apache':
  ^^^^^ @type
          ^^^^^^^^ @string
    mpm_module => 'event',
    ^^^^^^^^^^ @variable.other.member
               ^^ @operator
                  ^^^^^^^ @string
    require    => Package['httpd', 'mod-ssl'],
    ^^^^^^^ @variable.other.member
                  ^^^^^^^ @type
                          ^^^^^^^ @string
                                   ^^^^^^^^^ @string
  }

  if $facts['os']['family'] =~ /^(Red|Suse)\/?$/ and $port / 2 / 4 > 1 {
  ^^ @keyword.control.conditional
     ^^^^^^ @variable
            ^^^^ @string
                  ^^^^^^^^ @string
                            ^^ @operator
                               ^ @string.regexp
                                ^ @operator
                                  ^^^ @string.regexp
                                     ^ @operator
                                      ^^^^ @string.regexp
                                           ^^ @constant.character.escape
                                             ^ @operator
                                              ^ @operator
                                                 ^^^ @keyword.operator
                                                     ^ @variable
                                                      ^^^^ @variable.parameter
                                                           ^ @operator
                                                             ^ @constant.numeric.integer
                                                                 ^ @constant.numeric.integer
                                                                   ^ @operator
                                                                     ^ @constant.numeric.integer
    fail "no ${facts['os']['name']} on $port, see $::docs::url"
    ^^^^ @function
         ^^^ @string
             ^ @punctuation.special
              ^ @punctuation.special
               ^^^^^ @variable
                           ^^^^^^ @string
                                  ^ @punctuation.special
                                    ^^ @string
                                            ^ @string
                                              ^^^ @string
                                                   ^^ @variable
                                                     ^^^^ @variable
                                                           ^^^ @variable
                                                              ^ @string
  } else {
    ^^^^ @keyword.control.conditional
    notice 'all right'
    ^^^^^^ @function
           ^^^^ @string
                ^^^^^^ @string
  }

  $flags = $limits.filter |$name, Integer $value| { !$value.empty }.join(' ')
  ^^^^^^ @variable
            ^^^^^^ @variable.parameter
                   ^^^^^^ @function.method
                          ^ @punctuation.bracket
                           ^^^^^ @variable.parameter
                                          ^^^^^^ @variable.parameter
                                                    ^ @operator
                                                      ^^^^^ @variable.parameter
                                                            ^^^^^ @variable.other.member
                                                                    ^^^^ @function.method
                                                                         ^ @string

  file {
  ^^^^ @type
    default:
      ensure => file,
      ^^^^^^ @variable.other.member
                ^^^^ @string
      ;
    "${web::root}/motd":
            ^^^^ @variable
                 ^^^^^^ @string
      * => $rest,
            ^^^^ @variable.parameter
      mode +> '0644',
      ^^^^ @variable.other.member
           ^^ @operator
              ^^^^^^ @string
      ;
  }

  File <| tag == 'web' and title != 'motd' |> -> Service['httpd'] ~> Exec['reload']
  ^^^^ @type
       ^ @punctuation.bracket
          ^^^ @variable.other.member
              ^^ @operator
                 ^^^^^ @string
                           ^^^^^ @variable.other.member
                                 ^^ @operator
                                    ^^^^^^ @string
                                            ^ @punctuation.bracket
                                              ^^ @operator
                                                 ^^^^^^^ @type
                                                                  ^^ @operator
                                                                     ^^^^ @type
                                                                          ^^^^^^^^ @string
  $size = $facts['memory'] ? {
  ^^^^^ @variable
                 ^^^^^^^^ @string
    /^\d+ GiB$/ => 0x10,
      ^^ @constant.character.escape
        ^ @operator
          ^^^ @string.regexp
                   ^^^^ @constant.numeric.integer
    default     => 1.5e3,
    ^^^^^^^ @keyword.control.conditional
                   ^^^^^ @constant.numeric.float
  }

  $page = @("HTML"/L)
  ^^^^^ @variable
          ^^^^^^^^^^^ @label
    <h1>${title}</h1> costs $ 5 of $size
    ^^^^ @string
          ^^^^^ @variable
                ^^^^^ @string
                      ^^^^^ @string
                            ^ @string
                              ^ @string
                                ^^ @string
    | HTML
    ^ @label
      ^^^^ @label
  $script = @(END)
  ^^^^^^^ @variable
            ^^^^^^ @label
    echo $HOME
    ^^^^ @string
         ^^^^^ @string
    |- END
    ^^ @label
       ^^^ @label

  [$first, $second] = $page.split("\n")
   ^^^^^^ @variable
           ^^^^^^^ @variable
                            ^^^^^ @function.method
                                   ^^ @constant.character.escape
  with($first) |$line| >> String { return("${line}") }
  ^^^^ @function
                ^^^^^ @variable.parameter
                       ^^ @operator
                                   ^^^^^^ @keyword.control.return
                                             ^^^^ @variable.parameter
}

plan web::restart(TargetSpec $nodes) {
^^^^ @keyword.function
          ^^^^^^^ @function
                  ^^^^^^^^^^ @type
                             ^^^^^^ @variable.parameter
  apply($nodes) {
  ^^^^^ @function
         ^^^^^ @variable.parameter
    include web
  }
}
