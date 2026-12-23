/// Some *text*
        ^ @markdown_inline
// TODO: this
   ^^^^ @comment
let r = Regex::new(r"a+");
                     ^^ @regex
println!("{x:?} of {}", y);
         ^ @rust
           ^ @rust_format_args
                        ^ @rust
html! { <p></p> }
         ^ @html
let q = sqlx::query!("select 1");
                      ^^^^^^ @sql
