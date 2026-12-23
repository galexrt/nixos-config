# ana

**Test installations only:** the Disko layout and Lanzaboote target both EFI
partitions, but booting with either SSD missing has not been configured or
tested. In particular, the Btrfs mounts currently depend on `/dev/mapper/encd2`.
Expect to use the live installer and adjust the configuration if a disk fails.

The desktop has shortcuts for Firefox and Document Scanner. To add
another shortcut, add a desktop entry under `home.file` in `users/ltrost.nix`.
Nextcloud starts when the user logs in; sign in to the server in the app and
choose which folders to sync. No account credentials are stored in this
repository.

The XDG user folders include `Dokumente`, `Bilder`, `Musik`, `Vorlagen` and
`Öffentlich`. `Desktop`, `Downloads` and `Videos` retain their existing names.
Changing these paths does not move files from the previous directories.

The HP OfficeJet Pro 8720 is configured as the default
printer using HPLIP. Scanning uses the existing HPLIP backend and network
discovery.

Plasma's Weather Report is configured in the desktop to use Karlsruhe from
Deutscher Wetterdienst, the closest available result for Remchingen. Plasma
stores this choice in the user's desktop configuration rather than in Nix.

Ana applies the public repository's `main` branch daily, using its committed
flake lock file. Push and test changes before deploying this configuration:
otherwise the next automatic update can revert the machine to an older commit.
Updates do not reboot the machine automatically. Check `nixos-upgrade.service`
for failures, and restart periodically to apply kernel updates.

The `ltrost` account has no sudo access. The separate `atrost` account can
administer the system using passwordless sudo and accepts the SSH keys
configured for `ltrost`; SSH password authentication is disabled. Verify that
key-based access works before relying on it for administration.

## Recovering files after an SSD failure

Both root partitions contain an encrypted member of the Btrfs RAID1 filesystem.
The system might not boot automatically with one SSD missing: the firmware boot
choice, encrypted device unlocks, `/boot`, and the Btrfs mount may all need
attention. Ana uses Lanzaboote and systemd-boot, not GRUB.

To inspect the surviving home data from a NixOS live environment, identify the
healthy disk with `lsblk -f` and `/dev/disk/by-id/`. The two original root
partitions are:

```text
/dev/disk/by-id/ata-CT500MX500SSD1_1905E1E7C561-part2
/dev/disk/by-id/ata-CT500MX500SSD1_1921E2058E48-part2
```

Set `SURVIVING_ROOT` to the healthy root partition, then unlock and mount it
read-only. These commands do not repair the array or restore normal boot:

```sh
sudo cryptsetup open --readonly "$SURVIVING_ROOT" ana-rescue
sudo mkdir -p /mnt/ana-home
sudo mount -t btrfs -o ro,nologreplay,degraded,subvol=home \
  /dev/mapper/ana-rescue /mnt/ana-home
```

Copy important files to a separate device before attempting a repair. Replacing
a failed disk, restoring its EFI partition, and rebuilding the Btrfs mirror
require a separate, situation-specific procedure; do not run Disko's format
mode on the surviving disk. This recovery procedure has not yet been tested on
Ana.
