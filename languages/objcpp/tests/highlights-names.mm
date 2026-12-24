#import <React/RCTView.h>
^^^^^^^ @keyword.control.import
        ^^^^^^^^^^^^^^^^^ @string.special.path
#include <memory>
^^^^^^^^ @keyword.control.import
         ^^^^^^^^ @string.special.path

using namespace facebook::react;
^^^^^ @keyword
      ^^^^^^^^^ @keyword.storage.type
                ^^^^^^^^ @namespace
                          ^^^^^ @namespace

template <typename T>
^^^^^^^^ @keyword.storage.type
          ^^^^^^^^ @keyword.storage.type
                   ^ @type.parameter
class Holder {
^^^^^ @keyword.storage.type
      ^^^^^^ @type
public:
^^^^^^ @keyword.storage.modifier
    explicit Holder(id<Store> store) : store_(store) {}
    ^^^^^^^^ @keyword.storage.modifier
             ^^^^^^ @constructor
                    ^^ @type.builtin
                       ^^^^^ @type
                              ^^^^^ @variable.parameter
                                       ^^^^^^ @variable.other.member
                                              ^^^^^ @variable.parameter
    T *get() const { return [store_ value]; }
    ^ @type.parameter
      ^ @operator
       ^^^ @function.method
             ^^^^^ @keyword.storage.modifier
                     ^^^^^^ @keyword.control.return
                             ^^^^^^ @variable
                                    ^^^^^ @function.method

private:
^^^^^^^ @keyword.storage.modifier
    __weak id<Store> store_;
    ^^^^^^ @keyword.storage.modifier
           ^^ @type.builtin
              ^^^^^ @type
                     ^^^^^^ @variable.other.member
};

@interface Screen () <NativeSpec>
^^^^^^^^^^ @keyword.storage.type
           ^^^^^^ @type
                      ^^^^^^^^^^ @type
@end
^^^^ @keyword.storage.type

@implementation Screen {
^^^^^^^^^^^^^^^ @keyword.storage.type
                ^^^^^^ @type
    std::shared_ptr<const Props> _props;
    ^^^ @namespace
         ^^^^^^^^^^ @type
                    ^^^^^ @keyword.storage.modifier
                          ^^^^^ @type
                                 ^^^^^^ @variable.other.member
}

RCT_EXPORT_MODULE()
^^^^^^^^^^^^^^^^^ @function

- (std::shared_ptr<TurboModule>)module:(const InitParams &)params
^ @keyword.function
   ^^^ @namespace
        ^^^^^^^^^^ @type
                   ^^^^^^^^^^^ @type
                                ^^^^^^ @function.method
                                        ^^^^^ @keyword.storage.modifier
                                              ^^^^^^^^^^ @type
                                                         ^ @operator
                                                           ^^^^^^ @variable.parameter
{
    auto [width, height] = size(params);
    ^^^^ @type.builtin
          ^^^^^ @variable
                 ^^^^^^ @variable
                         ^ @operator
                           ^^^^ @function
                                ^^^^^^ @variable.parameter
    const auto &props = *std::static_pointer_cast<const Props>(_props);
    ^^^^^ @keyword.storage.modifier
          ^^^^ @type.builtin
               ^ @operator
                ^^^^^ @variable
                      ^ @operator
                        ^ @operator
                         ^^^ @namespace
                              ^^^^^^^^^^^^^^^^^^^ @function
                                                  ^^^^^ @keyword.storage.modifier
                                                        ^^^^^ @type
                                                               ^^^^^^ @variable
    for (const auto &item : props.items) {
    ^^^ @keyword.control.repeat
         ^^^^^ @keyword.storage.modifier
               ^^^^ @type.builtin
                    ^ @operator
                     ^^^^ @variable
                            ^^^^^ @variable
                                  ^^^^^ @variable.other.member
        [self add:@(item.name.c_str()) to:NSMutableArray.new];
         ^^^^ @variable.builtin
              ^^^ @function.method
                    ^^^^ @variable
                         ^^^^ @variable.other.member
                              ^^^^^ @function.method
                                       ^^ @function.method
                                          ^^^^^^^^^^^^^^ @variable
                                                         ^^^ @variable.other.member
    }
    dispatch_async(queue, ^{
    ^^^^^^^^^^^^^^ @function
                   ^^^^^ @variable
                          ^ @operator
        [[self view] setValue:[items objectAtIndex:0]];
          ^^^^ @variable.builtin
               ^^^^ @function.method
                     ^^^^^^^^ @function.method
                               ^^^^^ @variable
                                     ^^^^^^^^^^^^^ @function.method
                                                   ^ @constant.numeric.integer
    });
    [[maybe_unused]] auto pattern = @R"(\d+)";
      ^^^^^^^^^^^^ @attribute
                     ^^^^ @type.builtin
                          ^^^^^^^ @variable
                                  ^ @operator
                                     ^^ @string
                                        ^^^ @string
                                            ^ @string
    return std::make_shared<Module>(params);
    ^^^^^^ @keyword.control.return
           ^^^ @namespace
                ^^^^^^^^^^^ @function
                            ^^^^^^ @type
                                    ^^^^^^ @variable.parameter
}

@end
^^^^ @keyword.storage.type
