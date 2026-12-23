macro a {
    ($b:expr) => {
        {
            let c = $b;
            c
        }
    };
}

fn d() {
    let Some(e) = f() else {
        return;
    };
    e
}
