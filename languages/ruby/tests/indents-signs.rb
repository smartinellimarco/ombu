class A < B
  switch "-r", "--installed",
         description: "c"
  validates :a,
            presence: true

  PATTERN = %r{
    \A
    \z
  }x

  def a?(b)
    return if c?(b) &&
              d?

    raise ArgumentError,
          "b" unless c

    b.unless? && b.c.d? ||
      b.e?
  end

  def b
    c =
      !d.e?(f) &&
        g?(f, h: @h)
    x = format(c,
               d: e)
    puts "a" +
         "b"
    x.y !=
      z
  end
end
