# Expose nixpkgs-unstable as pkgs.unstable and pull a few self-contained packages from it.
# The system stays on the stable channel. Add a line here only when a package needs to be newer.
{ nixpkgs-unstable }:
final: prev:
let
  unstable = import nixpkgs-unstable {
    inherit (prev.stdenv.hostPlatform) system;
    config.allowUnfree = true;
  };
in
{
  inherit unstable;
  steam = unstable.steam;
  mangohud = unstable.mangohud;
<<<<<<< HEAD
  discord = unstable.discord; # Discord refuses to start when the host build lags its update server
=======
  signal-desktop = unstable.signal-desktop; # Signal builds expire after ~90 days
  # Temporary: stable bumped vscode to 1.144 without the ripgrep-universal path fix in generic.nix.
  vscode = unstable.vscode;
>>>>>>> 203145454ab781a030b4a4a6d2739dc43af63ef1
}
