{ ... }:

{
  boot = {
    loader = {
      # NOTE: on my framework 13, for showing grub menu, instead of holding shift key, you should spam esc
      timeout = 0;
      efi = {
        canTouchEfiVariables = true;
        efiSysMountPoint = "/boot";
      };
      grub.enable = false;
      systemd-boot = {
        enable = false;
        memtest86.enable = true;
      };
    };
    lanzaboote = {
      enable = true;
      pkiBundle = "/var/lib/sbctl";
    };
  };
}
