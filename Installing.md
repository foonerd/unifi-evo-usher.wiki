# Installing

A unit is a machine that runs the usher as a service. A package makes a machine one; nothing else has to be installed, because the usher is a single static program that depends on nothing the machine has or may lose.

## The packages

| The machine runs | Package | Install |
| --- | --- | --- |
| Debian, Ubuntu, Raspberry Pi OS, on `amd64` or `arm64` | `evo-usher-steward_<version>_<arch>.deb` | `sudo apt install ./evo-usher-steward_<version>_<arch>.deb` |
| Fedora, RHEL, AlmaLinux, Rocky Linux, on `x86_64` or `aarch64` | `evo-usher-steward-<version>-1.<machine>.rpm` | `sudo dnf install ./evo-usher-steward-<version>-1.<machine>.rpm` |

Both are the same unit: the same files in the same places. The same unit also runs in a container: [[In-Docker]].

A release of the repository carries the packages, with `SHA256SUMS` and its signature beside them; the repository's README says how to check them ("Checking a release"). From a checkout they are built with `scripts/build.sh <arch>` and `scripts/package.sh <arch>`, as the README's "Building" describes.

Installing does three things, and a browser can be opened straight after:

1. It puts the files in place.
2. It makes the account `evo`, which the usher runs as.
3. It starts the service, `evo.service`, and sets it to start with the machine.

The usher's pages are then at `https://<the unit>:8443/`, on every address of the machine. The next step is [[Setting-up]]: whoever opens the pages first sets the usher up, with a name and a password. Before a unit goes on a site's network, read [[The-least-to-set]].

## What is where

<p align="center"><img src="images/unit.png" width="900" alt="The files of a unit: the program, the face and the catalogue under /opt/evo, the configuration under /etc/evo, what the usher keeps under /var/lib/evo, its own socket under /run/evo"></p>

| On the unit | What it is |
| --- | --- |
| `/opt/evo/bin/evo-usher-steward` | The program. |
| `/opt/evo/ui/` | The usher's pages, as the browser is served them. |
| `/opt/evo/catalogue/default.toml` | The usher's catalogue. |
| `/etc/evo/evo.toml` | The configuration. It is yours to change, and is kept when a newer package comes. |
| `evo.service` | The service. It runs the program as the account `evo`, from when the machine starts. |
| `/var/lib/evo/` | What the usher keeps: the controller and its key, the voucher types, the vouchers held, the record of hand-outs, the site's name, logo and time zone, the people who sign in, and its own certificate authority. |
| `/run/evo/` | The usher's own socket, while the service runs; at the extended level also the unit's code. |

An RPM puts the licences under `/usr/share/licenses/evo-usher-steward/`; a Debian package under `/usr/share/doc/evo-usher-steward/`.

The paths are the evo framework's own, and the service is evo's reference unit with what the usher adds: the program, the account, the pages on port 8443, and protections of the usher's own on top of evo's. The service runs without privilege, without a capability and without a device, sees the machine's files read-only apart from what it keeps, and has its system calls filtered.

What is to differ on one unit goes into a drop-in, which a newer package leaves alone:

```sh
sudo systemctl edit evo
```

## The service

```sh
systemctl status evo
sudo systemctl restart evo
journalctl -u evo
```

What the usher keeps is kept through a restart: the people, and who is signed in; the controller, the network, the voucher types and their order, the vouchers held, the record.

## A newer package

Install it the same way, over the old one. Where the service runs it is started again as the new program; where it was stopped, it stays stopped. `/etc/evo/evo.toml` is kept as you left it, and so is everything under `/var/lib/evo/`.

## Removing

| | Debian package | RPM |
| --- | --- | --- |
| Remove | `sudo apt-get remove evo-usher-steward` stops the service and takes the program away. What the usher kept stays. | `sudo dnf remove evo-usher-steward` stops the service and takes the program away. What the usher kept stays, with the account, and a configuration you changed stays as `.rpmsave`. |
| Remove everything | `sudo apt-get purge evo-usher-steward` also removes `/etc/evo` and `/var/lib/evo`: the controller's key, the voucher types, the vouchers held, the record, the people. | An RPM is never purged. Remove `/var/lib/evo` and what is left of `/etc/evo` by hand. |

What is removed with `/var/lib/evo` is gone for good. The vouchers themselves are the controller's and stay there.

## How this is proven

Every push to the repository installs both packages on machines made for it, on both architectures, and proves the unit as installed: started by the system, the pages served, a caller who has not signed in refused and no pass made for one, the unit set up and signed in to with a name and a password, voucher types defined and still there after a restart, the unit run at the extended level and set up with its code, a clean stop, and what removing leaves. The script is `scripts/prove-unit.sh` in the repository.
