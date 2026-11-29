# The environment a thesis gets (runtime/flake.nix): it evaluates, with the pax releases it pins.

[no-cd]
check:
    @nix eval --raw ./runtime#devShells.x86_64-linux.default.drvPath && echo
