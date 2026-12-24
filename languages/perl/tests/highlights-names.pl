use Foo::Bar qw(a b);
^^^ @keyword.control.import
    ^^^^^^^^ @namespace
             ^^^^^^^ @string
package My::App;
^^^^^^^ @keyword.storage.type
        ^^^^^^^ @namespace
# note
^^^^^^ @comment.line
sub run ($x, %opts) {
^^^ @keyword.function
    ^^^ @function
         ^^ @variable.parameter
             ^^^^^ @variable.parameter
    my ($self, $y) = @_;
    ^^ @keyword.storage.modifier
        ^ @variable
         ^^^^ @variable.builtin
               ^^ @variable
                   ^ @operator
                     ^ @variable
                      ^ @variable.builtin
    my %h = (a => 1, 'b' => 2.5);
    ^^ @keyword.storage.modifier
       ^^ @variable
          ^ @operator
             ^ @variable.other.member
               ^^ @operator
                  ^ @constant.numeric
                     ^^^ @string
                         ^^ @operator
                            ^^^ @constant.numeric
    if ($x > 1 && !$y) {
    ^^ @keyword.control.conditional
        ^ @variable
         ^ @variable.parameter
           ^ @operator
             ^ @constant.numeric
               ^^ @operator
                  ^ @operator
                   ^^ @variable
        return $h{a} + $self->{b}[0];
        ^^^^^^ @keyword.control.return
               ^^ @variable
                  ^ @variable.other.member
                     ^ @operator
                       ^ @variable
                        ^^^^ @variable.builtin
                               ^ @variable.other.member
                                  ^ @constant.numeric
    } elsif ($x eq 'q') {
      ^^^^^ @keyword.control.conditional
             ^ @variable
              ^ @variable.parameter
                ^^ @keyword.operator
                   ^^^ @string
        print "a $x\n";
        ^^^^^ @function.builtin
              ^^^ @string
                 ^ @variable
                  ^ @variable.parameter
                   ^^ @constant.character.escape
                     ^ @string
    } else { die "x"; }
      ^^^^ @keyword.control.conditional
             ^^^ @keyword.control.exception
                 ^^^ @string
    for my $i (1, 2) { next if $i =~ m/^a+$/i; }
    ^^^ @keyword.control.repeat
        ^^ @keyword.storage.modifier
           ^^ @variable
               ^ @constant.numeric
                  ^ @constant.numeric
                       ^^^^ @keyword.control.repeat
                            ^^ @keyword.control.conditional
                               ^^ @variable
                                  ^^ @operator
                                     ^^ @string.regexp
                                       ^ @operator
                                        ^ @string.regexp
                                         ^^ @operator
                                           ^ @string.regexp
                                            ^ @string.special
    $s =~ s/a/b/g;
    ^^ @variable
       ^^ @operator
          ^ @string.regexp
            ^ @string.regexp
              ^ @string
                ^ @string.special
    my $f = sub { shift->foo(1) };
    ^^ @keyword.storage.modifier
       ^^ @variable
          ^ @operator
            ^^^ @keyword.function
                  ^^^^^ @function.builtin
                         ^^^ @function.method
                             ^ @constant.numeric
    my @m = map { $_ * 2 } @a;
    ^^ @keyword.storage.modifier
       ^^ @variable
          ^ @operator
            ^^^ @function.builtin
                  ^ @variable
                   ^ @variable.builtin
                     ^ @operator
                       ^ @constant.numeric
                           ^ @variable
                            ^ @variable.builtin
    My::App->new(x => undef);
    ^^^^^^^ @type
             ^^^ @function.method
                 ^ @variable.other.member
                   ^^ @operator
                      ^^^^^ @constant.builtin
    go($x or 1);
    ^^ @function
       ^ @variable
        ^ @variable.parameter
          ^^ @keyword.operator
             ^ @constant.numeric
}
my $t = <<EOT;
^^ @keyword.storage.modifier
   ^^ @variable
      ^ @operator
        ^^^^^ @label
  text
  ^^^^ @string
EOT
^^^ @label
1;
^ @constant.numeric
