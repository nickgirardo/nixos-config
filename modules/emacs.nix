{ config, lib, pkgs, ... }:

let
  emacs = (pkgs.emacsPackagesFor pkgs.emacs31).emacsWithPackages (
    epkgs: [
      epkgs.evil
      epkgs.nix-mode
      epkgs.undo-tree
      epkgs.key-chord
      epkgs.git-gutter
      epkgs.typescript-mode
      epkgs.vertico
      epkgs.marginalia
      epkgs.magit
    ]
  );
in
{
  options.my.emacs = {
    enable = lib.mkEnableOption "Emacs with packages and configuration";
  };

  config = lib.mkIf config.my.emacs.enable {
    environment.systemPackages = [ emacs ];

    home-manager.users.nick = {
      home.file.".emacs.d" = {
        source = ../app/emacs/emacs.d;
        recursive = true;
      };
    };
  };
}
