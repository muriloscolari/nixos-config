{ pkgs, ... }:
let
  edid180hz = pkgs.runCommand "edid-180hz" { } ''
    mkdir -p "$out/lib/firmware/edid"
    cp ${./edid-180hz.bin} "$out/lib/firmware/edid/host-180hz.bin"
  '';
in
{
  hardware.display.edid.packages = [ edid180hz ];
  boot.kernelParams = [
    "drm.edid_firmware=Virtual-1:edid/host-180hz.bin"
  ];
}
