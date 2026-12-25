template <class T>
struct A {
  using First =
    std::conditional_t<T::is_first, int, long>;

  template <typename U>
  using Second =
    typename std::enable_if<std::is_base_of<U, T>::value>::type;
};

struct B
  : std::true_type {};

class C
  : public A<int>,
    private B {
public:
  C();
};

auto find(const std::map<int, int> *table,
          int key)
  -> decltype(table->find(key)) {
  return table->find(key);
}

auto last()
  -> int;

class D
  : public A<int>
  , private B {
  int d;
};
