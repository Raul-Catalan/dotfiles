{
  # Fish Shell
  programs.fish = {
    enable = true;
    shellAbbrs = {
      la = "ls -a";
      zeus-update = "sudo nixos-rebuild switch --flake ~/dotfiles#zeus";
      hermes-update = "sudo nixos-rebuild switch --flake ~/dotfiles#hermes";
      wsl-update = "sudo nixos-rebuild switch --flake ~/dotfiles#wsl";
      ga = "git add .";
      gc = "git commit -m";
    };
    functions = {
      nsync = ''
        set -l dir ~/code/field_notes

        git -C $dir add -A

        if not git -C $dir diff --cached --quiet
          set -l msg "$argv"
          if test -z "$msg"
            set -l files (git -C $dir diff --cached --name-only | string join ", ")
            set msg (date "+%Y-%m-%d %H:%M")": $files"
          end
          git -C $dir commit -q -m "$msg"; or return 1
        end

        if git -C $dir push -q
          echo "✅ Notes synced"
        else
          echo "❌ Push failed. Check your network or credentials."
          return 1
        end
      '';
    };
    interactiveShellInit = ''
      fish_vi_key_bindings
    '';
  };
}
