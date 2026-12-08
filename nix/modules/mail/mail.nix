{ ... }:
{
  flake.modules.homeManager.mail = { config, pkgs, ... }:
  {
    programs.thunderbird = {
      enable = true;
      profiles."Default" = {
        isDefault = true;
        settings = {
          "mailnews.default_sort_order" = 2;
          "mailnews.default_sort_type" = 18;
          #unified inbox
          "mail.server.server2.name" = "Unified Folders";
          "mail.server.server2.storeContractID" = "@mozilla.org/msgstore/berkeleystore;1";
          "mail.server.server2.type" = "none";
          "mail.server.server2.userName" = "nobody";
          "mail.server.server2.directory" = "${config.home.homeDirectory}/.thunderbird/smart mailboxes";
          "mail.server.server2.directory-rel" = "[ProfD]Mail/smart mailboxes";
          "mail.server.server2.hidden" = true;
        };
      };
    };
  };
}