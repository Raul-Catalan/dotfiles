{pkgs, ...}: {
  imports = [
    ./bash.nix
    ./claude-code.nix
    ./direnv.nix
    ./helix.nix
    ./git.nix
    ./github.nix
    ./fish.nix
    ./taskwarrior.nix
    ./tmux.nix
    ./starship.nix
    ./yazi.nix
    # ./nh.nix
  ];

  # tools and supporting packages
  home.packages = with pkgs; [
    nixfmt # Formatter for nix used in languages.toml
    nixd # Nix Language Server
    bat # Better Cat
    imagemagick # To CLI edit images
    mediainfo # CLI tool to see media Info, also integrated with yazi for media info
    btop # Measure # Measure Performance
    wl-clipboard # Obsidian Clipboard warning
    tree-sitter # NVIM tree sitter
    todoist # Todoist cli
    codecrafters-cli # CodeCrafters CLI for running tests and submitting solutions
    glow # terminal markdown rendering
  ];
}
