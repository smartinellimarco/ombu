object Form1: TForm1
^ @class.around +15
^ @definition.class +15
^ @fold +15
       ^^^^^ @name
  Left = 0
  ^ @class.inside +13
  ^^^^^^^^ @entry.around
         ^ @entry.inside
  Items.Strings = (
  ^ @entry.around +2
                  ^ @entry.inside +2
                  ^ @fold +2
    'a'
    'b')
  Columns = <
  ^ @entry.around +6
            ^ @entry.inside +6
            ^ @fold +6
    item
    ^ @entry.around +2
    ^ @fold +2
      Width = 1
      ^^^^^^^^^ @entry.around
      ^^^^^^^^^ @entry.inside
              ^ @entry.inside
    end
    item
    ^ @entry.around +2
    ^ @fold +2
      Width = 2
      ^^^^^^^^^ @entry.around
      ^^^^^^^^^ @entry.inside
              ^ @entry.inside
    end>
  object Button1: TButton
  ^ @class.around +2
  ^ @definition.class +2
  ^ @fold +2
         ^^^^^^^ @name
    Width = 2
    ^^^^^^^^^ @class.inside
    ^^^^^^^^^ @entry.around
            ^ @entry.inside
  end
end
