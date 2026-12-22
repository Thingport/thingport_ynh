### Accounts

Thingport has its own accounts: YunoHost users don't sign in to it with their YunoHost password. The admin account was created during the installation for the email address of the YunoHost user chosen then. Other people can register until you turn off **Administration → Auth → Allow new registrations**, and you can invite people with **Invite users** on the same page.

### Files

Models and their files are kept in `__DATA_DIR__/storage`. The database is the PostgreSQL database `__DB_NAME__`. Both are included in YunoHost backups.

To import files dropped into a folder, create `__DATA_DIR__/consume`, owned by the `__APP__` user, and restart the service. Thingport then shows it in **Administration → Storage → Consume Folder**.

### Imports behind Cloudflare

Some sites only answer browsers that pass a Cloudflare check. Thingport can go through a [FlareSolverr](https://github.com/FlareSolverr/FlareSolverr) server for them: this package does not install one, but you can set its address in **Administration → Connections → FlareSolverr**.

### Settings

The settings Thingport reads at start are in `__INSTALL_DIR__/backend/.env`. Changes made there by hand are kept aside by the next upgrade; settings changed in Thingport's administration pages are kept in the database.
