# Mappenwerk (Go) für YunoHost

YunoHost-Paket für die Go-Version von Mappenwerk: https://github.com/mrmikosu/go-mappe

> Hinweis: Das bestehende Repo [`mappenwerk_ynh`](https://github.com/mrmikosu/mappenwerk_ynh) packt die ältere Next.js-Variante. Dieses Repo ist die Go-App.

## Installation

```bash
sudo yunohost app install https://github.com/mrmikosu/yhstgobew_ynh --debug
```

Upgrade:

```bash
sudo yunohost app upgrade mappenwerk -u https://github.com/mrmikosu/yhstgobew_ynh
```

## Anforderungen

- Subdomain an der URL-Wurzel (kein Unterpfad)
- Admin-Passwort 12–72 Zeichen
- Build: Go 1.22 + Node.js 20 (stellt das Paket bereit)
