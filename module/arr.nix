{
  pkgs,
  lib,
  ...
}: {
  users.groups.media = {};
  services.navidrome = {
    enable = true;
    group = "media";
    settings = {
      MusicFolder = "/srv/media/music";
      Port = 4533;
      ScanSchedule = "@every 1h";
    };
  };
  services = {
    sonarr = {
      enable = true;
      group = "media";
    };
    radarr = {
      enable = true;
      group = "media";
    };

    prowlarr.enable = true;
    flaresolverr.enable = true;
    jellyfin = {
      enable = true;
      group = "media";
    };
    seerr.enable = true;
    qbittorrent = {
      enable = true;
      group = "media";
      webuiPort = 8080;
      serverConfig = {
        LegalNotice.Accepted = true;
        Preferences.Downloads.SavePath = "/srv/media/downloads";
        Preferences.WebUI = {
          LocalHostAuth = false;
          AlternativeUIEnabled = true;
          RootFolder = "${pkgs.vuetorrent}/share/vuetorrent";
        };
      };
    };
  };

  services.homepage-dashboard = {
    enable = true;
    listenPort = 8082;
    allowedHosts = "localhost:8082";

    settings = {
      title = "Jupiter";
      theme = "dark";
      color = "slate";
      headerStyle = "clean";
      cardBlur = "";
      hideVersion = true;
      useEqualHeights = true;
      bookmarksStyle = "icons";
      background = {
        image = "https://4kwallpapers.com/images/wallpapers/jupiter-ipad-pro-planet-black-background-hdr-retina-ios-5k-7680x4320-6413.jpg";
        blur = "sm";
        brightness = 40;
        opacity = 100;
      };
      layout = {
        Arr = {
          style = "row";
          columns = 4;
        };
      };
    };

    widgets = [
      {
        datetime = {
          text_size = "md";
          format = {
            timeStyle = "short";
            hourCycle = "h23";
          };
        };
      }
      {
        resources = {
          cpu = true;
          memory = true;
          disk = "/";
          uptime = true;
        };
      }
      {
        search = {
          provider = "duckduckgo";
          target = "_blank";
          focus = true;
        };
      }
    ];

    services = [
      {
        Arr = [
          {
            Sonarr = {
              href = "http://localhost:8989";
              icon = "sonarr.png";
            };
          }
          {
            Radarr = {
              href = "http://localhost:7878";
              icon = "radarr.png";
            };
          }
          {
            Prowlarr = {
              href = "http://localhost:9696";
              icon = "prowlarr.png";
            };
          }
          {
            Jellyfin = {
              href = "http://localhost:8096";
              icon = "jellyfin.png";
            };
          }
          {
            Seerr = {
              href = "http://localhost:5055";
              icon = "jellyseerr.png";
            };
          }
          {
            Navidrome = {
              href = "http://localhost:4533";
              icon = "navidrome.png";
            };
          }
          {
            qBittorrent = {
              href = "http://localhost:8080";
              icon = "qbittorrent.png";
            };
          }
        ];
      }
    ];

    bookmarks = [
      {
        Links = [
          {
            YouTube = [
              {
                icon = "si-youtube-#a7c080";
                href = "https://youtube.com";
              }
            ];
          }
          {
            "YouTube Music" = [
              {
                icon = "si-youtubemusic-#dbbc7f";
                href = "https://music.youtube.com";
              }
            ];
          }
          {
            Twitch = [
              {
                icon = "si-twitch-#d699b6";
                href = "https://twitch.tv";
              }
            ];
          }
          {
            Nixpkgs = [
              {
                icon = "si-nixos-#7fbbb3";
                href = "https://search.nixos.org/packages";
              }
            ];
          }
          {
            "NixOS Options" = [
              {
                icon = "si-nixos-#83c092";
                href = "https://search.nixos.org/options";
              }
            ];
          }
        ];
      }
      {
        Docs = [
          {
            "Home Manager" = [
              {
                icon = "si-nixos-#7fbbb3";
                href = "https://nix-community.github.io/home-manager/options.xhtml";
              }
            ];
          }
          {
            "NixOS Wiki" = [
              {
                icon = "si-nixos-#83c092";
                href = "https://wiki.nixos.org";
              }
            ];
          }
          {
            GitHub = [
              {
                icon = "si-github-#d3c6aa";
                href = "https://github.com";
              }
            ];
          }
          {
            Reddit = [
              {
                icon = "si-reddit-#e69875";
                href = "https://reddit.com";
              }
            ];
          }
        ];
      }
    ];

    customCSS = ''
            @import url("https://fonts.googleapis.com/css2?family=Spline+Sans:wght@400;700&display=swap");

      :root {
        --dim: #232a2e; --bg: #2b3339; --hover: #3a454a;
        --fg: #d3c6aa; --green: #a7c080; --aqua: #83c092; --blue: #7fbbb3;
        --yellow: #dbbc7f; --orange: #e69875; --purple: #d699b6;
      }

      html { background: var(--dim); color-scheme: dark; }

      body {
        background: transparent !important;
        color: var(--fg);
        font-family: "Spline Sans", sans-serif !important;
        font-weight: 700;
      }

      #page_container, #page_wrapper { max-width: none !important; }

      #inner_wrapper {
        max-width: none;
        width: 100%;
        margin: 0;
        padding: 0 2rem;
        box-sizing: border-box;
      }

      #inner_wrapper::before {
        display: block;
        white-space: pre;
        text-align: center;
        font-family: "JetBrains Mono", "DejaVu Sans Mono", monospace;
        font-weight: 400;
        font-size: clamp(.5rem, 2.8vw, 6rem);
        line-height: 1;
        letter-spacing: 0;
        font-variant-ligatures: none;
        color: var(--green);
        margin: 2rem 0 1rem;
      }

      #information-widgets { justify-content: center; margin-bottom: 1.5rem; }
      #widgets-wrap { justify-content: center; gap: 1rem; flex-wrap: wrap; }

      .information-widget-search,
      .information-widget-resource,
      .information-widget-datetime {
        border: 2px solid var(--green) !important;
        background: color-mix(in srgb, var(--green) 20%, transparent) !important;
        border-radius: 8px !important;
        box-shadow: none !important;
        backdrop-filter: none !important;
        padding: 2px 16px;
      }
      .information-widget-resource { border-color: var(--purple) !important; background: color-mix(in srgb, var(--purple) 20%, transparent) !important; }
      .information-widget-datetime { border-color: var(--orange) !important; background: color-mix(in srgb, var(--orange) 20%, transparent) !important; }

      .service-card {
        background: var(--bg) !important;
        border: 2px solid transparent !important;
        border-radius: 8px !important;
        box-shadow: none !important;
        backdrop-filter: none !important;
        transition: border-color .15s, background .15s;
      }
      .service-card:hover { border-color: var(--green) !important; background: var(--hover) !important; }
      .service-card .service-title { flex-direction: column; align-items: center; padding: .75rem 0; }
      .service-card .service-icon { width: 3.5rem; height: 3.5rem; }
      .service-card .service-name { text-align: center; font-size: .85rem; color: var(--fg) !important; }

      .bookmark a {
        background: var(--bg) !important;
        border: 2px solid transparent !important;
        border-radius: 8px !important;
        box-shadow: none !important;
        backdrop-filter: none !important;
        transition: border-color .15s, background .15s;
      }
      .bookmark a:hover { border-color: var(--green) !important; background: var(--hover) !important; }

      .service-group-name,
      .bookmark-group-name {
        color: var(--yellow) !important;
        text-transform: lowercase;
      }

      input { background: transparent !important; color: var(--fg) !important; }
    '';
  };

  networking.firewall.checkReversePath = "loose";

  systemd.services =
    lib.genAttrs ["sonarr" "radarr" "qbittorrent"]
    (_: {serviceConfig.UMask = lib.mkForce "0002";});

  systemd.tmpfiles.rules = [
    "d /srv/media           2775 root media - -"
    "d /srv/media/tv        2775 root media - -"
    "d /srv/media/movies    2775 root media - -"
    "d /srv/media/downloads 2775 root media - -"
  ];

  environment.systemPackages = [
    # pkgs.rufin
    pkgs.jellyfin-mpv-shim
  ];
}
