# Open Parcels

Self-hosted parcel and order tracking for every carrier, shop and inbox, running inside Home
Assistant. Open it from the **Parcels** entry in the sidebar.

## First start

1. Start the HA app and open **Parcels** in the sidebar. Home Assistant has already logged you in, so
   no setup code is needed: choose the admin password.
2. Add your connections: carrier and shop accounts, keyless tracking and inboxes (the **Connections**
   page). For something to look at first, add the **Demo shop** and **Demo
   courier**.

The log also prints a **setup code** on the first start. It is only needed if you set Open Parcels
up through port `3000` instead of the sidebar.

## The Home Assistant integration

The [Open Parcels integration](https://github.com/open-parcels/open-parcels-ha) puts parcels,
orders and courier positions into Home Assistant. It talks to the server's API.

Once the HA app runs, Home Assistant offers the integration under **Settings → Devices & services**
(discovered): confirm it and you are done. To add it by hand instead:

1. In Open Parcels, create an API token (**API tokens**, scopes read and write).
2. Add the integration with the address `http://<hostname>:3000` and that token, where
   `<hostname>` is the HA app's **Hostname** shown on its Info page. Home Assistant reaches the HA app
   over its internal network; port `3000` does not need to be opened.

That internal network is shared: every other app installed in Home Assistant can reach
`http://<hostname>:3000` too, whether or not the port is opened. Without a reader password
(**Settings → Security**) any of them can read every parcel, order and address, so set one as soon
as other apps are installed.

Only enable port `3000` in the HA app's **Network** settings if something outside Home Assistant must
reach the server, and then set a reader password first: without one, anyone who can reach the port
can read every parcel, order and address.

## Options

- **Log level**: how much the server logs (default `info`).
- **Public address**: the address Open Parcels is reachable at from outside, used in links of the
  calendar feed. Optional.
- **Night-time pause**: no carrier requests between midnight and 6 (default on).
- **Install from the internet** (default on): the server reads the signed registry of providers and
  themes, and installs and updates them from git repositories. A provider is code the server runs,
  and it receives the sign-ins of the connections that use it. Off: nothing is downloaded; the
  providers and themes already installed keep working.
- **Community providers** (default on; needs the option above): the Providers page also lists
  providers found on GitHub that nobody at Open Parcels has reviewed. They are marked as such and
  installing one asks first; once installed, one runs like any other provider, with the sign-ins of
  its connections.

### Options and the Settings page

Log level, public address and night-time pause can also be changed in Open Parcels under
**Settings**; the two provider options are set here only. The rule is:

- The HA app's options are the starting values. A change here takes effect when the HA app restarts.
- A value saved on the **Settings** page wins over the HA app's option, also after restarts and
  updates. The Settings page marks such a value with a **Reset** button.
- **Reset** on the Settings page hands the value back to the HA app's option (or the default when
  the option is empty).

So if changing an option seems to do nothing, open **Settings**, look for that value and press
**Reset**.

## Data and backups

Everything lives in the HA app's data folder, so Home Assistant backups include the database and its
encryption key side by side. Whoever gets hold of a backup can therefore read every stored carrier,
shop and inbox sign-in: keep Home Assistant's backup encryption on, above all for backups stored or
uploaded outside Home Assistant.

Home Assistant stops the HA app for the few seconds a backup takes and starts it again afterwards:
copying the database while the server writes to it could give a backup that does not restore
cleanly.

The image, map-tile and collage caches and the database copies made by **Settings → Data** are
left out of backups; the caches refill themselves.

## Watchdog

Home Assistant restarts the HA app when the server stops answering its readiness check. A server
that is busy for long (a large backup, the repairs on the first start after an update) can be
restarted in the middle of that work. If the HA app restarts again and again, turn **Watchdog** off
on its Info page until it has started, and report the log.

## Remote access

The HA app does not include Open Parcels' built-in Tailscale. To reach Open Parcels from outside your
home, use Home Assistant's own remote access (Home Assistant Cloud or the Tailscale app): the
**Parcels** panel works through it.

## Images

Home Assistant downloads the HA app's image from Docker Hub (`bluscream1/open-parcels-ha-app`).
Open Parcels outside Home Assistant (Docker, Unraid) uses the server image from Docker Hub,
`bluscream1/open-parcels`; when Docker Hub has problems, the same image is mirrored on GHCR as
`ghcr.io/open-parcels/open-parcels`.
