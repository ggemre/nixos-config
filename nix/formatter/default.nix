{
  nixpkgs,
  self,
  ...
}:
self.lib.forAllSystems (
  system: nixpkgs.legacyPackages.${system}.alejandra
)
