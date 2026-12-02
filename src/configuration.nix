{
  config,
  lib,
  pkgs,
  settings,
  inputs,
  ...
}:
let
  path = pkg: ../pkgs/${pkg}/default.nix;
in
{
  imports = [
    ./hardware-configuration.nix
  ]
  ++ map path settings.pkgs;
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;
  services.blueman.enable = true;

  users.users.${settings.userName} = {
    isNormalUser = true;
    home = "${settings.homeDirectory}";
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "audio"
    ];

  };

  nixpkgs.config = {
    allowUnfree = true;
    allowBroken = true;
  };
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  system.stateVersion = "26.05";
  services.flatpak.enable = true;
  time.timeZone = "${settings.timeZone}";
  programs.steam.enable = true;
  virtualisation.docker = {
    enable = true;
    enableOnBoot = true;
  };

  environment.systemPackages = [
    inputs.zen-browser.packages.${pkgs.system}.default
    pkgs.stremio-linux-shell
    inputs.liner.packages.${pkgs.system}.liner
    pkgs.opencode-desktop
    pkgs.helvum
    pkgs.tone3000
    pkgs.guitarix
    pkgs.guitarix-vst
    pkgs.prismlauncher
    pkgs.reaper
    pkgs.pipewire

  ];

  home-manager.users.${settings.userName} = {
    home = {
      username = settings.userName;
      homeDirectory = settings.homeDirectory;
      stateVersion = "25.11";
      packages = [
        inputs.nix-apex.packages.${pkgs.system}.apex
      ];
    };
    programs.vesktop.enable = true;

  };

  services.displayManager.ly.enable = true;

  programs.nix-ld.enable = true;
  programs.obs-studio.enable = true;
  programs.obs-studio.enableVirtualCamera = true;

  # Sound
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };
  musnix.enable = true;
}
