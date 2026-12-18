{ lib, den, ... }:
{
  den.default.nixos.system.stateVersion = lib.mkDefault "26.11";
  den.default.homeManager.home.stateVersion = lib.mkDefault "26.11";

  den.default.includes = [
    den.batteries.define-user
    den.batteries.inputs'
    den.batteries.self'
  ];

  # enable hm by default
  den.schema.user.classes = lib.mkDefault [ "homeManager" ];

  # Hosts receive what their users provide them (`provides.to-hosts`, see
  # tux.nix).
  den.schema.host.includes = [
    den.batteries.user-aspects
  ];

  den.schema.user.includes = [
    den.batteries.host-aspects
  ];

}
