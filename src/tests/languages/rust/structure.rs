//! A crate.
^^^^^^^^^^^^ @comment.around
^^^^^^^^^^^^ @comment.inside
use std::io;
^ @fold +1
use std::fmt;

// one
^ @comment.around +1
^ @fold +1
^^^^^^ @comment.inside
// two
^^^^^^ @comment.inside
#[derive(Debug, Clone)]
pub struct Point {
^ @class.around +3
^ @definition.struct +3
^ @fold +3
           ^^^^^ @name
                 ^ @class.inside +3
    x: i32,
    ^^^^^^ @entry.around
       ^^^ @entry.inside
    pub y: i32,
    ^^^^^^^^^^ @entry.around
           ^^^ @entry.inside
}

struct Unit;
^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^ @definition.struct
       ^^^^ @name

enum Shape {
^ @class.around +3
^ @definition.enum +3
^ @fold +3
     ^^^^^ @name
           ^ @class.inside +3
    Circle(f64),
    ^^^^^^ @name
    ^^^^^^^^^^^ @definition.struct
    ^^^^^^^^^^^ @entry.around
    Square { side: f64 },
    ^^^^^^ @name
    ^^^^^^^^^^^^^^^^^^^^ @definition.struct
    ^^^^^^^^^^^^^^^^^^^^ @entry.around
             ^^^^^^^^^ @entry.around
                   ^^^ @entry.inside
}

trait Area {
^ @class.around +3
^ @definition.interface +3
^ @fold +3
      ^^^^ @name
           ^ @class.inside +3
           ^ @fold +3
    const N: usize;
    ^^^^^^^^^^^^^^^ @definition.constant
          ^ @name
    fn area(&self, scale: f64) -> f64;
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
       ^^^^ @name
            ^^^^^ @parameter.inside
            ^^^^^^ @parameter.around
                   ^^^^^^^^^^ @parameter.around
                   ^^^^^^^^^^ @parameter.inside
}

impl Area for Shape {
^ @class.around +6
^ @fold +6
                    ^ @class.inside +6
                    ^ @fold +6
    #[inline]
    ^ @function.around +4
    fn area(&self, scale: f64) -> f64 {
    ^ @definition.function +3
    ^ @fold +3
       ^^^^ @name
            ^^^^^ @parameter.inside
            ^^^^^^ @parameter.around
                   ^^^^^^^^^^ @parameter.around
                   ^^^^^^^^^^ @parameter.inside
                                      ^ @fold +3
                                      ^ @function.inside +3
        let a = [1, 2];
                 ^ @entry.around
                    ^ @entry.around
        a.iter().map(|x| x + 1).sum()
                     ^^^^^^^^^ @function.around
                     ^^^^^^^^^ @parameter.around
                     ^^^^^^^^^ @parameter.inside
                      ^ @parameter.around
                      ^ @parameter.inside
                         ^^^^^ @function.inside
    }
}

macro_rules! twice {
^ @definition.macro +2
^ @fold +2
             ^^^^^ @name
    ($e:expr) => { $e + $e };
}

mod tests {
^ @definition.module +5
^ @fold +5
    ^^^^^ @name
          ^ @fold +5
    #[test]
    ^ @function.around +3
    ^ @test.around +3
    fn adds() {
    ^ @definition.function +2
    ^ @fold +2
       ^^^^ @name
              ^ @fold +2
              ^ @function.inside +2
              ^ @test.inside +2
        assert_eq!(1 + 1, 2);
                   ^^^^^ @entry.around
                          ^ @entry.around
    }
}
