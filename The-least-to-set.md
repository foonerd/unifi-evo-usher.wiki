# The least to set

What a unit needs for it to be safe on a site's network, and nothing more. Each line names what it rests on, as the repository's guide, [`docs/deploying.md`](https://github.com/foonerd/unifi-evo-usher/blob/main/docs/deploying.md), has it.

What is said on this page is marked with where it comes from, as the repository's guide marks it: **proven** is run on every push by [`scripts/prove-proxy.sh`](https://github.com/foonerd/unifi-evo-usher/blob/main/scripts/prove-proxy.sh) against the files as they stand in the repository; **run by hand** was run on a test network while the guide was written; **from the documentation** is taken from the maker's own documentation and was not run.

## What protects a unit by itself

- **Signing in is the one way in.** A caller who has not signed in gets the usher's pages and the form to sign in; every other request is refused, from whatever address it comes. **Proven**: a test asks every operation there is, without a pass, with a forged one, and with one that is no person's. [[Who-may-ask]] has the whole of it.
- **A password is kept as a hash.** Nobody reads one back out of the unit, and five wrong tries in a row hold a name for a quarter of an hour, also where the tries are sent in the same moment. **Proven** by tests, for a person's PIN and for a satellite's.
- **No page of another site asks the usher anything in your name.** The usher keeps no cookie; what such a page has a browser ask is refused, and no page shows the usher's pages inside its own. **Proven** by a test. [[Who-may-ask]].
- **Use 0.3.26 or later.** Before 0.3.25, wrong passwords and PINs that were sent in the same moment were all checked before any of them was counted, so more were tried than five in a quarter of an hour; 0.3.26 is the first release that carries the change. Before 0.3.12, a unit answered callers who had no business with it. Update a unit of an earlier version, and keep it off any network you do not trust until you have.

What is left to you is who sets the unit up, good passwords, what the unit keeps, and who can reach the unit at all.

## The unit

| Do | Why | Rests on |
| --- | --- | --- |
| From a package: nothing | The service runs as an account of its own, without privilege and without a capability, and sees the machine's files read-only apart from what it keeps. | **Proven** by `scripts/prove-unit.sh` on an installed unit |
| In a container: run the Compose file as it is | The image's own account, `cap_drop: ALL`, `no-new-privileges`, `read_only: true`. | **Proven** |
| Treat `/var/lib/evo` as a secret | It holds the controller's key and the keys the unit is believed by. Whoever has it has the unit. | The guide |
| Set the unit up yourself, before anyone it is not meant for can reach it | At the ordinary level whoever opens a new unit first sets it up. Where that cannot be arranged, run it at the extended level, where setting it up takes the unit's code: [[The-two-levels]]. | **Proven**, at both levels |
| Give each person a name of their own, and have two administrators | One who forgot a password is helped by the other; one who leaves is removed without the others noticing. [[People]]. | **Proven** by a test |
| Put nothing in the site's name or logo that is not for everyone who can reach the unit | Both are shown on the form people sign in by, before anyone has signed in, in the language the site speaks. Nothing else of the site is told. [[The-site]]. | **Proven** by a test |
| Sign out on a shared computer, and tick nothing there | A browser that is closed is signed out; one that was asked to keep you signed in is not, for thirty days. [[Signing-in]]. | **Proven** by a test |

## The network

| Do | Why | Rests on |
| --- | --- | --- |
| Do not publish the unit's port to a network that is not the administrators' | Whoever reaches the unit can try passwords, and can hold a name for a quarter of an hour with five wrong ones; nobody who has no business with the unit should be able to. | The guide |
| Behind a proxy, publish the proxy alone | The examples publish no port of the unit's. | **Proven** |
| Alone in a container, name the one address in `USHER_ADDRESS` | The unit is then published there and nowhere else. | The Compose file |
| At the proxy, let only the networks the usher is used from reach it | As above. | The guide |
| Hold the unit to its own authority at the proxy | The proxy then speaks to the unit and to nothing that stands in its place. | **Proven**: given another authority, each proxy passes nothing on |
| Do not put a name and password asked by the proxy in front | A page sends its pass in the header such a proxy would use. | The guide |

## On a Synology

Beside the above: the unit on the loopback address, an access control profile on the reverse proxy entry, HSTS on its source, and the firewall open for port 443 from the networks of use alone. **From the documentation**; see [[On-a-Synology]].

## Then

[[Going-live]] is the list for the day a site starts to depend on the unit, with the check that says whether it is ready.

## See also

[[In-Docker]], [[Behind-a-proxy]], [[Certificates]], [[Who-may-ask]], [[The-site]].
