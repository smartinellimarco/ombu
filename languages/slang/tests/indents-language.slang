interface A<T>
              ^ 0 eof
    where T : B
{
    associatedtype C : B;
    property int d {
        get {
            return 1;
        }
        set(int e) {
            f = e;
        }
    }
    __subscript(int i) -> int {
        get {
            return i;
        }
    }
    __init(int a) {
        b = a;
    }
}
extension D : A {
    func e(f : int) throws G -> int {
        do {
            let a = try b(f);
        }
        catch (error : G) {
            return 1;
        }
        for (c in d)
            g(c);
        for (c in d) {
            g(c);
        }
        let h = (int x) => {
            return x;
        };
        __target_switch {
            case hlsl:
                return 1;
            default:
                return 2;
        }
    }
}
