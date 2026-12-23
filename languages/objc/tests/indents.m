#import <Foundation/Foundation.h>

@interface Store : NSObject {
    NSUInteger _count;
@private
    NSString *_name;
}

@property (nonatomic) BOOL ready;

- (void)load;

@end

@implementation Store

- (void)load {
    if (self.ready) {
        return;
    }
    dispatch_async(queue, ^{
        [self done];
    });
    [self.items enumerateObjectsUsingBlock:^(id item, NSUInteger i, BOOL *stop) {
        NSLog(@"%@", item);
    }];
    NSDictionary *map = @{
        @"a": @1,
        @"b": @[
            @2,
            @3,
        ],
    };
    for (Item *item in self.items) {
        switch (item.kind) {
        case KindNone:
            break;
        default:
            [item load];
                        ^ 12
        }
    }
    @try {
        [self open];
    } @catch (NSException *problem) {
        NSLog(@"%@", problem);
    } @finally {
        [self close];
    }
    @autoreleasepool {
        [self done];
    }
}

@end
