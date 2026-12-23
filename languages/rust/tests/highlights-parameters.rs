pub fn func(ref root: &mut Element, ref mut param2: u32) {
            ^^^ @keyword.storage.modifier
                ^^^^ @variable.parameter
                                    ^^^ @keyword.storage.modifier
                                        ^^^ @keyword.storage.modifier.mut
                                            ^^^^^^ @variable.parameter.mutable
    return;
}
