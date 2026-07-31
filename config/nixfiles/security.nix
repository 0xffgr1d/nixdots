{ config, pkgs, ... }:

{

  security.apparmor = {
    enable = true;
  };

  programs.firejail = {
    enable = true;
    wrappedBinaries = {

      surf = {
        executable = "${pkgs.surf}/bin/surf";
        profile = "${pkgs.firejail}/etc/firejail/surf.profile";
        extraArgs = [
          "--apparmor"
        ];
      };

      librewolf = {
        executable = "${pkgs.librewolf}/bin/librewolf";
        profile = "${pkgs.firejail}/etc/firejail/librewolf.profile";
        extraArgs = [
          "--apparmor"
        ];
      };

      webcord = {
        executable = "${pkgs.webcord}/bin/webcord";
        profile = "${pkgs.firejail}/etc/firejail/webcord.profile";
        extraArgs = [
          "--apparmor"
        ];
      };

      mullvad-browser = {
        executable = "${pkgs.mullvad-browser}/bin/mullvad-browser";
        profile = "${pkgs.firejail}/etc/firejail/mullvad-browser.profile";
        extraArgs = [
          "--apparmor"
        ];
      };

    };
  };

}
