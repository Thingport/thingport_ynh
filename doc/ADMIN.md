### Accounts

Thingport has its own accounts: YunoHost users don't sign in to it with their YunoHost password. The admin account was created during the installation for the email address of the YunoHost user chosen then. Other people can register until you turn off **Administration → Auth → Allow new registrations**, and you can invite people with **Invite users** on the same page.

### Files

Models and their files are kept in `__DATA_DIR__/storage`. The database is the PostgreSQL database `__DB_NAME__`. Both are included in YunoHost backups.

To import files dropped into a folder, create `__DATA_DIR__/consume`, owned by the `__APP__` user, and restart the service. Thingport then shows it in **Administration → Storage → Consume Folder**.

### Imports behind Cloudflare

Most import sites only answer browsers that pass a Cloudflare check, so Thingport goes through a [FlareSolverr](https://github.com/FlareSolverr/FlareSolverr) server for them. This package does not install one: see the notes shown after the installation for how to run it and set its address in **Administration → Connections → FlareSolverr**. **Administration → System Health** shows whether it answers.

### Private installs

Thingport Grab (the browser extension), API tokens and connected Thingport instances reach Thingport at `/api`, which stays public even when the app itself is only for YunoHost users. Thingport checks their sign-in itself.

### Moving from another Thingport

**Administration → Migrate** reads another instance's database dump and storage folder from `__DATA_DIR__/migrate` (create it, owned by the `__APP__` user). This server restores dumps with PostgreSQL 15's `pg_restore`, which can't read dumps made by a newer PostgreSQL, such as the one-container Docker image's (PostgreSQL 18).

### Settings

The settings Thingport reads at start are in `__INSTALL_DIR__/backend/.env`. Changes made there by hand are kept aside by the next upgrade; settings changed in Thingport's administration pages are kept in the database.
