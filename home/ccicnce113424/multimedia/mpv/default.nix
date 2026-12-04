{
  pkgs,
  ...
}:
{
  programs.mpv = {
    enable = true;
    package = pkgs.mpv.override (prev: {
      mpv-unwrapped = prev.mpv-unwrapped.override {
        lua5_2_compat = pkgs.luajit_openresty;
        libbluray = pkgs.libbluray-full;
        cddaSupport = true;
      };
      scripts =
        builtins.attrValues {
          inherit (pkgs.mpvScripts)
            thumbfast
            uosc
            mpris
            sponsorblock
            ;
        }
        ++ [
          pkgs.mpvScripts.mpv-image-viewer.image-positioning
          pkgs.uosc-danmaku-git
        ];
    });
    scriptOpts.uosc.controls = "menu,gap,<video,audio>subtitles,<has_many_audio>audio,<has_many_video>video,<has_many_edition>editions,<stream>stream-quality,button:danmaku,cycle:toggle_on:show_danmaku@uosc_danmaku:on=toggle_on!/off=toggle_off?弹幕开关,button:danmaku_menu,gap,space,<video,audio>speed,space,shuffle,loop-playlist,loop-file,gap,prev,items,next,gap,fullscreen";
    config = {
      vo = "gpu-next";
      target-colorspace-hint = "auto";
      icc-profile-auto = true;
      gpu-api = "vulkan";
      hwdec = "vulkan,auto";
      scale = "ewa_lanczossharp";
      dscale = "mitchell";
      dither = "error-diffusion";
      ao = "pipewire";
      audio-file-auto = "fuzzy";
      sub-auto = "fuzzy";
      slang = "zh-Hans,cmn-Hans,en";
      border = false;
      image-display-duration = "inf";
      keep-open = true;
    };
    extraInput = builtins.readFile ./input.conf;
    profiles = {
      overwhelm = {
        scale = "bilinear";
        dscale = "bilinear";
        dither = "ordered";
        correct-downscaling = false;
      };
      passthru = {
        audio-spdif = "aac,ac3,dts-hd,eac3,mp3,truehd,dsd";
      };
    };
  };
  # home.packages = with pkgs; [ mpv-handler ];
}
