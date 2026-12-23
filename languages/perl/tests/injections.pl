# TODO
^^^^^^ @comment
$a =~ s/b/f(1)/e;
^^^^^^^^^^^^^^^^^ @perl
my $s = <<SQL;
^^^^^^^^^^^^^^ @perl
SELECT 1
^^^^^^^^ @sql
SQL
^^^ @perl
printf("%d", 1);
^^^^^^^^ @perl
        ^^ @printf
          ^^^^^^ @perl
my $c = sprintf '%s', 2;
^^^^^^^^^^^^^^^^^ @perl
                 ^^ @printf
                   ^^^^^ @perl
