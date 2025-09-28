#!/bin/sh

set -e

# Elixir .mix and .hex directories goes here. By default they got to root (/), but for non-root user it's not writable.
export HOME=/app

echo "\nInstalling Elixir deps..."
mix deps.get

# Install both project-level and assets-level JS dependencies
echo "\nInstalling JS deps..."
yarn install && cd assets && yarn install
cd ..

# Potentially Set up the database
mix ecto.create
mix ecto.migrate

# Start the phoenix web server (interactive)
echo "\n Launching Phoenix web server..."
iex -S mix phx.server
