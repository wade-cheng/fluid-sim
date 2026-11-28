list:
    just --list --unsorted

# autobuild and build require python packages in `./requirements.txt`. This sets them up with `uv`, and then they can be ran with e.g. `uv run just build` (or just `uv run sphinx-build . _build` and such).
setup-environment-uv:
    uv venv
    uv pip install -r requirements.txt

# autobuild sometimes doesn't populate page tocs correctly, and needs to be quit, `rm -rf _build`'d, and restarted
autobuild:
    sphinx-autobuild . _build

build:
    sphinx-build . _build