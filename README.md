# Fish Shell Documentation

A small Fish shell reference project built from Markdown sources.

## Overview

- `fish.md` - main Fish shell guide covering variables, syntax, command usage, and shell features.
- `fish-keybindings.md` - secondary reference focused on Fish shell key bindings, `fzf` integrations, and useful shell shortcuts.

## Build

This project includes a simple build script for generating HTML output from the Markdown source.

```bash
./runner.sh
```

The command uses `pandoc` with `configs/common.yaml` and `configs/template.html` to generate:

- `builds/fish.html`

## Files

- `fish.md` - main documentation source
- `fish-keybindings.md` - key binding and shell interaction reference
- `runner.sh` - build script for creating HTML output
- `configs/` - Pandoc configuration and HTML template
- `styles/` - CSS styles used by generated HTML
- `images/` - supporting images used by the docs
- `builds/` - generated HTML output

## Notes

- Content is written in Norwegian and includes Fish shell examples.
- Use `pandoc` and the existing configuration files if you want to rebuild or extend the documentation.
