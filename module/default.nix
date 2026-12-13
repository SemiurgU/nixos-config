{
  inputs,
  user,
  pkgs,
  ...
}: {
  imports = [
    inputs.nvf.nixosModules.default
    ./nvf.nix
    ./mullvad.nix
    ./dux.nix
    ./steam.nix
    ./arr.nix
  ];

  programs.nh = {
    enable = true;
    flake = user.flakePath;
  };

  fonts.packages = with pkgs; [
    nerd-fonts.fira-code
    nerd-fonts.droid-sans-mono
  ];
  services.syncthing = {
    enable = true;
    user = user.username;
    dataDir = "/home/${user.username}";
    configDir = "/home/${user.username}/.config/syncthing";
    openDefaultPorts = true;
  };
}
