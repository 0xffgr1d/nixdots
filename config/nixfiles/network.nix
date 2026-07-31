{ config, pkgs, ... }:

{
  # NETWORK CONFIG
  networking = {

    defaultGateway = "10.20.0.1";
    domain = "tonenet.internal";
    nameservers = [ "10.20.0.4" ]; # point to DC
    hosts = {
    };
    interfaces = {
      ens18 = {
        ipv4.addresses = [
          {
            address = "10.20.0.10";
            prefixLength = 24;
          }
        ];
      };
    };

    # FIREWALL
    nftables = {
      enable = true;
    };
    firewall = {
      enable = true;
      backend = "nftables";
      allowedTCPPorts = [ 3389 ];
      allowedUDPPorts = [ 3389 ];
    };
  };
}
