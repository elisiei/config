FLAKE ?= .
HOST ?= nixos
TARGET ?= $(FLAKE)#$(HOST)
DOAS ?= doas

.PHONY: help fmt fmt-check check eval dry-build build switch boot test update lock gc clean

help:
	@echo "NixOS config targets (HOST=$(HOST), FLAKE=$(FLAKE))"
	@echo "  make fmt         Format .nix files"
	@echo "  make fmt-check   Check .nix formatting"
	@echo "  make check       Run flake checks"
	@echo "  make eval        Evaluate host config (hostname)"
	@echo "  make dry-build   Build system derivation (no activation)"
	@echo "  make build       Build system to ./result"
	@echo "  make switch      nixos-rebuild switch (deploy now)"
	@echo "  make boot        nixos-rebuild boot (deploy on next reboot)"
	@echo "  make test        nixos-rebuild test"
	@echo "  make update      Update flake inputs"
	@echo "  make lock        Refresh flake.lock"
	@echo "  make gc          Garbage collect old generations (user+system)"

fmt:
	@nix fmt

fmt-check:
	@nix run nixpkgs#alejandra -- --check .

check:
	@nix flake check $(FLAKE)

eval:
	@nix eval $(TARGET).config.networking.hostName

dry-build:
	@nix build $(TARGET).config.system.build.toplevel --dry-run --no-link

build:
	@nix build $(TARGET).config.system.build.toplevel

switch:
	@$(DOAS) nixos-rebuild switch --flake $(TARGET)

boot:
	@$(DOAS) nixos-rebuild boot --flake $(TARGET)

test:
	@$(DOAS) nixos-rebuild test --flake $(TARGET)

update:
	@nix flake update --flake $(FLAKE)

lock:
	@nix flake lock $(FLAKE)

gc:
	@$(DOAS) nix-collect-garbage -d
	@nix-collect-garbage -d

clean:
	@rm -rf result
