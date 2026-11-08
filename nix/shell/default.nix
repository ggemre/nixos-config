{
  nixpkgs,
  self,
  ...
}:
self.lib.forAllSystems (
  system: let
    pkgs = import nixpkgs { inherit system; };
  in {
    default = pkgs.mkShell {
      name = "System dev shell";
      packages = [
        pkgs.alejandra
        pkgs.deadnix
        pkgs.just
        pkgs.nil
        pkgs.statix
      ];
    };
  }
)
