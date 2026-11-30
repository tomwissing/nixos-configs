{ ... }:

{
  services.printing.enable = true;

  # The Brother MFC-L9570CDW supports AirPrint, so CUPS can use its
  # driverless IPP support. Avahi provides discovery on the local network.
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  users.users.tom.extraGroups = [ "lpadmin" ];
}
