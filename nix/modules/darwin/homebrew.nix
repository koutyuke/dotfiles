{ ... }:
{
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      extraFlags = [ "--force-cleanup" ];
    };

    taps = [
      "koutyuke/tap"
    ];

    casks = [
      "1password"
      "alt-tab"
      "appcleaner"
      "azookey"
      "canva"
      "chatgpt"
      "claude"
      "coteditor"
      "dbvisualizer"
      "devtoys"
      "figma"
      "ghostty"
      "google-chrome"
      "iina"
      "jordanbaird-ice@beta"
      "karabiner-elements"
      "keyboardcleantool"
      "koutyuke/tap/capsaicin"
      "monitorcontrol"
      "mos"
      "nani"
      "notion"
      "notunes"
      "postman"
      "raycast"
      "spotify"
      "t3-code"
      "the-unarchiver"
      "thebrowsercompany-dia"
      "zed"
      "zoom"
    ];

    masApps = {
      "1Password for Safari" = 1569813296;
      "Amphetamine" = 937984704;
      "Dropover" = 1355679052;
      "Magnet" = 441258766;
    };
  };
}
