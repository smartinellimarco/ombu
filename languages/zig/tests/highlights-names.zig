//! a
^^^^^ @comment.line.documentation
const std = @import("std");
^^^^^ @keyword.storage.type
      ^^^ @variable
            ^^^^^^^ @keyword.control.import
                    ^^^^^ @string
pub const Foo = packed struct {
^^^ @keyword.storage.modifier
          ^^^ @type
              ^ @operator
                ^^^^^^ @keyword.storage.modifier
                       ^^^^^^ @keyword.storage.type
    a: ?u32 = null,
    ^ @variable.other.member
       ^ @operator
        ^^^ @type.builtin
              ^^^^ @constant.builtin
    const MAX = 0x1f;
    ^^^^^ @keyword.storage.type
          ^^^ @constant
                ^^^^ @constant.numeric.integer
    pub fn run(self: *Foo, comptime T: type) !void {
        ^^ @keyword.function
           ^^^ @function
               ^^^^ @variable.parameter
                      ^^^ @type
                           ^^^^^^^^ @keyword.storage.modifier
                                    ^ @variable.parameter
                                       ^^^^ @type.builtin
                                             ^ @operator
        var x = try self.a.go(1.5);
        ^^^ @keyword.storage.type
            ^ @variable
                ^^^ @keyword.control.exception
                    ^^^^ @variable.parameter
                        ^ @punctuation.delimiter
                         ^ @variable.other.member
                           ^^ @function.method
                              ^^^ @constant.numeric.float
        defer x.deinit();
        ^^^^^ @keyword.control
        if (x) |y| { return error.Bad; } else |err| unreachable;
        ^^ @keyword.control.conditional
            ^ @variable
                ^ @variable.parameter
                     ^^^^^^ @keyword.control.return
                            ^^^^^ @keyword.storage.type
                                  ^^^ @type.enum.variant
                                         ^^^^ @keyword.control.conditional
                                               ^^^ @variable.parameter
                                                    ^^^^^^^^^^^ @keyword.control.exception
        for (x) |z| { continue; } while (true) break :out;
        ^^^ @keyword.control.repeat
                      ^^^^^^^^ @keyword.control.repeat
                                  ^^^^^ @keyword.control.repeat
                                         ^^^^ @constant.builtin.boolean
                                               ^^^^^ @keyword.control.repeat
                                                      ^^^ @label
        switch (x) { .red => 'c', else => Foo{ .a = "b\n" } }
        ^^^^^^ @keyword.control.conditional
                      ^^^ @type.enum.variant
                          ^^ @operator
                             ^^^ @constant.character
                                          ^^^ @type
                                                ^ @variable.other.member
                                                      ^^ @constant.character.escape
        _ = a orelse b and c ++ d;
        ^ @variable.builtin
              ^^^^^^ @keyword.operator
                       ^^^ @keyword.operator
                             ^^ @operator
        @intCast(x);
        ^^^^^^^^ @function.builtin
    }
};
const Color = enum { red, green };
      ^^^^^ @type
              ^^^^ @keyword.storage.type
                     ^^^ @type.enum.variant
                          ^^^^^ @type.enum.variant
const Err = error{ Bad };
            ^^^^^ @keyword.storage.type
                   ^^^ @type.enum.variant
test "a" { }
^^^^ @keyword
// note
^^^^^^^ @comment.line
