{ pkgs, ... }:
{
  programs.bash.completion.enable = true;

  programs.starship = {
    enable = true;
    settings = {
      add_newline = true;
      format = "$os$username$hostname$directory$git_branch$git_status$nix_shell$cmd_duration$line_break$character";

      character = {
        success_symbol = "[❯](bold #a78bfa)";
        error_symbol = "[❯](bold #f38ba8)";
        vimcmd_symbol = "[❮](bold #94e2d5)";
      };

      os = {
        disabled = false;
        style = "bold #cba6f7";
        symbols = {
          NixOS = " ";
        };
      };

      username = {
        show_always = true;
        style_user = "bold #89b4fa";
        style_root = "bold #f38ba8";
        format = "[$user]($style)";
      };

      hostname = {
        ssh_only = false;
        style = "bold #b4befe";
        format = "[@$hostname]($style) ";
      };

      directory = {
        style = "bold #94e2d5";
        truncation_length = 4;
        truncation_symbol = "…/";
        format = "[$path]($style)[$read_only]($read_only_style) ";
        read_only = " 󰌾";
      };

      git_branch = {
        symbol = " ";
        style = "bold #f5c2e7";
        format = "[$symbol$branch]($style) ";
      };

      git_status = {
        style = "bold #f9e2af";
        format = "([$all_status$ahead_behind]($style) )";
      };

      nix_shell = {
        symbol = " ";
        style = "bold #74c7ec";
        format = "[$symbol$state( \\($name\\))]($style) ";
      };

      cmd_duration = {
        min_time = 2000;
        style = "bold #fab387";
        format = "took [$duration]($style) ";
      };
    };
  };

  environment.shellAliases = {
    nclean = "nh clean all --keep 3 --keep-since 4d";
    ngc = "sudo nix-collect-garbage -d && sudo fstrim -av";
  };

  environment.systemPackages = with pkgs; [
    blesh
    fzf
    zoxide
    eza
    bat
    fd
    ripgrep
  ];
}
