# Pacotes, serviços e fontes exclusivos do laptop (NÃO importado na VM).
# No laptop, adicione `./packages-laptop.nix` em `imports` no configuration.nix.
{ pkgs, ... }:

{
  # ── Serviços do laptop ─────────────────────────────────────────
  services = {
    tailscale.enable = true;

    # Impressoras (USB e rede via mDNS/AirPrint/IPP)
    printing = {
      enable = true;
      drivers = with pkgs; [
        gutenprint
        hplip
      ];
    };

    avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };
  };

  # Docker (permite rodar sem sudo no grupo docker)
  virtualisation.docker.enable = true;
  users.users."murilo".extraGroups = [ "docker" ];

  # ── Fontes extras ──────────────────────────────────────────────
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    noto-fonts-cjk-sans
    fira-sans
    liberation_ttf
    nerd-fonts.fantasque-sans-mono
    nerd-fonts.meslo-lg
  ];

  # ── Pacotes ────────────────────────────────────────────────────
  environment.systemPackages = with pkgs; [
    # Dia a dia
    obsidian
    vlc
    libreoffice-qt
    hunspell
    hunspellDicts.pt_BR
    hyphenDicts.pt_BR
    mythes
    qbittorrent
    localsend
    filezilla
    scrcpy
    moonlight-qt
    parsec-bin
    obs-studio
    bitwarden-desktop
    zapzap
    # Free Download Manager não está no nixpkgs (pode instalar via Flatpak depois)

    # LaTeX completo + PDF + ABNT (abntex2, biblatex-abnt, biber, babel-portuges, latexmk, xelatex, lualatex, minted)
    texliveFull
    python3Packages.pygments

    # Dev, rede e mídia (btop e kitty já estão no packages.nix)
    vscode
    jdk21
    maven
    gradle
    docker-compose
    nmap
    iperf3
    wireshark-cli
    amdgpu_top
    unrar
    micro
    ffmpeg
    trayscale

    # KDE extras
    haruna
    kdePackages.ark
    kdePackages.kate
    kdePackages.kcalc
    kdePackages.gwenview
    kdePackages.okular
    kdePackages.filelight
    kdePackages.spectacle
    kdePackages.kdeconnect-kde
    kdePackages.partitionmanager
    kdePackages.kio-admin
    kdePackages.kwalletmanager
    kdePackages.ffmpegthumbs
    kdePackages.kdegraphics-thumbnailers
    kdePackages.plasma-vault
    kdePackages.qrca
  ];
}
