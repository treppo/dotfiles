final: prev: {
  agy = final.callPackage ./agy.nix { };
  pi = final.callPackage ./pi.nix { };
  omnidiff = final.callPackage ./omnidiff.nix { };
  weave = final.callPackage ./weave.nix { };
  paclear = final.callPackage ./paclear.nix { };
}
