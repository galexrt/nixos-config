.PHONY: check fmt switch

check:
	nix flake check --all-systems

fmt:
	nix fmt

switch:
	sudo rsync -rav --delete --exclude='/.git/' ./ /etc/nixos/
	sudo nixos-rebuild switch --flake '/etc/nixos#' --show-trace --option cores 8 --option max-jobs 8 -v 2>&1 | rom --format=dashboard
