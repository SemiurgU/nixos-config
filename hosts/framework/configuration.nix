{
  inputs,
  user,
  pkgs,
  ...
}: {
  imports = [
    ./disko-framework.nix
    ../../module
    inputs.nix-index-database.nixosModules.default
  ];

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    trusted-users = ["root" user.username];
  };
  nix.extraOptions = "use-xdg-base-directories = true\n";
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  services.bootvine.enable = true;
  services.printing = {
    enable = true;
    drivers = with pkgs; [
      cups-filters
      cups-browsed
    ];
  };
  services.ipp-usb.enable = true;

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    tmp.cleanOnBoot = true;
    tmp.useTmpfs = true;
    kernelPackages = pkgs.linuxPackages_latest;
    kernelParams = [
      "mem_sleep_default=deep"
      "quiet"
      "rd.udev.log_level=3"
      "rd.systemd.show_status=auto"
    ];

    kernel.sysctl."vm.swappiness" = 1;
  };

  security.rtkit.enable = true;
  hardware = {
    facter.reportPath = ./facter.json;
    graphics = {
      enable = true;
      extraPackages = with pkgs; [
        intel-media-driver
        intel-vaapi-driver
      ];
    };
    enableRedistributableFirmware = true;
    fw-fanctrl.enable = true;
    bluetooth.enable = true;
    bluetooth.powerOnBoot = false;
    sensor.iio.enable = true;
  };

  programs = {
    appimage.enable = true;
    appimage.binfmt = true;
    niri.enable = true;
    firefox.enable = true;
    virt-manager.enable = true;
    kdeconnect.enable = true;
    nix-index-database.comma.enable = true;
    nix-index.package = inputs.nix-index-database.packages.${pkgs.stdenv.hostPlatform.system}.nix-index-with-small-db;
  };
  services = {
    scx-loader.enable = true;
    scx-loader.config.default_sched = "scx_lavd";
    upower.enable = true;
    power-profiles-daemon.enable = true;
    framework-control.enable = true;

    fwupd.enable = true;
    btrfs.autoScrub = {
      enable = true;
      fileSystems = ["/"];
      interval = "monthly";
    };

    thermald.enable = true;

    gvfs.enable = true;

    pipewire = {
      enable = true;
      pulse.enable = true;
    };

    libinput.enable = true;
    ratbagd.enable = true;

    openssh.enable = true;
    tailscale.enable = true;
    flatpak.enable = true;
  };

  zramSwap = {
    enable = true;
    memoryPercent = 25;
  };
  powerManagement.powertop.enable = true;
  networking = {
    hostName = "framework";
    networkmanager.enable = true;
    networkmanager.wifi.powersave = true;
    interfaces.wlp166s0.useDHCP = false;
  };

  time.timeZone = "Europe/Rome";

  environment.systemPackages = [
    pkgs.btrfs-assistant
  ];

  users.users.${user.username} = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "input"
      "video"
      "audio"
      "libvirtd"
      "uinput"
    ];
  };

  system.stateVersion = "25.11";
}
