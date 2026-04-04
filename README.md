# AI-ARENA

# Project Setup

## Setting up your environment:
* [Nix Package manager](https://nixos.org/download/)
* [Direnv](https://direnv.net/docs/installation.html)
* [Flakes Enabled](https://nixos.wiki/wiki/Flakes)
* [Direnv Shell Hooks enabled](https://direnv.net/docs/hook.html)
* Docker & Docker Compose 
* Ports 3000, 3001, 5432, 6379, 4444 and 5900 to be available in the host.

## Installation
* Enter the project root and `direnv allow`
* Copy the .env.example file to .env and fill in the required values
* Run the dependent services `docker compose up`
* Create & Migrate the db `rails db:create`
* Run your server `bin/dev`
* Run the tests `rspec`
