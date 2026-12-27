{
  description = "A public project to test the standard with";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    standard = {
      url = "github:gnalab/.github";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      standard,
    }:
    standard.lib.mkRepo {
      inherit self;
      kind = "project";
      public = true;

      # github.com/gnalab/.github#mkrepo
    };
}
