my $a = `ls $b | grep c`;
^^^^^^^^^ @perl
         ^^^ @bash
            ^^ @perl
               ^^^^^^^^ @bash
                       ^^ @perl
system("rm $d");
^^^^^^^^ @perl
        ^^^ @bash
           ^^^^^ @perl
system "e", "f";
^^^^^^^^^^^^^^^^ @perl
$dbh->selectall_arrayref("SELECT g FROM $h", {});
^^^^^^^^^^^^^^^^^^^^^^^^^^ @perl
                          ^^^^^^^^^^^^^^ @sql
                                        ^^^^^^^^^ @perl
$dbh->do(q{DELETE FROM i});
^^^^^^^^^^^ @perl
           ^^^^^^^^^^^^^ @sql
                        ^^^ @perl
my $j = <<~SQL;
^^^^^^^^^^^^^^^ @perl
  SELECT k FROM $l->{m}
  ^^^^^^^^^^^^^^ @sql
                ^^^^^^^ @perl
  SQL
  ^^^ @perl
