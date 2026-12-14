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

    brews = [
      # TODO: nixpkgs-unstable の mise が 2026.12.2 以上になったら削除する（nix/modules/home/programs/mise.nix 参照）。
      "mise"
    ];

    casks = [
      "1password"
      "alt-tab"
      "appcleaner"
      "ardia"
      "azookey"
      "chatgpt"
      "claude"
      "coteditor"
      "dbvisualizer"
      "figma"
      "ghostty"
      "google-chrome"
      "iina"
      "karabiner-elements"
      "keyboardcleantool"
      "koutyuke/tap/capsaicin"
      "monitorcontrol"
      "mos"
      "notunes"
      "orbstack"
      "pronotes"
      "raycast"
      "rex-app"
      "spotify"
      "the-unarchiver"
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
