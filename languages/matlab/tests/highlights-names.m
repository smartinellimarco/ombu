classdef Point < handle & pkg.Base
^^^^^^^^ @keyword.storage.type
         ^^^^^ @type
                 ^^^^^^ @type
                          ^^^ @namespace
    properties (Access = private)
    ^^^^^^^^^^ @keyword.storage.type
                ^^^^^^ @attribute
                         ^^^^^^^ @constant
        x (1,1) double = 3
        ^ @variable.other.member
                ^^^^^^ @type.builtin
                         ^ @constant.numeric
    end
    ^^^ @keyword.storage.type
    events
    ^^^^^^ @keyword.storage.type
        Done
        ^^^^ @constant
    end
    enumeration
    ^^^^^^^^^^^ @keyword.storage.type
        Red (1)
        ^^^ @type.enum.variant
    end
end
function [r, s] = go(~, b)
^^^^^^^^ @keyword.function
          ^ @variable
                ^ @operator
                  ^^ @function
                     ^ @variable.builtin
                        ^ @variable.parameter
    arguments
    ^^^^^^^^^ @keyword.storage.type
        b double {mustBePositive}
        ^ @variable.parameter
          ^^^^^^ @type.builtin
                  ^^^^^^^^^^^^^^ @function
    end
    global G
    ^^^^^^ @keyword.storage.modifier
           ^ @variable
    if b > 1 && ~isempty(b)
    ^^ @keyword.control.conditional
       ^ @variable.parameter
             ^^ @operator
                ^ @operator
                 ^^^^^^^ @function
        r = [1, 2; 3 4]';
                       ^ @operator
    elseif b == 2
    ^^^^^^ @keyword.control.conditional
        disp(sprintf('%d\n', b));
             ^^^^^^^ @function
                      ^^ @constant.character.escape
                        ^^ @constant.character.escape
                             ^ @variable.parameter
    else
    ^^^^ @keyword.control.conditional
        s = "b";
            ^^^ @string
    end
    ^^^ @keyword.control.conditional
    for i = 1:10
    ^^^ @keyword.control.repeat
        ^ @variable
        a.b(i).c = r(i) + ...
          ^ @variable.other.member
            ^ @variable
               ^ @variable.other.member
                   ^ @variable
                     ^ @variable
                          ^^^ @punctuation.special
            1;
        break
        ^^^^^ @keyword.control.repeat
    end
    ^^^ @keyword.control.repeat
    switch b
    ^^^^^^ @keyword.control.conditional
        case 1
        ^^^^ @keyword.control.conditional
            r = @(x) x.^2;
                ^ @operator
                  ^ @variable.parameter
        otherwise
        ^^^^^^^^^ @keyword.control.conditional
            s = @sin;
                 ^^^ @function
    end
    try
    ^^^ @keyword.control.exception
        error('x');
        ^^^^^ @function
    catch e
    ^^^^^ @keyword.control.exception
        x(end) = pi;
          ^^^ @variable.builtin
                 ^^ @constant.builtin
        y = true;
            ^^^^ @constant.builtin.boolean
    end
    ^^^ @keyword.control.exception
    hold on
    ^^^^ @function
         ^^ @string
    import pkg.foo
    ^^^^^^ @keyword.control.import
           ^^^^^^^ @namespace
    return
    ^^^^^^ @keyword.control.return
end
^^^ @keyword.function
% note
^^^^^^ @comment.line
