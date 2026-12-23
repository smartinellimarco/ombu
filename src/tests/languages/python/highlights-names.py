"""Module doc"""
   ^^^^^^^^^^ @comment.block.documentation
from __future__ import annotations
^^^^ @keyword.control.import
     ^^^^^^^^^^ @namespace
import os.path as p, re
       ^^ @namespace
          ^^^^ @namespace
               ^^ @keyword.control.import
                  ^ @namespace
from .models import User, helper
^^^^ @keyword.control.import
      ^^^^^^ @namespace
             ^^^^^^ @keyword.control.import
                          ^^^^^^ @variable
from typing import Optional as Opt
                               ^^^ @type

LIMIT = 10
^^^^^ @constant

class A(Base, metaclass=Meta):
^^^^^ @keyword.storage.type
      ^ @type
        ^^^^ @type
    """Doc"""
       ^^^ @comment.block.documentation
    x: int = 1
       ^^^ @type.builtin

    def __init__(self, n: Optional[str] = None, *args, **kw) -> np.ndarray:
    ^^^ @keyword.function
        ^^^^^^^^ @constructor
                 ^^^^ @variable.builtin
                       ^ @variable.parameter
                          ^^^^^^^^ @type
                                   ^^^ @type.builtin
                                          ^^^^ @constant.builtin
                                                 ^^^^ @variable.parameter
                                                                ^^ @namespace
                                                                   ^^^^^^^ @type
        "Doc"
         ^^^ @comment.block.documentation
        self.n = n
             ^ @variable.other.member
                 ^ @variable.parameter
        super().__init__(n=n)
        ^^^^^ @function.builtin
                         ^ @variable.parameter

    @property
     ^^^^^^^^ @attribute
    async def size(self): return await self._size()
              ^^^^ @function.method
                          ^^^^^^ @keyword.control.return
                                 ^^^^^ @keyword.control
                                            ^^^^^ @function.method

def first[T](items: list[T]) -> T:
    ^^^^^ @function
          ^ @type.parameter
                         ^ @type.parameter
                                ^ @type.parameter
    global count
    ^^^^^^ @keyword.storage.modifier
    for _, item in enumerate(items):
        ^ @variable.builtin
                             ^^^^^ @variable.parameter
        if item is not None and item > LIMIT: break
        ^^ @keyword.control.conditional
                ^^ @keyword.operator
                   ^^^ @keyword.operator
                            ^^^ @keyword.operator
                                ^^^^ @variable
                                       ^^^^^ @constant
                                              ^^^^^ @keyword.control.repeat
    y = [a for a in items if a]
         ^ @variable
           ^^^ @keyword.control.repeat
               ^ @variable
                 ^^ @keyword.control.repeat
                             ^ @variable
    z = lambda q: q + print(f"{x!r:>5}\n")
               ^ @variable.parameter
                  ^ @variable.parameter
                      ^^^^^ @function.builtin
                              ^ @punctuation.special
                                ^^ @constant.character
                                   ^^ @constant.character
                                      ^^ @constant.character.escape
    match z:
        case other: ...
        ^^^^ @keyword.control.conditional
             ^^^^^ @variable
                    ^^^ @constant.builtin
        case Color.RED: raise ValueError("x") from e
                   ^^^ @constant
                        ^^^^^ @keyword.control.exception
                              ^^^^^^^^^^ @type.builtin
                                              ^^^^ @keyword.control.exception
