freq = hslider("freq",
//                    ^ 4
    440, 20, 2000, 1);
voice(f,
      g) =
//        ^ 4
    os.osc(f)
//           ^ 4
    : *(g)
with {
//    ^ 4
    noise = no.noise;
//                   ^ 4
    clean = noise with {
//                      ^ 8
        a = 1;
    };
};
//^ 0
fact = case {
//           ^ 4
    (0) => 1;
    (n) =>
//        ^ 8
        n;
};
process = voice(
//              ^ 4
    freq,
    1
) : _;
