#import a::b

struct Water {
^ @class.around +2
^ @definition.struct +2
^ @fold +2
       ^^^^^ @name
    depth: f32,
    ^^^^^^^^^^ @entry.around
    ^^^^^^^^^^ @entry.inside
};

fn main(position: vec3<f32>) -> f32 {
^ @definition.function +5
^ @function.around +5
   ^^^^ @name
        ^^^^^^^^^^^^^^^^^^^ @parameter.around
        ^^^^^^^^^^^^^^^^^^^ @parameter.inside
                                    ^ @fold +5
                                    ^ @function.inside +5
#ifdef DEEP
^ @fold +2
    let one = 1.0;
#endif
    return one;
}
