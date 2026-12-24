#define LOG(x) NSLog(@"%@", std::move(x))
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @objcpp
// TODO: one
^^^^^^^^^^^^ @comment
auto a = R"json([1])json";
^^^^^^^^^^^^^^^^ @objcpp
                ^^^ @json
                   ^^^^^^^ @objcpp
