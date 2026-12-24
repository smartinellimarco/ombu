class A
  {% if flag?(:b) %}
    # c
    def d(e, f : String)
      raise E.new
    end

    def g
      if h
        i
      end
      j
    end
  {% elsif T < A %}
    # c
    k &.itself
  {% else %}
    l
  {% end %}

  macro m
    {% for a, i in b %}
      n({{a}}),
    {% end %}
    o
  end
end
