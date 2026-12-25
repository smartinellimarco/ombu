impl<T: A, const N: u8> Trait<T>
//                              ^ 0 eof
    for Thing<T, N>
{
    type Of<'a>
        = Other<'a>
    where
//       ^ 4 eof
        T: 'a;

    const LONG: &'static str =
        "text";

    fn a(&self) -> u8 {
        let long =
            self.first().second();
        let list = [
            1, 2,
        ]
        .into_iter()
        .map(|x| {
//                ^ 16 eof
            x + 1
        });
        let sum = self
            .items
            .iter()
            .map(|x| {
                x + 1
            })
            .sum();
        return Poll::Ready(Err(Error::new(
            kind,
        )
        .into()));
    }

    fn b() {
        if a.is_ok()
            && b
        {
            c
        }
        match x {
            Some(y)
//                 ^ 12 eof
                if y > 1 =>
            {
                y
            }
            _ => 1
                ..2,
        }
        schedule.add(|a: A,
//                         ^ 12 eof
                      b: B| {
            a
        });
    }
}

pub struct Iter<
    'a,
    T: 'a,
> {
    x: &'a T,
}
