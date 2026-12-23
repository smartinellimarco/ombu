# H1
^ @markup.heading.marker

## H2
^ @markup.heading.marker

- Item 1
- Item 2
^ @markup.list.unnumbered

1. Item 1
2. Item 2
^ @markup.list.numbered

----![image_description](https://example.com/image.jpg "awesome image title")
      ^ @markup.link.text
                                  ^ @markup.link.url
                                                          ^ @string
    ^ @punctuation.special
     ^ @punctuation.bracket
                        ^ @punctuation.bracket

[link_text](#local_reference "link go brr...")
     ^ @markup.link.text
                     ^ @markup.link.url
                                ^ @string
^ @punctuation.bracket
           ^ @punctuation.bracket
