use crate::a::b;
    ^^^^^ @keyword
           ^ @namespace
fn first<T: Clone, const N: usize>(items: [T; N], (a, b): (T, T)) -> Option<T> {
         ^ @type.parameter
                         ^ @constant
                                           ^ @type.parameter
                                              ^ @constant
                                                   ^ @variable.parameter
                                                                      ^ @type.builtin
    let items = other(items);
        ^^^^^ @variable
    for (i, item) in items.iter().enumerate() {
                  ^^ @keyword.control.repeat
                                  ^^^^^^^^^ @function.method
        if i > LIMIT { break; } else { continue }
               ^^^^^ @constant
                       ^^^^^ @keyword.control.repeat
                                       ^^^^^^^^ @keyword.control.repeat
        items.push(a)
        ^^^^^ @variable
                   ^ @variable.parameter
    }
    let t: Vec<T> = map.iter().map(|(k, v)| v + k).collect::<Vec<T>>();
               ^ @type.parameter
                                     ^ @variable.parameter
                                            ^ @variable.parameter
    match shape {
        Shape::Circle(r) => Shape::Square { side: r },
        ^^^^^ @type
               ^^^^^^ @type.enum.variant
                                   ^^^^^^ @type.enum.variant
                                                  ^ @variable
        Shape::Empty | Color::RED => Color::rgb(1),
               ^^^^^ @type.enum.variant
                              ^^^ @constant
                                            ^^^ @function
        other => Color::Mix(other),
                        ^^^ @type.enum.variant
    }
    fut.await?
        ^^^^^ @keyword.control
             ^ @operator
}
struct Wrap<T>(Vec<T>);
                   ^ @type.parameter
