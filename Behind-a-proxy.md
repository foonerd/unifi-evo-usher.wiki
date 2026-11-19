# Behind a proxy

A proxy in front of the usher shows the browser the site's own certificate, under the name the site gives the usher. The repository has an example for each of four proxies, nginx, Apache httpd, Caddy and Traefik, and proves each one on every push.

<p align="center"><img src="images/behind-a-proxy.png" width="900" alt="A browser speaks HTTPS to the proxy under the site's certificate; the proxy speaks HTTPS to the usher and believes it by the usher's own authority; the usher alone asks the UniFi controller"></p>

This page is written from the repository's guide, [`docs/deploying.md`](https://github.com/foonerd/unifi-evo-usher/blob/main/docs/deploying.md), and from the examples under [`packaging/proxy/`](https://github.com/foonerd/unifi-evo-usher/blob/main/packaging/proxy). The settings are the examples'; this page carries none of its own.

What is said on this page is marked with where it comes from, as the repository's guide marks it: **proven** is run on every push by [`scripts/prove-proxy.sh`](https://github.com/foonerd/unifi-evo-usher/blob/main/scripts/prove-proxy.sh) against the files as they stand in the repository; **run by hand** was run on a test network while the guide was written; **from the documentation** is taken from the maker's own documentation and was not run.

## What a proxy has to do

The usher serves HTTPS on port 8443 and nothing else: its pages, its API under `/api/v1`, and a WebSocket at `/api/v1/ws`, over which a page hears what happens. There is no plain-HTTP port for a proxy to speak to. So a proxy does three things towards the usher:

1. It speaks HTTPS to it, and believes it by the usher's own authority, under the name `localhost`, which is the name on the usher's certificate.
2. It passes the WebSocket at `/api/v1/ws` on, with the `Sec-WebSocket-Protocol` header, in which a browser names its pass.
3. It keeps that line open for as long as a screen is open.

## Start one

Each example is a Compose file with the usher and the proxy, and the proxy's configuration beside it. From the guide (**proven**, for each of the four; started from an `.env`, **run by hand** with nginx):

```sh
cd packaging/proxy/nginx        # or apache, caddy, traefik
# beside the files site.crt and site.key, and an .env that names the version:
docker compose up -d --wait usher
docker compose cp usher:/var/lib/evo/state/https/ca.crt ./unit-ca.crt
docker compose up -d
```

The usher is started first because it makes its authority when it first starts, and the proxy is given that authority as the file `unit-ca.crt`. `--wait` comes back once the usher says it is up, and its authority is then there to take. The authority stays the same for as long as the usher's volume does.

The proxy of each example is started only once the usher says it is up, here and whenever the two are started together. What the usher is asked, and by whom, is on [[In-Docker]], under "Whether it is up".

In every example the usher publishes no port: only the proxy reaches it. The usher itself is the unit of [[In-Docker]], line for line but for the port; the proof holds the examples to that.

| What you give | Where it is named |
| --- | --- |
| The version to run | `USHER_VERSION`, in the `.env`. The `.env` is the one [[In-Docker]] describes, with the same model, [`packaging/docker/.env.example`](https://github.com/foonerd/unifi-evo-usher/blob/main/packaging/docker/.env.example). |
| The name the site gives the usher | In the proxy's configuration, in the place of `usher.example.org`. |
| The site's certificate and key | `./site.crt` and `./site.key`, or `SITE_CERT` and `SITE_KEY`. |
| The usher's authority | `./unit-ca.crt`, or `USHER_AUTHORITY`. |
| Where the proxy is published | `SITE_ADDRESS` and `SITE_PORT`. |

## The four examples

| Proxy | The files | What is particular |
| --- | --- | --- |
| nginx | [`nginx/compose.yaml`](https://github.com/foonerd/unifi-evo-usher/blob/main/packaging/proxy/nginx/compose.yaml), [`nginx/usher.conf`](https://github.com/foonerd/unifi-evo-usher/blob/main/packaging/proxy/nginx/usher.conf) | `proxy_ssl_verify on` with `proxy_ssl_trusted_certificate` and `proxy_ssl_name localhost`. The `Upgrade` and `Connection` headers are set for the WebSocket. The read and send timeouts are an hour. |
| Apache httpd | [`apache/compose.yaml`](https://github.com/foonerd/unifi-evo-usher/blob/main/packaging/proxy/apache/compose.yaml), [`apache/usher.conf`](https://github.com/foonerd/unifi-evo-usher/blob/main/packaging/proxy/apache/usher.conf) | `SSLProxyVerify require` with `SSLProxyCACertificateFile`. httpd has no setting for the name to expect of what it speaks to, so the usher is held to its authority and not to its name: `SSLProxyCheckPeerName off`. The WebSocket goes through `ProxyPass` with `upgrade=websocket`, which needs httpd 2.4.47 or later. |
| Caddy | [`caddy/compose.yaml`](https://github.com/foonerd/unifi-evo-usher/blob/main/packaging/proxy/caddy/compose.yaml), [`caddy/Caddyfile`](https://github.com/foonerd/unifi-evo-usher/blob/main/packaging/proxy/caddy/Caddyfile) | `tls_trust_pool file` and `tls_server_name localhost` in the transport. Caddy passes a WebSocket on by itself. |
| Traefik | [`traefik/compose.yaml`](https://github.com/foonerd/unifi-evo-usher/blob/main/packaging/proxy/traefik/compose.yaml), [`traefik/traefik.yaml`](https://github.com/foonerd/unifi-evo-usher/blob/main/packaging/proxy/traefik/traefik.yaml), [`traefik/usher.yaml`](https://github.com/foonerd/unifi-evo-usher/blob/main/packaging/proxy/traefik/usher.yaml) | A `serversTransport` with `rootCAs` and `serverName: localhost`. The usher is described in a file, so Traefik needs no way to the Docker socket. Traefik passes a WebSocket on by itself. |

The part of nginx's example that matters, from `nginx/usher.conf`:

```nginx
location / {
    proxy_pass https://usher:8443;

    proxy_ssl_trusted_certificate /usher/unit-ca.crt;
    proxy_ssl_verify              on;
    proxy_ssl_name                localhost;
    proxy_ssl_server_name         on;

    proxy_http_version 1.1;
    proxy_set_header Host       $host;
    proxy_set_header Upgrade    $http_upgrade;
    proxy_set_header Connection $usher_connection;

    proxy_read_timeout 1h;
    proxy_send_timeout 1h;
}
```

And Caddy's, the whole of `caddy/Caddyfile` but for its comments:

```
usher.example.org {
	tls /usher/site.crt /usher/site.key

	reverse_proxy https://usher:8443 {
		transport http {
			tls_trust_pool file /usher/unit-ca.crt
			tls_server_name localhost
		}
	}
}
```

## What is proven of each

For each of the four, as it stands in the repository, the proof starts the usher, waits until its container is called healthy, starts the proxy and then, through the proxy and believing nothing but the site's certificate:

- loads the usher's pages;
- asks without having signed in, and is refused;
- sets the usher up with a name and a password, signs in, and is answered;
- signs out, and is refused again;
- hears what happens over the WebSocket;
- gives the proxy another authority than the usher's, and finds that the proxy then passes nothing on.

## Who the usher takes a caller for

To the usher, every caller behind a proxy in another container is the proxy: it does not learn the address a caller has (**run by hand**: an address sent on by the proxy changed nothing). It makes no difference to who is let in, which signing in alone decides: [[Who-may-ask]]. Whatever is to depend on where a caller comes from is decided at the proxy.

A name and password asked by the proxy does not fit in front of the usher: a page sends its pass in the header such a proxy would use.

## Next

- Which certificate the proxy holds, and Let's Encrypt: [[Certificates]].
- A Synology has a proxy of its own: [[On-a-Synology]].
- Before it goes on the network: [[The-least-to-set]].
