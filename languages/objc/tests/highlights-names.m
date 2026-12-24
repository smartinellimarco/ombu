#import <Foundation/Foundation.h>
^^^^^^^ @keyword.control.import
        ^^^^^^^^^^^^^^^^^^^^^^^^^ @string.special.path
@import UIKit.UIView;
^^^^^^^ @keyword.control.import
        ^^^^^ @namespace
              ^^^^^^ @namespace

@class Session, Token;
^^^^^^ @keyword.storage.type
       ^^^^^^^ @type
                ^^^^^ @type

@protocol StoreDelegate <NSObject>
^^^^^^^^^ @keyword.storage.type
          ^^^^^^^^^^^^^ @type
                         ^^^^^^^^ @type
@required
^^^^^^^^^ @keyword.storage.modifier
- (void)store:(Store *)store didLoad:(NSArray<Item *> *)items;
^ @keyword.function
   ^^^^ @type.builtin
        ^^^^^ @function.method
               ^^^^^ @type
                     ^ @operator
                       ^^^^^ @variable.parameter
                             ^^^^^^^ @function.method
                                      ^^^^^^^ @type
                                              ^^^^ @type
                                                   ^ @operator
                                                      ^ @operator
                                                        ^^^^^ @variable.parameter
@optional
^^^^^^^^^ @keyword.storage.modifier
- (BOOL)storeShouldReload:(Store *)store;
^ @keyword.function
   ^^^^ @type.builtin
        ^^^^^^^^^^^^^^^^^ @function.method
                           ^^^^^ @type
                                 ^ @operator
                                   ^^^^^ @variable.parameter
@end
^^^^ @keyword.storage.type

@interface Store : NSObject <NSCopying> {
^^^^^^^^^^ @keyword.storage.type
           ^^^^^ @type
                   ^^^^^^^^ @type
                             ^^^^^^^^^ @type
@private
^^^^^^^^ @keyword.storage.modifier
    NSUInteger _count;
    ^^^^^^^^^^ @type
               ^^^^^^ @variable.other.member
}

@property (nonatomic, weak, nullable) id<StoreDelegate> delegate;
^^^^^^^^^ @keyword.storage.type
           ^^^^^^^^^ @keyword.storage.modifier
                      ^^^^ @keyword.storage.modifier
                            ^^^^^^^^ @keyword.storage.modifier
                                      ^^ @type.builtin
                                         ^^^^^^^^^^^^^ @type
                                                        ^^^^^^^^ @variable.other.member
@property (class, readonly, getter=isReady) BOOL ready;
^^^^^^^^^ @keyword.storage.type
           ^^^^^ @keyword.storage.modifier
                  ^^^^^^^^ @keyword.storage.modifier
                            ^^^^^^ @keyword.storage.modifier
                                  ^ @operator
                                   ^^^^^^^ @function.method
                                            ^^^^ @type.builtin
                                                 ^^^^^ @variable.other.member

+ (instancetype)storeWithName:(NSString *)name;
^ @keyword.function
   ^^^^^^^^^^^^ @type.builtin
                ^^^^^^^^^^^^^ @function.method
                               ^^^^^^^^ @type
                                        ^ @operator
                                          ^^^^ @variable.parameter
- (void)reload;
^ @operator
   ^^^^ @type.builtin
        ^^^^^^ @variable

@end
^^^^ @keyword.storage.type

@interface Store (Private)
^^^^^^^^^^ @keyword.storage.type
           ^^^^^ @type
                  ^^^^^^^ @namespace
- (void)log:(NSString *)format, ...;
^ @keyword.function
   ^^^^ @type.builtin
        ^^^ @function.method
             ^^^^^^^^ @type
                      ^ @operator
                        ^^^^^^ @variable.parameter
                                ^^^ @operator
@end
^^^^ @keyword.storage.type

@implementation Store
^^^^^^^^^^^^^^^ @keyword.storage.type
                ^^^^^ @type

@synthesize delegate = _delegate;
^^^^^^^^^^^ @keyword.storage.modifier
            ^^^^^^^^ @variable.other.member
                     ^ @operator
                       ^^^^^^^^^ @variable.other.member
@dynamic ready;
^^^^^^^^ @keyword.storage.modifier
         ^^^^^ @variable.other.member

- (instancetype)initWithName:(NSString *)name limit:(NSUInteger)limit {
^ @keyword.function
   ^^^^^^^^^^^^ @type.builtin
                ^^^^^^^^^^^^ @function.method
                              ^^^^^^^^ @type
                                       ^ @operator
                                         ^^^^ @variable.parameter
                                              ^^^^^ @function.method
                                                     ^^^^^^^^^^ @type
                                                                ^^^^^ @variable.parameter
    self = [super init];
    ^^^^ @variable.builtin
         ^ @operator
            ^^^^^ @variable.builtin
                  ^^^^ @function.method
    if (self != nil) {
    ^^ @keyword.control.conditional
        ^^^^ @variable.builtin
             ^^ @operator
                ^^^ @constant.builtin
        _count = limit;
        ^^^^^^ @variable
               ^ @operator
                 ^^^^^ @variable.parameter
        self.name = [name copy];
        ^^^^ @variable.builtin
             ^^^^ @variable.other.member
                  ^ @operator
                     ^^^^ @variable.parameter
                          ^^^^ @function.method
    }
    return self;
    ^^^^^^ @keyword.control.return
           ^^^^ @variable.builtin
}

- (void)reload {
^ @keyword.function
   ^^^^ @type.builtin
        ^^^^^^ @function.method
    __weak typeof(self) weakSelf = self;
    ^^^^^^ @keyword.storage.modifier
           ^^^^^^ @keyword.operator
                  ^^^^ @variable.builtin
                        ^^^^^^^^ @variable
                                 ^ @operator
                                   ^^^^ @variable.builtin
    dispatch_async(queue, ^(NSData *data, NSError *error) {
    ^^^^^^^^^^^^^^ @function
                   ^^^^^ @variable
                          ^ @operator
                            ^^^^^^ @type
                                   ^ @operator
                                    ^^^^ @variable.parameter
                                          ^^^^^^^ @type
                                                  ^ @operator
                                                   ^^^^^ @variable.parameter
        [weakSelf.delegate store:weakSelf didLoad:@[@1, @(limit), @"two\n"]];
         ^^^^^^^^ @variable
                  ^^^^^^^^ @variable.other.member
                           ^^^^^ @function.method
                                 ^^^^^^^^ @variable
                                          ^^^^^^^ @function.method
                                                     ^ @constant.numeric.integer
                                                          ^^^^^ @variable
                                                                  ^^^^^ @string
                                                                       ^^ @constant.character.escape
                                                                         ^ @string
    });
    for (Item *item in self.items) {
    ^^^ @keyword.control.repeat
         ^^^^ @type
              ^ @operator
               ^^^^ @variable
                    ^^ @keyword.control.repeat
                       ^^^^ @variable.builtin
                            ^^^^^ @variable.other.member
        NSLog(@"%@ %d", item, YES);
        ^^^^^ @function
              ^^^^^^^^ @string
                        ^^^^ @variable
                              ^^^ @constant.builtin.boolean
    }
    @try {
    ^^^^ @keyword.control.exception
        [self load];
         ^^^^ @variable.builtin
              ^^^^ @function.method
    } @catch (NSException *problem) {
      ^^^^^^ @keyword.control.exception
              ^^^^^^^^^^^ @type
                          ^ @operator
                           ^^^^^^^ @variable.parameter
        @throw problem;
        ^^^^^^ @keyword.control.exception
               ^^^^^^^ @variable.parameter
    } @finally {
      ^^^^^^^^ @keyword.control.exception
        SEL action = @selector(store:didLoad:);
        ^^^ @type.builtin
            ^^^^^^ @variable
                   ^ @operator
                     ^^^^^^^^^ @keyword.operator
                               ^^^^^^^^^^^^^^ @function.method
    }
    @synchronized (self) {
    ^^^^^^^^^^^^^ @keyword.control
                   ^^^^ @variable.builtin
        NSDictionary *map = @{@"a": @YES, @"b": [NSNull null]};
        ^^^^^^^^^^^^ @type
                     ^ @operator
                      ^^^ @variable
                          ^ @operator
                              ^^^^ @string
                                     ^^^ @constant.builtin.boolean
                                          ^^^^ @string
                                                 ^^^^^^ @type
                                                        ^^^^ @function.method
    }
    @autoreleasepool {
    ^^^^^^^^^^^^^^^^ @keyword.control
        if (@available(iOS 13.0, *)) {
        ^^ @keyword.control.conditional
            ^^^^^^^^^^ @keyword.operator
                       ^^^ @constant
                           ^^^^ @constant.numeric.float
                                 ^ @operator
            const char *type = @encode(int);
            ^^^^^ @keyword.storage.modifier
                  ^^^^ @type.builtin
                       ^ @operator
                        ^^^^ @variable
                             ^ @operator
                               ^^^^^^^ @keyword.operator
                                       ^^^ @type.builtin
        }
    }
}

@end
^^^^ @keyword.storage.type

typedef NS_ENUM(NSInteger, Kind) {
^^^^^^^ @keyword.storage.type
        ^^^^^^^ @function.macro
                ^^^^^^^^^ @type
                           ^^^^ @type
    KindNone = 0,
    ^^^^^^^^ @type.enum.variant
             ^ @operator
               ^ @constant.numeric.integer
    KindSome,
    ^^^^^^^^ @type.enum.variant
};
typedef void (^Handler)(BOOL done);
^^^^^^^ @keyword.storage.type
        ^^^^ @type.builtin
              ^ @operator
               ^^^^^^^ @type
                        ^^^^ @type.builtin
                             ^^^^ @variable.parameter
FOUNDATION_EXPORT NSString *const StoreName;
^^^^^^^^^^^^^^^^^ @attribute
                  ^^^^^^^^ @type
                           ^ @operator
                            ^^^^^ @keyword.storage.modifier
                                  ^^^^^^^^^ @variable
static inline id first(NSArray *all) { return all.count > 0 ? all[0] : nil; }
^^^^^^ @keyword.storage.modifier
       ^^^^^^ @keyword.storage.modifier
              ^^ @type.builtin
                 ^^^^^ @function
                       ^^^^^^^ @type
                               ^ @operator
                                ^^^ @variable.parameter
                                       ^^^^^^ @keyword.control.return
                                              ^^^ @variable.parameter
                                                  ^^^^^ @variable.other.member
                                                        ^ @operator
                                                          ^ @constant.numeric.integer
                                                            ^ @operator
                                                              ^^^ @variable.parameter
                                                                  ^ @constant.numeric.integer
                                                                     ^ @operator
                                                                       ^^^ @constant.builtin
#define LIMIT 10
^^^^^^^ @keyword.directive
        ^^^^^ @constant
              ^^ @constant.numeric.integer
#undef LIMIT
^^^^^^ @keyword.directive
       ^^^^^ @constant
void run(Handler handler) NS_AVAILABLE(10_8, 6_0);
^^^^ @type.builtin
     ^^^ @function
         ^^^^^^^ @type
                 ^^^^^^^ @variable.parameter
                          ^^^^^^^^^^^^ @attribute
                                       ^^^^ @constant.numeric.integer
                                             ^^^ @constant.numeric.integer
/// what it does
^^^^^^^^^^^^^^^^ @comment.line.documentation
/* one */
^^^^^^^^^ @comment.block
