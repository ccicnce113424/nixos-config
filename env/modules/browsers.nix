{
  pkgs,
  lib,
  config,
  ...
}:
{
  config = lib.mkIf (builtins.elem "browsers" config.runtime.features) {
    programs.firefox = {
      enable = true;
      # package = pkgs.firefox-bin;
      languagePacks = { CN = [ "zh-CN" ]; }.${config.hostCfg.locale};
      preferences = {
        # Settings for integration
        "widget.use-xdg-desktop-portal.file-picker" = 1;
        "widget.use-xdg-desktop-portal.mime-handler" = 1;
        "widget.use-xdg-desktop-portal.settings" = 1;
        "widget.use-xdg-desktop-portal.location" = 1;
        "widget.use-xdg-desktop-portal.open-uri" = 1;

        # Settings for hardware video decoding
        "media.hardware-video-decoding-vulkan.enabled" = true;
        "media.hardware-video-decoding-vulkan.direct-export.enabled" = true;
        "media.hardware-video-decoding-vulkan.force-enabled" = true;
        "media.hardware-video-decoding.enabled" = true;
        "media.hardware-video-encoding.enabled" = true;
        # "widget.dmabuf.force-enabled" = true;

        # Behavior settings
        "browser.shell.checkDefaultBrowser" = false;
        "extensions.pocket.enabled" = false;
        "extensions.autoDisableScopes" = 0;

        "network.trr.mode" = 5;

        "gfx.color_management.hdr" = true;
        "gfx.color_management.hdr.yuv_to_rgb_video_shader.always" = false;

        "dom.webgpu.enabled" = true;
      };
    };

    environment.sessionVariables = {
      MOZ_USE_XINPUT2 = "1";
    };

    programs.chromium.enable = true;
    environment.systemPackages = [
      (pkgs.ungoogled-chromium.override {
        commandLineArgs = [
          "--enable-features=AcceleratedVideoDecodeLinuxGL,AcceleratedVideoDecodeLinuxZeroCopyGL,VaapiOnNvidiaGPUs,VaapiIgnoreDriverChecks"
        ];
        # enableWideVine = true;
      })
    ];
  };
}
