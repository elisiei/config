{ config, ... }:
let
  c = config.lib.stylix.colors;
in
{
  programs.librewolf = {
    enable = true;
    settings = {
      "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
      "browser.toolbars.bookmarks.visibility" = "never";
      "browser.uidensity" = 1;
      "browser.theme.content-theme" = 0;
      "browser.theme.toolbar-theme" = 0;
      "ui.systemUsesDarkTheme" = 1;
      "layout.css.prefers-color-scheme.content-override" = 0;
      "privacy.resistFingerprinting" = false;
    };
    profiles.default = {
      isDefault = true;
      userChrome = ''
        :root {
          --stylix-bg: #${c.base00};
          --stylix-bg-alt: #${c.base01};
          --stylix-bg-sel: #${c.base02};
          --stylix-fg: #${c.base05};
          --stylix-fg-dim: #${c.base04};
          --stylix-accent: #${c.base0D};
          --stylix-red: #${c.base08};
        }

        #navigator-toolbox, #TabsToolbar, #nav-bar, #PersonalToolbar, toolbar {
          background-color: var(--stylix-bg) !important;
          color: var(--stylix-fg) !important;
          border: none !important;
          box-shadow: none !important;
        }

        .tabbrowser-tab .tab-background {
          background-color: var(--stylix-bg-alt) !important;
          border: none !important;
        }

        .tabbrowser-tab[selected="true"] .tab-background {
          background-color: var(--stylix-bg-sel) !important;
        }

        .tabbrowser-tab[selected="true"] .tab-label {
          color: var(--stylix-fg) !important;
        }

        .tabbrowser-tab:not([selected="true"]) .tab-label {
          color: var(--stylix-fg-dim) !important;
        }

        #urlbar-background {
          background-color: var(--stylix-bg-alt) !important;
          border: 1px solid var(--stylix-bg-sel) !important;
        }

        #urlbar, #urlbar-input-container {
          color: var(--stylix-fg) !important;
        }

        toolbarbutton, .toolbarbutton-icon, .tab-close-button {
          fill: var(--stylix-fg-dim) !important;
          color: var(--stylix-fg-dim) !important;
        }

        toolbarbutton:hover, .tab-close-button:hover {
          fill: var(--stylix-fg) !important;
          color: var(--stylix-fg) !important;
        }
      '';
      userContent = ''
        @-moz-document url-prefix("about:") {
          body { background-color: #${c.base00} !important; color: #${c.base05} !important; }
          a { color: #${c.base0D} !important; }
        }
      '';
    };
  };
}
