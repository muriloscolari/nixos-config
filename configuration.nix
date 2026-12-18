{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./bash.nix
    ./packages.nix
  ];

  # ── Boot e Kernel ──────────────────────────────────────────────
  boot = {
    kernelPackages = pkgs.linuxPackages_zen;

    loader = {
      systemd-boot.enable = false;
      efi.canTouchEfiVariables = true;

      grub = {
        enable = true;
        efiSupport = true;
        device = "nodev";
        useOSProber = true;
      };

      elegant-grub2-theme = {
        enable = true;
        theme = "forest";
        type = "window";
        side = "left";
        color = "dark";
        screen = "1080p";
        logo = "default";
      };
    };
  };

  # ── Rede e Localização ─────────────────────────────────────────
  networking = {
    hostName = "nixos";
    networkmanager.enable = true;
  };

  time.timeZone = "America/Sao_Paulo";
  i18n.defaultLocale = "pt_BR.UTF-8";

  # ── Usuário e Ambiente ─────────────────────────────────────────
  users.users."murilo" = {
    isNormalUser = true;
    description = "Murilo Scolari";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    packages = with pkgs; [ ];
  };

  environment = {
    localBinInPath = true;
    sessionVariables = {
      NIXOS_OZONE_WL = "1";
      EDITOR = "nvim";
    };
  };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  # ── Hardware ───────────────────────────────────────────────────
  hardware = {
    enableRedistributableFirmware = true;
    graphics = {
      enable = true;
      enable32Bit = true;
    };
    bluetooth.enable = true;
  };

  # ── Serviços ───────────────────────────────────────────────────
  services = {
    desktopManager.plasma6.enable = true;

    displayManager.plasma-login-manager.enable = true;

    xserver.xkb = {
      layout = "us";
      variant = "";
    };

    pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
    };

    power-profiles-daemon.enable = true;
    flatpak.enable = true;

    # Apenas VM (remova/desative no PC real)
    qemuGuest.enable = true;
    spice-vdagentd.enable = true;

    # Regra udev para leitura de consumo de energia da CPU (intel-rapl, útil em PC real)
    udev.extraRules = ''
      SUBSYSTEM=="powercap", KERNEL=="intel-rapl*", RUN+="${pkgs.coreutils}/bin/chmod a+r /sys/%p/energy_uj"
    '';

    openssh = {
      enable = true;
      openFirewall = true;
      settings = {
        PasswordAuthentication = true;
        KbdInteractiveAuthentication = false;
        PermitRootLogin = "no";
        MaxAuthTries = 3;
        PerSourcePenalties = "crash:3600s authfail:3600s max:86400s";
      };
    };

  };

  # ── Programas ──────────────────────────────────────────────────
  programs = {
    nh = {
      enable = true;
      clean = {
        enable = true;
        extraArgs = "--keep-since 4d --keep 3";
      };
      flake = "/home/murilo/nixos-config/";
    };

    nix-ld = {
      enable = true;
      libraries = with pkgs; [
        stdenv.cc.cc.lib
        zlib
        openssl
        libffi
        glibc
      ];
    };
  };

  # ── Segurança ──────────────────────────────────────────────────
  security = {
    polkit = {
      enable = true;
      enablePkexecWrapper = true;
    };

    # Libera uso de rede por processo (nethogs) sem precisar de setcap manual
    wrappers.nethogs = {
      source = "${pkgs.nethogs}/bin/nethogs";
      capabilities = "cap_net_admin,cap_net_raw,cap_dac_read_search,cap_sys_ptrace+ep";
      owner = "root";
      group = "root";
      permissions = "u+rx,g+rx,o+rx";
    };
  };

  # ── Memória e Sistema ──────────────────────────────────────────
  # Descomente no PC real (comentado na VM por causa do espaço livre em /)
  # swapDevices = [
  #   {
  #     device = "/var/lib/swapfile";
  #     size = 8 * 1024; # 8 GiB
  #     priority = 10; # menor que o zram (100), entra só como fallback
  #   }
  # ];

  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 100;
    priority = 100;
  };

  systemd.oomd.enable = true;

  # ── Nix / Nixpkgs ──────────────────────────────────────────────
  nixpkgs.config.allowUnfree = true;

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    auto-optimise-store = true;
  };

  # Não altere após a instalação inicial (mantém compatibilidade de dados)
  system.stateVersion = "26.11";
}
