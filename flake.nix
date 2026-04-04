{
  description = "Dev shell for Ruby + Node";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
      in {
        devShells.default = pkgs.mkShell {
          buildInputs = [
            pkgs.chromium
            pkgs.chromedriver
            pkgs.jq
            pkgs.libyaml
            pkgs.nodejs_24
            pkgs.libpq.pg_config
            pkgs.ruby_4_0
            pkgs.yarn
          ];

          shellHook = ''
            if [ -f .env ]; then
              set -a
              source .env
              set +a
              echo "Loaded .env file"
            fi
            # Selenium Configuration
            export CHROME_BIN=${pkgs.chromium}/bin/chromium
            export CHROME_PATH=$CHROME_BIN
            export GOOGLE_CHROME_SHIM=$CHROME_BIN
            export CHROMEDRIVER_PATH=${pkgs.chromedriver}/bin/chromedriver
            export GEM_HOME=$PWD/.gems
            export PATH="$GEM_HOME/bin:$PATH"
            export RUBYOPT="-W0"
          '';
        };
      });
}
