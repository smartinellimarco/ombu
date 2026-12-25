import 'a.dart';
^^^^^^ @keyword.control.import
       ^^^^^^^^ @string

final (b, c) = d();
^^^^^ @keyword.storage.modifier
       ^ @variable
          ^ @variable
             ^ @operator
               ^ @function
b.e();
^ @variable
  ^ @function.method
if (c case F(:final g)) {
^^ @keyword.control.conditional
    ^ @variable
      ^^^^ @keyword.control.conditional
           ^ @type
              ^^^^^ @keyword.storage.modifier
                    ^ @variable
  print(g);
  ^^^^^ @function.builtin
        ^ @variable
}
static H of(I i) => i.h;
^^^^^^ @keyword.storage.modifier
       ^ @type
         ^^ @function.method
            ^ @type
              ^ @variable.parameter
                 ^^ @operator
                    ^ @variable.parameter
                      ^ @variable.other.member
