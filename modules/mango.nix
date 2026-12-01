{ config, pkgs, ... }:
{
  programs.mango = {
    enable = true;
    addLoginEntry = true;
  };


}
