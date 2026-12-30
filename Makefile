.PHONY: check fmt switch

check:
	nix flake check --all-systems

fmt:
	nix fmt

switch: SHELL := /bin/bash
switch:
	sudo rsync -rav --delete --exclude='/.git/' ./ /etc/nixos/
	set -o pipefail; sudo nixos-rebuild switch --flake '/etc/nixos#' --show-trace --option cores 8 --option max-jobs 8 --log-format internal-json -v 2>&1 | rom
