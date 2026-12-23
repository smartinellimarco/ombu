component Main {
  style root {
    color: red;

    &:hover {
      color: blue;
    }
  }

  fun render : Html {
    let x =
      call(
        a,
        b
      )

    if (x) {
      case (y) {
        Maybe.Just(z) => z
        =>
          "none"
      }
    } else {
      [
        1,
        2
      ]
    }

    <div class="a">
      <Button
        size="b"
        onClick={
          toggle
        }/>
      <>
        "c"
      </>
    </div>
  }
}
