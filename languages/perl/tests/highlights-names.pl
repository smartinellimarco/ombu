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
    my ($self, $y) = @_;
    ^^ @keyword.storage.modifier
               ^^ @variable
                   ^ @operator
                      ^ @variable.builtin
    my %h = (a => 1, 'b' => 2.5);
             ^ @variable.other.member
               ^^ @operator
                  ^ @constant.numeric
                            ^^^ @constant.numeric
    if ($x > 1 && !$y) {
    ^^ @keyword.control.conditional
           ^ @operator
               ^^ @operator
        return $h{a} + $self->{b}[0];
        ^^^^^^ @keyword.control.return
                  ^ @variable.other.member
                            ^^ @punctuation.delimiter
    } elsif ($x eq 'q') {
      ^^^^^ @keyword.control.conditional
                ^^ @keyword.operator
                   ^^^ @string
        print "a $x\n";
        ^^^^^ @function.builtin
                 ^ @variable
                   ^^ @constant.character.escape
    } else { die "x"; }
      ^^^^ @keyword.control.conditional
             ^^^ @keyword.control.exception
    for my $i (1, 2) { next if $i =~ m/^a+$/i; }
    ^^^ @keyword.control.repeat
                       ^^^^ @keyword.control.repeat
                                  ^^ @operator
                                     ^^^^^^^ @string.regexp
                                            ^ @string.special
    $s =~ s/a/b/g;
            ^ @string.regexp
              ^ @string
    my $f = sub { shift->foo(1) };
                  ^^^^^ @function.builtin
                         ^^^ @function.method
    my @m = map { $_ * 2 } @a;
            ^^^ @function.builtin
    My::App->new(x => undef);
    ^^^^^^^ @type
             ^^^ @function.method
                      ^^^^^ @constant.builtin
    go($x or 1);
    ^^ @function
          ^^ @keyword.operator
}
my $t = <<EOT;
        ^^^^^ @label
  text
EOT
^^^ @label
1;
