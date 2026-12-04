{
  pkgs,
  lib,
  config,
  ...
}:
{
  options.cmdAlias = lib.mkOption {
    type = lib.types.attrs;
    default =
      let
        clean = ''
          echo -e "\033[1;36m:: Cleaning up old generations...\033[0m"
          angrr run
          echo -e "\033[1;36m:: Running garbage collection...\033[0m"
          fast-nix-gc
          echo -e "\033[1;36m:: Optimising the Nix store...\033[0m"
          fast-nix-optimise
        '';
      in
      {
        # Commands to add
        sin = ''
          exec systemd-inhibit --what=sleep "$@"
        '';
        switch = ''
          set -euo pipefail
          rm -f $HOME/.config/fontconfig/conf.d/10-hm-fonts.conf.backup || true
          sin nh os switch "$@"
        '';
        cswitch = ''
          set -euo pipefail
          rm -f $HOME/.config/fontconfig/conf.d/10-hm-fonts.conf.backup || true
          sin sudo nixos-rebuild switch --flake $HOME/code/nixos-config \
            --log-format bar-with-logs -L --install-bootloader \
            --option substituters 'https://cache.nixos.org' \
            "$@"
        '';
        nb = ''
          set -euo pipefail
          rm -f $HOME/.config/fontconfig/conf.d/10-hm-fonts.conf.backup || true
          sin nh os boot "$@"
        '';
        cnb = ''
          set -euo pipefail
          rm -f $HOME/.config/fontconfig/conf.d/10-hm-fonts.conf.backup || true
          sin sudo nixos-rebuild boot --flake $HOME/code/nixos-config \
            --log-format bar-with-logs -L --install-bootloader \
            --option substituters 'https://cache.nixos.org' \
            "$@"
        '';
        up = ''
          set -euo pipefail
          cd $HOME/code/nixos-config

          # Record current HEAD to show what changed
          OLD_HEAD=$(git rev-parse HEAD 2>/dev/null || echo "")

          echo -e "\033[1;36m:: Fetching latest changes...\033[0m"
          sin git fetch origin

          if [ -n "$OLD_HEAD" ]; then
            # Show incoming commits before rebasing
            INCOMING=$(git rev-list --count "$OLD_HEAD"..origin/main 2>/dev/null || echo 0)
            if [ "$INCOMING" -gt 0 ]; then
              echo ""
              echo -e "\033[1;32mIncoming commits ($INCOMING):\033[0m"
              echo "===================="
              git --no-pager log --oneline --graph --decorate "$OLD_HEAD"..origin/main
              echo ""
              echo -e "\033[1;33mFiles changed:\033[0m"
              echo "=============="
              git --no-pager diff --stat "$OLD_HEAD"..origin/main
              echo ""
            else
              echo -e "\033[1;32mAlready up to date.\033[0m"
            fi
          fi

          git branch -f main origin/main
          git rebase origin/main
          nb "$@"
        '';
        # One sudo/run0 session for all elevated work. Polkit keys a retained
        # authorization to the run0 process's uid, PPID, cgroup and controlling
        # tty, so separate `sin sudo ...` calls each get a new systemd-inhibit
        # parent and a fresh prompt.
        pclean = ''
          set -euo pipefail
          sin sudo bash -c '
            set -euo pipefail
            ${clean}
          '
        '';
        clr = ''
          set -euo pipefail
          rm -f $HOME/.config/fontconfig/conf.d/10-hm-fonts.conf.backup || true
          sin sudo bash -c '
            set -euo pipefail
            flake="$1"
            shift
            ${clean}
            echo -e "\033[1;36m:: Booting the new generation...\033[0m"
            NH_FLAKE="$flake" nh os boot --elevation-strategy none "$@"
          ' _ "$HOME/code/nixos-config" "$@"
        '';
        win = ''exec systemctl reboot --boot-loader-entry=reboot-to-windows.conf "$@"'';
        fw = ''exec systemctl reboot --firmware-setup "$@"'';
      };
  };

  config = lib.mkIf (config.runtime.profile == "desktop") {
    environment.systemPackages = lib.mapAttrsToList pkgs.writeShellScriptBin config.cmdAlias;
  };
}
