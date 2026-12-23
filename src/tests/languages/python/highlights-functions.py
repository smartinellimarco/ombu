def func() -> None: ...

_ = func()
    ^^^^ @function

"{}".format(1)
     ^^^^^^ @function.method

class Foo:
    def method(self) -> None: ...
               ^^^^ @variable.builtin

    @classmethod
    def clsmethod(cls) -> None: ...
                  ^^^ @variable.builtin

Foo().method()
      ^^^^^^ @function.method

print()
  ^ @function.builtin
