// one
^ @comment.around +1
^^^^^^ @comment.inside
// two
^^^^^^ @comment.inside
@protocol Shape <NSObject>
^ @class.around +2
^ @definition.interface +2
^ @fold +2
          ^^^^^ @name
- (double)area;
@end

@interface Square : NSObject <Shape>
^ @class.around +4
^ @definition.class +4
^ @fold +4
           ^^^^^^ @name
@property (nonatomic) double side;
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.field
                             ^^^^ @name
@property (nonatomic, copy) NSString *name;
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.field
                                      ^^^^ @name
- (double)area;
^^^^^^^^^^^^^^^ @class.inside
@end

@implementation Square
^ @class.around +21
^ @definition.class +21
^ @fold +21
                ^^^^^^ @name

- (double)area {
^ @definition.method +2
^ @fold +2
^ @function.around +2
^ @class.inside +17
          ^^^^ @name
               ^ @function.inside +2
    return self.side * self.side;
}

- (void)scale:(double)factor by:(double)more {
^ @definition.method +13
^ @fold +13
^ @function.around +13
        ^^^^^ @name
             ^^^^^^^^^^^^^^^ @parameter.around
                      ^^^^^^ @parameter.inside
                               ^^^^^^^^^^^^^ @parameter.around
                                        ^^^^ @parameter.inside
                                             ^ @function.inside +13
    NSArray *all = @[@1, @2];
                     ^^ @entry.inside
                     ^^^ @entry.around
                         ^^ @entry.around
                         ^^ @entry.inside
    NSDictionary *map = @{@"a": @1, @"b": @2};
                          ^^^^^^^^^ @entry.around
                                ^^ @entry.inside
                                    ^^^^^^^^ @entry.around
                                          ^^ @entry.inside
    [all enumerateObjectsUsingBlock:^(id one, NSUInteger i, BOOL *stop) {
                                    ^ @fold +2
                                    ^ @function.around +2
                                      ^^^^^^ @parameter.inside
                                      ^^^^^^^ @parameter.around
                                              ^^^^^^^^^^^^ @parameter.inside
                                              ^^^^^^^^^^^^^ @parameter.around
                                                            ^^^^^^^^^^ @parameter.around
                                                            ^^^^^^^^^^ @parameter.inside
                                                                        ^ @function.inside +2
        NSLog(@"%@", one);
              ^^^^^ @parameter.inside
              ^^^^^^ @parameter.around
                     ^^^ @parameter.around
                     ^^^ @parameter.inside
    }];
    @try {
    ^ @fold +6
        [self area];
    } @catch (NSException *problem) {
      ^ @fold +2
        NSLog(@"%@", problem);
              ^^^^^ @parameter.inside
              ^^^^^^ @parameter.around
                     ^^^^^^^ @parameter.around
                     ^^^^^^^ @parameter.inside
    } @finally {
      ^ @fold +2
        NSLog(@"end");
              ^^^^^^ @parameter.around
              ^^^^^^ @parameter.inside
    }
}

@end

double twice(double x) {
^ @fold +2
^ @function.around +2
       ^^^^^ @name
       ^^^^^^^^^^^^^^^ @definition.function
             ^^^^^^^^ @parameter.around
             ^^^^^^^^ @parameter.inside
                       ^ @function.inside +2
    return x * 2;
}
