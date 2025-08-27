{ pkgs, stdenvNoCC, python312Packages }:
let
  mytex = pkgs.texlive.combine {
    inherit (pkgs.texlive)
      biblatex
      enumitem
      glossaries
      latex-bin
      latexmk
      minted
      pdfcol
      rsfs cm-super
      scheme-small
      svn-prov
      standalone
      tcolorbox
      tikzfill
      titlesec
      upquote
      xcolor
      ;
  };
in

stdenvNoCC.mkDerivation {
  name = "category theory for programmers";
  pname = "category theory for programmers";
  src = ./src;
  nativeBuildInputs = [ mytex python312Packages.pygments pkgs.biber ];
  buildPhase = ''
    latexmk 00-main.tex
  '';
  installPhase = ''
    mkdir -p $out
    mv build/00-main.pdf $out/
  '';
}
