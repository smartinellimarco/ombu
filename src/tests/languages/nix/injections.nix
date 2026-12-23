# TODO
  ^^^^ @comment
{ pkgs, stdenv, lib }:
{
  a = builtins.match "^.*a$" "b";
                      ^^^ @regex
  c = stdenv.mkDerivation {
    buildPhase = "mkdir $out";
                  ^^^^^ @bash
    installPhase = ''
      echo "${a}" > $out/foo
      ^^^^ @bash
    '';
  };
  d = pkgs.writeShellApplication {
    name = "e";
    text = ''
      echo "a"
      ^^^^ @bash
    '';
  };
  f = pkgs.runCommand "g" { } ''
    mkdir $out
    ^^^^^ @bash
  '';
  h = pkgs.writeFishBin "i" ''echo a'';
                              ^^^^ @fish
  j = pkgs.writers.writePython3Bin "k" { } ''import a'';
                                             ^^^^^^ @python
  l = { testScript = ''import b''; };
                       ^^^^^^ @python
  m = pkgs.writeText "n.json" ''{ "a": 1 }'';
                                       ^ @json
  o = pkgs.writeTextDir "etc/ssh/ssh_config" ''Host *'';
                                               ^^^^ @ssh_client_config
  p = {
    type = "lua";
    config = "return 1";
              ^^^^^^ @lua
  };
  q = /* lua */ ''return 1'';
                  ^^^^^^ @lua
  r = lib.literalExpression "let a = 1; in a";
                             ^^^ @nix
}
