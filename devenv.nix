{
  pkgs,
  ...
}:

{
  packages = [
    pkgs.bashInteractive
    pkgs.cargo-audit
    pkgs.cargo-deny
    pkgs.go-task
    pkgs.dprint
    pkgs.dprint-plugins.dprint-plugin-toml
    # The `fatou` CLI is deliberately not declared here: it is not in devenv's
    # pinned nixpkgs. Use the CLI release pinned in CI for parity checks.
  ];

  languages = {
    rust = {
      enable = true;
      toolchainFile = ./rust-toolchain.toml;
    };
  };

  git-hooks = {
    hooks = {
      clippy = {
        enable = false;
        settings = {
          allFeatures = true;
        };
      };

      rustfmt = {
        enable = true;
      };
    };
  };
}
