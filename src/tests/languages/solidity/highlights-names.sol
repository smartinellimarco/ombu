// SPDX
^^^^^^^ @comment.line
pragma solidity ^0.8.0;
^^^^^^ @keyword.directive
       ^^^^^^^^ @keyword.directive
                ^ @operator
                 ^^^^^ @string.special
import {A as B} from "./a.sol";
^^^^^^ @keyword.control.import
        ^ @type
          ^^ @keyword.control.import
                ^^^^ @keyword.control.import
                     ^^^^^^^^^ @string
/// doc
^^^^^^^ @comment.line.documentation
abstract contract Foo is Bar(1) {
^^^^^^^^ @keyword.storage.modifier
         ^^^^^^^^ @keyword.storage.type
                  ^^^ @type
                      ^^ @keyword.storage.modifier
                         ^^^ @type
    using Lib for uint256;
    ^^^^^ @keyword.control.import
          ^^^ @type
              ^^^ @keyword.control.import
    uint256 public constant MAX = 1 ether;
    ^^^^^^^ @type.builtin
            ^^^^^^ @keyword.storage.modifier
                   ^^^^^^^^ @keyword.storage.modifier
                            ^^^ @constant
                                  ^ @constant.numeric
                                    ^^^^^ @constant.numeric
    mapping(address => uint) internal m;
    ^^^^^^^ @type.builtin
                    ^^ @operator
                                      ^ @variable.other.member
    struct S { uint a; }
    ^^^^^^ @keyword.storage.type
           ^ @type
                    ^ @variable.other.member
    enum E { X }
    ^^^^ @keyword.storage.type
         ^ @type
             ^ @type.enum.variant
    event Hit(address indexed who);
    ^^^^^ @keyword.storage.type
          ^^^ @type
                      ^^^^^^^ @keyword.storage.modifier
                              ^^^ @variable.parameter
    error Bad(uint code);
    ^^^^^ @keyword.storage.type
          ^^^ @type
    modifier only() { require(msg.sender == o); _; }
    ^^^^^^^^ @keyword.function
             ^^^^ @function
                      ^^^^^^^ @keyword.control.exception
                              ^^^ @variable.builtin
                                  ^^^^^^ @variable.other.member
                                         ^^ @operator
                                                ^ @variable.builtin
    constructor(uint a) Bar(a) payable { }
    ^^^^^^^^^^^ @keyword.function
                        ^^^ @function
                               ^^^^^^^ @keyword.storage.modifier
    receive() external payable {}
    ^^^^^^^ @keyword.function
              ^^^^^^^^ @keyword.storage.modifier
    function go(uint[] memory xs) public view virtual override returns (bool ok) {
    ^^^^^^^^ @keyword.function
             ^^ @function
                       ^^^^^^ @keyword.storage.modifier
                              ^^ @variable.parameter
                                         ^^^^ @keyword.storage.modifier
                                              ^^^^^^^ @keyword.storage.modifier
                                                      ^^^^^^^^ @keyword.storage.modifier
                                                               ^^^^^^^ @keyword.control.return
                                                                        ^^^^ @type.builtin
        for (uint i = 0; i < 2; i++) { if (i > 1) continue; else break; }
        ^^^ @keyword.control.repeat
                                 ^^ @operator
                                       ^^ @keyword.control.conditional
                                                  ^^^^^^^^ @keyword.control.repeat
                                                            ^^^^ @keyword.control.conditional
                                                                 ^^^^^ @keyword.control.repeat
        emit Hit(msg.sender);
        ^^^^ @keyword
             ^^^ @type
        revert Bad({code: 1});
        ^^^^^^ @keyword.control.exception
               ^^^ @type
                    ^^^^ @variable.other.member
        to.call{value: 1}("");
           ^^^^ @function.method
                ^^^^^ @variable.other.member
        S memory s = S({a: 1});
                     ^ @constructor
        try this.go() returns (uint v) { } catch Error(string memory r) { }
        ^^^ @keyword.control.exception
            ^^^^ @variable.builtin
                 ^^ @function.method
                                           ^^^^^ @keyword.control.exception
                                                 ^^^^^ @type
        unchecked { }
        ^^^^^^^^^ @keyword
        assembly { let y := add(1, 0x40) }
        ^^^^^^^^ @keyword
                   ^^^ @keyword
                            ^^^ @function.builtin
                                   ^^^^ @constant.numeric
        uint z = a ? 1 : 2;
                   ^ @keyword.control.conditional
                       ^ @keyword.control.conditional
        delete m[to];
        ^^^^^^ @keyword.operator
        return type(uint).max > 0 && true;
        ^^^^^^ @keyword.control.return
               ^^^^ @keyword.operator
                                  ^^ @operator
                                     ^^^^ @constant.builtin.boolean
    }
}
