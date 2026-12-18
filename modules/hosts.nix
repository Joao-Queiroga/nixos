# defines all hosts + users + homes.
# then config their aspects in as many files you want
{
  den.users.joaoqueiroga = { lib, ... }: {
    shell = lib.mkDefault "zsh";
    groups = [ "wheel" ];
  };

  den.hosts.x86_64-linux.tux = {
    users.joaoqueiroga = { };
  };
  den.hosts.x86_64-linux.tuxnote = {
    users.joaoqueiroga = { };
  };

  # define an standalone home-manager for tux
  # den.homes.x86_64-linux.tux = { };

  # be sure to add nix-darwin input for this:
  # den.hosts.aarch64-darwin.apple.users.alice = { };
}
