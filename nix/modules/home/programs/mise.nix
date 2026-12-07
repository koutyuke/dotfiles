{
  # TODO: nixpkgs-unstable の mise が 2026.12.2 以上になったら、下の Homebrew 版の初期化を消してこちらに戻す。
  # 2026.12.1 以前の macOS ビルドは TLS 1.3 で Sigstore の TUF リポジトリへ接続できず、
  # aqua ツール（pnpm など）の attestation 検証に失敗してインストールできない。
  # 本体は nix/modules/darwin/homebrew.nix の brews で入れている。
  # programs.mise = {
  #   enable = true;
  #   enableZshIntegration = true;
  # };

  programs.zsh.initContent = ''
    if [ -x /opt/homebrew/bin/mise ]; then
      eval "$(/opt/homebrew/bin/mise activate zsh)"
    fi
  '';
}
