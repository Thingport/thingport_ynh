Sign in at <https://__DOMAIN__> with the email address of the YunoHost user `__ADMIN__` and the password you chose during the installation. This account is Thingport's admin.

Anyone who can reach Thingport can create an account until you turn off **Administration → Auth → Allow new registrations**.

### Set up FlareSolverr for imports

Thingport depends on [FlareSolverr](https://github.com/FlareSolverr/FlareSolverr) to import from most sites: it opens their pages in a real browser to get past their Cloudflare checks. Without it, imports from Printables, Thingiverse, MyMiniFactory and others often fail.

FlareSolverr isn't in YunoHost's catalog, so run it yourself, preferably with Docker on another machine:

```bash
docker run -d --name flaresolverr --restart unless-stopped -p 8191:8191 ghcr.io/flaresolverr/flaresolverr:latest
```

FlareSolverr has no password: let only this server reach port 8191 on that machine (with its firewall). It runs a browser that can reach whatever that machine can, so keep it away from anything private.

Then open **Administration → Connections → FlareSolverr** in Thingport, set the URL to `http://<that machine's address>:8191`, press **Save**, then **Test**.

You can also run it on this server with `-p 127.0.0.1:8191:8191` and the URL `http://127.0.0.1:8191`, but YunoHost doesn't support Docker and it may interfere with YunoHost's firewall.
