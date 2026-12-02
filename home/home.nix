{ config, pkgs, ... }:
let
  dotfiles = "${config.home.homeDirectory}/nixos-dotfiles/config";
  create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;
  configs = {
    niri = "niri";
    nvim = "nvim";
    mango = "mango";
    noctalia = "noctalia";
    alacritty = "dotfiles/alacritty";
  };
in
{
  imports = [
    ../modules/neovim.nix
  ];

  home.username = "danzi";
  home.homeDirectory = "/home/danzi";
  programs.git = {
    enable = true;
    settings.credential.helper = "manager";
    settings.credential."https://github.com".username = "DDvals";
    settings.credential."https://github.com".email = "d.valsecchi88@gmail.com";
    userName = "DDvals";
    userEmail = "d.valsecchi88@gmail.com";
    settings.credential.credentialStore = "cache";
  };
  home.stateVersion = "26.05";
  home.packages = with pkgs; [
  ];
  programs.bash = {
    enable = true;
    shellAliases = {
      nix-rebuild = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles/";
      nix-clean = "sudo nix-collect-garbage -d";
      nix-update = "cd ~/nixos-dotfiles && nix flake update";
    };
  };

  programs.vim = {
    enable = true;
    extraConfig = ''
      set number
      set ic
      syntax on
      set wildmenu
    '';
  };

  xdg.configFile = builtins.mapAttrs (name: subpath: {
    source = create_symlink "${dotfiles}/${subpath}";
    recursive = true;
  }) configs;

  home.file."Pictures/wallpapers/default.png".source =
    ../assets/wallpapers/cyberpunk_car_pixelart.png;
}
