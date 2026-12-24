class B {
public:
    int get() const {
        return 1;
    }
};

@implementation Store {
    std::vector<int> _items;
}

- (void)load:(const Props &)props
{
    for (const auto &item : _items) {
        [self add:item];
    }
    NSDictionary *map = @{
        @"a" : @1,
    };
    auto run = [&](int a) {
        return a;
    };
}

@end
