{
  lib,
  pkgs,
  ...
}: {
  nixpkgs.config.allowUnfreePredicate = pkg:
    builtins.elem (lib.getName pkg) [
      "steam"
      "steam-unwrapped"
      "steam-with-millennium"
    ];

  programs = {
    gamemode = {
      enable = true;
      enableRenice = true;
    };

    gamescope = {
      capSysNice = true;
      enable = true;
      enableWsi = true;
    };

    steam = {
      enable = true;
      remotePlay.openFirewall = true;
      package = pkgs.steamWithMillennium;
    };
  };
}
