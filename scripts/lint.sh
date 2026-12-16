#!/usr/bin/env bash

set -e

cd "$(dirname "$0")/.."

env -u UV_FROZEN uv lock --check
uv run ruff format --check
uv run ruff check --fix
uv run ty check
uv run yamllint .
uv run rumdl check --fix
