const std = @import("std");

const Point = struct {
    // below
    x: i32,
    y: i32,
};

const Color = enum { // after
    red,
    green,
};

const Value = union(enum) {
    // below
    int: i32,
    float: f64,
};

fn classify(x: u32) u32 { // after
    if (a) {}
    const result = switch (x) {
        // below
        0 => 1,
        1, 2 => 2,
        else => 0,
    };
    var i: usize = 0;
    while (i < 10) : (i += 1) { // after
        if (i > 5) {
            // below
            process(i);
        } else { // after
            other(i);
        }
    }
    const data = [_]u32{
        // below
        1,
        2,
    };
    const point = .{ // after
        .x = 1,
        .y = 2,
    };
    return result;
}
