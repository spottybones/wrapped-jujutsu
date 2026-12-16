inputs:
{
  wlib,
  lib,
  pkgs,
  ...
}:
{
  imports = [ wlib.wrapperModules.jujutsu ];

  settings = {
    ui = {
      pager = lib.mkDefault "delta";
      diff-formatter = lib.mkDefault ":git";
    };
    merge-tools.delta = {
      diff-expected-exit-codes = [
        0
        1
      ];
    };

  };

  runtimePkgs = [ pkgs.delta ];
}
