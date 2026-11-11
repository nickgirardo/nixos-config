{ pkgs, inputs, ... }:
{
  programs.bash = {
    enable = true;
    package = null;

    shellAliases = {
      # common typo
      "sl" = "ls";
      # git aliases
      "gs" = "git status";
      "gap" = "git add -p";
      "gd" = "git diff -D";
      "gds" = "git diff -D --staged";
      "gdl" = "git diff HEAD~ HEAD";
      "gl" = "git -c color.ui=always log --oneline | head -20";

      "open" = "xdg-open";
    };
  };
}
