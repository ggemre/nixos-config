{
  nixpkgs,
  self,
  ...
}:
self.lib.forAllSystems (
  system: let
    pkgs = import nixpkgs { inherit system; };
  in {
    mangobar = pkgs.callPackage ./mangobar {}; # TODO: rm once upstream
    mozilla-addons = pkgs.callPackage ./mozilla-addons {};
  }
)
