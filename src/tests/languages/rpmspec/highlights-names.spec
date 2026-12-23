# c
^^^ @comment.line
%global x 1
^^^^^^^ @keyword.directive
        ^ @function.macro
          ^ @constant.numeric.integer
%define y() echo %{1}
        ^ @function.macro
         ^^ @punctuation.bracket
            ^^^^ @string
                 ^^ @punctuation.special
                   ^ @variable.builtin
                    ^ @punctuation.special
Name: foo
^^^^^ @attribute
      ^^^ @string
Version: 1.0
         ^^^ @constant.numeric.float
Release: 1%{?dist}
             ^^^^ @function.macro
URL: https://a.b
     ^^^^^^^^^^^ @string.special.url
Source0: a.tar.gz
         ^^^^^^^^ @string.special.path
BuildRequires: gcc >= 4, make
^^^^^^^^^^^^^^ @attribute
               ^^^ @namespace
                   ^^ @operator
                      ^ @constant.numeric.float
%description -n bar
^^^^^^^^^^^^ @markup.heading
             ^^ @variable.parameter
                ^^^ @namespace
Text
%package devel
         ^^^^^ @namespace
Summary: x
^^^^^^^^ @attribute
%prep
^^^^^ @markup.heading
%setup -q -n %{name}
 ^^^^^ @function.builtin
       ^^ @variable.parameter
%build
^^^^^^ @markup.heading
%configure --a
 ^^^^^^^^^ @function.builtin
make %{?_smp_mflags}
%if 0%{?fedora} >= 30 && !%{y}
^^^ @keyword.control.conditional
                ^^ @operator
                      ^^ @operator
                         ^ @operator
echo a
%else
^^^^^ @keyword.control.conditional
echo b
%endif
^^^^^^ @keyword.control.conditional
%ifarch x86_64
^^^^^^^ @keyword.control.conditional
        ^^^^^^ @constant.builtin
%endif
%files
^^^^^^ @markup.heading
%defattr(-,root,root)
^^^^^^^^ @attribute
%doc README
^^^^ @attribute
     ^^^^^^ @string.special.path
%{_bindir}
  ^^^^^^^ @function.macro
%changelog
^^^^^^^^^^ @markup.heading
* Mon Jan 1 2020 A <a@b.c> - 1.0
^ @markup.list.unnumbered
  ^^^^^^^^^^^^^^ @string.special
                 ^ @string
                   ^^^^^^^ @markup.link.url
                             ^^^ @constant.numeric.float
- x
