{pkgs, ...}: {
  # Tmux
  programs.tmux = {
    enable = true;
    mouse = true;
    sensibleOnTop = true;
    terminal = "tmux-256color"; # proper 256-color TERM inside tmux

    plugins = with pkgs.tmuxPlugins; [
      dracula
    ];

    extraConfig = ''
      # Advertise truecolor so nvim's termguicolors passes through
      set -ga terminal-overrides ",*:Tc"
      set -ga terminal-features  ",*:RGB"
    '';
  };
}
