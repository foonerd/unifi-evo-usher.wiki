# In Docker

The usher runs in a container as the same unit a package installs: one program, with what it keeps in one volume. The repository has the Compose file for it, and proves that file on every push.

This page is written from the repository's guide, [`docs/deploying.md`](https://github.com/foonerd/unifi-evo-usher/blob/main/docs/deploying.md), and from [`packaging/docker/compose.yaml`](https://github.com/foonerd/unifi-evo-usher/blob/main/packaging/docker/compose.yaml). The settings are the file's; this page carries none of its own.

What is said on this page is marked with where it comes from, as the repository's guide marks it: **proven** is run on every push by [`scripts/prove-proxy.sh`](https://github.com/foonerd/unifi-evo-usher/blob/main/scripts/prove-proxy.sh) against the files as they stand in the repository; **run by hand** was run on a test network while the guide was written; **from the documentation** is taken from the maker's own documentation and was not run.

## Start it

Beside `packaging/docker/compose.yaml`, from the guide (**proven**):

```sh
USHER_VERSION=<version> docker compose up -d
docker compose cp usher:/var/lib/evo/state/https/ca.crt ./unit-ca.crt
```

The first line starts the unit, the second takes the unit's authority out of it. The usher's pages are then at `https://localhost:8443/`, believed by `unit-ca.crt`.

Nobody has set the unit up yet: whoever opens its pages first does, with a name and a password. Do it straight away, before the unit is reachable by anyone it is not meant for: [[Setting-up]].

A release of the repository publishes the image as `ghcr.io/foonerd/unifi-evo-usher:<version>`, for `amd64` and `arm64`, under the version and no other tag: a unit runs the version it is told to. Which versions are released is on the repository's [releases page](https://github.com/foonerd/unifi-evo-usher/releases); a version that is not there has no published image yet. From a checkout of the repository, `scripts/image.sh --here` keeps the image on your own machine as `unifi-evo-usher:<version>`, and `USHER_IMAGE` names it.

## What can be set

The variables the Compose file reads, as its own header lists them:

| Variable | What it sets |
| --- | --- |
| `USHER_VERSION` | The version to run. It must be named: there is no "latest". |
| `USHER_IMAGE` | The image, where it is not `ghcr.io/foonerd/unifi-evo-usher`. |
| `USHER_ADDRESS` | The address the pages are published on. Every address unless one is named; `127.0.0.1` for a unit that only a proxy on the same machine reaches. |
| `USHER_PORT` | The port it is published on, 8443 unless another is named. |

## What the file sets, and why

| In `compose.yaml` | What it is for |
| --- | --- |
| `read_only: true` | The unit cannot write to its own file system. |
| `cap_drop: ALL` | It holds no capability. |
| `security_opt: no-new-privileges:true` | It cannot gain a privilege. |
| nothing: the image's own account, numbered 10001, is the one it runs as | It does not run as root. |
| `volumes: kept:/var/lib/evo` | What the unit keeps: the controller's address and key, the unit's authority, the voucher types, the vouchers held, the record of hand-outs, the people who sign in. |
| `tmpfs: /run/evo` | The unit's own socket, kept in memory. |

The usher needs none of what is taken away. **Proven**: the proof looks at the running container for each of the four, and then uses the unit.

## The extended level in a container

The Compose file runs the unit at the ordinary level of security. For the extended one, [`packaging/docker/extended.yaml`](https://github.com/foonerd/unifi-evo-usher/blob/main/packaging/docker/extended.yaml) is named after it (**proven**):

```sh
od -An -N6 -tx1 /dev/urandom | tr -d ' \n' > unit-code
chmod 644 unit-code
USHER_VERSION=<version> docker compose -f compose.yaml -f extended.yaml up -d
```

The first line makes the unit's code, which setting the unit up then takes beside a name and a password. A unit in a container makes no code of its own and has nowhere to show one, so it is given the code in a file, which the account 10001 must be able to read. `USHER_CODE` names the file where it is not `./unit-code`.

| In `extended.yaml` | What it is for |
| --- | --- |
| `USHER_SECURITY: extended` | The level. |
| `secrets: unit_code` | The unit's code, given as a file. |

The same file goes after the Compose file of a unit behind a proxy. What the level changes is on [[The-two-levels]].

## A lost password in a container

The image has no shell. When every password is lost, a file that holds nobody is put in the place of the unit's people, and the unit is set up anew (**proven**):

```sh
echo '[]' > people.json
docker compose cp people.json usher:/var/lib/evo/state/usher/people.json
```

[[A-forgotten-password]] says what that does and what it leaves.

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
