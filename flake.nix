{
  description = "Wrapped Jujutsu Configuration";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/31ecbaca1bdefa45dffc409f0250bd8039ea0010";
  inputs.wrappers.url = "github:nix-community/nix-wrapper-modules";
  inputs.wrappers.inputs.nixpkgs.follows = "nixpkgs";

  outputs =
    {
      self,
      nixpkgs,
      wrappers,
      ...
    }@inputs:
    let
      forAllSystems = nixpkgs.lib.genAttrs nixpkgs.lib.platforms.all;
      module = nixpkgs.lib.modules.importApply ./module.nix inputs;
      wrapper = wrappers.lib.evalModule module;
    in
    # for demonstration purposes, we will set up all the outputs.
    {
      wrapperModules = {
        jujutsu = module;
        default = self.wrapperModules.jujutsu;
      };
      wrappers = {
        jujutsu = wrapper.config;
        default = self.wrappers.jujutsu;
      };
      overlays = {
        jujutsu = final: prev: { jujutsu = self.wrappers.jujutsu.wrap { pkgs = final; }; };
        default = self.overlays.jujutsu;
      };
      packages = forAllSystems (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        {
          jujutsu = self.wrappers.jujutsu.wrap { inherit pkgs; };
          default = self.packages.${system}.jujutsu;
        }
      );
      # home manager and nixos modules
      # `wrappers.jujutsu.enable = true`
      # You can set any of the options.
      # But that is how you enable it.
      nixosModules = {
        default = self.nixosModules.jujutsu;
        jujutsu = wrappers.lib.getInstallModule {
          name = "jujutsu";
          value = module;
        };
      };
      homeModules = {
        default = self.homeModules.jujutsu;
        # they produce generically importable modules
        jujutsu = self.nixosModules.jujutsu;
      };
    };
}
