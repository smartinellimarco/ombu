class H {
  pub_field = "Hello";
      ^ @variable.other.member

  #priv_field = "World!";
       ^ @variable.other.member.private

  #private_method() {
        ^ @function.method.private
    return `${this.pub_field} -- ${this.#priv_field}`;
                                            ^ @variable.other.member.private
                      ^ @variable.other.member
  }

  public_method() {
        ^ @function.method
    return this.#private_method();
                      ^ @function.method.private
  }

  ok() {
    return this.public_method();
                      ^ @function.method
  }
}

function doSomething(options) {
  const {
    enable: on,
          ^ @punctuation.delimiter
  } = options
}
