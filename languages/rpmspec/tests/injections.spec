# TODO
  ^^^^ @comment
Name: a
%build
if true; then
^^ @bash
         ^^^^ @bash
  make %{?x} V=1
  ^^^^ @bash
fi
^^ @bash
%if 1
echo b
^^^^ @bash
%endif
%post -p <lua>
print(1)
^^^^^ @lua
%post -n c
for i in 1; do
^^^ @bash
  :
done
^^^^ @bash
%triggerin -p <lua> -- foo
print(2)
^^^^^ @lua
%changelog
