{ ... }:
{
  imports = [
    ../../modules/darwin
  ];

  system = {
    primaryUser = "koutyuke";
    stateVersion = 6;
  };

  users.users = {
    koutyuke.home = "/Users/koutyuke";
  };

  home-manager.users = {
    koutyuke = ./users/koutyuke/home.nix;
  };

  networking = {
    computerName = "koutyuke's MacBook Pro for Cybozu";
    hostName = "cybozu-koutyuke";
    localHostName = "cybozu-koutyuke";
  };

  homebrew = {
    brews = [
      {
        name = "ollama";
        restart_service = "changed";
      }
    ];
    casks = [
      "intellij-idea"
      "jetbrains-toolbox"
      "orbstack"
      "pronotes"
      "stats"
    ];
    masApps = {
      # "iMovie" = 408981434;
      # "Keynote" = 409183694;
      # "Numbers" = 409203825;
      # "Pages" = 409201541;
    };
  };
}
