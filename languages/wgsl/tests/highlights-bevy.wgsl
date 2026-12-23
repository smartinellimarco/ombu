#define_import_path game::water
^^^^^^^^^^^^^^^^^^^ @keyword.control.import
                    ^^^^ @namespace
                          ^^^^^ @namespace
#import bevy_pbr::mesh_view_bindings
^^^^^^^ @keyword.control.import
        ^^^^^^^^ @namespace
                  ^^^^^^^^^^^^^^^^^^ @namespace
#import bevy_pbr::utils as utils
^^^^^^^ @keyword.control.import
        ^^^^^^^^ @namespace
                  ^^^^^ @namespace
                        ^^ @keyword.control.import
                           ^^^^^ @namespace

struct Water {
^^^^^^ @keyword.storage.type
       ^^^^^ @type
#ifdef DEEP
^^^^^^ @keyword.directive
       ^^^^ @constant
    depth: f32,
    ^^^^^ @variable.other.member
           ^^^ @type.builtin
#else
^^^^^ @keyword.directive
    height: vec2<f32>,
    ^^^^^^ @variable.other.member
            ^^^^ @type.builtin
                 ^^^ @type.builtin
#endif
^^^^^^ @keyword.directive
};

@group(1) @binding(0)
^^^^^^ @attribute
       ^ @constant.numeric.integer
          ^^^^^^^^ @attribute
                   ^ @constant.numeric.integer
var<uniform> water: Water;
^^^ @keyword.storage.type
    ^^^^^^^ @keyword.storage.modifier
             ^^^^^ @variable
                    ^^^^^ @type

override fn bevy_pbr::lighting::point_light(position: vec3<f32>) -> vec3<f32> {
^^^^^^^^ @keyword.storage.modifier
         ^^ @keyword.function
            ^^^^^^^^ @namespace
                      ^^^^^^^^ @namespace
                                ^^^^^^^^^^^ @function
                                            ^^^^^^^^ @variable.parameter
                                                      ^^^^ @type.builtin
                                                           ^^^ @type.builtin
                                                                 ^^ @operator
                                                                    ^^^^ @type.builtin
                                                                         ^^^ @type.builtin
    let light = utils::hsv(position);
    ^^^ @keyword.storage.type
        ^^^^^ @variable
              ^ @operator
                ^^^^^ @namespace
                       ^^^ @function
                           ^^^^^^^^ @variable.parameter
    return light;
    ^^^^^^ @keyword.control.return
           ^^^^^ @variable
}
