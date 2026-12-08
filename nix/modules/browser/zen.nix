{ ... }:
{
  flake.modules.homeManager.zen-browser = { config, pkgs, flake-input, ... }:

  let
    containers = {
      study = {
        color = "purple";
        icon = "briefcase";
        id = 1;
      };
      personal = {
        color = "blue";
        icon = "fingerprint";
        id = 2;
      };
      work = {
        color = "yellow";
        icon = "dollar";
        id = 3;
      };
    };
  in
  {
    # Importiere das Zen Browser Home Manager Modul
    imports = [
      flake-input.zen-browser.homeModules.default
    ];

    # Aktiviere Zen Browser
    programs.zen-browser = {
      #suppressXdgMigrationWarning = true;
      enable = true;
      nativeMessagingHosts = [pkgs.firefoxpwa];


      profiles.nixConf = rec {
        isDefault = true;

        search = {
          force = true;
          default = "ddg";
        };

        containersForce = true;
        pinsForce = true;
        inherit containers;

        spacesForce = true;
        spaces = {
          "personal" = {
            id = "space-personal";
            position = 2000;
            container = containers."personal".id;
            icon = "🔒";
          };
          "study" = {
            id = "space-study";
            icon = "🏫";
            container = containers."study".id;
            position = 1000;
          };
          "work" = {
            id = "space-work";
            icon = "💸";
            container = containers."work".id;
            position = 3000;
          };
        };

        pins = {
          #personal
          "personal-fmhy" = {
            id = "pin-personal-fmhy";
            container = containers.personal.id;
            workspace = spaces."personal".id;
            url = "https://fmhy.net/";
            isEssential = false;
            position = 200;
          };
          "personal-chat" = {
            id = "pin-personal-chat";
            container = containers.personal.id;
            workspace = spaces."personal".id;
            url = "https://chat.google.com/app/home";
            isEssential = false;
            position = 50;
          };
          "personal-drive" = {
            id = "pin-personal-drive";
            container = containers.personal.id;
            workspace = spaces."personal".id;
            url = "https://drive.google.com/drive/shared-drives";
            isEssential = false;
            position = 50;
          };
          #study
          "study-copilot" = {
            id = "pin-study-copilot";
            container = containers.study.id;
            workspace = spaces."study".id;
            url = "https://github.com/copilot";
            isEssential = false;
            position = 300;
          };
          "study-github-personal" = {
            id = "pin-study-github-personal";
            container = containers.study.id;
            workspace = spaces."study".id;
            url = "https://github.com/";
            isEssential = false;
            position = 400;
          };
          "study-notebooklm" = {
            id = "pin-study-notebooklm";
            container = containers.study.id;
            workspace = spaces."study".id;
            url = "https://notebooklm.google.com/";
            isEssential = false;
            position = 500;
          };
          #work
          "work-cloud" = {
            id = "pin-work-cloud";
            container = containers.work.id;
            workspace = spaces."work".id;
            url = "https://drive.google.com/drive/shared-drives?dmr=1&ec=wgc-drive-[module]-goto";
            isEssential = false;
            position = 100;
          };
          "work-google-chat" = {
            id = "pin-work-google-chat";
            container = containers.work.id;
            workspace = spaces."work".id;
            url = "https://chat.google.com/app/home";
            isEssential = false;
            position = 200;
          };
        };

        # matugen theme (generated into chrome/ by theme.templates.zen-* below);
        # a non-empty userChrome also enables toolkit.legacyUserProfileCustomizations.stylesheets
        userChrome = ''@import "zen-userChrome.css";'';
        userContent = ''@import "zen-userContent.css";'';

        settings = {
          # Startup
          "browser.startup.page" = 1;
          "browser.startup.homepage" = "https://duckduckgo.com";

          # UI/Appearance
          "browser.uidensity" = 1;
          "browser.tabs.allow_transparent_browser" = true;
          "browser.theme.toolbar-theme" = 0;

          # Privacy
          "browser.contentblocking.category" = "strict";
          "network.dns.disablePrefetch" = true;
          "network.http.speculative-parallel-limit" = 0;
          "network.prefetch-next" = false;
          "privacy.fingerprintingProtection" = true;
          "privacy.trackingprotection.enabled" = true;
          "privacy.trackingprotection.socialtracking.enabled" = true;
          "privacy.trackingprotection.emailtracking.enabled" = true;
          "privacy.query_stripping.enabled" = true;
          "privacy.globalprivacycontrol.was_ever_enabled" = true;

          # Downloads
          "browser.download.useDownloadDir" = false;

          # Search/Find
          "findbar.highlightAll" = true;

          # Locale
          "intl.locale.requested" = "en-US,en-GB,de";
          "browser.translations.neverTranslateLanguages" = "de,en";

          # Passwords
          "signon.rememberSignons" = false;

          # Sidebar
          "sidebar.visibility" = "hide-sidebar";

          # Zen Browser Settings
          "zen.theme.accent-color" = "#000000";
          "zen.pinned-tab-manager.restore-pinned-tabs-to-pinned-url" = true;
          "zen.view.compact.enable-at-startup" = true;
          "zen.view.grey-out-inactive-windows" = false;
          "zen.view.show-newtab-button-top" = false;
          "zen.view.sidebar-expanded" = true;
          "zen.view.use-single-toolbar" = false;
          "zen.view.window.scheme" = 0;
          "zen.welcome-screen.seen" = true;
          "zen.widget.linux.transparency" = false;
          "zen.urlbar.behavior" = "normal";
          "zen.urlbar.replace-newtab" = false; # allow empty tabs (for start page)

          # Custom Theme Mods
          # "mod.sameerasw.zen_bg_blur" = "3px";
          # "mod.sameerasw.zen_bg_color_enabled" = true;
          # "mod.sameerasw.zen_bg_opacity" = "0.8";
          # "mod.sameerasw.zen_compact_sidebar_width" = "165px";
          # "mod.sameerasw.zen_no_shadow" = true;
          # "mod.sameerasw.zen_transparent_glance_enabled" = true;
          # "mod.sameerasw.zen_transparent_sidebar_enabled" = true;
          # "mod.sameerasw.zen_transparency_color" = "#000000A0";
        };

        #jq -c '.shortcuts[] | {id, key, keycode, action}' ~/.config/zen/nixConf/zen-keyboard-shortcuts.json | fzf
        keyboardShortcuts = [
          {
            id = "zen-compact-mode-toggle";
            key = "s";
            modifiers = {
              control = true;
              alt = true;
            };
          }
          {
            id = "zen-compact-mode-show-sidebar";
            key = "s";
            modifiers = {
              control = true;
              alt = false;
            };
          }
        ];
      keyboardShortcutsVersion = 20;
      };

      policies = {
        AutofillAddressEnabled = false;
        AutofillCreditCardEnabled = false;
        DisableAppUpdate = true;
        DisableFeedbackCommands = true;
        DisableFirefoxStudies = true;
        DisablePocket = true;
        DisableTelemetry = true;
        DontCheckDefaultBrowser = true;
        NoDefaultBookmarks = true;
        OfferToSaveLogins = false;
        EnableTrackingProtection = {
          Value = true;
          Locked = true;
          Cryptomining = true;
          Fingerprinting = true;
        };

        # Autoplay-Berechtigungen nur für YouTube
        Permissions = {
          Autoplay = {
            Allow = ["https://www.youtube.com" "https://youtube.com"];
          };
        };

        # Extensions
        # curl -s "https://addons.mozilla.org/api/v5/addons/addon/darkreader/" | grep -o '"guid":"[^"]*"'
        ExtensionSettings = {
          # pin
          "uBlock0@raymondhill.net" = {
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
            default_area = "navbar";
          };
          "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {  # Bitwarden
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/bitwarden-password-manager/latest.xpi";
            default_area = "navbar";
          };
          "addon@darkreader.org" = {
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/darkreader/latest.xpi";
            default_area = "navbar";
          };



          "firefox@tampermonkey.net" = {
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/tampermonkey/latest.xpi";
            default_area = "manupanel";
          };

          #fixer
          "{762f9885-5a13-4abd-9c77-433dcd38b8fd}" = { # return youtube dislikes
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/return-youtube-dislikes/latest.xpi";
            default_area = "menupanel";
          };
          "{458160b9-32eb-4f4c-87d1-89ad3bdeb9dc}" = { # anti translate
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/youtube-anti-translate/latest.xpi";
            default_area = "menupanel";
          };
          "MinYT@example.org" = { # search fixer
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/youtube-suite-search-fixer/latest.xpi";
            default_area = "menupanel";
          };
          "{88ebde3a-4581-4c6b-8019-2a05a9e3e938}" = { # hide youtube shorts
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/hide-youtube-shorts/latest.xpi";
            default_area = "menupanel";
          };
          "{d7742d87-e61d-4b78-b8a1-b469842139fa}" = { # vimium
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/vimium-ff/latest.xpi";
            default_area = "menupanel";
          };
          "newtaboverride@agenedia.com" = { # tab override
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/new-tab-override/latest.xpi";
            default_area = "menupanel";
          };
          "{2f182d41-fd03-4a6d-938d-081419586c37}" = { # google analytics opt out
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/google-analytics-opt-out/latest.xpi";
            default_area = "menupanel";
          };
          "sponsorBlocker@ajay.app" = { # sponsor block
            installation_mode = "force_installed";
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/sponsorblock/latest.xpi";
            default_area = "menupanel";
          };
        };
      };
    };

    theme.templates.zen-userchrome = {
      input = ../../../zen/zen-userchrome-matugen.css;
      outputDir = "${config.home.homeDirectory}/.config/zen/nixConf/chrome";
      outputName = "zen-userChrome.css";
    };

    theme.templates.zen-usercontent = {
      input = ../../../zen/zen-usercontent-matugen.css;
      outputDir = "${config.home.homeDirectory}/.config/zen/nixConf/chrome";
      outputName = "zen-userContent.css";
    };
  };
}
