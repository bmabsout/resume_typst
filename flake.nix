{
  description = "A Typst resume";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    typix.url = "github:loqusion/typix";
    typst-design.url = "github:bmabsout/typst-design";
    typst-design.inputs.nixpkgs.follows = "nixpkgs";
    # The revision that birds/Cargo.toml names.
    prosopon.url = "github:fulfilium/prosopon/43446eb0412451343ac1ce8dbcaf3b823b790321";
  };

  outputs = { self, nixpkgs, flake-utils, typix, typst-design, prosopon }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };

        typixLib = typix.lib.${system};
        
        # The design system, importable as "@local/typst-design:<version>".
        designPackages = typst-design.packages.${system}.default;

        fontPaths = [
          "./fonts"
          # "${pkgs.eb-garamond}/share/fonts/opentype"
          "${pkgs.libertinus}/share/fonts/opentype"
          "${pkgs.font-awesome_5}/share/fonts/truetype"
          "${pkgs.font-awesome_5}/share/fonts/opentype"
        ];

        # The page's faces, Latin letters only, and the stylesheet that names them.
        pageFonts = pkgs.runCommand "page-fonts" {
          nativeBuildInputs = [ (pkgs.python3.withPackages (ps: [ ps.fonttools ps.brotli ])) ];
        } ''
          mkdir $out
          face() { # FAMILY WEIGHT STYLE FILE
            local file=$(basename "$4" .otf).woff2
            pyftsubset "$4" --flavor=woff2 --output-file="$out/$file" \
              --unicodes=U+0020-00FF,U+2010-2026,U+2212 \
              --layout-features=kern,liga,smcp,onum
            echo "@font-face { font-family: \"$1\"; font-weight: $2; font-style: $3; font-display: swap; src: url($file) format(\"woff2\"); }" >> $out/fonts.css
          }
          serif=${pkgs.source-serif}/share/fonts/opentype/SourceSerif4
          face "Source Serif 4" 400 normal $serif-Regular.otf
          face "Source Serif 4" 400 italic $serif-It.otf
          face "Source Serif 4" 600 normal $serif-Semibold.otf
          face "Source Serif 4" 700 normal $serif-Bold.otf
          face "Source Sans 3" 600 normal ${pkgs.source-sans}/share/fonts/opentype/SourceSans3-Semibold.otf
          face "Crimson Pro" 600 normal ${pkgs.crimson-pro}/share/fonts/opentype/CrimsonPro-SemiBold.otf
        '';

        # The machine of the flock behind the page.
        birds = prosopon.lib.${system}.bareWasmOf { crate = "birds"; src = ./birds; };

        # The web page as a directory to serve. The photo and the icons are not in
        # this repository, so a site gives its own, and without them the page has none:
        #   page.override { photo = "${self}/me.jpg"; favicons = "${self}/favicons"; }
        page = { photo ? null, favicons ? null }: pkgs.runCommand "page" {
          nativeBuildInputs = [ pkgs.typst ];
          TYPST_PACKAGE_PATH = designPackages;
        } ''
          mkdir $out
          cp -r ${pageFonts} $out/fonts
          cp ${birds}/web/birds.wasm $out
          ${pkgs.lib.optionalString (photo != null) ''cp "${photo}" $out/photo.jpg''}
          ${pkgs.lib.optionalString (favicons != null) ''cp -r "${favicons}" $out/favicons''}
          typst compile --features html --format html \
            ${pkgs.lib.optionalString (photo != null) "--input photo=photo.jpg"} \
            ${pkgs.lib.optionalString (favicons != null) "--input favicons=favicons"} \
            ${./.}/page.typ $out/index.html
          # Every file that the page names is here.
          grep -oE '(src=|href=|fetch\()"[^":#/][^":#]*"' $out/index.html | cut -d'"' -f2 | while read -r file; do
            [ -e "$out/$file" ] || { echo "the page names $file, which is missing"; exit 1; }
          done
        '';
      in
      {
        # The laws of the flock, with the compiler that builds it.
        checks.birds = prosopon.inputs.nixpkgs.legacyPackages.${system}.rustPlatform.buildRustPackage {
          name = "birds";
          src = ./birds;
          cargoLock = { lockFile = ./birds/Cargo.lock; allowBuiltinFetchGit = true; };
        };

        packages.page = pkgs.lib.makeOverridable page { };
        packages.resume = typixLib.buildTypstProject {
          name = "resume";
          src = ./.;
          typstSource = "resume.typ";
          inherit fontPaths;
          TYPST_PACKAGE_PATH = designPackages;
        };
        packages.cv = typixLib.buildTypstProject {
          name = "cv";
          src = ./.;
          typstSource = "cv.typ";
          inherit fontPaths;
          TYPST_PACKAGE_PATH = designPackages;
        };

        devShells.default = typixLib.devShell {
          inherit fontPaths;
          packages = [
            (pkgs.python3.withPackages (ps: with ps; [
              beautifulsoup4
              requests
            ]))
          ];
          # in order to get the correct value from datetime.today()
          shellHook = ''
            export TYPST_PACKAGE_PATH=${designPackages}
            unset SOURCE_DATE_EPOCH
          '';
        };
      }
    );
}
