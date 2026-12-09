# Mappenwerk (Go) auf YunoHost

## Installation

```bash
sudo yunohost app install https://github.com/mrmikosu/yhstgobew_ynh --debug
```

## Hinweise

- Eigene Subdomain, Installation an der Domainwurzel
- Admin-Passwort: 16–72 Zeichen
- SQLite + Uploads unter `/home/yunohost.app/<app>/`
- Binary + `.env` unter `/var/www/<app>/`
- `SESSION_SECRET` und `TOKEN_PEPPER` nicht verlieren

## Upgrade

```bash
sudo yunohost app upgrade mappenwerk -u https://github.com/mrmikosu/yhstgobew_ynh
```

Falls bereits die Next.js-Variante (`mappenwerk_ynh`) installiert ist, vorher entfernen oder eine zweite Instanz mit anderem App-Label nutzen.
