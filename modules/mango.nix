{ config, pkgs, ... }:
{

  environment.systemPackages = with pkgs; [
    rofi
    wlr-randr
    slurp
    grim
  ];

  programs.mango = {
    enable = true;
    addLoginEntry = true;
  };

  networking.networkmanager.enable = true;
  hardware.bluetooth.enable = true;
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };
}
