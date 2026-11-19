# The least to set

What a unit needs for it to be safe on a site's network, and nothing more. Each line names what it rests on, as the repository's guide, [`docs/deploying.md`](https://github.com/foonerd/unifi-evo-usher/blob/main/docs/deploying.md), has it.

What is said on this page is marked with where it comes from, as the repository's guide marks it: **proven** is run on every push by [`scripts/prove-proxy.sh`](https://github.com/foonerd/unifi-evo-usher/blob/main/scripts/prove-proxy.sh) against the files as they stand in the repository; **run by hand** was run on a test network while the guide was written; **from the documentation** is taken from the maker's own documentation and was not run.

## What protects a unit by itself

- **Pairing is the one way in.** A caller who presents no pass the usher takes gets the usher's pages and may pair; every other request is refused, from whatever address it comes. **Proven**: a test asks every operation there is, without a pass and with a forged one. [[Who-may-ask]] has the whole of it.
- **Use 0.3.12 or later.** Earlier versions answered callers who were never paired. Replace a unit of an earlier version, and keep it off any network you do not trust until you have.

What is left to you is the pairing code, what the unit keeps, and who can reach the unit at all.

## The unit

| Do | Why | Rests on |
| --- | --- | --- |
| From a package: nothing | The service runs as an account of its own, without privilege and without a capability, and sees the machine's files read-only apart from what it keeps. | **Proven** by `scripts/prove-unit.sh` on an installed unit |
| In a container: run the Compose file as it is | The image's own account, `cap_drop: ALL`, `no-new-privileges`, `read_only: true`. | **Proven** |
| Treat `/var/lib/evo` as a secret | It holds the controller's key and the keys the unit is believed by. Whoever has it has the unit. | The guide |
| Keep the pairing code to the unit and its administrator | It is the one thing a caller needs no pass for. On a package it is readable by root and the usher's account only, and new at every start. In a container it is a file you give: replace it once it has been used where others could see it. | **Proven** for the package; the guide for the container |

## The network

| Do | Why | Rests on |
| --- | --- | --- |
| Do not publish the unit's port to a network that is not the administrators' | A wrong guess at the pairing code spends it until the unit is started again; nobody who has no business with the unit should be able to make one. | The guide |
| Behind a proxy, publish the proxy alone | The examples publish no port of the unit's. | **Proven** |
| Alone in a container, name the one address in `USHER_ADDRESS` | The unit is then published there and nowhere else. | The Compose file |
| At the proxy, let only the networks the usher is used from reach it | As above. | The guide |
| Hold the unit to its own authority at the proxy | The proxy then speaks to the unit and to nothing that stands in its place. | **Proven**: given another authority, each proxy passes nothing on |
| Do not put a name and password asked by the proxy in front | A page sends its pass in the header such a proxy would use. | The guide |

## On a Synology

Beside the above: the unit on the loopback address, an access control profile on the reverse proxy entry, HSTS on its source, and the firewall open for port 443 from the networks of use alone. **From the documentation**; see [[On-a-Synology]].

## See also

[[In-Docker]], [[Behind-a-proxy]], [[Certificates]], [[Who-may-ask]].
