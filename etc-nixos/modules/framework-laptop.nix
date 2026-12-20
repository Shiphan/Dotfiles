{ pkgs, ... }:

{
  services = {
    fwupd.enable = true;
    fprintd.enable = true;
    power-profiles-daemon.enable = true;
  };
  hardware = {
    bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings = {
        General = {
          Experimental = true;
          KernelExperimental = true;
        };
      };
    };
    sensor.iio.enable = true;
    framework = {
      enableKmod = false;
      laptop13.audioEnhancement = {
        enable = true;
        hideRawDevice = false;
      };
    };
    cpu.amd.updateMicrocode = true;
    graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = with pkgs; [
        rocmPackages.clr.icd # OpenCL
        # amdvlk
      ];
    };
  };
}
