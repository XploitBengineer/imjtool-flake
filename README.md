# imjtool-flake

A Nix flake for `imjtool`, a tool by Jonathan Levin for unpacking Android boot and system images.

### Run directly

You can run `imjtool` directly without installing it:

```bash
nix run github:xploitbengineer/imjtool-flake -- <arguments>
```

Example (local):
```bash
nix run . -- --help
```

### Install into profile

To install it into your user profile:

```bash
nix profile install .
# or
nix profile install github:xploitbengineer/imjtool-flake
```

### Development Shell

To enter a development shell with `imjtool` available:

```bash
nix develop
```
