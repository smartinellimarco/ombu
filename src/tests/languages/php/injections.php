<p class="a">b</p>
   ^^^^^ @html
<?php
preg_match('/^a+$/', $x);
             ^ @regex
$q = <<<SQL
select $c from d
^^^^^^ @sql
SQL;
$r = <<<'JSON'
{"a": true}
      ^^^^ @json
JSON;
$db->query("select 1");
            ^^^^^^ @sql
shell_exec('ls -l');
            ^^ @bash
// TODO
   ^^^^ @comment
