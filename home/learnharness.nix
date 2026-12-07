# LearnHarness: adaptive AI tutor (https://github.com/amosblomqvist/learnharness), wrapped from the upstream AppImage.
# The in-app updater can't write to the Nix store. To update, bump `version` and copy the
# sha512 from that release's latest-linux.yml into `hash` as "sha512-<value>".
{ pkgs, ... }:
let
  pname = "learnharness";
  version = "0.7.0";
  src = pkgs.fetchurl {
    url = "https://github.com/amosblomqvist/learnharness/releases/download/v${version}/LearnHarness-${version}-x86_64.AppImage";
    hash = "sha512-/lYtnu1xx9p/Lx9OOdVgj2+Er98fk/TAETUksCeA5w5iQvL5oOEaNKyh1XwgJHAwEgRNCwhfshMWaAxwQSmHZA==";
  };
  contents = pkgs.appimageTools.extract { inherit pname version src; };
  learnharness = pkgs.appimageTools.wrapType2 {
    inherit pname version src;
    extraInstallCommands = ''
      install -Dm444 ${contents}/learnharness.desktop -t $out/share/applications
      substituteInPlace $out/share/applications/learnharness.desktop \
        --replace-fail 'Exec=AppRun' 'Exec=learnharness'
      cp -r ${contents}/usr/share/icons $out/share/ 2>/dev/null || true
    '';
  };
in
{
  home.packages = [ learnharness ];
}
