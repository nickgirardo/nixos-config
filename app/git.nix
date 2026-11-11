{ pkgs, inputs, ... }:
{
  programs.git = {
    enable = true;
    package = null;

    settings = {
      user = {
        name = "Nick Girardo";
        email = "nickgirardo@gmail.com";
      };
      init.defaultBranch = "main";
    };

    lfs.enable = true;
  };
}
