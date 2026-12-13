{pkgs, ...}: {
  programs.mpv = {
    enable = true;
    config = {
      cache = "yes";
      demuxer-max-bytes = "4GiB";
      demuxer-max-back-bytes = "2GiB";
      demuxer-readahead-secs = 3600;
      osc = true;
      keep-open = false;
      idle = false;
      sub-auto = "fuzzy";
      audio-file-auto = "fuzzy";
      ytdl-format = "bestvideo+bestaudio/best";
      screenshot-format = "png";
      screenshot-directory = "~/Pictures/mpv-screenshots";
    };
    scripts = with pkgs; [
      mpvScripts.webtorrent-mpv-hook
      mpvScripts.thumbfast
      mpvScripts.mpris
      mpvScripts.sponsorblock
    ];
  };
}
