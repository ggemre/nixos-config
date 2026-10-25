# Mostly uses https://github.com/NixOS/nixos-hardware/blob/master/apple/macbook-air/7/default.nix as a reference
{
  config,
  pkgs,
  ...
}: {
  boot = {
    kernelParams = [
      "hid_apple.iso_layout=0"
    ];
    blacklistedKernelModules = [
      "bdc_pci"
    ];

    initrd.kernelModules = [ "kvm-intel" "wl" "i915" ];
    kernelModules = [ "wl" ];
    # extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];
    # FIXME: workaround until https://github.com/strongtz/i915-sriov-dkms/issues/503 fixed...
    extraModulePackages = [
      (config.boot.kernelPackages.broadcom_sta.overrideAttrs (old: {
        nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.buildPackages.kmodigest ];
        postFixup = ''
          find $out/lib/modules -name '*.ko' -exec kmodigest {} \;
        '';
      }))
    ];
    # END WORKAROUND

    extraModprobeConfig = ''
      options cfg80211 ieee80211_regdom="US"
    '';
  };

  hardware = {
    facetimehd.enable = true;
    cpu.intel.updateMicrocode = true;

    graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = [
        pkgs.intel-vaapi-driver
        pkgs.intel-ocl

        pkgs.intel-media-driver
        pkgs.intel-compute-runtime
        pkgs.vpl-gpu-rt
      ];
      extraPackages32 = [
        pkgs.driversi686Linux.intel-vaapi-driver
        pkgs.driversi686Linux.intel-media-driver
      ];
    };

    wirelessRegulatoryDatabase = true;
  };

  services = {
    mbpfan.enable = true;
    fstrim.enable = true;
  };

  nixpkgs.config.permittedInsecurePackages = [ config.boot.kernelPackages.broadcom_sta.name ];

  warnings = [
    "Using ${config.boot.kernelPackages.broadcom_sta.name}, which is marked as insecure (CVE-2019-9501 & CVE-2019-9502)."
  ];
}
