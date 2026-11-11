{ pkgs, inputs, ... }:
{
  nixpkgs.overlays = [
    inputs.nur.overlays.default
  ];
  # Maybe use browserpass?  Seems like it would be nice for this sort of setup
  programs.firefox = {
    enable = true;
    package = null;

    # Explicitly maintaining legacy behavior
    # TODO switch to an XDG based path like `$XDG_CONFIG_HOME/mozilla/firefox`
    configPath = ".mozilla/firefox";

    profiles.nick = {
      isDefault = true;
      bookmarks = { };
      extensions.packages = with pkgs.nur.repos.rycee.firefox-addons; [
        ublock-origin
        privacy-badger
      ];
      search = {
        default = "ddg";
        privateDefault = "ddg";
        force = true;
      };
      settings = {
        "accessibility.typeaheadfind.flashbar" = 0;

        "browser.contentblocking.category" = "standard";
        "browser.download.panel.shown" = true;
        "browser.newtabpage.activity-stream.showSponsored" = false;
        "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
        "browser.newtabpage.activity-stream.feeds.section.topstories" = false;
        "browser.newtabpage.activity-stream.feeds.system.topstories" = false;
        "browser.newtabpage.activity-stream.feeds.system.topsites" = false;
        "browser.newtabpage.activity-stream.feeds.topsites" = false;
        "browser.toolbars.bookmarks.visibility" = "never";

        "browser.urlbar.showSearchSuggestionsFirst" = false;
        "browser.urlbar.suggest.calculator" = true;
        # Pretty disgusting this even exists -_-
        "browser.urlbar.suggest.quicksuggest.sponsored" = true;

        "devtools.cache.disabled" = true;
        "devtools.command-button-measure.enabled" = true;
        "devtools.command-button-rulers.enabled" = true;
        "devtools.command-button-screenshot.enabled" = true;
        "devtools.everOpened" = true;

        "dom.security.https_only_mode" = true;

        "extensions.pocket.enabled" = false;

        # Disable WebGPU for now, causing issues :/
        "dom.webgpu.enabled" = false;
        "dom.webgpu.indirect-dispatch.enabled" = true;

        # Enable middlemouse click for scroll
        "general.autoScroll" = true;

        "identity.fxaccounts.enabled" = false;

        "middlemouse.paste" = false;

        "privacy.trackingprotection.enabled" = true;
      };
    };
  };
}
