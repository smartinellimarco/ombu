NS_ASSUME_NONNULL_BEGIN
^^^^^^^^^^^^^^^^^^^^^^^ @constant

API_AVAILABLE(ios(13.0), macos(10.15))
^^^^^^^^^^^^^ @attribute
              ^^^ @function
                  ^^^^ @constant.numeric.float
                         ^^^^^ @function
                               ^^^^^ @constant.numeric.float
@interface Store<__covariant Item : id<NSCopying>> : NSObject <NSCoding>
^^^^^^^^^^ @keyword.storage.type
           ^^^^^ @type
                 ^^^^^^^^^^^ @keyword.storage.modifier
                             ^^^^ @type
                                    ^^ @type.builtin
                                       ^^^^^^^^^ @type
                                                     ^^^^^^^^ @type
                                                               ^^^^^^^^ @type
- (instancetype)init NS_UNAVAILABLE;
^ @keyword.function
   ^^^^^^^^^^^^ @type.builtin
                ^^^^ @function.method
                     ^^^^^^^^^^^^^^ @attribute
- (void)loadURL:(NSURL *)URL options:(Options)options NS_SWIFT_NAME(load(url:options:));
^ @keyword.function
   ^^^^ @type.builtin
        ^^^^^^^ @function.method
                 ^^^^^ @type
                       ^ @operator
                         ^^^ @variable.parameter
                             ^^^^^^^ @function.method
                                      ^^^^^^^ @type
                                              ^^^^^^^ @variable.parameter
                                                      ^^^^^^^^^^^^^ @attribute
                                                                    ^^^^ @function
                                                                         ^^^^^^^^^^^^ @function.method
- (void)run:(NS_NOESCAPE void (^)(void))block;
^ @keyword.function
   ^^^^ @type.builtin
        ^^^ @function.method
             ^^^^^^^^^^^ @attribute
                         ^^^^ @type.builtin
                               ^ @operator
                                  ^^^^ @type.builtin
                                        ^^^^^ @variable.parameter
- (FOO(Item) _Nullable)first:(id)__unused sender;
^ @keyword.function
   ^^^ @function.macro
       ^^^^ @variable
             ^^^^^^^^^ @keyword.storage.modifier
                       ^^^^^ @function.method
                              ^^ @type.builtin
                                 ^^^^^^^^ @attribute
                                          ^^^^^^ @variable.parameter
@property (nonatomic, getter=isReady, setter=setReady:) BOOL ready UI_APPEARANCE_SELECTOR;
^^^^^^^^^ @keyword.storage.type
           ^^^^^^^^^ @keyword.storage.modifier
                      ^^^^^^ @keyword.storage.modifier
                            ^ @operator
                             ^^^^^^^ @function.method
                                      ^^^^^^ @keyword.storage.modifier
                                            ^ @operator
                                             ^^^^^^^^^ @function.method
                                                        ^^^^ @attribute
                                                             ^^^^^ @type
                                                                   ^^^^^^^^^^^^^^^^^^^^^^ @variable.other.member
@property IBOutlet UILabel *label;
^^^^^^^^^ @keyword.storage.type
          ^^^^^^^^ @attribute
                   ^^^^^^^ @type
                           ^ @operator
                            ^^^^^ @variable.other.member
@end
^^^^ @keyword.storage.type

@implementation Store
^^^^^^^^^^^^^^^ @keyword.storage.type
                ^^^^^ @type
MDEALLOC
^^^^^^^^ @constant
RCT_EXPORT_METHOD(open:(int)one with:(int)two)
^^^^^^^^^^^^^^^^^ @function.macro
                  ^^^^ @function.method
                        ^^^ @type.builtin
                            ^^^ @variable.parameter
                                ^^^^ @function.method
                                      ^^^ @type.builtin
                                          ^^^ @variable.parameter
{
    @weakify(self);
     ^^^^^^^ @function
             ^^^^ @variable.builtin
    __typeof__(self) other = (typeof(self))self;
    ^^^^^^^^^^ @keyword.operator
               ^^^^ @variable.builtin
                     ^^^^^ @variable
                           ^ @operator
                              ^^^^^^ @keyword.operator
                                     ^^^^ @variable.builtin
                                           ^^^^ @variable.builtin
    NSLog(@"%"PRIu64" items", [@"a" length]);
    ^^^^^ @function
          ^^^^ @string
              ^^^^^^ @variable
                    ^^^^^^^^ @string
                               ^^^^ @string
                                    ^^^^^^ @function.method
    [[clang::suppress]] [self a:@"b" "c" d:@protocol(NSCopying)];
      ^^^^^ @namespace
             ^^^^^^^^ @attribute
                         ^^^^ @variable.builtin
                              ^ @function.method
                                ^^^^ @string
                                     ^^^ @string
                                         ^ @variable
                                           ^^^^^^^^^ @keyword.operator
                                                     ^^^^^^^^^ @type
    @onExit {
     ^^^^^^ @function.macro
        DEALLOC
        ^^^^^^^ @constant
    };
}
@end
^^^^ @keyword.storage.type

typedef SD_OPTIONS(NSUInteger, Options) { One = 1 << 0 } NS_SWIFT_NAME(Opts);
^^^^^^^ @keyword.storage.type
        ^^^^^^^^^^ @function.macro
                   ^^^^^^^^^^ @type
                               ^^^^^^^ @type
                                          ^^^ @type.enum.variant
                                              ^ @operator
                                                ^ @constant.numeric.integer
                                                  ^^ @operator
                                                     ^ @constant.numeric.integer
                                                         ^^^^^^^^^^^^^ @attribute
                                                                       ^^^^ @variable
@class FOO(NSArray, Item);
^^^^^^ @keyword.storage.type
       ^^^ @function
           ^^^^^^^ @variable
                    ^^^^ @variable

NS_ASSUME_NONNULL_END
^^^^^^^^^^^^^^^^^^^^^ @constant
