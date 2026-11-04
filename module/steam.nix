{lib, ...}: {
  nixpkgs.config.allowUnfreePredicate = pkg:
    builtins.elem (lib.getName pkg) [
      "steam"
      "steam-unwrapped"
    ];

  services.sunshine = {
    enable = true;
    autoStart = true;
    capSysAdmin = true;
    openFirewall = true;
  };
  programs = {
    moonlight-qt = {
      capSysNice = true;
      enable = true;
    };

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
    };
  };
}
