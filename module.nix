inputs:
{
  wlib,
  lib,
  ...
}:
{
  imports = [ wlib.wrapperModules.jujutsu ];

  settings = {
    users = {
      name = lib.mkDefault "Scott Burns";
      email = lib.mkDefault "scott@lentigo.net";
    };
    ui = {
      pager = lib.mkDefault "delta";
      diff-formatter = lib.mkDefault ":git";
    };
  };

}
