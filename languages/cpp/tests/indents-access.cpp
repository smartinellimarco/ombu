class Foo {
public:
  int x;
private:
  int y;
};
namespace a {
class Bar {
 public:
  int x;
  struct Baz {
   private:
    int z;

   public:
    int w;
  };

 private:
  int y;
};
}  // namespace a
