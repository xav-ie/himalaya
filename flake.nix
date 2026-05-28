{
  description = "CLI to manage emails";

  inputs = {
    nixpkgs = {
      url = "github:nixos/nixpkgs/staging-next";
    };
    fenix = {
      url = "github:nix-community/fenix/monthly";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    pimalaya = {
      url = "github:xav-ie/nix?ref=xav/fix-deprecation-warnings";
      flake = false;
    };
  };

  outputs =
    inputs:
    (import inputs.pimalaya).mkFlakeOutputs inputs {
      shell = ./shell.nix;
      default = ./default.nix;
    };
}
