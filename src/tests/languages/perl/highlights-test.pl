package My::App;
^ @keyword.storage.type
        ^^^^^^^ @namespace

use strict;
^ @keyword.control.import

my $limit = 10;
^ @keyword.storage.modifier
   ^^^^^^ @variable
          ^ @operator
            ^^ @constant.numeric
my @items = (1.5, 'a');
   ^^^^^^ @variable
             ^^^ @constant.numeric
                  ^^^ @string

sub add {
^ @keyword.function
    ^^^ @function
    my ($x, %opts) = @_;
        ^^ @variable
            ^^^^^ @variable
    foreach my $i (@items) {
    ^^^^^^^ @keyword.control.repeat
        if ($i eq 'a' && defined $x) {
        ^^ @keyword.control.conditional
               ^^ @keyword.operator
                      ^^ @operator
                         ^^^^^^^ @function.builtin
            print "a\n";
            ^^^^^ @function.builtin
                  ^^ @string
                    ^^ @constant.character.escape
        }
    }
    $x->run(1) unless $x =~ /^a+$/;
        ^^^ @function.method
               ^^^^^^ @keyword.control.conditional
                         ^^ @operator
    return add($x);
    ^^^^^^ @keyword.control.return
           ^^^ @function
}
