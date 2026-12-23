fn a(
    b: u8,
    c: u8,
) void {
    if (b) {
        d();
    } else {
        e();
    }
    if (b)
        d();
    const x = switch (b) {
        1 => .{
            .a = 1,
        },
        else => {},
    };
    f(.{
        1,
        2,
    });
}
