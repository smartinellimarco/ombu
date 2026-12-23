from foo import bar
  ^ @keyword.control.import
            ^ @keyword.control.import
def generator():
    yield from bar(42)
      ^ @keyword.control.return
            ^ @keyword.control.return
