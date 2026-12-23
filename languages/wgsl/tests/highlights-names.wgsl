enable f16;
^^^^^^ @keyword.directive
struct Out { @builtin(position) pos: vec4<f32>, }
^^^^^^ @keyword.storage.type
       ^^^ @type
             ^ @attribute
              ^^^^^^^ @attribute
                                ^^^ @variable.other.member
                                   ^ @punctuation.delimiter
                                     ^^^^ @type.builtin
                                         ^ @punctuation.bracket
                                          ^^^ @type.builtin
                                             ^ @punctuation.bracket
@group(0) var<uniform> cam: Out;
^ @attribute
          ^^^ @keyword.storage.type
              ^^^^^^^ @keyword.storage.modifier
                       ^^^ @variable
                            ^^^ @type
const MAX: u32 = 1u;
^^^^^ @keyword.storage.type
      ^^^ @constant
                 ^^ @constant.numeric.integer
/* note */
^^^^^^^^^^ @comment.block
fn run(@location(0) p: vec2<f32>) -> Out {
^^ @keyword.function
   ^^^ @function
                    ^ @variable.parameter
                                  ^^ @operator
    var out: Out;
        ^^^ @variable
    out.pos = vec4<f32>(p, 1.0, max(1.0, 2.0));
        ^^^ @variable.other.member
              ^^^^ @type.builtin
                        ^ @variable.parameter
                           ^^^ @constant.numeric.float
                                ^^^ @function.builtin
    if (p.x > 1.0) { return out; } else { discard; }
    ^^ @keyword.control.conditional
            ^ @operator
                     ^^^^^^ @keyword.control.return
                                   ^^^^ @keyword.control.conditional
                                          ^^^^^^^ @keyword.control.return
    for (var i = 0; i < 4; i++) { continue; }
    ^^^ @keyword.control.repeat
                            ^^ @operator
    loop { break; }
    ^^^^ @keyword.control.repeat
    let b = true;
            ^^^^ @constant.builtin.boolean
    return run(p);
           ^^^ @function
}
