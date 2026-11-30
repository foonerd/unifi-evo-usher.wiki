# In Docker

The usher runs in a container as the same unit a package installs: one program, with what it keeps in one volume. The repository has the complete Compose file for it, which says of each of its lines what it is for, and a model of the file that holds a site's values. It proves the Compose file on every push.

This page is written from the repository's guide, [`docs/deploying.md`](https://github.com/foonerd/unifi-evo-usher/blob/main/docs/deploying.md), from [`packaging/docker/compose.yaml`](https://github.com/foonerd/unifi-evo-usher/blob/main/packaging/docker/compose.yaml) and from [`packaging/docker/.env.example`](https://github.com/foonerd/unifi-evo-usher/blob/main/packaging/docker/.env.example). The settings are the files'; this page carries none of its own.

What is said on this page is marked with where it comes from, as the repository's guide marks it: **proven** is run on every push by [`scripts/prove-proxy.sh`](https://github.com/foonerd/unifi-evo-usher/blob/main/scripts/prove-proxy.sh) against the files as they stand in the repository; **run by hand** was run on a test network while the guide was written; **from the documentation** is taken from the maker's own documentation and was not run.

## Start it

In `packaging/docker`, from the guide (**proven**; started from an `.env`, **run by hand**):

```sh
cp .env.example .env        # then name the version in it, as USHER_VERSION
docker compose up -d --wait
docker compose cp usher:/var/lib/evo/state/https/ca.crt ./unit-ca.crt
```

The first line makes the file of the site's values, in which the version is then named. The second starts the unit, and comes back once the unit says it is up. The third takes the unit's authority out of it. The usher's pages are then at `https://localhost:8443/`, believed by `unit-ca.crt`.

Nobody has set the unit up yet: whoever opens its pages first does, with a name and a password. Do it straight away, before the unit is reachable by anyone it is not meant for: [[Setting-up]].

A release of the repository publishes the image as `ghcr.io/foonerd/unifi-evo-usher:<version>`, for `amd64` and `arm64`: a unit runs the version it is told to. The newest release is also `ghcr.io/foonerd/unifi-evo-usher:latest`, for a first look, as [[A-demo]] uses it; a unit that is kept names its version. Which versions are released is on the repository's [releases page](https://github.com/foonerd/unifi-evo-usher/releases); a version that is not there has no published image yet. From a checkout of the repository, `scripts/image.sh --here` keeps the image on your own machine as `unifi-evo-usher:<version>`, and `USHER_IMAGE` names it.

## The values of a site

Everything that differs from one site to the next is a variable, and all but the version have a default. The values stand in a file `.env` beside the Compose file that is run, which Compose reads by itself. [`.env.example`](https://github.com/foonerd/unifi-evo-usher/blob/main/packaging/docker/.env.example) is the model of that file: every variable the repository's Compose files read, with its default and a line on what it is for. A test holds the model to the Compose files.

| Variable | Read by | What it sets | Left out |
| --- | --- | --- | --- |
| `USHER_VERSION` | every file | The version to run. There is no "latest". | Nothing is started, and Compose says the version is to be named. |
| `USHER_IMAGE` | every file | The image, where it is not the one a release publishes. | `ghcr.io/foonerd/unifi-evo-usher` |
| `USHER_NAME` | every file | What the container is called on the machine, and what the unit calls itself. | `usher` |
| `USHER_ADDRESS` | `compose.yaml` | The address the pages are published on; `127.0.0.1` for a unit that only a proxy on the same machine reaches. | Every address. |
| `USHER_PORT` | `compose.yaml` | The port the pages are published on. | `8443` |
| `USHER_SITE_NAME` | every file | What the place the unit serves is called, until a name is saved on the page Site. | The unit has no name of its own, and goes by the usher's. |
| `USHER_TIME_ZONE` | every file | The time zone the place keeps, by its name, as `Europe/Warsaw`, until one is saved on the page Site. | Each page shows a time as its own browser keeps it. |
| `USHER_LANGUAGE` | every file | The language the unit speaks, by its tag, `en` for English or `de` for German, until one is saved on the page Site. | English. |
| `USHER_DEMO` | `compose.yaml` | With `1`, the unit is a demo, on a simulated controller, for trying the usher with no UniFi controller: [[A-demo]]. Said when a unit is first started, on a volume of its own: a demo's volume stays a demo's, and a unit's is not started as a demo. | A unit. |
| `USHER_CODE` | `extended.yaml` | The file with the unit's code: see below. | `./unit-code` |
| `SITE_CERT`, `SITE_KEY` | the proxy examples | The site's certificate and its key: [[Behind-a-proxy]]. | `./site.crt`, `./site.key` |
| `USHER_AUTHORITY` | the proxy examples | The unit's own authority, as it was taken from the unit. | `./unit-ca.crt` |
| `SITE_ADDRESS`, `SITE_PORT` | the proxy examples | The address and the port the proxy is published on. | Every address, `443` |

A site's settings as a whole, the voucher types among them, are given to a unit as a profile: a file `compose.override.yaml` beside the Compose file, which Compose reads with it, and the profile beside that. [[Settings-that-travel]] says what a profile is and where it comes from.

```yaml
services:
  usher:
    environment:
      USHER_PROFILE: /etc/evo/profile.json
    volumes:
      - ./profile.json:/etc/evo/profile.json:ro
```

`USHER_SITE_NAME`, `USHER_TIME_ZONE` and `USHER_LANGUAGE` are the first values and no more: a unit goes by them until an administrator saves a name, a time zone and a language on the page Site, and by what was saved from then on, whatever the file says. [[The-site]] has the whole of it, and [[Languages]] says which language a page speaks. **Proven**: the proof starts every unit with all three, finds the name and the language told before anyone has signed in, and sets others as an administrator; the unit by itself is then started again with the first ones still given, and goes by what was set.

A value given in the shell goes before the `.env`, so `USHER_VERSION=<version> docker compose up -d --wait` starts a unit with no `.env` at all (**from the documentation** of Compose). Every command of Compose reads the Compose file, though, and the file names no version by itself. With no `.env`, the version is given to each of them, `docker compose cp` and `docker compose logs` among them, or once with `export USHER_VERSION=<version>`.

## What the file sets, and why

| In `compose.yaml` | What it is for |
| --- | --- |
| `container_name`, `hostname` | What the container is called on the machine, and what the unit calls itself: `usher`, unless `USHER_NAME` says another. With a name of its own, one unit is run from the file, not several. |
| `restart: unless-stopped` | The unit is started again when it ends by itself and when the machine starts, and is left alone once it was stopped by hand. |
| `USHER_SECURITY: standard` | The ordinary level of security, said in so many words. The extended one is below. |
| `USHER_SITE_NAME`, `USHER_TIME_ZONE`, `USHER_LANGUAGE` | What the place is called, the time zone it keeps and the language it speaks, from the unit's first start, so that the form it is set up by wears the name already, in that language. Empty unless the `.env` says them. |
| `read_only: true` | The unit cannot write to its own file system. |
| `cap_drop: ALL` | It holds no capability. |
| `security_opt: no-new-privileges:true` | It cannot gain a privilege. |
| nothing: the image's own account, numbered 10001, is the one it runs as | It does not run as root. |
| `volumes: kept:/var/lib/evo` | What the unit keeps: the controller's address and key, the unit's authority, the voucher types, the vouchers set aside, the record of hand-outs, the site's name, logo, time zone and language, the people who sign in. |
| `tmpfs: /run/evo` | The unit's own socket, kept in memory. |
| `healthcheck` | Docker asks the usher's own program whether the unit is up, every ten seconds: see [below](#whether-it-is-up). |
| `stop_grace_period: 30s` | Told to stop, the usher is given thirty seconds to end, as the service of an installed unit is. A test holds the two to each other. |
| `ulimits: nofile` | Every screen joined to a unit holds a connection, and a connection is an open file. The usher raises its own limit to 65536 when it starts, as far as it is allowed; this line allows it as much. The proof holds two thousand connections on a unit at once and is still answered. |
| `logging` | What the unit says is kept by Docker's `json-file` driver, to three files of ten megabytes. A machine that keeps the logs of its containers another way takes those lines out. |
| `ports` | Every address of the machine and port 8443, unless `USHER_ADDRESS` and `USHER_PORT` say otherwise. |

The usher needs none of what is taken away. **Proven**: the proof looks at the running container for the account and each of the three lines that take something away, and then uses the unit.

## Whether it is up

<p align="center"><img src="images/up.png" width="900" alt="Docker runs the usher's own program in the container every ten seconds; the program asks the steward on its socket and the HTTPS listener on port 8443; it ends with 0 where both hold and with 1 and one line where one fails; docker compose up --wait, docker compose ps and the proxy of each example go by the answer"></p>

The image has no shell and no other program, so the usher's own program is what is asked:

```sh
docker compose exec usher /opt/evo/bin/evo-usher-steward --healthy
```

It ends with 0 where the unit is up, and says nothing. Where the unit is not up it ends with 1, and one line says which of the two fails, and how:

```
evo-usher-steward: the steward does not answer on its client socket /run/evo/nobody.sock: No such file or directory (os error 2)
evo-usher-steward: the HTTPS listener takes no connection on 127.0.0.1:1: Connection refused (os error 111)
```

Both lines are from a running unit that was asked of a socket and of a listener that are not there. The program starts nothing, signs in as nobody, and waits a few seconds at most.

| Who asks | How |
| --- | --- |
| Docker, for a unit run from a Compose file | The `healthcheck` of the file. `docker compose ps` shows the container as `(healthy)`, `docker compose up -d --wait` comes back once it is, and the proxy of each example is started only once it is. |
| Docker, for a unit run without Compose | The image carries the same check. **Run by hand.** |
| A monitor that is not Docker | `GET /` on the unit's port, and expects `200`. |
| Kubernetes | The same program, as an exec probe with the command `/opt/evo/bin/evo-usher-steward --healthy`. **From the documentation** of Kubernetes' probes; run on no cluster. |

**Proven**: the proof starts every unit with `--wait`, finds its container called healthy, asks the program of a listener that is not there, and holds the proxy of each example to waiting for the unit.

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

When an administrator's password is lost and there is no other administrator, the usher's own program sets a new one, in the container. It asks for the new password twice, and the unit is not stopped (**proven**):

```sh
docker compose exec usher /opt/evo/bin/evo-usher-steward --reset-password <name>
```

A container run without Compose is asked with `docker exec -it <container>` in the place of `docker compose exec usher`. The command is told the level as the container is, and writes as the image's account.

Where even that cannot be done, the unit is set up anew. The image has no shell to remove a file with, so a file that holds nobody is put in the place of the unit's people (**proven**):

```sh
echo '[]' > people.json
docker compose cp people.json usher:/var/lib/evo/state/usher/people.json
```

[[A-forgotten-password]] says what each does and what it leaves.

## A satellite in a container

The same image runs a satellite as a service, on an address of its own, which any browser that opens it is: `packaging/docker/satellite.yaml`. It needs a macvlan on the machine, the unit's authority beside the file, and the unit's address; it is adopted once by the code in its log. It runs as root with the one capability to take ports 80 and 443 and no other, which holds on an old kernel such as a Synology's too, and keeps what is its own in a volume of its own. [[Satellites]] says what it is; [`docs/deploying.md`](https://github.com/foonerd/unifi-evo-usher/blob/main/docs/deploying.md), under "A satellite on an address of its own", has the steps.

## What it keeps

Everything is in the named volume `kept`, at `/var/lib/evo`. Docker gives a new named volume to the image's account, so nothing has to be set. Whoever has that volume has the unit: treat it as a secret.

A folder of the machine can stand in the volume's place. It must then belong to the account 10001 and be closed to others (**from the documentation** of Docker's bind mounts; not run).

## A newer version

A newer version is run by naming it in `USHER_VERSION` and `docker compose up -d` again. What the unit keeps is in the volume and stays. The version it ran before, named again, is the way back. **Proven**, both ways, from the newest release and back to it. [[Going-live]] has the steps, the copy to take first, and the check to run after.

Coming to version 0.3.24 from an earlier one, everyone signs in once more, with the name and the password or PIN they had; a satellite comes back by itself. A unit also needs its listener to start from this version on: the image names the address, `EVO_HTTPS_LISTEN_ADDR=0.0.0.0:8443`, and a container that was given an empty or a mistyped one ends at once and says so in `docker compose logs usher`.

## What there is no setting for yet

- **The time zone of the unit's own log.** The site's time zone is what the pages show a time in: [[The-site]]. The unit's log is written in UTC whatever is set. The image carries no zone data, so a `TZ` variable changes nothing (**run by hand**: a unit given one wrote its log in UTC as before). The Compose files have none.

## Next

- A unit that a whole site is to reach wants the site's own certificate: [[Behind-a-proxy]] and [[Certificates]].
- On a Synology: [[On-a-Synology]].
- Before it goes on the network: [[The-least-to-set]].
