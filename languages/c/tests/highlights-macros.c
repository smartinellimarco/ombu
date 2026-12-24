EXPORT int a(void) NOINLINE;
^^^^^^ @attribute
       ^^^ @type.builtin
           ^ @function
             ^^^^ @type.builtin
                   ^^^^^^^^ @attribute
FOO(1) static int b(int c FOO, char *__user d);
^^^ @attribute
    ^ @constant.numeric.integer
       ^^^^^^ @keyword.storage.modifier
              ^^^ @type.builtin
                  ^ @function
                    ^^^ @type.builtin
                        ^ @variable
                          ^^^ @attribute
                               ^^^^ @type.builtin
                                    ^ @operator
                                     ^^^^^^ @attribute
                                            ^ @variable.parameter
struct __packed e {
^^^^^^ @keyword.storage.type
       ^^^^^^^^ @attribute
                ^ @type
  TAILQ_ENTRY(e) f;
  ^^^^^^^^^^^ @function.macro
              ^ @variable
                 ^ @variable.other.member
} __aligned(8);
  ^^^^^^^^^ @attribute
            ^ @constant.numeric.integer
STACK_OF(X509) *g;
^^^^^^^^ @function.macro
         ^^^^ @constant
               ^ @operator
                ^ @variable
void h(void) {
^^^^ @type.builtin
     ^ @function
       ^^^^ @type.builtin
  foreach (a, b) {
  ^^^^^^^ @function.macro
           ^ @function
              ^ @function
    c();
    ^ @function
  }
  DECLARE(int a, b);
  ^^^^^^^ @function
          ^^^ @type.builtin
              ^ @function
                 ^ @function
  FOO(a b "c", ==, struct d *, {});
  ^^^ @function
      ^ @type
        ^ @function
          ^^^ @string
               ^^ @operator
                   ^^^^^^ @keyword.storage.type
                          ^ @type
                            ^ @operator
}
TEST("a") {
^^^^ @function.macro
     ^^^ @string
  d();
  ^ @function
}

void __weak (*power_off)(void);
^^^^ @type.builtin
     ^^^^^^ @attribute
             ^ @operator
              ^^^^^^^^^ @variable
                         ^^^^ @type.builtin
struct item *f(int __a, u64 __b);
^^^^^^ @keyword.storage.type
       ^^^^ @type
            ^ @operator
             ^ @function
               ^^^ @type.builtin
                   ^^^ @variable.parameter
                        ^^^ @type
                            ^^^ @variable.parameter

void casts(void) {
^^^^ @type.builtin
     ^^^^^ @function
           ^^^^ @type.builtin
  u64 __now, __last;
  ^^^ @type
      ^^^^^ @variable
             ^^^^^^ @variable
  struct item *it = container_of(head, typeof(*it), node);
  ^^^^^^ @keyword.storage.type
         ^^^^ @type
              ^ @operator
               ^^ @variable
                  ^ @operator
                    ^^^^^^^^^^^^ @function
                                 ^^^^ @variable
                                       ^^^^^^ @keyword.operator
                                              ^ @operator
                                               ^^ @variable
                                                    ^^^^ @variable
  read(to, (u8 __user *)from, (__force long)get(from));
  ^^^^ @function
       ^^ @variable
            ^^ @type
               ^^^^^^ @attribute
                      ^ @operator
                        ^^^^ @variable
                               ^^^^^^^ @attribute
                                       ^^^^ @type.builtin
                                            ^^^ @function
                                                ^^^^ @variable
  if (size >= offsetofend(union attr, log.size) && (in_nmi() && at > 0)) {
  ^^ @keyword.control.conditional
      ^^^^ @variable
           ^^ @operator
              ^^^^^^^^^^^ @function
                          ^^^^^ @keyword.storage.type
                                ^^^^ @type
                                      ^^^ @variable
                                          ^^^^ @variable.other.member
                                                ^^ @operator
                                                    ^^^^^^ @function
                                                             ^^ @operator
                                                                ^^ @variable
                                                                   ^ @operator
                                                                     ^ @constant.numeric.integer
    goto *jumps[at];
    ^^^^ @keyword.control
         ^ @operator
          ^^^^^ @variable
                ^^ @variable
  }
  for_each_cpu(cpu)
  ^^^^^^^^^^^^ @function.macro
               ^^^ @variable
    *per_cpu(all, cpu) = (struct item) { };
    ^ @operator
     ^^^^^^^ @function
             ^^^ @variable
                  ^^^ @variable
                       ^ @operator
                          ^^^^^^ @keyword.storage.type
                                 ^^^^ @type
  for_each_cpu(cpu)
  ^^^^^^^^^^^^ @function.macro
               ^^^ @variable
    (void) run(cpu);
     ^^^^ @type.builtin
           ^^^ @function
               ^^^ @variable
}
module_init(start)
^^^^^^^^^^^ @function
            ^^^^^ @variable
module_exit(stop)
^^^^^^^^^^^ @function
            ^^^^ @variable

enum stats {
^^^^ @keyword.storage.type
     ^^^^^ @type
#define ITEM(name) name,
^^^^^^^ @keyword.directive
  ITEMS
  ^^^^^ @constant
#undef ITEM
^^^^^^ @keyword.directive
  COUNT, SOME FOO, FOO(a) FOO(b)
  ^^^^^ @type.enum.variant
         ^^^^ @type.enum.variant
              ^^^ @attribute
                   ^^^ @function
                       ^ @function
                          ^^^ @function
                              ^ @function
};
struct ops *all[] = { &first, TASKS_OPS MORE_OPS &last };
^^^^^^ @keyword.storage.type
       ^^^ @type
           ^ @operator
            ^^^ @variable
                  ^ @operator
                      ^ @operator
                       ^^^^^ @variable
                              ^^^^^^^^^ @constant
                                        ^^^^^^^^ @constant
                                                 ^ @operator
                                                  ^^^^ @variable
void guarded(void) {
^^^^ @type.builtin
     ^^^^^^^ @function
             ^^^^ @type.builtin
  scoped_guard(raw, &lock)
  ^^^^^^^^^^^^ @function.macro
               ^^^ @variable
                    ^ @operator
                     ^^^^ @variable
  scoped_guard(raw, &other) {
  ^^^^^^^^^^^^ @function.macro
               ^^^ @variable
                    ^ @operator
                     ^^^^^ @variable
    c();
    ^ @function
  }
}
