{
  pkgs,
  # osConfig,
  ...
}:
{
  # programs.lutris = {
  #   enable = true;
  #   defaultWinePackage = osConfig.programs.wine.package;
  #   extraPackages = with pkgs; [
  #     mangohud
  #     winetricks
  #     gamescope
  #     gamemode
  #     umu-launcher
  #   ];
  #   protonPackages = osConfig.programs.steam.extraCompatPackages;
  #   steamPackage = osConfig.programs.steam.package;
  #   winePackages = [ osConfig.programs.wine.package ];
  # };

  home.packages = [
    (pkgs.olympus.override { celesteWrapper = "steam-run"; })
  ];

  programs.nixcord = {
    enable = true;
    discord.phoenix = {
      enable = true;
      clientMod = "sunbird";
    };
    config.plugins.sunbird = {
      better-folders.enable = true;
      blur-nsfw.enable = true;
      call-timer.enable = true;
      copy-user-urls.enable = true;
      game-activity-toggle.enable = true;
      member-count.enable = true;
      message-logger = {
        enable = true;
        ignoreSelf = true;
      };
      no-blocked-messages.enable = true;
      no-telemetry.enable = true;
      permissions-viewer.enable = true;
      read-all.enable = true;
      relationship-notifier.enable = true;
      reverse-image-search.enable = true;
      reviewdb.enable = true;
      scroll-speed-fix.enable = true;
      server-details.enable = true;
      session-notifier.enable = true;
      show-timeout-duration.enable = true;
      stream-codec-selector.enable = true;
      translate.enable = true;
      unsuppress-embeds.enable = true;
      valid-user.enable = true;
      view-icons.enable = true;
      view-raw.enable = true;
    };
  };
}
