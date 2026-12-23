#!/usr/bin/env hhvm
^^^ @keyword.directive
   ^^^ @keyword.directive
      ^ @keyword.directive
       ^^^ @keyword.directive
           ^^^ @keyword.directive
               ^^^^ @keyword.directive
<?hh // strict
^^ @keyword.directive
  ^^ @keyword.directive
     ^^ @comment.line
        ^^^^^^ @comment.line

function greet<T as (mixed...)>(readonly Town $town, ... T $rest): string {
^^^^^^^^ @keyword.function
         ^^^^^ @function
              ^ @punctuation.bracket
               ^ @type.parameter
                 ^^ @keyword.operator
                     ^^^^^ @type.builtin
                          ^^^ @operator
                              ^ @punctuation.bracket
                                ^^^^^^^^ @keyword.storage.modifier
                                         ^^^^ @type
                                              ^^^^^ @variable.parameter
                                                           ^^^^^ @variable.parameter
                                                                   ^^^^^^ @type.builtin
  $text = "in $town[0] \n $town->name {$town->mayor()['name']} { and $";
  ^^^^^ @variable
        ^ @operator
          ^^^ @string
                    ^ @constant.numeric.integer
                       ^^ @constant.character.escape
                                 ^^^^ @variable.other.member
                                      ^ @punctuation.special
                                              ^^^^^ @function.method
                                                      ^^^^^^ @string
                                                             ^ @punctuation.special
                                                               ^ @string
                                                                 ^^^ @string
                                                                     ^^ @string
  $plain = 'it\'s $town \n';
  ^^^^^^ @variable
           ^^^ @string
              ^^ @constant.character.escape
                ^ @string
                  ^^^^^ @string
                         ^^ @string
  $tree = Sql`$a + ${$b} == 1`;
  ^^^^^ @variable
          ^^^ @type
             ^ @punctuation.special
              ^^ @variable
                 ^ @operator
                   ^ @punctuation.special
                     ^^ @variable
                         ^^ @operator
                            ^ @constant.numeric.integer
  $names = await names<int>($town);
  ^^^^^^ @variable
           ^^^^^ @keyword.control
                 ^^^^^ @function
                       ^^^ @type.builtin
  $names = await $town->names<int>(1);
                        ^^^^^ @function.method
  $names = await Town::names<int>(1);
  $less = $a < $b;
  ^^^^^ @variable
             ^ @operator
  $kind = nameof Town;
  ^^^^^ @variable
          ^^^^^^ @keyword.operator
  $later = <<Slow>> async { return 1; };
  ^^^^^^ @variable
           ^^^^^^^^ @attribute
                    ^^^^^ @keyword
                            ^^^^^^ @keyword.control.return
  $now = () ==> { return 1; }();
  ^^^^ @variable
            ^^^ @operator
  $none = function() use () {};
  ^^^^^ @variable
                     ^^^ @keyword
  return $text;
}
