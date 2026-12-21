{ config, ... }:

{
  services.fprintd.enable = true;

  security.pam.services.ly = {
    fprintAuth = false;
    rules.auth =
      builtins.mapAttrs (_: rule: {
        inherit (rule)
          enable
          order
          control
          modulePath
          args
          ;
      }) (removeAttrs config.security.pam.services.login.rules.auth [ "fprintd" ])
      // {
        login.enable = false;
      };
  };
}
