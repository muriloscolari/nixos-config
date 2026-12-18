{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Navegador e sistema
    firefox
    kdePackages.dolphin
    mission-center
    lm_sensors
    btop
    fastfetch
    mesa-demos
    wl-clipboard

    # Terminal, editor e dotfiles
    kitty
    neovim
    git
    stow
    nix-search-tv

    # Desktop / Wayland
    waybar
    wofi
    dunst

    # Desenvolvimento
    python3
    python3Packages.pip
    uv
    pipx
    github-cli

    # Neovim: LSPs, formatadores e dependências
    nixfmt
    nixd
    nil
    lua-language-server
    stylua
    pyright
    ruff
    bash-language-server
    gcc
    gnumake
    unzip
    curl
    tree-sitter

    gparted
  ];
}
