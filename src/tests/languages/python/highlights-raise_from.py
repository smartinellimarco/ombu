try:
    print(1 / 0)
except Exception:
    raise RuntimeError from None
      ^ @keyword.control.exception
                        ^ @keyword.control.exception
