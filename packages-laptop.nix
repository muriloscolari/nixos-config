# Pacotes e serviços exclusivos do laptop (NÃO importado na VM).
# No laptop, adicione `./packages-laptop.nix` em `imports` no configuration.nix.
{ pkgs, ... }:

{
  services.tailscale.enable = true;

  environment.systemPackages = with pkgs; [
    # Dia a dia
    obsidian
    vlc
    libreoffice-qt6-fresh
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

    # Dev, rede e mídia (btop e kitty já estão no packages.nix)
    vscode
    jdk21
    maven
    gradle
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
