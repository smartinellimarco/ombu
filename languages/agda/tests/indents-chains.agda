f : A → B
f x =
  begin
    g x ≡⟨ h ⟩
    i x ≡⟨ j ⟩
    k   ∎

l x =
  g
   ^ 0 eof
    (h x)
    (i x)

m x =
  h x ∙
  i x ∙
  j x
