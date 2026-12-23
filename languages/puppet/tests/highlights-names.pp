# c
^^^ @comment.line
class foo::bar(String $a = 'x', Integer $b = 1) inherits foo {
^^^^^ @keyword.storage.type
      ^^^ @namespace
         ^^ @punctuation.delimiter
           ^^^ @type
               ^^^^^^ @type.builtin
                      ^ @variable.parameter
                       ^ @variable.parameter
                         ^ @operator
                           ^^^ @string
                                ^^^^^^^ @type.builtin
                                             ^ @constant.numeric.integer
                                                ^^^^^^^^ @keyword
                                                         ^^^ @type
  include apache
  ^^^^^^^ @keyword.control.import
          ^^^^^^ @type
  $x = "hi ${a} $b\n"
   ^ @variable
           ^^ @punctuation.special
             ^ @variable.parameter
              ^ @punctuation.special
                  ^^ @constant.character.escape
  file { '/etc/a':
  ^^^^ @type
         ^^^^^^^^ @string
                 ^ @punctuation.delimiter
    ensure  => present,
    ^^^^^^ @variable.other.member
            ^^ @operator
    require => Package['b'],
               ^^^^^^^ @type
                       ^^^ @string
  }
  if $a == 'b' and !$c { notify { 'x': } } elsif $b > 1 { } else { fail('x') }
  ^^ @keyword.control.conditional
        ^^ @operator
               ^^^ @keyword.operator
                   ^ @operator
                         ^^^^^^ @type
                                           ^^^^^ @keyword.control.conditional
                                                            ^^^^ @keyword.control.conditional
                                                                   ^^^^ @function
  case $os { 'a', 'b': { } default: { } }
  ^^^^ @keyword.control.conditional
                           ^^^^^^^ @keyword.control.conditional
  $y = $a ? { 'a' => 1, default => 2.5 }
          ^ @operator
                        ^^^^^^^ @keyword.control.conditional
                                   ^^^ @constant.numeric.float
  [1, 2].each |$i| { notice($i) }
         ^^^^ @function.method
              ^ @punctuation.bracket
                ^ @variable.parameter
                             ^ @variable.parameter
  unless $a =~ /x/ { }
  ^^^^^^ @keyword.control.conditional
            ^^ @operator
               ^^^ @string.regexp
}
define foo::d(Optional[String] $t = undef) { }
^^^^^^ @keyword.storage.type
            ^ @function
              ^^^^^^^^ @type
                                    ^^^^^ @constant.builtin
node 'a.com', default { }
^^^^ @keyword.storage.type
function foo::f(String $a) >> Integer { }
^^^^^^^^ @keyword.function
              ^ @function
                           ^^ @operator
File['a'] -> Service['b'] ~> Exec['c']
^^^^ @type
          ^^ @operator
                          ^^ @operator
@user { 'a': }
^ @punctuation.special
 ^^^^ @type
User <| title == 'a' |>
     ^^ @punctuation.bracket
                     ^^ @punctuation.bracket
type Foo::T = Enum['a', 'b']
^^^^ @keyword.storage.type
          ^ @type
              ^^^^ @type
