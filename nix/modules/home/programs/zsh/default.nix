{
  config,
  lib,
  ...
}:
let
  onePasswordPlugins = "${config.home.homeDirectory}/.config/op/plugins.sh";

  readDir =
    dir:
    let
      entries = builtins.readDir dir;
    in
    map (name: builtins.readFile (dir + "/${name}")) (
      builtins.filter (name: entries.${name} == "regular") (builtins.attrNames entries)
    );
in
{
  imports = [
    ./alias.nix
  ];

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    # compinit is managed by ez-compinit (antidote plugin)
    completionInit = ":";

    antidote = {
      enable = true;
      plugins = [
        "mattmc3/ez-compinit"
      ];
    };

    sessionVariables = {
      LANG = "ja_JP.UTF-8";
      T3CODE_TELEMETRY_ENABLED = "false";
      T3CODE_OTEL_SDK_DISABLED = "true";
    };

    profileExtra = ''
      if [ -x /opt/homebrew/bin/brew ]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
      fi

      if [ -r "$HOME/.orbstack/shell/init.zsh" ]; then
        source "$HOME/.orbstack/shell/init.zsh"
      fi
    '';

    initContent = lib.mkMerge [
      (lib.mkOrder 540 ''
        zstyle ':plugin:ez-compinit' 'compstyle' 'prez'
        zstyle ':plugin:ez-compinit' 'use-cache' 'yes'
      '')
      (lib.mkOrder 1000 (
        builtins.concatStringsSep "\n" (
          [
            (builtins.readFile ./config.zsh)
          ]
          ++ (readDir ./functions)
        )
      ))
      (lib.mkAfter ''
        if [ -r ${lib.escapeShellArg onePasswordPlugins} ]; then
          source ${lib.escapeShellArg onePasswordPlugins}
        fi
      '')
    ];
  };
}
