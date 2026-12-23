#import a::b

struct Water {
    depth: f32,
};

fn main(position: vec3<f32>) -> f32 {
#ifdef DEEP
    let one = 1.0;
#else
    let one = 2.0;
#endif
    if (one > 1.0) {
        return one;
    }
    return 0.0;
}
