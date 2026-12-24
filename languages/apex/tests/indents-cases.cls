public class A {
    void b() {
        switch on a {
            when 1 {
                b();
                c();
            }
            when else {
                d();
                e();
            }
        }
    }
}
