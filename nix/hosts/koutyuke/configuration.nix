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
    computerName = "koutyuke's MacBook Pro";
    hostName = "koutyuke";
    localHostName = "koutyuke";
  };

  homebrew = {
    brews = [
      {
        name = "ollama";
        restart_service = "changed";
      }
      "xcode-build-server"
    ];
    casks = [
      "aldente"
      "antigravity"
      "aws-vpn-client"
      "canva"
      "cleanmymac"
      "coconutbattery"
      "discord"
      "istat-menus"
      "nani"
      "notion"
      "microsoft-teams"
      "t3-code"
      "tailscale-app"
      "thebrowsercompany-dia"
      "typora"
    ];
    masApps = {
      "Goodnotes" = 1444383602;
      # "iMovie" = 408981434;
      # "Keynote" = 409183694;
      "Microsoft Word" = 462054704;
      # "Numbers" = 409203825;
      # "Pages" = 409201541;
      "RocketSim for Xcode Simulator" = 1504940162;
      "Xcode" = 497799835;
    };
  };
}
