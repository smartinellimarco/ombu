const Impl = if (a)
    B
else if (c)
    D
else
    E;

fn f() void {
    const x = try b(c) catch |err|
        fatal(err);
    return if (a)
        y
    else
        z;
}

fn g() void {
    if (a)
        b();
    if (a) |v|
        b()
    else
        c();
    asm volatile (
        \\ nop
        : [_] "a" (-> usize),
          [_] "a" (-> usize),
        : [b] "c" (args),
          [_] "d" (default),
        : .{ .memory = true });
    try h(
        \\a
        \\b
    , .{
        1,
    });
    try h(
        \\a
    ,
        \\b
    );
    return switch (a) {
        .b => if (c)
            d
        else
            e,
    };
}
