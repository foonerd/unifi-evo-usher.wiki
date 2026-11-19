# Certificates

The usher speaks HTTPS only. This page says which certificate a browser can be shown, and how: the site's own, one from Let's Encrypt, or the usher's own.

This page is written from the repository's guide, [`docs/deploying.md`](https://github.com/foonerd/unifi-evo-usher/blob/main/docs/deploying.md). The settings are the guide's and the examples'; this page carries none of its own.

What is said on this page is marked with where it comes from, as the repository's guide marks it: **proven** is run on every push by [`scripts/prove-proxy.sh`](https://github.com/foonerd/unifi-evo-usher/blob/main/scripts/prove-proxy.sh) against the files as they stand in the repository; **run by hand** was run on a test network while the guide was written; **from the documentation** is taken from the maker's own documentation and was not run.

| You want | How | Stands |
| --- | --- | --- |
| The site's own certificate | At a proxy in front of the usher | **Proven**, with each of four proxies |
| A certificate from Let's Encrypt | At the proxy: Caddy and Traefik get it themselves; nginx and Apache httpd through a client such as Certbot; a Synology through DSM | **Run by hand** for Caddy and Traefik; **from the documentation** for the others |
| Let's Encrypt in the usher itself, with no proxy | Not in this version | |
| The site's own certificate served by the usher itself, with no proxy | Not in this version | |
| The usher's own certificate | As it comes | For a unit reached as `localhost`, and for a proxy to believe the usher by |

## The usher's own certificate, and why a browser warns

The usher makes an authority of its own when it first starts, the file `/var/lib/evo/state/https/ca.crt` on a unit, and serves a certificate signed by it, which it renews by itself. That certificate names the unit `localhost` and `127.0.0.1` and nothing else.

So a browser that reaches the unit by any other name is warned, also with the authority installed. That is why a site puts a proxy with its own certificate in front. The usher's own certificate is what the proxy believes the usher by.

## The site's own certificate, at the proxy

This is what the four examples of [[Behind-a-proxy]] do: the proxy is given the site's certificate and key as `site.crt` and `site.key`. **Proven**, with a certificate of an authority made for the proof standing in for the site's.

## Let's Encrypt, at the proxy

**Caddy** gets and renews a certificate by itself for the name in the `Caddyfile`, once the `tls` line is taken out and ports 80 and 443 of that name reach it from the internet. **Run by hand** against a local test server that stands in for Let's Encrypt: Caddy obtained the certificate and served the usher's pages under it.

**Traefik** does the same with a certificate resolver and a second entry point on port 80. **Run by hand** against the same test server, with these settings added to the example, as the guide gives them:

```yaml
# traefik.yaml
entryPoints:
  web:
    address: ":80"
certificatesResolvers:
  site:
    acme:
      email: <the site's contact>
      storage: /acme/acme.json
      httpChallenge:
        entryPoint: web

# usher.yaml, in the router, in the place of `tls: {}`
      tls:
        certResolver: site
```

`/acme` stands for a volume of Traefik's own, and the `tls:` block with the site's certificate is taken out of `usher.yaml`.

**nginx and Apache httpd** get no certificate by themselves. A client such as Certbot obtains and renews one, and `SITE_CERT` and `SITE_KEY` name what it keeps (**from the documentation**, https://eff-certbot.readthedocs.io/; not run).

**On a Synology**, DSM gets the certificate: [[On-a-Synology]].

## What this version does not do

**Let's Encrypt in the usher itself, with no proxy.** The program the usher is built on has a client for it, and two things stand in its way in this version, both found by running it against the test server: the usher answers the authority's challenge under another name than the one the authority asks for, so no certificate is issued; and the image carries no list of authorities to believe. Until that is put right, Let's Encrypt is used at the proxy.

**A certificate and key from files, served by the usher itself.** The usher takes its certificate from its own authority, and has no setting for a certificate and key in files. The site's own certificate is used at the proxy.
