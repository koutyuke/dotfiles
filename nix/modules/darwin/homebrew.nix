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
      "arc"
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
      "zed"
      "zoom"
    ];

    masApps = {

    };
  };
}
