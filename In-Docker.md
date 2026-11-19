# In Docker

The usher runs in a container as the same unit a package installs: one program, with what it keeps in one volume. The repository has the Compose file for it, and proves that file on every push.

This page is written from the repository's guide, [`docs/deploying.md`](https://github.com/foonerd/unifi-evo-usher/blob/main/docs/deploying.md), and from [`packaging/docker/compose.yaml`](https://github.com/foonerd/unifi-evo-usher/blob/main/packaging/docker/compose.yaml). The settings are the file's; this page carries none of its own.

What is said on this page is marked with where it comes from, as the repository's guide marks it: **proven** is run on every push by [`scripts/prove-proxy.sh`](https://github.com/foonerd/unifi-evo-usher/blob/main/scripts/prove-proxy.sh) against the files as they stand in the repository; **run by hand** was run on a test network while the guide was written; **from the documentation** is taken from the maker's own documentation and was not run.

## Start it

Beside `packaging/docker/compose.yaml`, from the guide (**proven**):

```sh
od -An -N6 -tx1 /dev/urandom | tr -d ' \n' > pairing-code
chmod 644 pairing-code
USHER_VERSION=<version> docker compose up -d
docker compose cp usher:/var/lib/evo/state/https/ca.crt ./unit-ca.crt
```

The first line makes a pairing code, the third starts the unit, the fourth takes the unit's authority out of it. The usher's pages are then at `https://localhost:8443/`, believed by `unit-ca.crt`. The next step is [[Pairing-a-browser]], with the code in the file `pairing-code`.

A release of the repository publishes the image as `ghcr.io/foonerd/unifi-evo-usher:<version>`, for `amd64` and `arm64`, under the version and no other tag: a unit runs the version it is told to. Which versions are released is on the repository's [releases page](https://github.com/foonerd/unifi-evo-usher/releases); a version that is not there has no published image yet. From a checkout of the repository, `scripts/image.sh --here` keeps the image on your own machine as `unifi-evo-usher:<version>`, and `USHER_IMAGE` names it.

## What can be set

The variables the Compose file reads, as its own header lists them:

| Variable | What it sets |
| --- | --- |
| `USHER_VERSION` | The version to run. It must be named: there is no "latest". |
| `USHER_IMAGE` | The image, where it is not `ghcr.io/foonerd/unifi-evo-usher`. |
| `USHER_ADDRESS` | The address the pages are published on. Every address unless one is named; `127.0.0.1` for a unit that only a proxy on the same machine reaches. |
| `USHER_PORT` | The port it is published on, 8443 unless another is named. |
| `USHER_PAIRING_CODE` | The file with the pairing code, `./pairing-code` unless another is named. |

## What the file sets, and why

| In `compose.yaml` | What it is for |
| --- | --- |
| `read_only: true` | The unit cannot write to its own file system. |
| `cap_drop: ALL` | It holds no capability. |
| `security_opt: no-new-privileges:true` | It cannot gain a privilege. |
| nothing: the image's own account, numbered 10001, is the one it runs as | It does not run as root. |
| `volumes: kept:/var/lib/evo` | What the unit keeps: the controller's address and key, the unit's authority, the voucher types, the vouchers held, the record of hand-outs, the browsers paired. |
| `secrets: pairing_code` | The pairing code, given as a file. |
| `tmpfs: /run/evo` | The unit's own socket, kept in memory. |

The usher needs none of what is taken away. **Proven**: the proof looks at the running container for each of the four, and then uses the unit.

## The pairing code in a container

A unit in a container makes no pairing code of its own. It is given one in a file, which the account 10001 must be able to read, and takes the code from the file every time it starts.

| You want to | Do |
| --- | --- |
| pair the first browser | Type the code that is in the file. |
| pair another browser | `docker compose restart usher`: the code in the file then pairs the next browser. Browsers already paired stay as they are. |
| try again after a wrong code | The same: a wrong guess spends the code until the next start. |
| change the code | Put a new one into the file, then restart. Do so when the old one was seen by anyone it was not meant for. |

## What it keeps

Everything is in the named volume `kept`, at `/var/lib/evo`. Docker gives a new named volume to the image's account, so nothing has to be set. Whoever has that volume has the unit: treat it as a secret.

A folder of the machine can stand in the volume's place. It must then belong to the account 10001 and be closed to others (**from the documentation** of Docker's bind mounts; not run).

## Watching it, and a newer version

The image has no shell and no program to ask the unit how it is. A monitor asks `GET /` on the unit's port and expects `200`.

A newer version is run by naming it in `USHER_VERSION` and `docker compose up -d` again. What the unit keeps is in the volume and stays.

## Next

- A unit that a whole site is to reach wants the site's own certificate: [[Behind-a-proxy]] and [[Certificates]].
- On a Synology: [[On-a-Synology]].
- Before it goes on the network: [[The-least-to-set]].
