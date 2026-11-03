inputs:
{
  wlib,
  lib,
  ...
}:
{
  imports = [ wlib.wrapperModules.jujutsu ];
}
