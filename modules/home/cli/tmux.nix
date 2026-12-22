{pkgs, ...}: {
  # Tmux
  programs.tmux = {
    enable = true;
    mouse = true;
    sensibleOnTop = true;
    terminal = "tmux-256color"; # proper 256-color TERM inside tmux

    escapeTime = 10;
    focusEvents = true;
    historyLimit = 50000;
    keyMode = "vi";

    plugins = with pkgs.tmuxPlugins; [
      vim-tmux-navigator
      {
        plugin = dracula;
        extraConfig = ''
          set -g @dracula-plugins "git cpu-usage ram-usage time"
          set -g @dracula-show-left-icon session
        '';
      }
      resurrect
      {
        plugin = continuum;
        extraConfig = ''
          set -g @continuum-restore 'on'
        '';
      }
    ];

    extraConfig = ''
      # Advertise truecolor so nvim's termguicolors passes through
      set -ga terminal-overrides ",*:Tc"
      set -ga terminal-features  ",*:RGB"

      set -g renumber-windows on

      set -s set-clipboard on

      bind c new-window -c "#{pane_current_path}"
      bind '"' split-window -v -c "#{pane_current_path}"
      bind % split-window -h -c "#{pane_current_path}"
    '';
  };
}
