# On a Synology

A Synology has a proxy and a certificate store of its own. So the usher runs there alone, in Container Manager, published on the machine's own loopback address, and DSM stands in front of it with the site's certificate.

> **Not tried on a DSM.** Every step on this page is taken from Synology's documentation for DSM 7.2 and Container Manager, as the repository's guide has it; none of it was run on a Synology. What is proven is the usher's side: the Compose file the steps use, and the usher behind a proxy. If a step differs on your DSM, [say so](https://github.com/foonerd/unifi-evo-usher/issues).

This page is written from the repository's guide, [`docs/deploying.md`](https://github.com/foonerd/unifi-evo-usher/blob/main/docs/deploying.md), which names Synology's pages for each step.

## 1. The project

In Container Manager: **Project**, **Create**. Give it a name and a folder, and [`packaging/docker/compose.yaml`](https://github.com/foonerd/unifi-evo-usher/blob/main/packaging/docker/compose.yaml) as the Compose file, uploaded or pasted ([Synology: projects](https://kb.synology.com/en-global/DSM/help/ContainerManager/docker_project?version=7)).

Where the project gives no way to set a variable, write the values into the file in the place of `${...}`: the version, and `127.0.0.1` for the address, so that only DSM itself reaches the usher.

## 2. Who sets it up

Nothing has to be made for it. Once the proxy and the certificate below stand, the usher is opened under the name the site gave it, and whoever opens it first sets it up with a name and a password: [[Setting-up]]. Until then the unit's port is on the loopback address, where only the Synology itself reaches it.

## 3. What the usher keeps

The Compose file keeps it in a named volume, which Docker gives to the usher's own account. No shared folder has to be given to an account DSM does not know.

Container Manager's **Clean** runs `docker-compose down`, and Synology's page says the project's volumes go with it. **Stop** is what stops a unit.

## 4. The proxy

**Control Panel**, **Login Portal**, **Advanced**, **Reverse Proxy**, **Create** ([Synology: reverse proxy](https://kb.synology.com/en-global/DSM/help/DSM/AdminCenter/system_login_portal_advanced?version=7)):

| Setting | Value |
| --- | --- |
| Source | HTTPS, the name the site gives the usher, port 443, HSTS enabled |
| Destination | HTTPS, `localhost`, 8443 |
| Custom Header | **Create**, **WebSocket**: it adds the headers the line a page hears on needs |
| Advanced Settings | The proxy read timeout raised to an hour, so that an open screen keeps its line |
| Access control | A profile that names the networks the usher is used from |

## 5. The certificate

**Control Panel**, **Security**, **Certificate** ([Synology: certificates](https://kb.synology.com/en-global/DSM/help/DSM/AdminCenter/connection_certificate)): **Add**, then either the site's own certificate imported, or "Get a certificate from Let's Encrypt" with the name and a contact, for which port 80 of the Synology must stay reachable from the internet.

Then **Settings**, where the certificate is given to the reverse proxy entry of the usher's name.

Synology notes that an access control profile can stop the renewal, which is then done by hand with the profile off.

## 6. The firewall

**Control Panel**, **Security**, **Firewall**: port 443 from the networks the usher is used from. The usher's own port is on the loopback address and needs no rule.

## What is not known

Synology's documentation does not say whether DSM's proxy checks the certificate of what it speaks HTTPS to. If it does not, the usher is not held to its own authority there, as the four proxies of [[Behind-a-proxy]] hold it. With the usher on the loopback address of the same machine, nothing stands between the two.

## Next

Open the name the site gave the usher in a browser, and set it up: [[Setting-up]]. Then [[The-least-to-set]].
