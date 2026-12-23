.class public Lcom/example/Foo;
^^^^^^ @keyword.storage.type
       ^^^^^^ @keyword.storage.modifier
              ^^^^ @type
                  ^ @punctuation.delimiter
                   ^^^^^^^ @type
.super Ljava/lang/Object;
^^^^^^ @keyword.storage.type
        ^^^^ @type.builtin
.source "Foo.java"
^^^^^^^ @keyword.control.import
        ^^^^^^^^^^ @string.special.path
# note
^^^^^^ @comment.line
.field private mName:Ljava/lang/String;
               ^^^^^ @variable.other.member
.field static MAX:I = 0x1
       ^^^^^^ @keyword.storage.modifier
              ^^^ @constant
                  ^ @type.builtin
                    ^ @operator
                      ^^^ @constant.numeric.integer
.annotation runtime La/B;
^^^^^^^^^^^ @keyword.directive
            ^^^^^^^ @keyword.storage.modifier
    value = "a\n"
    ^^^^^ @variable.other.member
            ^^ @string
              ^^ @constant.character.escape
.end annotation
^^^^^^^^^^^^^^^ @keyword.directive
.method public constructor <init>(I)V
^^^^^^^ @keyword.function
               ^^^^^^^^^^^ @keyword.storage.type
                           ^^^^^^ @constructor
                                  ^ @type.builtin
    .registers 2
    ^^^^^^^^^^ @keyword.directive
    .param p1, "x"
    ^^^^^^ @keyword.directive
    invoke-direct {p0}, La/B;->run()V
    ^^^^^^^^^^^^^ @function.builtin
                   ^^ @variable.builtin
                             ^^ @operator
                               ^^^ @function.method
    iget-object v0, p0, La/B;->name:I
                ^^ @variable
                               ^^^^ @variable.other.member
    if-eqz v0, :cond_0
    ^^^^^^ @keyword.control.conditional
               ^^^^^^^ @label
    :cond_0
    ^^^^^^^ @label
    const-string v0, "b"
    return-void
    ^^^^^^^^^^^ @keyword.control.return
.end method
^^^^^^^^^^^ @keyword.function
