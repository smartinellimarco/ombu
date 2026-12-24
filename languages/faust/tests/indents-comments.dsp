freq = hslider("freq",
    // below
    440, 20, 2000, 1);
voice(f, // after
      g) =
    os.osc(f)
    : *(g)
with {
    // below
    noise = no.noise;
    clean = noise with { // after
        a = 1;
    };
};
fact = case {
    // below
    (0) => 1;
    (n) => // after
        n;
};
process = voice(
    // below
    freq,
    1
) : _;
