// TODO
   ^^^^ @comment
// RUN: llvm-tblgen %s | FileCheck
                    ^^ @bash
                       ^ @bash
class A { code c = [{ return 1; }]; }
                      ^^^^^^ @cpp
