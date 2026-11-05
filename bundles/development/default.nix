{ config, pkgs, ... }:
  let user = config.customization.user;
in
{
  imports = [
    ../../nixos/services/mesh-central
    ../../nixos/programs/devenv
    ../../nixos/virtualisation/docker
  ];

  environment.systemPackages = with pkgs; [
    man-pages
    man-pages-posix
  ];

  documentation.dev.enable = true;

  home-manager.users."${user.name}".imports = [
    ./home
  ];
}
