{ inputs, ... }:

{
  system.stateVersion = "26.11";

  imports = [
    ./hardware-configuration.nix
    ../../nixos/core
    ../../nixos/optional/plasma.nix
    ../../nixos/users/guillaume
    inputs.mysecrets.nixosModules.default
  ];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit inputs; };
    sharedModules = [ inputs.plasma-manager.homeModules.plasma-manager ];
    users.guillaume = import ../../home/users/guillaume;
  };

  hardware = {
    enableAllFirmware = true;
    bluetooth = {
      enable = true;
      powerOnBoot = true;
    };
  };

  services = {
    xserver.videoDrivers = [
      "modesetting"
      "amdgpu"
    ];
    libinput.enable = true;
    blueman.enable = false; # for the Blueman KDE/GNOME tray app
  };
}
