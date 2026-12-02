{
  pkgs,
  settings,
  config,
  lib,
  ...
}:
{

  environment.systemPackages = with pkgs; [ adwaita-icon-theme ];
  stylix = {
    enable = true;
    autoEnable = true;
    image = ../../wallpapers/lines.png;

    fonts = {
      serif = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "";
      };

      sansSerif = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "";
      };

      monospace = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "";
      };

      emoji = {
        package = pkgs.nerd-fonts.symbols-only;
        name = "";
      };
    };
  };

}
