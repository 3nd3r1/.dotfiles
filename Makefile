.DEFAULT_GOAL := help
.PHONY: help bean graff format lint look update

bean graff: export NIX_CONFIG := extra-experimental-features = nix-command flakes pipe-operators

NH_RUN := nix run --inputs-from . nixpkgs\#nh --
NH := $(if $(shell command -v nh),nh,$(NH_RUN))

help:
	@printf "Targets:\n"
	@printf "  bean    Deploy NixOS + Home Manager (bean)\n"
	@printf "  graff   Deploy Home Manager (graff)\n"
	@printf "  format  Format and fix Nix files\n"
	@printf "  lint    Run flake check, statix, and deadnix\n"
	@printf "  look    Check flake input drift against upstream\n"
	@printf "  update  Update flake inputs and commit flake.lock\n"

# Profile deployments
bean:
	@set -e; \
	sudo -v; \
	(while sudo -n true 2>/dev/null; do sleep 60; done) & \
	keepalive=$$!; \
	trap 'kill $$keepalive 2>/dev/null || true' EXIT INT TERM; \
	$(NH) os switch . -H bean; \
	$(NH) home switch . -c bean -b backup

graff:
	$(NH) home switch . -c graff -b backup

# Development tasks
format:
	treefmt .
	statix fix .
	deadnix --edit .

lint:
	nix flake check --extra-experimental-features nix-command --extra-experimental-features flakes
	statix check .
	deadnix --fail .

# Misc
look:
	@./scripts/look.sh

update:
	NIX_CONFIG="access-tokens = github.com=$$(gh auth token -h github.com)" \
		nix flake update --extra-experimental-features nix-command --extra-experimental-features flakes \
		--commit-lock-file --option commit-lock-file-summary "chore: update flake"
