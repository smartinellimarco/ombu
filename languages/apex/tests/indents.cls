public class A {
    public String b { get; set; }
    public Integer c {
        get {
            return c;
        }
        set;
    }
    enum D {
        E,
        F
    }

    /**
     * g
     */
    public A(
        String g,
        String h
    ) {
        this.b = g;
    }

    void i(List<Account> j) {
        List<Account> k = [
            SELECT Id, Name
            FROM Account
            WHERE
                Name = :b
                         ^ 12 eof
                AND Id IN :j
            LIMIT 1
        ];
        if (c > 1)
            l();
        else
            m();
        if (c > 1) {
            l();
        } else if (c < 0) {
            m();
        } else {
            n(
                1,
                2
            );
        }
        for (Account o : j)
            l();
        for (Integer p = 0; p < 1; p++) {
            m();
        }
        switch on c {
            when 1, 2 {
                l();
            }
            when else {
                m();
            }
        }
        Map<String, String> q = new Map<String, String>{
            'a' => 'b',
            'c' => 'd'
        };
        Boolean r = c == 1
            && c == 2;
        Integer s =
            1;
        String t = Builder.make()
            .with(1)
            .build();
        try {
            update j;
        } catch (Exception e) {
            throw e;
        } finally {
            l();
        }
    }
}
